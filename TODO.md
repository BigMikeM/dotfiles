# TODO

## Completed

- Migrate active shell setup to fish in bootstrap flow
- Add fish runtime configuration under home/config/fish
- Archive legacy shell assets under home/legacy/zsh and lib/legacy/zsh
- Remove active legacy shell linking from install.conf.yaml
- Constrain distro detection to CachyOS in scripts/utils
- Port common git/system/python convenience commands into fish aliases/functions

## Next

- Continue migrating selectively useful legacy shell helpers to fish-native functions as needed
- Add fish completion files for any custom commands that need them
- Run bootstrap and update dry-runs on a fresh CachyOS machine and capture any package gaps
- Expand check-docs assertions for CachyOS + fish-only support wording
