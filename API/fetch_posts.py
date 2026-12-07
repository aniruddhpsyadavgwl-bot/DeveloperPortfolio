"""Fetch sample posts from JSONPlaceholder and save them as JSON.

Run from the repository root:
    python API/fetch_posts.py

Install dependency:
    python -m pip install requests
"""

import json
from pathlib import Path

import requests

API_URL = "https://jsonplaceholder.typicode.com/posts"
OUTPUT_FILE = Path(__file__).with_name("api_response.json")


def fetch_posts(limit=5):
    """Return up to 'limit' sample posts from the public API."""
    response = requests.get(API_URL, timeout=15)
    response.raise_for_status()
    posts = response.json()

    if not isinstance(posts, list):
        raise ValueError("Unexpected API response: expected a JSON list.")

    return posts[:limit]


def main():
    try:
        posts = fetch_posts()
        OUTPUT_FILE.write_text(
            json.dumps(posts, indent=4),
            encoding="utf-8",
        )
        print(f"Successfully fetched {len(posts)} posts.")
        print(f"Saved JSON response to: {OUTPUT_FILE}")
    except requests.RequestException as error:
        print(f"Network/API error: {error}")
    except (ValueError, json.JSONDecodeError) as error:
        print(f"Response error: {error}")
    except OSError as error:
        print(f"File error: {error}")


if __name__ == "__main__":
    main()
