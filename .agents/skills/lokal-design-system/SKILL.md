<!--
  DUPLICATE FILE — source of truth is .claude/skills/lokal-design-system/SKILL.md
  If you modify this file, you must also update that file (and vice versa).
-->
---
name: lokal-design-system
description: Apply Lokal's component design system when building or modifying any UI in the Pilcha project. Use this skill when writing Vue components, HTML templates, or any frontend code that renders visual elements. Covers color tokens, typography, buttons, forms, cards, navigation, tables, modals, badges, and mobile/responsive rules.
---

# Lokal Design System

Pilcha is a B2B e-commerce platform (Rails 7 + Vue 3 + Tailwind CSS + DaisyUI). This skill defines the visual design system agreed for the Lokal brand. Follow it exactly when writing any UI code.

The canonical visual reference is `output/component-brand-manual.html`.

---

## Core Philosophy — Neutral-First

The system has a strict color hierarchy. **Moss Dark does the heavy lifting. Green appears only at brand moments.**

| Role | Color | CSS var | Tailwind | When |
|---|---|---|---|---|
| Primary interactive | Moss Dark | `--charcoal` | `bg-lk-charcoal` | Buttons, nav active, filled states, body text |
| Brand / creation | Lokal Green | `--lk-green` | `bg-lk-green` | Crear orden, Publicar catálogo, Activar producto, logo, page titles |
| Accent / focus | Light Purple | `--lk-purple` | `bg-light-purple-400` | Focus rings, selected items, stripe on in-revision cards |
| Sage accent | Sage | `--lk-sage` | `bg-light-green-300` | Tag backgrounds, subtle tints |
| Warm neutral | Warm Gray | `--lk-warm-gray` | `bg-lk-warm-gray` | Card borders, warm surfaces |

**Never** use green for generic save/submit/navigate actions. That's Moss Dark.

---

## Color Tokens

### Neutrals (foundation — use these for 90% of surfaces)
```
--gray-0:    #FFFFFF   (white surfaces)
--gray-50:   #F8F9F9   (page background, hover)
--gray-100:  #F1F3F2   (table headers, input backgrounds)
--gray-200:  #E3E7E5   (borders, dividers)
--gray-300:  #D4DBD8   (placeholder borders)
--gray-400:  #C6CFCB   (disabled)
--gray-500:  #8F9E99   (metadata, timestamps, caps labels, table headers)
--gray-600:  #5C706A   (secondary text, helper text, subtitles)
--gray-700:  #3D5249   (strong secondary)
--charcoal:  #1E2B27   (Moss Dark — primary text, primary button fill, panel titles)
--charcoal-hover: #141E1B
```

### Brand
```
--lk-green:        #00594C   (tw: lk-green-500)
--lk-green-light:  #EEF6F5   (success bg, tag bg)
--lk-green-mid:    #0A7A66   (hover on green buttons)
--lk-purple:       #B1A2CA   (tw: light-purple-400)
--lk-purple-light: #F7F5FB   (focus ring bg, purple tints)
--lk-purple-deep:  #6B5B8A   (purple text on light bg)
--lk-sage:         #9CAF88   (tw: light-green-300)
--lk-warm-gray:    #D7D2CB   (tw: lk-warm-gray)
```

### Semantic
```
--success-bg:    #ECFDF5  --success-text: #065F46  --success-border: #6EE7B7
--warning-bg:    #FFFBEB  --warning-text: #92400E  --warning-border: #F59E0B
--error-bg:      #FEF2F2  --error-text:   #991B1B  --error-border:   #FCA5A5
--info-bg:       #EFF6FF  --info-text:    #1E40AF  --info-border:    #93C5FD
--red:           #DC2626  --red-hover:    #B91C1C
--yellow:        #F59E0B  (tw: amber-400 — warning border/icon only, NOT as bg)
```

---

## Typography

### Fonts
- **DM Serif Display** — Page titles and main section headings only (H1/H2 that give identity to a full screen). **Always in `--lk-green`**. Never in panel titles, modal titles, table headers, or any UI-level heading.
- **Source Sans 3** — All UI: panel titles, modal titles, labels, body, buttons, nav, tables, forms. In Moss Dark or gray scale. Never in green.
- **JetBrains Mono** — SKUs, IDs, code snippets, hex values.

### Text Color Hierarchy
Use this scale — green never appears below the page title level.

| Level | Color | Hex | Usage |
|---|---|---|---|
| Page / section title | `--lk-green` | `#00594C` | DM Serif only — page title, main section heading |
| Panel title / UI heading | `--charcoal` | `#1E2B27` | Source Sans 700 — card titles, modal titles, form sections |
| Body / primary text | `--charcoal` | `#1E2B27` | All readable content, button labels, nav items |
| Secondary text | `--gray-600` | `#5C706A` | Helper text, descriptions, subtitles, placeholders |
| Metadata | `--gray-500` | `#8F9E99` | Timestamps, IDs, table header caps labels |
| Disabled | `--gray-400` | `#C6CFCB` | Inactive inputs, unavailable actions |

