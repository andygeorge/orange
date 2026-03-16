# Product Guidelines

## Voice and Tone

Concise and direct. Output only what the user needs to know. No fluff in CLI output, comments, or docs.

## Design Principles

- **Simplicity over features**: Do one thing well. Avoid scope creep. A bash script that works is better than a complex system that doesn't.
- **No surprises**: The tool should behave predictably. State changes should be transparent.
- **Local-first**: No external dependencies beyond what's absolutely necessary (`bash`, `curl`, `jq`).
