# Design System — Школа великих книг

## Memorable Thing
**Books and people connected across a map.**

Every design choice serves this anchor. The map is the soul of the product; books are the medium; the cartographic vocabulary runs through every screen, not just the Map. Pre-map, the design sets the destination. Post-map, the design comes home.

## Product Context
- **What this is:** Native iOS app (SwiftUI) for a serious-reading book club running multi-year programs on great books — Plato, Augustine, Tolstoy, Dostoevsky, Chekhov.
- **Who it's for:** Russian-speaking adults committed to slow reading in small mentor-led groups. Intellectually serious; reads literature, not self-help.
- **Space/industry:** Reading communities, intellectual education, literary clubs. Adjacent to Arzamas, Atlas Obscura, Are.na; distinct from Goodreads, Storygraph, mass-market reading apps.
- **Project type:** iOS app with content (programs, video library, news, events), social (groups, mentors, intro requests, map of community), and admin surfaces.

## Aesthetic Direction
- **Name:** Modern Atlas.
- **One-line thesis:** An iOS app that feels like an antique world atlas re-engraved for 2026 — editorial-cartographic, not nostalgic-skeuomorphic.
- **Decoration level:** Intentional. Subtle paper-grain texture on surfaces, hairline rules that recall map cartouches, four-point compass-rose ornament at section breaks, no drop shadows anywhere.
- **Mood:** Library-by-lamplight gravitas. Restraint amplifies the rare warm accent. Not cloistered or precious — confident and content-first.
- **Reference points (researched):** Atlas Obscura (community + map + editorial), Arzamas (confident Russian intellectual typography), Are.na (intellectual restraint). Deliberately not converging toward Literal.club / Goodreads / mass SaaS.

## Color

**Two themes, both rooted in cartographic publishing tradition: paper by day, sea by night.**

### Light theme — Cream

| Token | Hex | Role |
|---|---|---|
| `--paper` | `#F5EFE3` | Background — cream paper, not white |
| `--paper-surface` | `#EDE5D2` | Card / surface |
| `--paper-deep` | `#E4DAC3` | Inset / hover surface |
| `--ink` | `#1A1A1A` | Primary text |
| `--ink-muted` | `#595146` | Secondary text |
| `--ink-faint` | `#8A8170` | Tertiary text, captions |
| `--ochre` | `#B8742A` | **Primary accent** — chips, compass-rose, active states, italic emphasis |
| `--ochre-deep` | `#8E5618` | Primary hover/pressed |
| `--atlas-blue` | `#2C4A6B` | Secondary accent — map/sea, nav states, links |
| `--atlas-blue-light` | `#5B89B8` | Atlas blue tint |
| `--rule` | `rgba(26,26,26,0.12)` | Hairline rules (cartouche separators) |
| `--rule-strong` | `rgba(26,26,26,0.24)` | Border strong |

### Dark theme — Atlas Night

The night theme drops the user onto a deep atlas-blue ground — the sea on a 17th-century world chart, the cloth cover of a library atlas. Bone-paper text floats on it; ochre warms to amber.

| Token | Hex | Role |
|---|---|---|
| `--paper` | `#18304D` | **Atlas-blue background** — distinctive, replaces generic dark gray |
| `--paper-surface` | `#1F3B5C` | Card / surface |
| `--paper-deep` | `#284870` | Inset / hover surface |
| `--ink` | `#EFE5D0` | Primary text — bone paper |
| `--ink-muted` | `#B7AC92` | Secondary text |
| `--ink-faint` | `#7C7460` | Tertiary text |
| `--ochre` | `#E0A465` | **Primary accent** — warmer amber, legible on blue ground |
| `--ochre-deep` | `#B8742A` | Pressed/dimmer |
| `--atlas-blue` | `#8FB6DD` | Sky-blue accent for states that need to distinguish from background |
| `--rule` | `rgba(239,229,208,0.13)` | Hairlines on dark |
| `--rule-strong` | `rgba(239,229,208,0.26)` | Border strong |

### Semantic colors (both themes)

| Token | Light | Dark | Role |
|---|---|---|---|
| `--success` | `#3F6E4B` (Moss) | `#7AB089` | Success state, RSVP confirmed |
| `--warning` | `#B8742A` | `#E0A465` | Warning, action needed |
| `--error` | `#993333` (Garnet) | `#D86B6B` | Error, validation fail |
| `--info` | `#2C4A6B` | `#8FB6DD` | Info, "Это видео доступно…" notice |

