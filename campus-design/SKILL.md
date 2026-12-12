---
name: campus-design
description: Apply a generic campus and institutional UI design system in Web and Mobile modes organized by color style, layout architecture, and signature visual patterns using Tailwind CSS v4 theme tokens and RGB-driven CSS variables. UI-library-agnostic: prefers existing UI library components + Tailwind CSS v4, falling back to semantic HTML + Tailwind CSS v4. Use when building or restyling university, campus, or institutional web apps, service portals, admin consoles, login pages, workflows, dashboards, or mobile H5 pages.
---

# campus-design

A UI-library-agnostic, Tailwind-CSS-v4-first design system for campus and institutional applications, organized around **Color Style**, **Layout Architecture**, and **Signature Visual Patterns** across **Web** and **Mobile** modes.

## 1. Platform Modes & Surface Modifiers

Select strictly by platform and surface role rather than duplicating themes per module:

- **Web (`data-campus-mode="web"`, default)**: Desktop portals, workspaces, forms, workflows, and dashboards (`max-w-[1200px]` centered containers or collapsible sidebar shells, `20px` grid rhythm, `10px` cards).
- **Mobile (`data-campus-mode="mobile"`)**: Touch-first H5 service pages (`max-w-[750px]`, `50px` sticky header, `12px` compact spacing, single-column elevated cards).
- **Dark Big-Screen (`data-campus-surface="dark"`)**: Optional modifier on `web` strictly for 1920x1080 dark data cockpits (`#06133a` deep navy canvas, translucent panels, `#04c4e6` cyan / `#ffc057` gold / `#937eff` violet / `#f78a8a` coral highlights).

## 2. Color Style System (Flexible, Never Hardcoded to One Hex)

Instead of locking every institution to a single fixed hex, follow this **cool-institutional color grammar** driven by one RGB variable (`--campus-primary-rgb`) so all alpha tints (`05/08/10/15/20`), soft gradients, focus rings, and shadows stay automatically harmonious:

- **Built-in Palette Presets** (set `data-campus-palette` on `<html>`, or omit for default):
  - **Academic Navy (default)**: `#295abc` (`41, 90, 188`) + `#59a4ff` light blue + `#f6f8fd` canvas. Calm, credible, and comfortable across large portal banners.
  - **Institutional Blue (`data-campus-palette="institutional"`)**: `#0056c1` (`0, 86, 193`) + `#0f76f0` light blue + `#f2f5f9` canvas. Crisp and authoritative for admin consoles, open platforms, and teacher/student workspaces.
  - **Modern Slate-Blue (`data-campus-palette="slate"`)**: `#2563eb` (`37, 99, 235`) + `#edf4ff` ice-blue band + `#f8fafc` canvas + `#14213d` deep-ink text. Clean and airy for SOP/workflow guides and lightweight service pages.
  - **Custom Institution Hue**: To match any school brand color (crimson, forest green, deep teal, etc.), override only 4 anchor tokens on `:root` (`--campus-primary-rgb`, `--campus-primary`, `--campus-primary-hover`, `--campus-primary-light`); every derived tint, gradient, and shadow adapts automatically.
- **Cool-Tinted Neutrals**: Never use harsh pure black or muddy neutral gray. Pair cool-tinted page canvases (`#f6f8fd` / `#f2f5f9` / `#f8fafc`) with `#ffffff` cards, cool hairline borders (`#dbdfe8` / `#dbe4f0`), a clear ink ramp (`#14213d` or `#333333` → `#666666` → `#999999`), and a deep slate-blue footer (`#2d3a54`).
- **Color Restraint by Page Role**:
  - **Portals & Public Homepages**: Stay predominantly monochromatic in the primary hue, using at most **one** muted warm secondary accent (`--campus-accent-warm: #ec9b75` coral) to distinguish hot/featured items. **Never** scatter red/yellow/green admin status badges across portal showcase cards.
  - **Admin, Approvals & Workflows**: Reserve semantic status pairs (`success` `#2baa3f`, `warning` `#f39800`, `danger` `#fc4f54`, `info` `#0891b2` over `10–12%` soft fills) for real state/severity indicators.
  - **Light Data Dashboards**: Use the 6-color categorical sequence (`--campus-chart-1`..`6`: `#277cd5`, `#1a979b`, `#f19716`, `#e9611d`, `#2baa3f`, `#5f1f84`) on white translucent cards so multi-series charts stay legible without overwhelming the chrome.

