---
name: campus-design
description: Apply a generic campus and institutional UI design system in Web and Mobile modes using Tailwind CSS v4 theme tokens, RGB-driven CSS variables, layouts, typography, and blue-tinted elevation. UI-library-agnostic: prefers existing UI library components + Tailwind CSS v4, falling back to semantic HTML + Tailwind CSS v4. Use when building or restyling university, campus, or institutional web apps, admin portals, login pages, forms, dashboards, or mobile H5 pages.
---

# campus-design

A UI-library-agnostic, Tailwind-CSS-v4-first design system for campus and institutional portals, split cleanly into **Web** and **Mobile** modes. Works seamlessly with or without any UI component library in Vue, React, or plain HTML/CSS.

## When to Use

- Building or restyling campus or institutional **Web** applications (admin consoles, service portals, login pages, data directories, declaration/approval forms, analytics boards).
- Building or restyling **Mobile** H5 service pages, search cards, and mobile workflows.
- Defining Tailwind CSS v4 theme tokens and utility classes for a clean blue-tinted institutional visual identity with or without a third-party UI library.

## Platform Modes: Web vs Mobile

Choose strictly by platform mode instead of splitting themes by business module:

1. **Web (`data-campus-mode="web"`, default)**: Primary institutional blue (`#0056c1`, RGB `0, 86, 193`), cool atmospheric canvas (`#f2f5f9`), `#ffffff` cards, `10px` card radius, `20px` grid gap, and soft blue-tinted elevation.
2. **Mobile (`data-campus-mode="mobile"`)**: Mobile service blue (`#0067c0`, RGB `0, 103, 192`), `#f2f7f9` canvas, `50px` sticky header, `12px` compact spacing, and touch-friendly card lists (`max-width: 750px`).

Optional dark big-screen modifier (`data-campus-surface="dark"`): Add on top of `web` only when explicitly building a 1920x1080 dark data screen (`#06133a` canvas with `#04c4e6` cyan, `#ffc057` gold, `#937eff` violet highlights).

## Tailwind-First Theme & Token Setup

Define tokens through Tailwind CSS v4 (`@theme` and `@utility`) backed by RGB-driven CSS variables so mode switching updates every alpha tint, gradient, and shadow automatically (see [campus-tailwind.css](./assets/campus-tailwind.css) and [campus-tokens.css](./assets/campus-tokens.css)):

