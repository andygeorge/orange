# Python Style Guide

## General

- Target Python 3.10+
- Follow PEP 8
- Use `black` for formatting (line length 88)
- Use `ruff` for linting

## Naming

- Variables and functions: `snake_case`
- Classes: `PascalCase`
- Constants: `SCREAMING_SNAKE_CASE`
- Private: prefix with `_`

## Type Hints

- Use type hints on all function signatures
- Use `from __future__ import annotations` for forward references
- Prefer built-in generics (`list[str]` not `List[str]`)

## Imports

- Standard library first, then third-party, then local
- One import per line
- No wildcard imports (`from x import *`)

## Functions

- Keep functions short and single-purpose
- Prefer returning values over mutating state
- Use `pathlib.Path` over `os.path`

## Error Handling

- Use specific exception types, not bare `except:`
- Log errors to stderr
- Fail loudly — don't silently swallow errors

## Data

- Prefer `dataclasses` or `TypedDict` over plain dicts for structured data
- Use `json` module for JSON I/O

## CLI

- Use `argparse` or `click` for argument parsing
- Mirror the existing `orange.sh` interface where possible

## Formatting

- 4-space indentation
- Max line length: 88 characters (black default)
- Trailing newline on all files

## Comments

- Docstrings for public functions/classes (one-line for simple, multi-line for complex)
- Inline comments only where logic isn't self-evident
