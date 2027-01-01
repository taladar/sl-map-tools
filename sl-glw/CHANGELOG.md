# Changelog

## 0.9.10 - 2027-01-01 12:14:08Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update lru, serde_json, thiserror and uuid

## 0.9.9 - 2026-12-30 13:18:35Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update lru to 0.19.3 and reqwest to 0.13.6

## 0.9.8 - 2026-12-28 14:16:23Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update thiserror to 2.0.27 and tokio to 1.55.1

## 0.9.7 - 2026-12-23 16:54:05Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies, owned_ttf_parser 0.25.1 is yanked

## 0.9.6 - 2026-12-09 16:52:50Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update serde to 1.0.230 (1.0.229 yanked) and rand to 0.10.5

## 0.9.5 - 2026-12-07 17:03:29Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update serde_json to 1.0.157 for RUSTSEC-2026-0649 and
  RUSTSEC-2026-0650

## 0.9.4 - 2026-12-04 10:43:19Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update clap to 4.6.10 and sha2 to 0.11.2
- *(release)* Release new version
- *(dependencies)* Update sha2 to 0.11.3 and ipnet to 2.12.3
- *(release)* Release new version
- *(dependencies)* Update http to 1.6.0, redb to 5.0.1 and pin-project-lite to
  0.2.19

## 0.9.3 - 2026-11-24 18:38:42Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update lru to 0.19.2

## 0.9.2 - 2026-11-23 13:23:55Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update cookie to 0.18.3 for RUSTSEC-2026-0594

## 0.9.1 - 2026-11-21 11:46:18Z

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(dependencies)* Update lru to 0.19.1

## 0.9.0 - 2026-11-21 00:13:19Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies, replace chrono with time

## 0.8.0 - 2026-11-16 16:20:49Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.7.0 - 2026-10-23 21:08:41Z

### 🚀 Features

- *(sl-map-apis)* [**breaking**] Look up region grid coordinates via the maps
  website
- *(sl-map-web)* [**breaking**] Readable errors for failed region lookups

### 🐛 Bug Fixes

- *(sl-types)* Fully percent-decode region names in locations
- *(sl-types)* Tolerate blank lines and whitespace in USB notecards

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.6.0 - 2026-09-17 22:04:11Z

### 🚀 Features

- *(sl-map-apis)* [**breaking**] Configurable route style with per-section
  overrides

### 🐛 Bug Fixes

- *(sl-map-apis)* Put route arrowheads back on the waypoints

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update rustls and chacha20 to clear cargo-deny
- *(dependencies)* Update dependencies

## 0.5.0 - 2026-08-26 13:49:58Z

### ⚙️ Miscellaneous Tasks

- *(dependencies)* Update dependencies

## 0.4.0 - 2026-07-23 11:24:17Z

### 🚀 Features

- *(sl-types)* Derive Ord/PartialOrd on key types
- *(sl-types)* Add serde Serialize/Deserialize across public types
- *(sl-map-apis)* Configurable map tile base URL

### 🐛 Bug Fixes

- *(sl-map-apis)* Migrate font name lookup off unmaintained ttf-parser
- *(sl-types)* Percent-encode spaces in Location::as_maps_url

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(release)* Release new version
- *(dependencies)* Update dependencies

## 0.3.0 - 2026-07-23 11:17:52Z

### 🚀 Features

- *(sl-types)* Derive Ord/PartialOrd on key types
- *(sl-types)* Add serde Serialize/Deserialize across public types
- *(sl-map-apis)* Configurable map tile base URL

### 🐛 Bug Fixes

- *(sl-map-apis)* Migrate font name lookup off unmaintained ttf-parser
- *(sl-types)* Percent-encode spaces in Location::as_maps_url

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(release)* Release new version
- *(dependencies)* Update dependencies

## 0.2.0 - 2026-06-24 18:49:09Z

### 🚀 Features

- *(sl-types)* Copy/Hash + uuid()/From<Uuid> on all key newtypes
- *(sl-types)* [**breaking**] Adopt value types migrated from sl-client
- *(sl-types)* [**breaking**] Widen GridRectangle to u32 and migrate more value
  types from sl-client

### 🐛 Bug Fixes

- *(cliff)* Fix include_paths in sl-glw
- *(cliff)* Fix sl-glw tag prefix to match hyphenated tags

### ⚙️ Miscellaneous Tasks

- *(release)* Release new version
- *(release)* Release new version
- *(release)* Release new version
- *(dependencies)* Upgrade dependencies

## 0.1.0

Initial Release
