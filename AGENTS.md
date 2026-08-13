# Testbed — agent notes

This repo is the validation target for remoter-agent (PoC-6/7): tickets like
"add function X with tests" are executed here by the dev-agent. Keep it small.
See `README.md` for project documentation aimed at humans.

- Checks: `just lint test` (you are already inside `devenv shell` when the
  daemon runs you).
- Postgres runs via `devenv up -d`; its port is
  `REMOTER_AGENT_PORT_BASE + 1`. Never hardcode ports — parallel ticket
  worktrees of this project run concurrently (remoter-agent spec §5.8).