### SwiftUI mapping

```swift
extension Color {
    static let paper          = Color("Paper")          // assets: light #F5EFE3 / dark #18304D
    static let paperSurface   = Color("PaperSurface")
    static let paperDeep      = Color("PaperDeep")
    static let ink            = Color("Ink")
    static let inkMuted       = Color("InkMuted")
    static let inkFaint       = Color("InkFaint")
    static let ochre          = Color("Ochre")
    static let ochreDeep      = Color("OchreDeep")
    static let atlasBlue      = Color("AtlasBlue")
    static let atlasBlueLight = Color("AtlasBlueLight")
    static let rule           = Color("Rule")
    static let ruleStrong     = Color("RuleStrong")
    static let moss           = Color("Moss")
    static let garnet         = Color("Garnet")
}
```

Use Asset Catalog color sets so light/dark variants resolve automatically via system color scheme.

## Typography

Three voices, one page. Every font has full Cyrillic support and is OFL/Apache-licensed (free for commercial use).

| Role | Font | Notes |
|---|---|---|
| **Display / Hero** | Fraunces (variable, opsz 9-144) | Modern serif with optical sizing; soft cuts but architectural. Used for screen titles, hero deck, event date numbers, map labels. |
| **Body / Reading** | Source Serif 4 (variable) | Adobe's serif redesigned for screen reading. Excellent Cyrillic. Used for paragraph text, descriptions, quoted material, event titles, video titles (italic variant for video titles). |
| **UI / Labels / Buttons** | IBM Plex Sans (300-700) | Character-rich sans with strong Cyrillic. **Deliberately not Inter** — avoids the AI-slop convergence signal. Used for buttons, form labels, chips, eyebrows, tab bar, status text. |
| **Data / Tabular** | IBM Plex Sans (with `tabular-nums`) | Numbers in tables, attendance counts, coordinates. |
| **Code / Mono** | IBM Plex Mono | Code blocks, technical references, coordinate display. |

### Loading strategy
- **In-app:** ship as bundled `.otf`/`.ttf` resources via `UIFont`/`Font` registration (Cyrillic + Latin only, drop unused subsets to keep bundle size sane).
- **Web previews / Pretext docs:** Google Fonts CDN with `subset=cyrillic,latin`.

### Type scale (8pt baseline)

| Token | Size | Line height | Use |
|---|---|---|---|
| `caption` | 11pt | 1.4 | Eyebrows, labels (uppercased, tracked +0.18em) |
| `footnote` | 12pt | 1.4 | Footnotes, durations |
| `body-sm` | 14pt | 1.45 | Compact body, event titles in cards |
| `body` | 16pt | 1.55 | Default reading text |
| `body-lg` | 17pt | 1.6 | Editorial body (Source Serif 4) |
| `title-sm` | 20pt | 1.35 | Section headings |
| `title` | 24pt | 1.25 | Card titles |
| `title-lg` | 32pt | 1.2 | Screen titles |
| `display` | 40pt | 1.1 | Major page heroes |
| `display-lg` | 56pt | 1.04 | Onboarding / landing only |

### Typographic rules

1. **Italic words in serif type may take ochre color** as a rare warmth flourish — like ink emphasis on a printed page. Use sparingly: one italicized word per heading or sentence, max.
2. **Section labels use IBM Plex Sans uppercase**, 11pt, letter-spacing +0.18em.
3. **Event date numerals use Fraunces** at 28pt (like a chapter number), month abbreviation below in Plex Sans uppercase (like a map legend).
4. **No mid-paragraph typography swaps.** A paragraph is one face. Faces switch at semantic boundaries (heading → body → label).
5. **Russian comes first.** All examples and component states must verify in Cyrillic. Latin is a guest.

## Spacing

Base unit: **4pt** (iOS HIG). Density: comfortable, leaning spacious in editorial sections.

| Token | Value | Use |
|---|---|---|
| `space-2xs` | 4pt | Inline gap, chip padding |
| `space-xs` | 8pt | Compact stack |
| `space-sm` | 12pt | Default small gap |
| `space-md` | 16pt | Default container padding |
| `space-lg` | 24pt | Section padding |
| `space-xl` | 32pt | Screen margin |
| `space-2xl` | 48pt | Hero padding |
| `space-3xl` | 64pt | Major section break |

