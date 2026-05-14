# CLAUDE.md — Школа великих книг

This is a native iOS app (SwiftUI) for the Russian-speaking book club "Школа великих книг" — multi-year reading programs on great books, mentor-led groups, video lectures, live events, and a community map (stage 2).

See `SchoolOfGreatBooks/ТЗ — приложение книжного клуба.docx` and `SchoolOfGreatBooks/ТЗ — предложения по уточнению (v1).md` for the full product spec.

## Design System

**Always read `DESIGN.md` before making any visual or UI decisions.** All font choices, colors, spacing, ornament, and aesthetic direction are defined there. Do not deviate without explicit user approval.

The system is called **Modern Atlas**. Memorable thing: *"books and people connected across a map."* Two themes — Cream (day) and Atlas Night (deep atlas-blue ground). Burnt ochre is the primary accent across both. Typography stack: Fraunces / Source Serif 4 / IBM Plex Sans / IBM Plex Mono. No drop shadows; hairline cartouche rules only.

Anti-AI-slop rules are enforced (see `DESIGN.md` § "What This System Explicitly Rejects"):
- No Inter as primary UI font.
- No purple/violet gradients, no mint-green CTAs.
- No drop shadows on cards.
- No pure white background; cream paper #F5EFE3 only.
- No generic dark-gray dark mode; atlas-blue #18304D only.

In QA mode, flag any code that doesn't match `DESIGN.md`.

## Apple Reader Rule 3.1.1

Closed-video access screens MUST use the exact copy "Это видео доступно участникам соответствующей программы" with no mention of payment, price, or purchase CTAs. See `DESIGN.md` § "Apple Reader Rule 3.1.1 — Visual Treatment" and TZ §3.1.

## Localization

Russian is the primary language; Cyrillic is the primary script. All type sizes, examples, and component states must verify in Cyrillic before being considered done. English is a guest, used for international audiences once added.

## iOS Native

SwiftUI throughout. iOS 17+ baseline. AVPlayer for video playback (per TZ §9). Asset Catalog color sets for all `DESIGN.md` color tokens with light/dark appearances. SF Symbols for system icons; custom glyphs only for compass-rose, pin-drop, book-spine, and cartouche divider ornament.
