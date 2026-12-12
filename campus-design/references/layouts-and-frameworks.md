# Web & Mobile Layout Reference (Tailwind CSS v4)

When a project uses a UI component library, prefer **UI library components + Tailwind CSS v4** for controls (forms, tables, dialogs, tabs) and fall back to **semantic HTML + Tailwind CSS v4** only for custom layout shells or patterns not covered by the library.

## 1. Tailwind CSS v4 Entry Setup

Import `campus-tokens.css` and `campus-tailwind.css` right after Tailwind v4 in your main stylesheet:

```css
@import "tailwindcss";
@import "./assets/campus-tokens.css";
@import "./assets/campus-tailwind.css";
```

Always set `data-campus-mode="web"` or `data-campus-mode="mobile"` (and optional `data-campus-surface="dark"`) on the root `<html>` element so `:root`-scoped alpha, gradient, and shadow tokens resolve from the active `--campus-primary-rgb`.

## 2. Web Sidebar Shell (`<html data-campus-mode="web">`)

```html
<html lang="zh-CN" data-campus-mode="web">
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
</html>
```

## 3. Mobile H5 Shell (`<html data-campus-mode="mobile">`)

```html
<html lang="zh-CN" data-campus-mode="mobile">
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
</html>
```

## 4. Binding UI Library Theme Tokens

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

For JS config providers (such as Ant Design / Antdv Next `ConfigProvider`), pass `colorPrimary: '#0056c1'` (Web) or `'#0067c0'` (Mobile), `borderRadius: 6`, and `fontFamily: 'var(--campus-font-sans)'`, then apply Tailwind v4 utilities (`bg-campus-atmosphere`, `shadow-campus-card`, `rounded-campus-md`, `gap-5`) for layout and surfaces.
