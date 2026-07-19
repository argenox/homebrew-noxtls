# Homebrew tap for NoxTLS

Install the [NoxTLS](https://github.com/argenox/noxtls) full SDK (static libraries, headers, CMake/pkg-config metadata, and CLI tools) with Homebrew.

## Install

```bash
brew tap argenox/noxtls
brew install noxtls
```

Or from HEAD (latest `master`):

```bash
brew install --HEAD argenox/noxtls/noxtls
```

## What gets installed

| Path | Contents |
|------|----------|
| `bin/` | CLIs such as `noxtls`, `tlscurl`, `certgen`, … |
| `lib/` | Static libraries (`libnoxtls_*.a`) |
| `include/` | Public headers (`noxtls*.h`, `noxtls-lib/`, `utility/`) |
| `lib/cmake/NoxTLS/` | `find_package(NoxTLS)` config (`NoxTLS::noxtls`) |
| `lib/pkgconfig/noxtls.pc` | pkg-config metadata |

Short generic CLI names are renamed to avoid PATH collisions:

- `aes` → `noxtls-aes`
- `base64` → `noxtls-base64`
- `sha` → `noxtls-sha`
- `cert` → `noxtls-cert`
- `prime` → `noxtls-prime`
- `tls_test` → `noxtls-tls_test`
- `dtls_psk_test` → `noxtls-dtls_psk_test`

## License

NoxTLS is dual-licensed under GPLv2 or a commercial license from Argenox Technologies LLC. The Homebrew formula declares the open-source GPLv2 terms; see [LICENSE.md](https://github.com/argenox/noxtls/blob/master/LICENSE.md) in the main repository.

## Updating the formula

The upstream repository's `homebrew-tap-bump` workflow updates `Formula/noxtls.rb` (`url` / `sha256`) when a GitHub release is published. Manual dispatch is also supported. The workflow requires a `HOMEBREW_TAP_TOKEN` secret in `argenox/noxtls` with write access to this tap.
