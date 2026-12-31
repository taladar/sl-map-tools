#!/bin/bash

set -e -u

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <major|minor|patch> [ <only package(s)> [ ... ] ]" >&2
  exit 1
fi

level="$1"
shift

declare -a generated_workspace_crates
# add any generated crates where the version can not be changed (e.g. from OpenAPI JSON or YAML) to this list
# so they will be skipped for the whole "bump version, generate changelogs"
generated_workspace_crates=()

declare -a all_workspace_crates
all_workspace_crates=()

for c in $(cargo get --delimiter LF --terminator LF workspace.members); do
  if [[ ${#generated_workspace_crates[*]} -gt 0 ]]; then
    for gc in "${generated_workspace_crates[@]}"; do
      if [[ "${c}" == "${gc}" ]]; then
        continue 2
      fi
    done
  fi
  all_workspace_crates+=("${c}")
done

declare -a workspace_crates
if [[ $# -gt 0 ]]; then
  workspace_crates=("$@")
else
  workspace_crates=("${all_workspace_crates[@]}")
fi

declare -a workspace_binary_crates
workspace_binary_crates=()

for p in "${workspace_crates[@]}"; do
  if [[ -e "${p}/src/main.rs" ]] || [[ -d "${p}/src/bin" ]]; then
    workspace_binary_crates+=("${p}")
  fi
done

for p in "${workspace_crates[@]}"; do
  cargo set-version --bump "${level}" -p "${p}"
done

for p in "${workspace_crates[@]}"; do
  p_tag_basename="${p}"
  pushd "${p}" >/dev/null
  version="$(cargo get package.version)"
  git cliff --prepend CHANGELOG.md -u -t "${p_tag_basename}_${version}"
  rumdl fmt CHANGELOG.md
  popd >/dev/null
done

for p in "${workspace_binary_crates[@]}"; do
  p_tag_basename="${p}"
  pushd "${p}" >/dev/null
  version="$(cargo get package.version)"
  debian_package_name="${p}"
  debian_package_revision="$(cargo metadata --format-version 1 --no-deps | jq -r -C ".packages[] | select(.name == \"${p}\") | .metadata.deb.revision")"

  git cliff --config cliff-debian.toml --prepend changelog -u -t "${p_tag_basename}_${version}" --context --output context.json
  if [[ "$(cat context.json)" == "[]" ]]; then
    # No commits touched this crate since its last release (it is only bumped
    # alongside the rest of the workspace), so git cliff has no release to
    # render; prepend a minimal entry by hand instead.
    maintainer="$(grep -m1 '^ -- ' changelog | sed -E 's/^ -- (.*>).*/\1/')"
    {
      printf '%s (%s-%s) unstable; urgency=medium\n\n' \
        "${debian_package_name}" "${version}" "${debian_package_revision}"
      printf '  * No changes in this package; released together with the rest of the sl-map-tools workspace.\n\n'
      printf ' -- %s  %s\n\n' "${maintainer}" "$(date -R)"
      cat changelog
    } | sponge changelog
    rm context.json
  else
    jq < \
    context.json \
      --arg debian_package_name "${debian_package_name}" \
      --arg debian_package_revision "${debian_package_revision}" \
      '.[0] += { "extra": { "debian_package_name": $debian_package_name, "debian_package_revision": $debian_package_revision }}' \
      >full_context.json
    git cliff --config cliff-debian.toml --prepend changelog -u -t "${p_tag_basename}_${version}" --from-context full_context.json
    tail -n +2 changelog | sponge changelog
    rm context.json full_context.json
  fi
  popd >/dev/null
done

cargo build

git add Cargo.toml Cargo.lock

for p in "${workspace_crates[@]}"; do
  pushd "${p}" >/dev/null
  git add CHANGELOG.md Cargo.toml
  popd >/dev/null
done

for p in "${workspace_binary_crates[@]}"; do
  pushd "${p}" >/dev/null
  git add changelog
  popd >/dev/null
done

# cargo set-version also raises the version requirement in dependent workspace
# crates, which may not be among the released packages
for c in "${all_workspace_crates[@]}"; do
  git add "${c}/Cargo.toml"
done

git commit -m "chore(release): Release new version"

for p in "${workspace_crates[@]}"; do
  p_tag_basename="${p}"
  pushd "${p}" >/dev/null
  version="$(cargo get package.version)"
  git tag "${p_tag_basename}_${version}"
  popd >/dev/null
done

for remote in $(git remote); do
  git push "${remote}"
  for p in "${workspace_crates[@]}"; do
    p_tag_basename="${p}"
    pushd "${p}" >/dev/null
    version="$(cargo get package.version)"
    git push "${remote}" "${p_tag_basename}_${version}"
    popd >/dev/null
  done
done