```css
/* 1. Mode Tokens (RGB-driven so all tints & shadows stay in sync) */
:root,
[data-campus-mode="web"] {
  --campus-primary-rgb: 0, 86, 193;
  --campus-primary: #0056c1;
  --campus-primary-hover: #0064db;
  --campus-primary-light: #0f76f0;

  --campus-grad-sidebar: linear-gradient(to bottom, #0f76f0 0%, #0064db 100%);
  --campus-grad-banner: linear-gradient(to right, #0056c1 0%, #0f76f0 100%);
  --campus-grad-banner-soft: linear-gradient(
    to right,
    rgba(var(--campus-primary-rgb), 0.1) 0%,
    rgba(var(--campus-primary-rgb), 0.02) 100%
  );
  --campus-grad-subcard: linear-gradient(
    to right,
    rgba(var(--campus-primary-rgb), 0.05) 0%,
    rgba(var(--campus-primary-rgb), 0.02) 100%
  );

  --campus-primary-05: rgba(var(--campus-primary-rgb), 0.05);
  --campus-primary-08: rgba(var(--campus-primary-rgb), 0.08);
  --campus-primary-10: rgba(var(--campus-primary-rgb), 0.1);
  --campus-primary-15: rgba(var(--campus-primary-rgb), 0.15);
  --campus-primary-20: rgba(var(--campus-primary-rgb), 0.2);

  --campus-bg-page: #f2f5f9;
  --campus-bg-atmosphere:
    radial-gradient(ellipse 65% 260px at 50% 0%, rgba(var(--campus-primary-rgb), 0.09), transparent 72%),
    var(--campus-bg-page);
  --campus-bg-surface: #ffffff;
  --campus-bg-footer: #2d3a54;

  --campus-text-primary: #333333;
  --campus-text-secondary: #666666;
  --campus-text-muted: #999999;
  --campus-border: #dbdfe8;
  --campus-border-light: #e5e5e5;

  --campus-success: #2baa3f;
  --campus-success-soft: rgba(43, 170, 63, 0.1);
  --campus-warning: #f39800;
  --campus-warning-soft: rgba(243, 152, 0, 0.12);
  --campus-danger: #fc4f54;
  --campus-danger-soft: rgba(252, 79, 84, 0.1);

  --campus-font-sans: -apple-system, BlinkMacSystemFont, "PingFang SC",
    "Microsoft YaHei", "Helvetica Neue", Helvetica, Arial, sans-serif;
  --campus-font-num: "DIN Alternate", "DINAlternateBold", "Helvetica Neue",
    "SF Pro Display", var(--campus-font-sans);

  --campus-shadow-sm: 0 2px 6px 0 rgba(var(--campus-primary-rgb), 0.04);
  --campus-shadow-card: 0 3px 16px 0 rgba(var(--campus-primary-rgb), 0.06);
  --campus-shadow-hover: 0 10px 20px 0 rgba(var(--campus-primary-rgb), 0.14);
  --campus-shadow-nav: 3px 0 10px 5px rgba(var(--campus-primary-rgb), 0.05);
}

[data-campus-mode="mobile"] {
  --campus-primary-rgb: 0, 103, 192;
  --campus-primary: #0067c0;
  --campus-primary-hover: #0056c1;
  --campus-bg-page: #f2f7f9;
}

[data-campus-surface="dark"] {
  --campus-primary-rgb: 4, 196, 230;
  --campus-primary: #04c4e6;
  --campus-primary-hover: #4fbae8;
  --campus-primary-light: #99e0fd;
  --campus-grad-sidebar: linear-gradient(to bottom, #0d235c 0%, #06133a 100%);
  --campus-grad-banner: linear-gradient(to right, #0e3a78 0%, #082052 100%);
  --campus-bg-page: #06133a;
  --campus-bg-surface: rgba(13, 35, 92, 0.65);
  --campus-text-primary: #ffffff;
  --campus-text-secondary: #d5f2ff;
  --campus-text-muted: #99e0fd;
  --campus-border: rgba(153, 224, 253, 0.25);
  --campus-border-light: rgba(153, 224, 253, 0.14);
  --campus-dark-gold: #ffc057;
  --campus-dark-violet: #937eff;
  --campus-dark-coral: #f78a8a;
}

/* 2. Tailwind CSS v4 Theme & Gradient Utilities */
@theme {
  --color-campus-primary: var(--campus-primary);
  --color-campus-hover: var(--campus-primary-hover);
  --color-campus-light: var(--campus-primary-light);
  --color-campus-primary-soft: var(--campus-primary-05);
  --color-campus-primary-soft-hover: var(--campus-primary-10);
  --color-campus-primary-ring: var(--campus-primary-15);
  --color-campus-page: var(--campus-bg-page);
  --color-campus-surface: var(--campus-bg-surface);
  --color-campus-footer: var(--campus-bg-footer);
  --color-campus-ink: var(--campus-text-primary);
  --color-campus-secondary: var(--campus-text-secondary);
  --color-campus-muted: var(--campus-text-muted);
  --color-campus-border: var(--campus-border);
  --color-campus-line: var(--campus-border-light);
  --color-campus-success: var(--campus-success);
  --color-campus-success-soft: var(--campus-success-soft);
  --color-campus-warning: var(--campus-warning);
  --color-campus-warning-soft: var(--campus-warning-soft);
  --color-campus-danger: var(--campus-danger);
  --color-campus-danger-soft: var(--campus-danger-soft);

  --radius-campus-sm: 6px;
  --radius-campus-md: 10px;
  --radius-campus-lg: 16px;

  --shadow-campus-card: var(--campus-shadow-card);
  --shadow-campus-hover: var(--campus-shadow-hover);
  --shadow-campus-nav: var(--campus-shadow-nav);

  --font-campus-sans: var(--campus-font-sans);
  --font-campus-num: var(--campus-font-num);
}

@utility bg-campus-sidebar { background-image: var(--campus-grad-sidebar); }
@utility bg-campus-banner { background-image: var(--campus-grad-banner); }
@utility bg-campus-banner-soft { background-image: var(--campus-grad-banner-soft); }
@utility bg-campus-subcard { background-image: var(--campus-grad-subcard); }
@utility bg-campus-atmosphere { background: var(--campus-bg-atmosphere); }
```

