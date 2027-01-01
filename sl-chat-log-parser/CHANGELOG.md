# Changelog

## 0.11.6 - 2027-01-01 12:14:08Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update lru, serde_json, thiserror and uuid

## 0.11.5 - 2026-12-30 13:18:35Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update lru to 0.19.3 and reqwest to 0.13.6

## 0.11.4 - 2026-12-28 14:16:22Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update thiserror to 2.0.27 and tokio to 1.55.1

## 0.11.3 - 2026-12-23 16:54:05Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies, owned_ttf_parser 0.25.1 is yanked

## 0.11.2 - 2026-12-09 16:52:50Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update lru to 0.19.2
- *(release)* Release new version
- *(dependencies)* Update clap to 4.6.10 and sha2 to 0.11.2
- *(release)* Release new version
- *(dependencies)* Update sha2 to 0.11.3 and ipnet to 2.12.3
- *(release)* Release new version
- *(dependencies)* Update http to 1.6.0, redb to 5.0.1 and pin-project-lite to
  0.2.19
- *(release)* Release new version
- *(dependencies)* Update serde_json to 1.0.157 for RUSTSEC-2026-0649 and
  RUSTSEC-2026-0650
- *(release)* Release new version
- *(dependencies)* Update serde to 1.0.230 (1.0.229 yanked) and rand to 0.10.5

## 0.11.1 - 2026-11-23 13:23:55Z

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(dependencies)* Update lru to 0.19.1
- *(release)* Release new version
- *(dependencies)* Update cookie to 0.18.3 for RUSTSEC-2026-0594

## 0.11.0 - 2026-11-21 00:13:19Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies, replace chrono with time

## 0.10.0 - 2026-11-16 16:20:49Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.9.0 - 2026-10-23 21:08:41Z

### 🐛 Bug Fixes

- *(sl-types)* Fully percent-decode region names in locations
- *(sl-types)* Tolerate blank lines and whitespace in USB notecards

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.8.0 - 2026-09-17 22:04:11Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update rustls and chacha20 to clear cargo-deny
- *(dependencies)* Update dependencies

## 0.7.0 - 2026-08-26 13:49:58Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.6.0 - 2026-07-23 11:24:16Z

### 🚀 Features

- *(sl-types)* Derive Ord/PartialOrd on key types
- *(sl-types)* Add serde Serialize/Deserialize across public types

### 🐛 Bug Fixes

- *(sl-map-apis)* Migrate font name lookup off unmaintained ttf-parser
- *(sl-types)* Percent-encode spaces in Location::as_maps_url

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(release)* Release new version
- *(dependencies)* Update dependencies

## 0.5.0 - 2026-07-23 11:17:51Z

### 🚀 Features

- *(sl-types)* Derive Ord/PartialOrd on key types
- *(sl-types)* Add serde Serialize/Deserialize across public types

### 🐛 Bug Fixes

- *(sl-map-apis)* Migrate font name lookup off unmaintained ttf-parser
- *(sl-types)* Percent-encode spaces in Location::as_maps_url

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(release)* Release new version
- *(dependencies)* Update dependencies

## 0.4.0 - 2026-06-24 18:49:09Z

### 🚀 Features

- *(sl-types)* Copy/Hash + uuid()/From<Uuid> on all key newtypes
- *(sl-types)* [**breaking**] Adopt value types migrated from sl-client
- *(sl-types)* [**breaking**] Widen GridRectangle to u32 and migrate more value
  types from sl-client

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(release)* Release new version
- *(release)* Release new version
- *(release)* Release new version
- *(dependencies)* Upgrade dependencies

## 0.3.1 - 2026-06-14 13:15:46Z

### 🚀 Features

- *(glw)* Add sl-glw crate for GlobalWind overlays
- *(web)* Show embedded TTF name in font dropdown
- Legend slot selection and arbitrary text labels
- *(sl-map-cli)* Reach render parity with sl-map-web

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(release)* Release new version

## 0.3.0 - 2026-05-14 18:07:06Z

### 🚀 Features

- *(cli)* Add border options to from-usb-notecard for expanding the auto-derived
  rectangle
- *(web)* Add sl-map-web crate with axum-based UI and JSON API
- *(web)* Add password authentication with LSL-driven registration
- *(cli)* Render indicatif progress bars from MapProgressEvent

### 🐛 Bug Fixes

- *(clippy)* Correct unreachable std::assert_matches path
- *(web)* Harden auth, CSRF, body limits, render caps, and CSP
- *(web)* Wrap config secrets in SecretString and zeroize signing key after use

### 🎨 Styling

- Apply pre-commit hook auto-formatting fixups

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.2.3 - 2026-04-08 11:33:57Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.2.2 - 2026-03-29 10:26:31Z

### 🚀 Features

- *(cli)* Add --metadata-output-file option that allows optionally writing the
  PPS and aspect ratio metadata to a file

### 🐛 Bug Fixes

- *(cliff)* Fix include_path -> include_paths

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Upgrade dependencies
- *(deny)* Remove unused OpenSSL license from deny.toml

## 0.2.1 - 2026-03-12 15:18:51Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.2.0 - 2026-02-15 19:33:31Z

### 🚀 Features

- *(chatlog)* Parse message about a parsing being unavailable for voice

### 💼 Other

- *(release)* Add release.sh and cliff config

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Upgrade dependencies
- *(chumsky)* Update chumsky dependency from 0.9.3 to 0.12.0

## 0.1.5

update dependencies

## 0.1.4

fix parsing of entered/left region lines

## 0.1.3

update dependencies

## 0.1.2

update dependencies

## 0.1.1

remove Box suggested by clippy to make pattern matching easier

## 0.1.0

Initial Release
