#!/bin/bash
set -e
cat > slug.py <<'END_OF_FILE'
import re


def slug(title: str) -> str:
    """Return a lowercase, dash-separated ASCII slug, or "" if nothing is left."""
    return re.sub(r"[^a-z0-9]+", "-", title.lower()).strip("-")
END_OF_FILE
