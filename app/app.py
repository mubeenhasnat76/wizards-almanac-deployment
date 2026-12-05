import os
from flask import Flask

app = Flask(__name__)

APP_VERSION = os.getenv("APP_VERSION", "1.0.0")


@app.route("/")
def home():
    return f"Welcome to the Wizard's Almanac - Version {APP_VERSION}"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=False)