#!/usr/bin/env bash
# DEPRECATED: use orange.py instead.

# Load .env if present
if [[ -f "$(dirname "$0")/.env" ]]; then
    source "$(dirname "$0")/.env"
fi

: "${KARAKEEP_URL:?KARAKEEP_URL is required}"
: "${KARAKEEP_API_TOKEN:?KARAKEEP_API_TOKEN is required}"

MAX_LINKS=100

show_help() {
    echo "Usage: $0 [options]"
    echo "Options:"
    echo "  -n, --number NUMBER   Number of top links to process (default: 100)"
    echo "  -h, --help            Show this help message"
    exit 1
}

while [[ $# -gt 0 ]]; do
    case $1 in
        -n|--number)
            if [[ $2 =~ ^[0-9]+$ ]]; then
                MAX_LINKS=$2
                shift 2
            else
                echo "Error: Number of links must be a positive integer"
                exit 1
            fi
            ;;
        -h|--help)
            show_help
            ;;
        *)
            echo "Unknown option: $1"
            show_help
            ;;
    esac
done

TMP_FILE=$(mktemp)
trap "rm -f $TMP_FILE" EXIT

echo "Fetching Hacker News top stories..."

TOP_IDS=$(curl -s "https://hacker-news.firebaseio.com/v0/topstories.json" | jq -r '.[0:'"$MAX_LINKS"'][]')

count=0
for id in $TOP_IDS; do
    sleep 2
    curl -s "https://hacker-news.firebaseio.com/v0/item/$id.json" > "$TMP_FILE"

    TITLE=$(jq -r '.title' "$TMP_FILE")
    URL=$(jq -r '.url // "https://news.ycombinator.com/item?id='"$id"'"' "$TMP_FILE")

    echo "title: $TITLE"
    echo "url: $URL"

    BOOKMARK_ID=$(curl -s -L "$KARAKEEP_URL/api/v1/bookmarks" \
        -H 'Content-Type: application/json' \
        -H 'Accept: application/json' \
        -H "Authorization: Bearer $KARAKEEP_API_TOKEN" \
        -d "{\"type\": \"link\", \"title\": \"$TITLE\", \"url\": \"$URL\"}" | jq -r '.id // empty')

    if [[ -n "$BOOKMARK_ID" ]]; then
        curl -s -L -X POST "$KARAKEEP_URL/api/v1/bookmarks/$BOOKMARK_ID/tags" \
            -H 'Content-Type: application/json' \
            -H 'Accept: application/json' \
            -H "Authorization: Bearer $KARAKEEP_API_TOKEN" \
            -d '{"tags": [{"tagName": "hackernews"}]}' > /dev/null
    fi

    ((count++))
    echo "Progress: $count/$MAX_LINKS links processed"
done
