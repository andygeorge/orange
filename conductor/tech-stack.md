# Tech Stack

## Primary Language

- **Bash** — current implementation
- **Python** — future rewrite consideration

## Frontend

None. CLI only.

## Backend

None. CLI only.

## Data Storage

Flat file (JSON or CSV) for local state tracking (submitted URLs, timestamps).

## Infrastructure

Self-hosted / local machine. Run manually or via cron.

## External Dependencies

- `curl` — HTTP requests to HN Firebase API and Karakeep API
- `jq` — JSON parsing

## External APIs

- HN Firebase API: `hacker-news.firebaseio.com/v0/`
- Karakeep REST API: `POST /api/v1/bookmarks`, `POST /api/v1/bookmarks/:id/tags`