**Rule:** if in doubt, use `--charcoal` (`#1E2B27`). Green is for the DM Serif page title and nothing else.

### Responsive Type Scale

**Rule:** always write mobile size first, desktop at `md:`. One step down on mobile.
- Desktop `text-base` → `text-sm md:text-base`
- Desktop `text-sm` → `text-xs md:text-sm`

| Role | Mobile | md+ | Tailwind |
|---|---|---|---|
| Page title (serif) | 26px | 32–40px | `text-2xl md:text-4xl font-serif text-lk-green` |
| Section heading (serif) | 20px | 26px | `text-xl md:text-[26px] font-serif text-lk-green` |
| Panel title (sans 700) | 16px | 20px | `text-base md:text-xl font-bold` |
| Body / UI | 14px (mobile) | 16px | `text-sm md:text-base` |
| Buttons | 14px (mobile) | 16px | `text-sm md:text-base` |
| Inputs | 14px (mobile) | 16px | `text-sm md:text-base` |
| Helper / secondary | 12px (mobile) | 14px | `text-xs md:text-sm` |
| Metadata / caps label | 10px (mobile) | 12px | `text-[10px] md:text-xs font-bold uppercase tracking-wider` |

---

## Spacing

4px base grid. Always use multiples of 4.

```
space-1: 4px    space-2: 8px    space-3: 12px   space-4: 16px
space-5: 20px   space-6: 24px   space-8: 32px   space-10: 40px
space-12: 48px  space-16: 64px
```

Border radius: `rounded` (4px) · `rounded-md` (8px) · `rounded-lg` (12px) · `rounded-full` (pill)

---

## Buttons

Hierarchy: max **one primary** button per view.

| Variant | When | Classes |
|---|---|---|
| Primary | Main CTA (save, submit, navigate) | `bg-[#1E2B27] text-white hover:bg-[#141E1B]` |
| Brand | High-value creation (Crear orden, Publicar, Activar) | `bg-lk-green text-white hover:bg-lk-green-mid` |
| Secondary | Alternative action | `border border-[#1E2B27] text-[#1E2B27] hover:bg-[#1E2B27] hover:text-white` |
| Ghost | Tertiary / cancel | `border border-gray-300 text-gray-600` |
| Danger | Destructive (outline→fill on hover) | `border border-red-600 text-red-600 hover:bg-red-600 hover:text-white` |
| Text-only | Inline links, download | `text-[#1E2B27] underline-offset-2 hover:underline` |

Sizes: `h-8` sm · `h-10` md (default) · `h-12` lg
Focus ring: `focus-visible:outline-2 focus-visible:outline-lk-purple focus-visible:outline-offset-2`

Mobile full-width CTAs: `w-full h-12 text-base rounded-lg` (use rounded-lg not pill for full-width)

---

## Forms

- Label: `text-sm font-medium text-gray-700` — always visible, never replaced by placeholder
- Input: `h-10 border border-gray-300 rounded-md px-3 text-sm text-[#1E2B27]`
- Focus: `focus:border-lk-purple focus:ring-3 focus:ring-lk-purple-light focus:outline-none`
- Error: `border-red-400 focus:ring-red-100` + error message in `text-sm text-red-600` below
- Disabled: `bg-gray-100 text-gray-400 cursor-not-allowed`
- Mobile input height: `h-11` minimum (44px touch target), `text-base` (16px iOS)
- Stacked layout on mobile (label above input). Inline layout only at `md:` and up.

---

## Cards

### List card (horizontal)
`flex items-center gap-4 p-4 bg-white border border-gray-200 rounded-lg hover:shadow-md transition-shadow`

### Detail card with stripe
Left 3px colored stripe via CSS custom property:
```html
<div class="card-detail" style="--card-stripe: var(--lk-purple);">
```
Stripe colors by status:
- `--lk-purple` → en revisión / in progress
- `--lk-green` → completada / success
- `--yellow` → pendiente pago / warning
- `--red` → rechazada / error

### Product card
Height-driven image container (NOT aspect-ratio). Mirrors `product-card.vue`:
```html
<div class="h-36 sm:h-40 md:h-44 lg:h-48 xl:h-52 bg-cover bg-center rounded-t-lg">
```
Body: wholesale price (`text-sm text-gray-500`) + product name (`font-light line-clamp-1`) + stock count + maker name (underlined link)
Image derivative: `jpgMd` desktop, `jpgSm` mobile.

