run:
  uv run ./manage.py tailwind runserver

test:
  uv run ./manage.py test

format:
  uv run ruff format .
  uv run ruff check --fix .
  uv run djangofmt .
  uv run djangofmt check --fix .

check:
  uv run ruff check . 
  uv run djangofmt --check .
  uv run djangoftm check .
  uv run mypy .

# Sets the version in pyproject.toml, commits it and pushes it with a matching tag, which publishes the release.
release version:
  uv version {{version}}
  git commit -m "Release {{version}}" pyproject.toml uv.lock
  git tag {{version}}
  git push --atomic origin HEAD {{version}}
