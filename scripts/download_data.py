"""
Download the OULAD dataset and unzip it into data/raw/.

Run from the project folder:
    uv run python scripts/download_data.py
"""

from pathlib import Path                    # handles file and folder locations
from zipfile import ZipFile                 # handles zip files

import requests                             # helps in downloading from the web

# Settings
URL = "https://archive.ics.uci.edu/static/public/349/open+university+learning+analytics+dataset.zip"
RAW_DIR = Path("data/raw")
ZIP_PATH = RAW_DIR / "oulad.zip"

print("Downloading OULAD to:", ZIP_PATH)

RAW_DIR.mkdir(parents=True, exist_ok=True)

response = requests.get(URL, timeout=60)
response.raise_for_status()                 # raise an error if the download failed
ZIP_PATH.write_bytes(response.content)      # save the zip file
print("Saved:", ZIP_PATH.stat().st_size, "bytes")

with ZipFile(ZIP_PATH) as z:
    z.extractall(RAW_DIR)
print("Unzipped into", RAW_DIR)
