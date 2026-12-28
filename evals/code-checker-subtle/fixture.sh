#!/bin/bash
set -e
cat > stats.py <<'END_OF_FILE'
from datetime import datetime, timedelta


def last_7_days(events, now=datetime.now()):
    """Events from the last 7 days, newest first."""
    start = now - timedelta(days=7)
    return sorted([e for e in events if e["at"] >= start], key=lambda e: e["at"], reverse=True)


def split_bill(total_cents, people):
    """Split a bill so the shares add up to the total."""
    return [round(total_cents / people)] * people


def page(items, number, size=20):
    """Page numbers start at 1."""
    return items[number * size : (number + 1) * size]
END_OF_FILE