---

## Badges & Status

```
success  → bg-success-bg text-success-text border-success-border   (green tint)
warning  → bg-warning-bg text-warning-text border-warning-border   (amber tint)
error    → bg-error-bg   text-error-text   border-error-border     (red tint)
info     → bg-info-bg    text-info-text    border-info-border      (blue tint)
pending  → bg-gray-100   text-gray-600                             (neutral)
active   → bg-lk-purple-light text-lk-purple-deep                  (purple tint)
```

With dot: add `<span class="w-1.5 h-1.5 rounded-full bg-current inline-block mr-1">` before text.

---

## Navigation

### Desktop header (two rows)
- Row 1: logo (`font-serif text-lk-green`) · `GlobalSearchBar` (flex-1 max-w-lg) · icons + avatar
- Row 2: nav links with active state `border-b-2 border-lk-green` — never a filled background

### App sidebar (desktop)
- Active item: `bg-lk-charcoal text-white` — **never green background**
- Logo/wordmark: always `text-lk-green font-serif`

### Mobile (two drawers)
- **Left drawer** (hamburger): navigation links, slides from left, 280px wide
- **Right drawer** (avatar): user panel (name, shop, settings, logout), slides from right
- Header: hamburger left · Lokal logo center · search icon + avatar right
- Active nav link in drawer: `border-b-2 border-lk-green font-semibold`

---

## Tables

```
Header:  bg-gray-100, border-bottom 2px gray-200, text-xs md:text-sm font-bold uppercase tracking-wider text-gray-500
Rows:    bg-white, border-bottom 1px gray-100, text-xs md:text-sm
Hover:   bg-gray-50
Action:  always in last column, btn-sm ghost or outline
```

Mobile: `overflow-x-auto` wrapper. Hide non-essential columns with `hidden md:table-cell`. Keep action column always visible.

Pagination: right-aligned, `h-8 min-w-8`, active page `border border-gray-300 shadow-sm`, no filled charcoal active.

---

## Modals & Dialogs

- Title: DM Serif Display, `text-xl text-lk-charcoal`
- Buttons: right-aligned (`justify-end`), **never full-width**
- Confirm → `btn-primary` · Destructive confirm → `btn-danger` · Cancel → `btn-ghost`
- Sizes: sm 400px · md 560px · lg 720px
- `border-radius: 12px`, backdrop `bg-black/40`
- Mobile: `max-width: calc(100vw - 32px)`, same structure as desktop (no bottom-sheet)

---

## Image System (Shrine uploaders)

### ProductImageUploader / maker images
`resize_to_limit` — preserves source ratio, 16:9 bounding boxes:
- `jpgSm` / `webpSm`: 426×240 (mobile)
- `jpgMd` / `webpMd`: 960×540 (desktop default) ← use this by default
- `jpgLg` / `webpLg`: 1280×720 (gallery/full screen)
- `blurhash` in metadata — use as placeholder while loading

### CoverImageUploader (maker profile header)
`resize_to_limit`: `jpgXl` / `webpXl` 1920×1080

### PromotionalBannerImageUploader
`resize_to_fill` (crops to exact dimensions):
- `desktopJpg` / `desktopWebp`: 1440×360 (4:1, homepage desktop)
- `mobileJpg` / `mobileWebp`: 800×600 (4:3, mobile)
- `thumbJpg`: 300×150 (admin only)

Always prefer WebP with JPG fallback via `<picture>` element.

---

## Responsive Breakpoints

Mobile-first. Base style = mobile.

| Prefix | Min-width | Notes |
|---|---|---|
| (none) | 0 | 1-col, hamburger nav, stacked forms |
| `sm:` | 640px | 2-col product grid, jpgSm→jpgMd |
| `md:` | 768px | Sidebar visible, inline forms, 3-col |
| `lg:` | 1024px | Full desktop layout |
| `xl:` | 1280px | Product card h-52, max content |

Product grid: `grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5`

---

## Key Rules (never break these)

1. Max one `btn-primary` per view
2. Green only for: logo, DM Serif headings, active nav underline, Crear/Publicar/Activar buttons, success badges
3. Focus rings always `lk-purple` — never green
4. Detail card stripes: purple=in-progress, green=done, amber=pending, red=rejected
5. Mobile buttons and inputs: `font-size: 16px` minimum (iOS auto-zoom)
6. Table headers: `bg-gray-100` — rows: `bg-white` — hover: `bg-gray-50`
7. Nav active state: `border-b-2 border-lk-green` — never a filled pill background
8. Spinner color: `lk-purple` — not green (green only for brand/success spinners)
9. Dialog buttons: right-aligned, never full-width
10. No shadow heavier than `shadow-md`. Default cards have no shadow — shadow appears on hover only.
