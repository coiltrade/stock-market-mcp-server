"""Coil free reads in Python, standard library only. No key, no account, no payment.

    python3 free_board.py

Prints each book's regime and its three highest-scored names, then polls the free change hash.
Docs: https://coil.trade/developers
"""
import json
import urllib.request

BASE = "https://coil.trade"
# Send a User-Agent of your own: some edge rules refuse the default Python one.
HEADERS = {"Accept": "application/json", "User-Agent": "coil-example/1.0"}


def get(path):
    req = urllib.request.Request(BASE + path, headers=HEADERS)
    with urllib.request.urlopen(req, timeout=20) as resp:
        return json.load(resp)


def main():
    board = get("/api/board/free")
    print("Board as of", board.get("asof"))
    for key, book in board["books"].items():
        names = [n["sym"] for n in book.get("top3", [])]
        print(f"{book['label']:<6} {book['regime_mode']:<10} {', '.join(names)}")

    # Free and unlimited: store a book's hash, and read the board again only when it changes.
    state = get("/api/board/state")
    for key, book_hash in state["books"].items():
        print(f"state_hash {key}: {book_hash}")

    fresh = board.get("freshness", {})
    print("Market open:", fresh.get("market_open"), "| next refresh:", fresh.get("next_refresh_at"))


if __name__ == "__main__":
    main()
