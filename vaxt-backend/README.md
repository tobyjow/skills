<p align="right">
  <strong>English</strong> | <a href="README.zh-CN.md">简体中文</a>
</p>

# Vaxt Backend Skill

Agent Skill for [`vaxt`](https://github.com/iamgusdev/vaxt) (`com.valcub:vaxt`) and [`vaxt-template`](https://github.com/iamgusdev/vaxt-template) backend development. For Vue 3 frontend development on [`vaxt-web`](https://github.com/iamgusdev/vaxt-web), use the sibling [`vaxt-web`](../vaxt-web/) skill.

## Scope

- `vaxt-backend/`: Covers DDL-first guardrails, dual-track routing, MyBatis XML placement, cross-module read ports, security, i18n (`VaxtMessageResolver`), `@EnableVaxtRedisson`, pagination, zero-Lombok conventions, and ArchUnit rules.
- `../vaxt-web/`: Companion Agent Skill for `vaxt-web` (Vue 3, TypeScript, Vite, Tailwind CSS, and `antdv-next`).

## Installation

Copy or symlink `vaxt-backend/` (and optionally `vaxt-web/`) from the repository root into your project `.agents/skills/` or global `~/.gemini/config/skills/` directory:

```bash
mkdir -p .agents/skills
cp -R /path/to/skills/vaxt-backend /path/to/skills/vaxt-web .agents/skills/
```

## Validation

Run the repository link and frontmatter validator from the repository root before committing skill changes:

```bash
./scripts/validate-skills.sh
```
