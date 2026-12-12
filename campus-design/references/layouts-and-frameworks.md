# Layouts and frameworks

## Source map

Paths are relative to the original 静态页面 collection. These are representative
evidence, not runtime dependencies; the Skill works without the original files.
Third-party demos, repeated exports and placeholder content are not design standards.
For shortened paths marked with …, look up the named file in the listed project.

| Original page or style | Pattern to reuse | What not to copy as a requirement |
| --- | --- | --- |
| `datares-before-login/resource/html/before-login-1.html` and `datares-hust/resource/html_hust/homepage-login.html` | Prominent portal hero/entry, alternating content bands and readable blue family | Fixed hero height, school brand or ornamental header treatment |
| `datares-hust/resource/html_hust/data-dir-step-1.html` and `华中科技大学网信故障处置流程-优化版2-0518/index.html` | Separate wizard progress from current actions; use numbered instructions, severity and ownership labels | Particular step count, colors or institutional process |
| `datares-hust/resource/html_hust/login.html` and `华中大-审计首页-2025-11-04/…/home-hust-sj-1.html` | Distinct sign-in form and role-specific workspace; keep identity and primary action easy to find | A split login or sidebar on every page |
| `华中科技大学-手机版-V7版-页面模板-2022-03-14/…/h5/teach/服务首页.html` and `…/resource/css/h5/module/home/home.css` | Group short service shortcuts, with three entries per row in the source | Exact tile width, fixed-height boxes and desktop controls squeezed onto mobile |
| `数据看板-体育学院-2025-08-22/…/onepage-home-tyxy.html` | Light report with grouped KPI/chart panels and section navigation | Full-page decorative imagery or one universal chart grid |
| `华中大-干部大数据-2025-09-28（数据校准）/…/hust-datascreen1920-1.html` and `resource/css/data-screen/hust-datascreen-gbdsj.css` in that project | 1920-wide cockpit with a 39% center and roughly 30.5% on each side; cyan and gold chart accents | Fixed pixel dimensions for everyday dashboards or using chart accents for body text |

## Theme setup

```css
@import "tailwindcss";
@import "./assets/campus-tailwind.css";
```

The second import loads the base tokens. For plain CSS, import only
`campus-tokens.css`. Keep both files together if copying the Tailwind entry. A plain-CSS component
can use the same roles without Tailwind:

```css
.campus-primary-button {
  color: var(--campus-on-primary);
  background: var(--campus-primary);
}
.campus-primary-button:hover {
  background: var(--campus-primary-hover);
}
```

| HTML attributes | Brand | Layout |
| --- | --- | --- |
| No attributes, or `data-campus-mode="web"` | Academic Navy | Web |
| `data-campus-mode="mobile"` | Mobile blue | Mobile |
| `data-campus-mode="mobile" data-campus-palette="institutional"` | Institutional Blue | Mobile |
| `data-campus-mode="mobile" data-campus-palette="slate"` | Slate Blue | Mobile |
| Explicit `data-campus-palette="academic"` | Academic Navy, even on mobile | Selected mode |
| `data-campus-mode="web" data-campus-surface="dark"` | Cockpit colors take priority over the palette | Web cockpit |

To match a different institution, declare `:root` **after** these imports and
override the four brand anchors. For pale primary fills, set
`--campus-on-primary` to a contrasting dark foreground. Review contrast on
the real gradient and filled controls. Keep the soft fill, readable status ink,
and chart colors separate.

```css
:root {
  --campus-primary-rgb: 158, 31, 42;
  --campus-primary: #9e1f2a;
  --campus-primary-hover: #7f1720;
  --campus-primary-light: #cf4b56;
}
```

## Portal Alternating-Band Shell (`<html data-campus-mode="web">`)

Use full-width alternating bands (`bg-campus-surface` ↔ `bg-campus-band`) to establish clear visual rhythm without stacking boxes inside boxes:

```html
<body class="bg-campus-surface font-campus-sans text-campus-ink">
  <!-- Hero Banner with Integrated Transparent Nav + Unified White Search Bar -->
  <section class="bg-campus-banner text-campus-on-banner">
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

## Admin Sidebar Workspace Shell (`<html data-campus-mode="web">`)

```html
<body class="bg-campus-atmosphere font-campus-sans text-campus-ink">
  <div class="flex min-h-screen">
    <aside class="w-[200px] shrink-0 bg-campus-sidebar text-campus-on-banner shadow-campus-nav transition-all">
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

## Mobile service shortcuts

Use a stacked page shell and a search/list for results. Let the shortcut group
use two columns at narrow widths and three when its labels fit. Keep frequently
used entries first and touch targets large. A long form still uses one column.

```html
<nav aria-label="常用服务" class="grid grid-cols-2 gap-3 min-[360px]:grid-cols-3">
  <a href="/services/room" class="flex min-h-12 items-center justify-center rounded-campus-md bg-campus-surface px-2 text-center text-campus-ink">空教室</a>
  <a href="/services/calendar" class="flex min-h-12 items-center justify-center rounded-campus-md bg-campus-surface px-2 text-center text-campus-ink">校历查询</a>
  <a href="/services/repair" class="flex min-h-12 items-center justify-center rounded-campus-md bg-campus-surface px-2 text-center text-campus-ink">报修服务</a>
</nav>
```

## Dark big screen

Keep a large central view and aligned side panels when the user explicitly
targets a large display. Use three fractional tracks instead of hard-coding
1920 pixels into a general web dashboard. On narrow screens, reflow in
reading order. Use chart colors for marks, labels for meaning, and a
text alternative for key totals.

```html
<main class="grid grid-cols-1 gap-5 bg-campus-page p-5 text-campus-ink xl:grid-cols-[30.5fr_39fr_30.5fr]">
  <section aria-label="概况" class="min-w-0 rounded-campus-md bg-campus-surface p-4">…</section>
  <section aria-label="趋势总览" class="min-w-0 rounded-campus-md bg-campus-surface p-4">…</section>
  <section aria-label="分项统计" class="min-w-0 rounded-campus-md bg-campus-surface p-4">…</section>
</main>
```

## Component library integration UI Library Theme Tokens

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

For a JS theme provider, resolve the active CSS token to the color format its API accepts, or use one shared application palette object. Keep updates in sync when the palette changes; do not hardcode a second copy of the preset.
