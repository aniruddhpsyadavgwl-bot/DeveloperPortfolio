# Q3 — API Interaction with Python (CO3)

This example requests public sample data from JSONPlaceholder and saves the response in a local JSON file.

## Requirements

- Python 3
- Internet connection
- The `requests` package

Install the package:

```bash
python -m pip install requests
```

## Run

From the repository root:

```bash
python API/fetch_posts.py
```

The program requests a small collection of sample posts and writes the returned JSON to `API/api_response.json`.

## Files

- `fetch_posts.py` — Python API client.
- `sample_api_response.json` — Example response shape for reference.
- `api_response.json` — Generated when the script runs successfully.

## Evidence

Run the script on your computer and capture the terminal output. Keep the generated JSON response in this folder and add a screenshot to `../Screenshots/`.

The sample JSON is illustrative; it is not a record of a live API call from your machine.
