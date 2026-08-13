# remoter-test testbed

A deliberately tiny Python project used as the validation target for
remoter-agent ticket execution (PoC-6/7): tickets like
"add function X with tests" are executed against this repo by the dev-agent.
It exists so agent-driven changes have something real — but small — to modify.

## Contents

- `greeter.py` — the module tickets typically change; currently just
  `greet(name: str) -> str`.
- `test_greeter.py` — pytest tests for `greeter.py`.
- `justfile` — check recipes (`lint`, `test`).
- `devenv.nix` — the dev environment: Python 3.12 + pytest, `just`, `ruff`,
  and a postgres service.
- `AGENTS.md` — conventions for agents working in this repo.

## Usage

```python
from greeter import greet

greet("world")  # "Hello, world!"
```

## Development setup

All tooling comes from [devenv](https://devenv.sh) (see
[installation docs](https://devenv.sh/getting-started/) if you don't have it).
Nothing is installed manually — enter the shell and everything is available:

```sh
devenv shell
```

## Checks

Run inside `devenv shell`:

```sh
just lint   # ruff check .
just test   # python -m pytest -q
```

or both at once: `just lint test`.

## Postgres service

```sh
devenv up -d
```

starts postgres on `127.0.0.1` at port `REMOTER_AGENT_PORT_BASE + 1` (default
base 24000 → port 24001 when the env var is unset), with an initial `testbed`
database.

**Never hardcode the port.** The remoter-agent daemon allocates each run a
50-port block and passes its base in `REMOTER_AGENT_PORT_BASE`, so parallel
ticket worktrees of this project run concurrently without fighting over ports
(see `devenv.nix` and remoter-agent spec §5.8).

## For agents

Read `AGENTS.md` before making changes — it documents the check commands and
the port contract above.
