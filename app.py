import json
import os
from datetime import datetime, timezone
from functools import lru_cache
from pathlib import Path
from xml.etree import ElementTree

from flask import (
    Flask,
    Response,
    abort,
    redirect,
    render_template,
    request,
    send_from_directory,
    url_for,
)


ROOT_DIR = Path(__file__).resolve().parent
DATA_FILE = ROOT_DIR / "data" / "widgets.json"
CODE_DIR = ROOT_DIR / "code"
PUBLIC_STATIC_DIR = ROOT_DIR / "public" / "static"
SITE_NAME = os.environ.get("SITE_NAME", "Flutter Widget Shelf")
SITE_DESCRIPTION = os.environ.get(
    "SITE_DESCRIPTION",
    "Browse reusable Flutter and Dart UI widgets, preview each component, and copy its source code.",
)

app = Flask(
    __name__,
    static_folder=None,
)
app.config["SITE_URL"] = os.environ.get("SITE_URL", "").strip().rstrip("/")
app.config["SITE_NAME"] = SITE_NAME
app.config["SITE_DESCRIPTION"] = SITE_DESCRIPTION


@lru_cache(maxsize=1)
def load_widgets():
    with DATA_FILE.open(encoding="utf-8") as data_file:
        widgets = json.load(data_file)

    for widget in widgets:
        with (CODE_DIR / widget["code_file"]).open(encoding="utf-8") as code_file:
            widget["code"] = code_file.read()

    return widgets


def category_names():
    return list(dict.fromkeys(widget["category"] for widget in load_widgets()))


def site_url():
    return app.config["SITE_URL"] or request.host_url.rstrip("/")


def absolute_url(path):
    return f"{site_url()}{path}"


def last_modified(paths):
    modified_times = [path.stat().st_mtime for path in paths if path.is_file()]
    timestamp = max(modified_times, default=ROOT_DIR.stat().st_mtime)
    return datetime.fromtimestamp(timestamp, timezone.utc).date().isoformat()


def sitemap_entry(urlset, path, modified, frequency):
    namespace = "{http://www.sitemaps.org/schemas/sitemap/0.9}"
    entry = ElementTree.SubElement(urlset, f"{namespace}url")
    ElementTree.SubElement(entry, f"{namespace}loc").text = absolute_url(path)
    ElementTree.SubElement(entry, f"{namespace}lastmod").text = modified
    ElementTree.SubElement(entry, f"{namespace}changefreq").text = frequency


@app.route("/static/<path:filename>", endpoint="static")
def serve_static(filename):
    return send_from_directory(PUBLIC_STATIC_DIR, filename)


@app.before_request
def remove_trailing_slash():
    path = request.path
    if path != "/" and path.endswith("/"):
        normalized_path = path.rstrip("/")
        query_string = request.query_string.decode("latin-1")
        destination = normalized_path
        if query_string:
            destination = f"{destination}?{query_string}"
        return redirect(destination, code=301)
    return None


@app.after_request
def prevent_preview_indexing(response):
    if os.environ.get("VERCEL_ENV") != "production":
        response.headers["X-Robots-Tag"] = "noindex, nofollow"
    return response


@app.context_processor
def inject_site_metadata():
    base_url = site_url()
    site_name = app.config["SITE_NAME"]
    description = app.config["SITE_DESCRIPTION"]
    organization_id = f"{base_url}/#organization"

    return {
        "site_name": site_name,
        "site_description": description,
        "canonical_url": absolute_url(request.path),
        "robots_directive": "index, follow, max-image-preview:large",
        "categories": category_names(),
        "global_schema": {
            "@context": "https://schema.org",
            "@graph": [
                {
                    "@type": "Organization",
                    "@id": organization_id,
                    "name": site_name,
                    "url": f"{base_url}/",
                },
                {
                    "@type": "WebSite",
                    "@id": f"{base_url}/#website",
                    "url": f"{base_url}/",
                    "name": site_name,
                    "description": description,
                    "publisher": {"@id": organization_id},
                },
            ],
        },
    }


@app.route("/")
def home():
    query = request.args.get("q", "").strip()
    widgets = load_widgets()

    if query:
        search_term = query.casefold()
        widgets = [
            widget
            for widget in widgets
            if search_term
            in " ".join(
                (widget["name"], widget["category"], widget["description"])
            ).casefold()
        ]

    question = "What is Flutter Widget Shelf?"
    answer = (
        "Flutter Widget Shelf is a browsable collection of reusable Flutter and Dart "
        "UI components. Each widget entry includes a preview image, a short description, "
        "and its Dart source code, so developers can inspect an example and copy a "
        "starting point for their own Flutter application."
    )
    how_to_question = "How do I copy a Flutter widget?"
    how_to_answer = (
        "Choose a category from the navigation, then browse the available widget cards. "
        "Select Preview to see the image or Code to inspect the Dart implementation. "
        "Choose Copy code to place the snippet on your clipboard, then review and adapt "
        "it for your app before using it."
    )

    page_schema = None
    if not query:
        page_schema = {
            "@context": "https://schema.org",
            "@type": "FAQPage",
            "mainEntity": [
                {
                    "@type": "Question",
                    "name": question,
                    "acceptedAnswer": {"@type": "Answer", "text": answer},
                },
                {
                    "@type": "Question",
                    "name": how_to_question,
                    "acceptedAnswer": {"@type": "Answer", "text": how_to_answer},
                },
            ],
        }

    return render_template(
        "index.html",
        widgets=widgets,
        query=query,
        home_question=question,
        home_answer=answer,
        how_to_question=how_to_question,
        how_to_answer=how_to_answer,
        page_title=(
            f"Search results for {query} | {app.config['SITE_NAME']}"
            if query
            else f"Flutter & Dart UI Widgets | {app.config['SITE_NAME']}"
        ),
        page_description=app.config["SITE_DESCRIPTION"],
        canonical_url=absolute_url(url_for("home")),
        robots_directive=(
            "noindex, follow" if query else "index, follow, max-image-preview:large"
        ),
        page_schema=page_schema,
    )