### Border radius (hierarchical)

| Component | Radius |
|---|---|
| Chip / pill | 999pt (full) |
| Button / input | 10pt |
| Card | 14pt |
| Sheet / modal | 20pt (top corners) |
| Image / video cover | 4pt (book-spine feel, NOT bubbly) |

## Layout

- **Approach:** Editorial-grid hybrid. UI controls (buttons, tab bar, form fields) align to a strict 4pt grid. Content sections (hero, articles, lists) use editorial asymmetry — wide titles over narrow body, pull-quotes for mentor names, deck-style subheads.
- **Tab bar:** 5 tabs (iOS HIG-compliant per TZ §6.3 resolution). The order is **Главная · Группа · Видео · События · Профиль** for readers; mentor variant has the same 5 with **Главная · Моя группа · Обучение · События · Профиль**. The selected tab uses ochre + the compass-rose icon (Главная) or filled glyph.
- **Section breaks:** Hairline rules with the compass-rose ornament centered, label on one side. Not boxed headers.
- **Cards:** Separated by 1px hairlines at `--rule` opacity, **never by drop shadows**. Cartouche-style framing.
- **The Map screen is the climactic destination.** Every other screen should set up the cartographic vocabulary so the user arriving at the Map feels they've reached the soul of the product, not a new feature.

## Motion

- **Approach:** Intentional, restrained. Standard iOS push and sheet transitions for navigation. Custom motion is rare and meaningful.
- **Durations:**
  - Micro (state changes, hover): 150ms
  - Short (transitions, fades): 250ms
  - Medium (sheet presentation, screen change): 350ms
  - Long (map zoom, hero parallax): 500ms
- **Easing:**
  - Enter: `ease-out` (CubicBezier 0.2, 0, 0, 1)
  - Exit: `ease-in` (CubicBezier 0.4, 0, 1, 1)
  - Move: `ease-in-out`
- **Custom motion:**
  - **Page-turn nav:** when navigating between programs or groups, the outgoing screen slides horizontally with subtle parallax on its cover image. Not a literal page flip — a slight 6% offset, ease-in-out, 350ms.
  - **Map zoom:** on map pin tap, smooth zoom-to-pin with eased cluster expansion. Default Yandex MapKit camera animation, duration 450ms.
  - **Theme switch:** color transition 300ms, no flash.

## Ornament Vocabulary

- **Compass-rose mark:** abstracted four-point star, drawn in ochre at a small size (16-22pt). Appears in: app brand, section dividers, active home-tab icon, video-card metadata corner, footer.
- **Hairline cartouche:** 1px rule at 12% ink opacity around cards and at section edges. Recalls 19th-century map borders. Never a 2px rule, never a drop shadow.
- **Paper grain:** subtle SVG noise at 2-3% opacity layered over surfaces. Implementation in SwiftUI: a `Color` extension that overlays a noise pattern from an asset image.
- **No icon ornaments beyond:** pin-drop (for locations), compass-rose (for cartographic moments), book-spine glyph (for video covers), basic Apple SF Symbols for system actions.

## Iconography

Default to **Apple SF Symbols** for system actions (search, share, dismiss, settings, etc.). Custom-drawn glyphs only for:
- Compass-rose (brand ornament)
- Pin-drop (location marker on event cards and map)
- Book-spine (video thumbnails)
- Cartouche divider ornament

Stroke weight: 1.2pt for custom glyphs at base size. Color: `--ink-muted` by default, `--ochre` for accent moments.

## What This System Explicitly Rejects

Anti-AI-slop rules. Code that does any of these is design debt:

1. **No purple/violet gradients anywhere** — no Stripe-blob hero accents.
2. **No mint green or "modern SaaS" green CTAs.**
3. **No Inter as primary UI font.** IBM Plex Sans is the deliberate choice.
4. **No drop shadows on cards.** Hairline rules only.
5. **No centered-everything layouts** outside hero moments.
6. **No uniform bubble border-radius.** Radius is hierarchical (4 / 10 / 14 / 20 / 999).
7. **No 3-column SaaS feature grids with icons in colored circles.**
8. **No gradient buttons** as primary CTA.
9. **No pure-white #FFFFFF background in light mode.** Cream paper #F5EFE3 only.
10. **No generic dark-gray background in dark mode.** Atlas Night blue #18304D only.
11. **No emoji as UI icon.** SF Symbols + custom glyphs only.
12. **No system-ui / -apple-system as primary display font.**
13. **No marketing copy patterns like "Built for X" / "Designed for Y."** Russian content first, plain language.

