import json
from flask import Flask, render_template

app = Flask(__name__)

def load_widgets():
    with open("data/widgets.json", encoding="utf-8") as f:
        widgets = json.load(f)
    for w in widgets:
        with open("code/" + w["code_file"], encoding="utf-8") as f:
            w["code"] = f.read()
    return widgets

@app.route("/")
def home():
    return render_template("index.html", widgets=load_widgets())

@app.route("/category/<name>")
def category(name):
    widgets = load_widgets()
    filtered = [w for w in widgets if w["category"] == name]
    return render_template("category.html", widgets=filtered, name=name)

if __name__ == "__main__":
    app.run(debug=True)