<p align="right">
  <a href="README.md">English</a> | <strong>简体中文</strong>
</p>

# Vaxt Backend Skill

[`vaxt`](https://github.com/iamgusdev/vaxt)（`com.valcub:vaxt`）与 [`vaxt-template`](https://github.com/iamgusdev/vaxt-template) 后端开发规范 Agent Skill。若进行 [`vaxt-web`](https://github.com/iamgusdev/vaxt-web) Vue 3 前端开发，请使用同级目录的 [`vaxt-web`](../vaxt-web/) Skill。

## 适用范围

- `vaxt-backend/`：覆盖 `com.valcub:vaxt` 底座（函数式内核、安全认证、`VaxtMessageResolver` 国际化、`@EnableVaxtRedisson`、分页与端口扩展）以及 `vaxt-template` 业务工程规范（DDL-First、双轨制领域建模、MyBatis XML、细粒度只读端口、零 Lombok 与 ArchUnit 守卫）。
- `../vaxt-web/`：`vaxt-web` 前端开发配套 Skill（Vue 3、TypeScript、Vite、Tailwind CSS 与 `antdv-next`）。

## 安装方式

将仓库根目录下的 `vaxt-backend/`（按需一并复制 `vaxt-web/`）复制到工程的 `.agents/skills/` 或全局 `~/.gemini/config/skills/`：

```bash
mkdir -p .agents/skills
cp -R /path/to/skills/vaxt-backend /path/to/skills/vaxt-web .agents/skills/
```

## 校验

修改 Skill 后在仓库根目录运行校验脚本，检查 frontmatter 与引用链接：

```bash
./scripts/validate-skills.sh
```
