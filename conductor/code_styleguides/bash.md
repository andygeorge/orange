# Bash Style Guide

## General

- Use `#!/usr/bin/env bash` shebang
- Set `set -euo pipefail` at the top of every script
- Use `readonly` for constants

## Naming

- Variables: `SCREAMING_SNAKE_CASE` for globals/constants, `snake_case` for locals
- Functions: `snake_case`
- Prefix local variables with `local` inside functions

## Quoting

- Always double-quote variable expansions: `"$var"`, `"${var}"`
- Exception: intentional word splitting or glob expansion

## Functions

- Declare all function variables as `local`
- One function per logical operation
- Functions should do one thing

## Error Handling

- Use `set -e` to exit on error
- Use `set -u` to error on unset variables
- Use `set -o pipefail` so pipe failures propagate
- Provide meaningful error messages to stderr: `echo "error: ..." >&2`

## Output

- Progress/info to stdout
- Errors and warnings to stderr (`>&2`)
- Keep output minimal — only log what the user needs

## File I/O

- Use `mktemp` for temp files, clean up with `trap`
- Prefer atomic writes (write to temp, then `mv`)

## Formatting

- 2-space indentation
- No trailing whitespace
- Max line length: 100 characters (break long commands with `\`)

## Comments

- Comment the "why", not the "what"
- Use `# ---` section separators for long scripts