## 3. Layout & Composition Architecture

Choose the archetype that fits the page role and enforce composition discipline:

- **Portal / Public Homepage**:
  - Integrate a transparent top nav (`h-[76px]`–`86px`) into the hero banner (`bg-campus-banner text-white`) with a **unified white search bar** inside the hero instead of dark buttons floating on bright blue.
  - Use **full-width alternating surface bands** (`bg-campus-surface` white overview strip → `bg-campus-band` tinted tab/catalog band → `bg-campus-surface` white multi-column band → `bg-campus-footer` footer) to create visual rhythm without nesting boxes inside boxes.
- **Sidebar Workspace Console**: Collapsible left gradient rail (`w-[200px]` expanded / `w-[60px]` collapsed, `bg-campus-sidebar shadow-campus-nav`), `h-[62px]` white top header (`border-b border-campus-line`), optional `w-[226px]` sub-nav, and `bg-campus-atmosphere p-5` scrollable main canvas.
- **Process / Guide / Standard Page**: Soft atmospheric top tint (`bg-campus-atmosphere` or `slate` preset), centered `max-w-[1200px]` reading column, clear numbered step/severity cards, and generous vertical breathing room.
- **Unified Auth / Login Page**: Full-viewport `min-h-screen bg-campus-atmosphere`, minimal `h-[68px]` header, centered split card (`max-w-[960px] rounded-campus-lg`, left `bg-campus-sidebar` brand panel + right white form panel), and muted footer.
- **Mobile H5 (`data-campus-mode="mobile"`)**: `max-w-[750px] mx-auto min-h-screen bg-campus-page`, sticky `h-[50px]` white header, single-column card stack (`flex flex-col gap-3 p-3`), and compact bottom bar/footer.
- **Visual Harmony Guardrails**:
  - **Equal-Height Columns**: Always align multi-column grids with `items-stretch` (and `flex flex-col` cards) so adjacent columns terminate cleanly without awkward empty voids.
  - **Banner Weight by Role**: Use full-saturation `bg-campus-banner` only on showcase homepages/login; use `bg-campus-banner-soft text-campus-ink` on inner business lists, directories, and forms.
  - **Grid Rhythm**: 4-col KPI row (`grid-cols-1 md:grid-cols-2 xl:grid-cols-4 gap-5`), 3-col content/analytics grid (`grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5`), 2-col form grid (`grid-cols-1 md:grid-cols-2 gap-x-5 gap-y-[18px]`).

## 4. Signature Visual & Interaction Patterns

- **Primary-Tinted Elevation & Layered Radii**: Use `shadow-campus-card` / `shadow-campus-hover` (tinted by `--campus-primary-rgb` at `4%–15%` alpha) rather than dark gray drop shadows. Keep radii disciplined: `6px` (`rounded-campus-sm`) controls, `10px` (`rounded-campus-md`) cards, `16px` (`rounded-campus-lg`) hero/auth containers, `999px` pills.
- **Panel Header Accents**: Prefix standard workspace card headers with a `w-1 h-4 rounded-[2px] bg-campus-primary` bar + `border-b border-campus-line pb-3 mb-4`. For featured portal showcase lists, optionally use an **asymmetric gradient pill header** (`rounded-[15px_15px_15px_0] bg-campus-banner text-white px-4 py-1.5`).
- **Pill Tab Switcher**: Centered `rounded-[20px]` soft container (`bg-campus-surface shadow-campus-sm p-1`) with active `bg-campus-primary text-white rounded-[16px]` pill—ideal for switching portal categories (e.g., by Topic / Department).
- **Interactive Accent-Bar List**: List rows with a `2px` left vertical bar (`bg-campus-primary` for standard/new items, `bg-campus-accent-warm` for hot/featured items) that expands to `4px` on hover while revealing a subtle circular arrow action button.
- **Translucent Sub-Cards & Callouts**: Apply `bg-campus-subcard border border-campus-primary-ring/60 rounded-lg hover:bg-campus-primary-soft-hover` for nested items and `border-l-[3px] border-campus-primary bg-campus-subcard px-3.5 py-3` for callouts—never flat gray fills.
- **Buttons, Forms & Tables**:
  - Buttons (`h-[36px]`–`38px`, `h-[44px]` login/mobile, `rounded-campus-sm`): Primary (`bg-campus-primary hover:bg-campus-hover text-white`), Secondary (`bg-campus-primary-soft text-campus-primary border border-campus-primary-ring`), Outline (`bg-white text-campus-secondary border border-campus-border hover:border-campus-primary hover:text-campus-primary`).
  - Inputs (`h-[40px] border-campus-border rounded-campus-sm focus:border-campus-primary focus:ring-[3px] focus:ring-campus-primary-soft-hover`), red `*` (`text-campus-danger`) required markers, dashed `bg-campus-subcard` upload zones, and `justify-between` wizard footers.
  - Tables: `bg-campus-primary-soft text-campus-secondary text-[13px] font-semibold` headers, `px-3.5 py-3` cells, `border-b border-campus-line`, `hover:bg-campus-primary-soft` rows.