## Apple Reader Rule 3.1.1 — Visual Treatment

Per TZ §3.1, the closed-video access screen MUST read **"Это видео доступно участникам соответствующей программы"** — no mention of payment, price, or call to action toward purchase.

Visual treatment:
- Use the standard `alert-info` style (atlas-blue left rule, info background).
- Primary action button: **"Связаться с координатором клуба"** — opens email or messenger via `mailto:` / `tg://`.
- No deep links to payment systems, no pricing display, no "Get access for..." copy.

## Accessibility

- **Contrast:** All text-on-background combinations must meet WCAG AA (4.5:1 for body, 3:1 for large text). Both themes verified.
- **Dynamic Type:** All type tokens must scale through Dynamic Type sizes up to XL without truncation. Use SwiftUI `.font(.body)` with custom `Font` extensions rather than fixed sizes.
- **VoiceOver:** Every interactive element has a meaningful accessibility label. Custom-drawn glyphs require explicit labels.
- **Reduced motion:** When `UIAccessibility.isReduceMotionEnabled`, disable parallax page-turn and map-zoom custom motion; fall back to standard system transitions.

## Implementation Notes for SwiftUI

1. **Color assets:** Create a `Color Set` in Assets.xcassets for each token above with `Any` (light) and `Dark` appearances. Reference via `Color("TokenName")`.
2. **Font registration:** Register Fraunces, Source Serif 4, IBM Plex Sans, IBM Plex Mono in `Info.plist` under `UIAppFonts`. Wrap with a `Typography` enum:
   ```swift
   enum Typography {
       static func display(_ size: CGFloat = 40) -> Font { .custom("Fraunces", size: size) }
       static func body(_ size: CGFloat = 17) -> Font { .custom("SourceSerif4", size: size) }
       static func label(_ size: CGFloat = 11) -> Font { .custom("IBMPlexSans", size: size) }
       static func mono(_ size: CGFloat = 14) -> Font { .custom("IBMPlexMono", size: size) }
   }
   ```
3. **Hairline rules:** Use `.overlay(Rectangle().frame(height: 1).foregroundColor(.rule), alignment: .bottom)` — never `.shadow(...)`.
4. **Paper grain:** Build a `PaperGrainBackground` View that overlays a noise PNG at 2% opacity. Apply to root container of every screen.
5. **Compass-rose:** Provide as `Shape` (custom path) — see `Components/CompassRose.swift` once implemented. Use `.fill(Color.ochre)`.
6. **Localization-first:** All text strings via `LocalizableString`, Russian as primary `.lproj`, English as secondary. Type sizes verified in Cyrillic.

## Decisions Log

| Date | Decision | Rationale |
|---|---|---|
| 2026-05-14 | Initial design system | /design-consultation. Memorable thing: "books and people connected across a map." |
| 2026-05-14 | Modern Atlas aesthetic over generic SaaS-reading-app | Research showed convergence trap; Atlas Obscura + Arzamas validated cartographic editorial direction. |
| 2026-05-14 | Burnt ochre as primary accent (not Apple blue, mint, or purple) | Compass-brass color of antique cartography; nobody else owns it in the category. |
| 2026-05-14 | Cream #F5EFE3 light background | App should feel like a paperback, not a sterile SaaS screen. |
| 2026-05-14 | Atlas Night #18304D dark background | User-requested: dark mode = sea on antique chart / library lamplight, not generic dark-gray. |
| 2026-05-14 | IBM Plex Sans for UI (not Inter) | Avoid AI-slop convergence signal; Plex has intellectual character and strong Cyrillic. |
| 2026-05-14 | Fraunces + Source Serif 4 for editorial | Serif-heavy stack reads as "literature club, not SaaS"; Russian audience reads serif body comfortably. |
| 2026-05-14 | No drop shadows; hairline cartouche rules only | Cartographic vocabulary — map borders, not floating UI. |
| 2026-05-14 | Italic emphasis words may use ochre color | Rare warmth flourish, like printed ink on page. One per heading max. |
