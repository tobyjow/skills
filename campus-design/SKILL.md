---
name: campus-design
description: "Design or restyle campus and institutional web UI using patterns from portals, admin workflows, dashboards, and mobile H5 services. Use for new pages or an explicit visual refresh. Preserve the existing component library and theme; use the bundled Tailwind CSS v4 or plain-CSS tokens when appropriate."
---

# Campus design

Use the source-backed patterns below to choose a page layout, then apply the
project's existing components and semantic tokens. Keep the page's business
flow and information hierarchy unless the user asks to change them.

## 1. Choose one page pattern

| Page | Start with |
| --- | --- |
| Public portal | A hero and prominent search or service entry, followed by alternating white and tinted full-width bands. Use the asymmetric title pill or left accent bar only for a featured list. |
| Admin workspace | Keep app navigation separate from page actions. Use one primary action, a quiet top bar and a clear table or form. Use the existing shell; a collapsible left rail is an option, not a requirement. |
| Workflow or guide | Use numbered steps, visible ownership and only one next action per state. Highlight real blockers, not every step. |
| Login | Keep the form prominent. A brand panel is optional on wide screens; avoid forcing a split layout on small screens. |
| Mobile H5 | Stack long forms and content. Group short service shortcuts in a grid when they fit without truncation and remain easy to tap. |
| Dashboard | A light reporting page uses KPI and chart panels that can reflow. A requested dark cockpit for a known display can group side metrics around a larger central overview. |

Read [layouts and frameworks](references/layouts-and-frameworks.md#source-map)
for the original page families, mobile service grid, and big-screen layout.
Source values and decorative details are examples, not institutional standards.
Do not reuse school branding, images or example personal data unless requested.

## 2. Use the project's stack

- Keep the existing component library and theme where feasible. Map campus
  roles onto its public theme API rather than overriding component internals.
- With Tailwind CSS v4, import `tailwindcss`, then
  [campus-tailwind.css](assets/campus-tailwind.css). That sheet imports the
  base tokens; **do not import them a second time**.
- Without Tailwind, import only [campus-tokens.css](assets/campus-tokens.css)
  and consume its CSS variables. Do not install a UI library or migrate the stack
  just to apply the visual patterns.

## 3. Set theme roles and verify actual states

Set theme attributes on `<html>`. `data-campus-mode="mobile"` sets H5
layout defaults. An explicit `data-campus-palette="academic|institutional|slate"`
selects brand colors independently of mode (use one value). With no palette,
web uses Academic Navy and mobile uses the H5 blue. The optional dark surface
applies to `data-campus-mode="web"` cockpits only; see the
[theme precedence and override examples](references/layouts-and-frameworks.md#theme-setup).

Use `text-campus-on-primary` on `bg-campus-primary`, `text-campus-on-banner`
on the brand gradient, and pair `text-campus-<status>-ink` with the matching
`bg-campus-<status>-soft` for status labels. Keep status meaning available in
text or iconography. Use chart colors for marks, not as small-text colors.
Use `bg-campus-sidebar`, `bg-campus-banner`, or `bg-[image:var(...)]`
for gradients; an untyped `bg-[var(...)]` is interpreted as a color.

Check normal text at 4.5:1 and large text at 3:1. Measure against each actual
surface, including the light end of gradients and any custom brand colors.
Check focus and disabled states, long Chinese labels, and the page's narrowest
target viewport. If the page cannot be rendered, state what remains unverified.