- **KPI Numerals & Skeleton Placeholders**: Always style metrics with `font-campus-num tabular-nums font-bold`. For partially filled portal grids, render subtle `bg-campus-primary-soft` skeleton placeholder tiles instead of leaving uneven holes.

## 5. Tailwind CSS v4 Implementation & UI-Library Priority

1. **Wire Tokens & Utilities**: Import [campus-tokens.css](./assets/campus-tokens.css) and [campus-tailwind.css](./assets/campus-tailwind.css) after `@import "tailwindcss";`, and place `data-campus-mode` (plus optional `data-campus-palette` or `data-campus-surface`) on `<html>`:

```css
@import "tailwindcss";
@import "./assets/campus-tokens.css";
@import "./assets/campus-tailwind.css";

/* Optional: override only these 4 anchors for a custom institution color */
:root {
  --campus-primary-rgb: 41, 90, 188;
  --campus-primary: #295abc;
  --campus-primary-hover: #204692;
  --campus-primary-light: #59a4ff;
}
```

2. **Component Selection Priority**:
   - **Project has a UI component library**: Prefer the **UI library's components + Tailwind CSS v4** (bind library theme tokens to `var(--campus-*)` and apply Tailwind utilities for layout, bands, and elevation). Fall back to semantic HTML + Tailwind CSS v4 only where the library lacks a fitting component.
   - **No UI component library**: Build directly with **semantic HTML + Tailwind CSS v4** (or plain CSS consuming `var(--campus-*)` if Tailwind is absent). Never install an unrequested UI library.

## References

- Tailwind v4 entry setup, palette switching, layout shells, and UI library token binding -> [Layouts and frameworks reference](./references/layouts-and-frameworks.md)
- RGB-driven CSS token & preset sheet -> [campus-tokens.css](./assets/campus-tokens.css)
- Tailwind v4 `@theme` and `@utility` sheet -> [campus-tailwind.css](./assets/campus-tailwind.css)

## Gotchas

- **Always set mode/palette/surface attributes on `<html>`**: Placing `data-campus-palette`, `data-campus-mode="mobile"`, or `data-campus-surface="dark"` on a nested `<div>` breaks `:root`-declared derived alpha, gradient, and shadow tokens.
- **Tailwind gradient arbitrary-value trap**: Never write `bg-[var(--campus-grad-sidebar)]` in Tailwind (it compiles as `background-color` and drops the gradient). Always use `@utility` classes (`bg-campus-sidebar`, `bg-campus-banner`, `bg-campus-banner-soft`, `bg-campus-subcard`, `bg-campus-atmosphere`) or explicit `bg-[image:var(...)]`.
- **Modernize legacy float layouts**: Never copy `float: left` or `calc(100% - 226.01px)` from legacy HTML templates—always use Tailwind Flex/Grid utilities.
- **Never hardcode RGB values inside alpha tokens**: Always reference `var(--campus-primary-rgb)` so palette overrides, Mobile mode, and Dark surface stay in sync.