@app.route("/category/<name>")
def category(name):
    widgets = load_widgets()
    filtered_widgets = [
        widget for widget in widgets if widget["category"].casefold() == name.casefold()
    ]
    if not filtered_widgets:
        abort(404)

    category_name = filtered_widgets[0]["category"]
    question = f"What can I find in {category_name} Flutter widgets?"
    answer = (
        f"The {category_name} category contains {len(filtered_widgets)} reusable "
        "Flutter UI widgets. Each card pairs an image preview and concise description "
        "with the complete Dart source. Switch between Preview and Code to inspect a "
        "component, then copy its code and adapt it to the needs of your Flutter "
        "application."
    )
    page_path = url_for("category", name=category_name)
    page_schema = {
        "@context": "https://schema.org",
        "@type": "FAQPage",
        "mainEntity": [
            {
                "@type": "Question",
                "name": question,
                "acceptedAnswer": {"@type": "Answer", "text": answer},
            }
        ],
    }

    return render_template(
        "category.html",
        widgets=filtered_widgets,
        name=category_name,
        category_question=question,
        category_answer=answer,
        page_title=f"{category_name} Flutter Widgets | {app.config['SITE_NAME']}",
        page_description=(
            f"Browse {len(filtered_widgets)} {category_name.lower()} Flutter widgets "
            "with previews, descriptions, and copyable Dart source code."
        ),
        canonical_url=absolute_url(page_path),
        page_schema=page_schema,
    )


@app.route("/robots.txt")
def robots_txt():
    user_agents = (
        "*",
        "Googlebot",
        "Bingbot",
        "GPTBot",
        "OAI-SearchBot",
        "ClaudeBot",
        "PerplexityBot",
        "Google-Extended",
    )
    lines = []
    for user_agent in user_agents:
        lines.extend((f"User-agent: {user_agent}", "Allow: /", ""))
    lines.append(f"Sitemap: {absolute_url(url_for('sitemap_xml'))}")
    return Response("\n".join(lines) + "\n", mimetype="text/plain")


@app.route("/sitemap.xml")
def sitemap_xml():
    widgets = load_widgets()
    namespace = "http://www.sitemaps.org/schemas/sitemap/0.9"
    ElementTree.register_namespace("", namespace)
    urlset = ElementTree.Element(f"{{{namespace}}}urlset")

    shared_paths = [
        DATA_FILE,
        ROOT_DIR / "templates" / "macros.html",
    ]
    home_paths = shared_paths + [ROOT_DIR / "templates" / "index.html"]
    sitemap_entry(
        urlset,
        url_for("home"),
        last_modified(home_paths),
        "weekly",
    )

    for category_name in category_names():
        category_widgets = [
            widget for widget in widgets if widget["category"] == category_name
        ]
        category_paths = shared_paths + [
            ROOT_DIR / "templates" / "category.html",
            *[CODE_DIR / widget["code_file"] for widget in category_widgets],
        ]
        sitemap_entry(
            urlset,
            url_for("category", name=category_name),
            last_modified(category_paths),
            "monthly",
        )

    xml = ElementTree.tostring(
        urlset,
        encoding="utf-8",
        xml_declaration=True,
    )
    return Response(xml, mimetype="application/xml")


@app.route("/llms.txt")
def llms_txt():
    category_links = "\n".join(
        f"- [{name}]({absolute_url(url_for('category', name=name))})"
        for name in category_names()
    )
    content = f"""# {app.config["SITE_NAME"]}

> {app.config["SITE_DESCRIPTION"]}

{app.config["SITE_NAME"]} is a catalog of Flutter and Dart UI components. Each entry includes a preview, a description, and Dart source code that visitors can inspect and copy.

## Core pages

- [Home]({absolute_url(url_for("home"))}): browse the complete widget catalog.
{category_links}

## Key facts

- Widget categories: {len(category_names())}
- Widget entries: {len(load_widgets())}
- Framework: Flutter
- Component language: Dart
- The source and descriptions are rendered in the HTML response.
"""
    return Response(content, mimetype="text/plain")


@app.route("/favicon.ico")
def favicon():
    return redirect(url_for("static", filename="favicon.svg"), code=301)


if __name__ == "__main__":
    app.run(debug=os.environ.get("FLASK_DEBUG") == "1")