## Layout Blueprints

### Web Layouts (`data-campus-mode="web"`)

- **Sidebar Workspace Shell**: Collapsible left rail (`w-[200px]` expanded / `w-[60px]` collapsed, `bg-campus-sidebar shadow-campus-nav`), `h-[62px]` white top header (`border-b border-campus-line`), optional `w-[226px]` secondary menu, and scrollable main area on `bg-campus-atmosphere p-5`.
- **Top-Nav Centered Shell**: `h-[86px]` desktop header (`h-[60px]` mobile) with `max-w-[1200px] mx-auto`, full-bleed banner below header (`bg-campus-banner text-white` for showcase homepages; `bg-campus-banner-soft text-campus-ink` for inner business forms/lists), and full-width `bg-campus-footer` (`#2d3a54`) footer.
- **Unified Login Page**: Full-viewport `min-h-screen bg-campus-atmosphere`, minimal `h-[68px]` top bar, centered split auth card (`max-w-[960px] rounded-campus-lg`, left `bg-campus-sidebar` brand panel + right white form panel), and muted footer.
- **Responsive Web Grid**: 4-col KPI row (`grid-cols-1 md:grid-cols-2 xl:grid-cols-4 gap-5`), 3-col analytics grid (`grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5`), 2-col form grid (`grid-cols-1 md:grid-cols-2 gap-x-5 gap-y-[18px]`).

### Mobile Layouts (`data-campus-mode="mobile"`)

- **Mobile H5 Shell**: `max-w-[750px] mx-auto min-h-screen bg-campus-page`, sticky `h-[50px]` white header, single-column card list (`flex flex-col gap-3 p-3`), white rounded cards (`rounded-campus-md p-3.5 shadow-campus-card`), compact bottom footer or tab bar.

## Core Component Patterns

Implement these using Tailwind utilities (and UI library props where applicable):

- **Button Hierarchy**: `h-[36px]` to `h-[38px]` (`h-[44px]` on login/mobile CTA), `rounded-campus-sm`:
  - **Primary**: `bg-campus-primary hover:bg-campus-hover text-white shadow-[0_4px_12px_var(--campus-primary-20)]`.
  - **Secondary**: `bg-campus-primary-soft hover:bg-campus-primary-soft-hover text-campus-primary border border-campus-primary-ring`.
  - **Outline**: `bg-white text-campus-secondary border border-campus-border hover:border-campus-primary hover:text-campus-primary`.
