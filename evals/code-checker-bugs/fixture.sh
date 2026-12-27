#!/bin/bash
set -e
cat > report.py <<'END_OF_FILE'
import json

COUNTRIES = ["US", "UK", "DE"]  # fixed list


def load(path):
    try:
        with open(path) as f:
            return json.load(f)
    except FileNotFoundError:
        return []


def average_total(orders):
    total = 0
    for o in orders:
        total = total + o["total"]
    return total / len(orders)


def unique_customers(orders):
    seen = []
    for o in orders:
        if o["customer"] not in seen:
            seen.append(o["customer"])
    return seen


def is_supported(country):
    if country in COUNTRIES:
        return True
    else:
        return False


def old_format(o):
    return "%s: %s" % (o["customer"], o["total"])


def main():
    orders = load("orders.json")
    print("average", average_total(orders))
    print("customers, first order first:", unique_customers(orders))
    print([o for o in orders if is_supported(o["country"])])


if __name__ == "__main__":
    main()
END_OF_FILE
