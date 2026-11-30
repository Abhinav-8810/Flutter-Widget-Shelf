# Flutter Widget Shelf
<img width="1917" height="1017" alt="Screenshot 2026-11-30 232911" src="https://github.com/user-attachments/assets/344ed741-b32b-438e-bcb5-ef594c4b0c36" />

A small Flask website that works like a component library for Flutter. Browse custom Flutter widgets by category, see a preview, and copy the Dart code into your own project.

## Features

- Sidebar with widget categories (Buttons, Cards, Inputs, Indicators, Navigation, Dialogs and sheets, Lists, Animations)
- Card for every widget with a preview image and a Preview / Code toggle
- One-click **Copy code** button
- Widgets are data-driven: add a new widget by adding a JSON entry, a Dart file and a preview image. No HTML changes needed.

## Project structure

```
flutter_component_website/
├── app.py                  # Flask routes and data loading
├── data/
│   └── widgets.json        # list of all widgets (name, category, preview, code_file)
├── code/
│   └── *.dart              # Dart source for each widget
├── static/
│   ├── assets/
│   │   └── *.png           # preview screenshot for each widget
│   ├── css/
│   │   └── styles.css
│   └── js/
│       └── main.js         # Preview/Code toggle and copy button
├── templates/
│   ├── base.html           # header, sidebar, common layout
│   ├── index.html          # homepage
│   ├── category.html       # widgets of one category
│   └── macros.html         # reusable widget_card macro
├── requirements.txt
└── README.md
```

## Setup

Requires Python 3.9+.

```bash
git clone <your-repo-url>
cd flutter_component_website

python -m venv .venv
# Windows
.venv\Scripts\activate
# Mac/Linux
source .venv/bin/activate

pip install -r requirements.txt
python app.py
```

Open `http://127.0.0.1:5000` in your browser.

## Adding a new widget

1. Add the Dart code to `code/your_widget.dart`.
2. Add a screenshot to `static/assets/your_widget.png`.
3. Add an entry to `data/widgets.json`:

```json
{
  "id": "your_widget",
  "name": "YourWidget",
  "category": "Buttons",
  "description": "Short one-line description.",
  "preview": "your_widget.png",
  "code_file": "your_widget.dart"
}
```

Restart the app (or refresh, if debug mode is on). The card appears automatically.

**Rules for `widgets.json`:**
- `category` must match a sidebar category name exactly (case-sensitive).
- `preview` and `code_file` must match the real file names.
- Commas go between entries, not after the last one. Use double quotes only.

## Using a widget in Flutter

1. Save the code as `lib/widgets/your_widget.dart` in your Flutter project.
2. Import it and use it:

```dart
import 'package:your_app/widgets/your_widget.dart';
```

Each Dart file has a `// Usage:` example at the bottom.

## Notes

- Preview images are screenshots of the widget. Replace them with real emulator screenshots when you can.
- The Dart code has not all been compiled yet. Test each widget in a Flutter project before using it in production.
- Requires Flutter 3.27+ for `Color.withValues`. For older versions, replace it with `withOpacity`.

## License

MIT (or choose your own).
<img width="1917" height="1013" alt="Screenshot 2026-11-30 232930" src="https://github.com/user-attachments/assets/35e8a915-0205-4167-9d8c-2f0aa5b9b454" />

