# Run inside `devenv shell` — all tools come from devenv.nix.

lint:
    ruff check .

test:
    python -m pytest -q
