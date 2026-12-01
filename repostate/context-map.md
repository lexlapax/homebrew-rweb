# Agent context map

Static map for `homebrew-rweb`. [AGENTS.md](../AGENTS.md) sets the repository rules.

## Files

| Path | Role | Read when |
|---|---|---|
| `AGENTS.md` | Operating rules for this tap | Every session |
| `repostate/context-map.md` | This map | Every session |
| `repostate/` | Self-contained workflow state machine (`repostate.py`, `machine.json`, `cluster.json`, `bridges.json`, `workflows/formula-release.json`, `snapshot.txt`) | Every session (`python3 repostate/repostate.py status`) |
| `Formula/rweb.rb` | Homebrew formula generated from a signed `rweb` release by `rweb/tools/packaging.sh VERSION` | Verifying formula updates (never hand-edit) |
| `README.md` | User install, trust, service, and formula update instructions | Updating tap documentation |
| `.githooks/pre-commit` | Local pre-commit guard (`python3 repostate/repostate.py guard pre-commit`) | Before committing |
