# resposive

A simple Flutter app that showcases responsive layouts for a tour gallery. It adapts the UI for mobile, tablet, and desktop, and includes a grid of places with details.

## Features

- Responsive layouts for mobile, tablet, and desktop using `ResponsiveWidget`.
- Place gallery grid with tappable cards.
- Details page with image, title, actions, and description.
- Drawer menu with quick links to locations.

## Responsive Behavior

- **Mobile**: Drawer is available via the app bar; the gallery fills the screen.
- **Tablet**: Drawer stays visible alongside the gallery.
- **Desktop**: Placeholder desktop screen (easy to extend).

## Project Structure

- [lib/main.dart](lib/main.dart) — App entry and theme.
- [lib/pages/home_page.dart](lib/pages/home_page.dart) — Responsive home layout.
- [lib/pages/details_page.dart](lib/pages/details_page.dart) — Place details screen.
- [lib/widgets](lib/widgets) — Reusable UI widgets.
- [lib/data](lib/data) — Sample data for places and states.
- [lib/models](lib/models) — Data models.
- [images](images) — App image assets.

## Getting Started

1. Install Flutter (stable channel).
2. Fetch dependencies:
	- `flutter pub get`
3. Run the app:
	- `flutter run`

## Notes

- Assets are declared in [pubspec.yaml](pubspec.yaml) under `flutter/assets`.
- Update the desktop layout in [lib/pages/home_page.dart](lib/pages/home_page.dart) if you want a full desktop experience.
