# Layout Archetypes & Framework Integration (Tailwind CSS v4)

When a project uses a UI component library, prefer **UI library components + Tailwind CSS v4** for controls (forms, tables, dialogs, tabs) and fall back to **semantic HTML + Tailwind CSS v4** only for custom layout shells or patterns not covered by the library.

## 1. Tailwind CSS v4 Entry & Palette Switching

Import `campus-tokens.css` and `campus-tailwind.css` right after Tailwind v4 in your main stylesheet:

```css
@import "tailwindcss";
@import "./assets/campus-tokens.css";
@import "./assets/campus-tailwind.css";
```

Set platform mode and optional palette/surface attributes on the root `<html>` element so all derived alpha tints, gradients, and tinted shadows stay in sync:

```html
<!-- Default Academic Navy Web Portal -->
<html lang="zh-CN" data-campus-mode="web">

<!-- Institutional Blue Admin Console -->
<html lang="zh-CN" data-campus-mode="web" data-campus-palette="institutional">

<!-- Modern Slate-Blue Process / Guide Page -->
<html lang="zh-CN" data-campus-mode="web" data-campus-palette="slate">

<!-- Mobile H5 Service Page -->
<html lang="zh-CN" data-campus-mode="mobile">

<!-- Dark 1920x1080 Data Cockpit -->
<html lang="zh-CN" data-campus-mode="web" data-campus-surface="dark">
```

To adapt to a custom institution brand color (e.g. crimson, forest green, or deep teal), override only the 4 primary anchor tokens on `:root`:

```css
:root {
  --campus-primary-rgb: 158, 31, 42;
  --campus-primary: #9e1f2a;
  --campus-primary-hover: #7f1720;
  --campus-primary-light: #cf4b56;
}
```

## 2. Portal Alternating-Band Shell (`<html data-campus-mode="web">`)

Use full-width alternating bands (`bg-campus-surface` ↔ `bg-campus-band`) to establish clear visual rhythm without stacking boxes inside boxes:

```html
<body class="bg-campus-surface font-campus-sans text-campus-ink">
  <!-- Hero Banner with Integrated Transparent Nav + Unified White Search Bar -->
  <section class="bg-campus-banner text-white">
    <header class="mx-auto flex h-[76px] max-w-[1200px] items-center justify-between px-5">
      <!-- Brand + Nav + User/Login -->
    </header>
    <div class="mx-auto max-w-[1200px] px-5 pb-12 pt-8">
      <!-- Title + Unified White Search Bar -->
    </div>
  </section>

  <!-- Band 1: White Overview KPI Strip -->
  <section class="bg-campus-surface py-8">
    <div class="mx-auto grid max-w-[1200px] grid-cols-1 gap-5 px-5 md:grid-cols-2 xl:grid-cols-4">
      <!-- KPI Items with font-campus-num tabular-nums -->
    </div>
  </section>

  <!-- Band 2: Tinted Band with Pill Tab Switcher -->
  <section class="bg-campus-band py-10">
    <div class="mx-auto max-w-[1200px] px-5">
      <!-- Centered Pill Tabs + Equal-Height Card Grid (items-stretch) -->
    </div>
  </section>

  <!-- Band 3: White Multi-Column Content Band -->
  <section class="bg-campus-surface py-10">
    <div class="mx-auto grid max-w-[1200px] grid-cols-1 items-stretch gap-5 px-5 lg:grid-cols-3">
      <!-- Equal-Height Feature Columns -->
    </div>
  </section>

  <footer class="bg-campus-footer py-8 text-sm text-white/75">
    <!-- Institutional Footer -->
  </footer>
</body>
```

## 3. Web Sidebar Workspace Shell (`<html data-campus-mode="web">`)

```html
<body class="bg-campus-atmosphere font-campus-sans text-campus-ink">
  <div class="flex min-h-screen">
    <aside class="w-[200px] shrink-0 bg-campus-sidebar text-white shadow-campus-nav transition-all">
      <!-- Logo + Navigation -->
    </aside>

    <div class="flex min-w-0 flex-1 flex-col">
      <header class="flex h-[62px] items-center justify-between border-b border-campus-line bg-campus-surface px-6">
        <!-- Breadcrumb + Actions -->
      </header>
      <main class="flex-1 overflow-y-auto p-5">
        <!-- Page Content -->
      </main>
    </div>
  </div>
</body>
```

## 4. Mobile H5 Shell (`<html data-campus-mode="mobile">`)

```html
<body class="bg-campus-page font-campus-sans text-campus-ink">
  <div class="mx-auto flex min-h-screen max-w-[750px] flex-col">
    <header class="sticky top-0 z-10 flex h-[50px] items-center justify-between border-b border-campus-line bg-campus-surface px-4">
      <!-- Mobile Title / Search -->
    </header>

    <main class="flex flex-1 flex-col gap-3 p-3">
      <!-- Touch-friendly rounded-campus-md bg-campus-surface shadow-campus-card items -->
    </main>

    <footer class="border-t border-campus-line bg-campus-surface px-4 py-3 text-center text-xs text-campus-muted">
      <!-- Institutional Footer / Tab Bar -->
    </footer>
  </div>
</body>
```

## 5. Binding UI Library Theme Tokens

When a UI component library is installed (for example Element Plus, Ant Design / Antdv Next, Naive UI, or Arco Design), map its theme tokens to `--campus-*` variables instead of overriding internal component styles:

```css
/* Example: CSS-variable-based UI library theme bridge */
:root {
  --el-color-primary: var(--campus-primary);
  --el-color-success: var(--campus-success);
  --el-color-warning: var(--campus-warning);
  --el-color-danger: var(--campus-danger);
  --el-border-radius-base: 6px;
}
```

For JS config providers (such as Ant Design / Antdv Next `ConfigProvider`), pass the active preset's primary hex (for example `#295abc` for `academic`, `#0056c1` for `institutional`, `#2563eb` for `slate`, or your custom institution hue), `borderRadius: 6`, and `fontFamily: 'var(--campus-font-sans)'`, then apply Tailwind v4 utilities (`bg-campus-atmosphere`, `bg-campus-band`, `shadow-campus-card`, `rounded-campus-md`, `gap-5`) for layout and surfaces.