- **Panel Header Accent**: Prefix card/section headings with a `w-1 h-4 rounded-[2px] bg-campus-primary` vertical bar, separated from body by `border-b border-campus-line pb-3 mb-4`.
- **Sub-Cards & List Items**: Apply `bg-campus-subcard border border-campus-primary-ring/60 rounded-lg hover:bg-campus-primary-soft-hover` instead of flat gray fills.
- **Forms & Multi-Step Wizards**: Red `*` (`text-campus-danger`) required markers, `h-[40px]` inputs with `border-campus-border rounded-campus-sm focus:border-campus-primary focus:ring-[3px] focus:ring-campus-primary-soft-hover`, dashed `border-[1.5px] border-dashed border-campus-primary-ring bg-campus-subcard` upload zones, and bottom action bar (`justify-between`: Outline Draft left, Secondary Prev + Primary Next/Submit right).
- **Data Tables**: `bg-campus-primary-soft text-campus-secondary text-[13px] font-semibold` table header, `px-3.5 py-3` body cells, `border-b border-campus-line`, and `hover:bg-campus-primary-soft` rows.
- **Badges, Callouts, Toasts & Empty States**: Pill badges (`rounded-full px-2.5 py-0.5 text-xs` with `bg-campus-success-soft text-campus-success`, `bg-campus-warning-soft text-campus-warning`, `bg-campus-danger-soft text-campus-danger`, or `bg-campus-primary-soft-hover text-campus-primary`), `border-l-[3px] border-campus-primary bg-campus-subcard px-3.5 py-3` callouts, `bg-campus-footer text-white rounded-full` toasts, and centered `48px` muted blue icon empty states.
- **KPI Numerals**: Always apply `font-campus-num tabular-nums font-bold`.

## Implementation Priority (With or Without a UI Library)

1. **Register Tailwind v4 theme & mode tokens**: Import [campus-tokens.css](./assets/campus-tokens.css) and [campus-tailwind.css](./assets/campus-tailwind.css) in your app entry CSS after `@import "tailwindcss";`, and set `data-campus-mode="web"` or `data-campus-mode="mobile"` on `<html>`.
2. **Follow the component selection priority**:
   - **When the project uses a UI component library**: **Prefer the UI library's components + Tailwind CSS v4** (bind library theme tokens to `var(--campus-*)` and style layout, spacing, and accents with Tailwind utilities). **Fall back to semantic HTML + Tailwind CSS v4** only when the library lacks a suitable component.
   - **When the project does NOT use a UI component library**: Build directly with **semantic HTML + Tailwind CSS v4** (or plain CSS consuming `var(--campus-*)` if Tailwind is not installed). Never introduce an unrequested UI library.
3. **Apply layout & surface hierarchy**: Use Web or Mobile blueprints above, apply `bg-campus-atmosphere` on Web pages, and keep shadows blue-tinted.

## References

- Tailwind v4 entry setup, Web/Mobile layout shells, and UI library token binding -> [Layouts and frameworks reference](./references/layouts-and-frameworks.md)
- Standalone CSS token sheet -> [campus-tokens.css](./assets/campus-tokens.css)
- Tailwind v4 `@theme` and `@utility` sheet -> [campus-tailwind.css](./assets/campus-tailwind.css)

## Gotchas

- **Always set mode attributes on `<html>`**: Place `data-campus-mode="mobile"` and `data-campus-surface="dark"` on the root `<html>` element (not a nested `<div>`), because `:root`-declared derived alpha, gradient, and shadow tokens resolve `var(--campus-primary-rgb)` on the element where they are declared.
- **Tailwind gradient arbitrary-value trap**: Never write `bg-[var(--campus-grad-sidebar)]` in Tailwind, because Tailwind interprets `bg-[var(...)]` as `background-color` and drops the gradient. Always use the `@utility` classes (`bg-campus-sidebar`, `bg-campus-banner-soft`, `bg-campus-subcard`, `bg-campus-atmosphere`) or explicit `bg-[image:var(...)]`.
- **Modernize legacy float layouts**: Never copy `float: left`, `cl-after`, or `calc(100% - 226.01px)` from legacy HTML templates. Always use Tailwind Flex/Grid utilities.
- **Never hardcode RGB values inside alpha tokens**: Always reference `var(--campus-primary-rgb)` so Web, Mobile, and Dark modes stay in sync.
- **Match banner weight to page role**: Use `bg-campus-banner` on showcase homepages/login, and `bg-campus-banner-soft` on inner business forms and lists.
