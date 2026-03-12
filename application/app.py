from flask import Flask
import random

app = Flask(__name__)

words = [
    "Investments",
    "Smallcase",
    "Stocks",
    "buy-the-dip",
    "TickerTape"
]

@app.route("/api/v1")
def random_string():
    return {
        "result": random.choice(words)
    }

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8081)