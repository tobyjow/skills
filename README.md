# Agent Skills

个人与项目通用的 Agent Skills 集合，遵循 [Agent Skills 规范](https://agentskills.io/specification)，每个 Skill 独立存放于仓库根目录的一级文件夹中，可按需单独安装或整库引入。

## 包含的 Skill

| Skill | 入口 | 说明 | 适用场景 |
| :--- | :--- | :--- | :--- |
| `campus-design` | [SKILL.md](./campus-design/SKILL.md) | 面向高校与机构门户/后台的通用 UI 设计规范，分为 Web 与 Mobile 双模式，保留现有组件库，提供 Tailwind CSS v4 与原生 CSS 两种接入方式。 | 高校/机构 Web 门户、后台管理系统、登录页、表单、大屏或 Mobile H5 页面开发与重构。 |
| `skill-evals` | [SKILL.md](./skill-evals/SKILL.md) | Agent Skill 消融评测与回归校验工具，支持启用/不启用对比、盲评打包、结果汇总与失败归因。 | 评估某个 `SKILL.md` 是否真正改善结果、工具轨迹或成本（不用于编写业务测试）。 |
| `vaxt-backend` | [SKILL.md](./vaxt-backend/SKILL.md) | `com.valcub:vaxt` 与 `vaxt-template`（Java 21 + Spring Boot 3.4.3）后端开发规范。 | 后端业务模块、DDL-First、MyBatis XML、双轨领域建模、权限与数据范围、国际化及测试。 |
| `vaxt-web` | [SKILL.md](./vaxt-web/SKILL.md) | `vaxt-web`（Vue 3 + TypeScript + Vite + Tailwind CSS + Antdv Next）前端开发规范。 | 前端页面、布局、滚动条、API 服务、错误处理、认证会话、字典组件与 `pnpm run ci` 门禁。 |

## 目录结构

```text
skills/
├── .gitignore
├── README.md
├── scripts/
│   └── validate-skills.sh      # 统一校验全部 Skill 的 frontmatter 与相对链接
├── campus-design/
│   ├── SKILL.md
│   ├── assets/                 # Tailwind v4 主题与 RGB 驱动 CSS 变量
│   └── references/             # 布局与框架集成参考
├── skill-evals/
│   ├── SKILL.md
│   ├── agents/openai.yaml      # 可选 Codex UI 元数据
│   ├── references/protocol.md  # 评测协议与报告模板
│   ├── scripts/uber_eval.py    # 零依赖 Python 辅助脚本（lint / blind / summarize）
│   └── eval/                   # 历史自评记录（打包上传客户端时可排除）
├── vaxt-backend/
│   ├── SKILL.md
│   └── references/             # vaxt 底座、架构、持久化、安全认证参考
└── vaxt-web/
    ├── SKILL.md
    └── references/             # UI 布局、HTTP 与认证、页面模式参考
```

## 安装与使用

先克隆仓库：

```bash
git clone https://github.com/tobyjow/skills.git
```

### 方式一：复制到客户端 Skills 目录

将需要的 Skill 目录（单个或多个）复制到项目级或个人级 Skills 目录。以复制到项目 `.agents/skills/` 为例：

```bash
# 在你的目标项目根目录执行
mkdir -p .agents/skills

# 按需安装单个 Skill
cp -R /path/to/skills/campus-design .agents/skills/

# 或一次性安装全部 Skill
cp -R /path/to/skills/campus-design /path/to/skills/skill-evals /path/to/skills/vaxt-backend /path/to/skills/vaxt-web .agents/skills/
```

常见客户端的默认安装路径与调用方式：

| 客户端 | 项目级目录 | 个人级目录 | 调用方式 |
| :--- | :--- | :--- | :--- |
| Codex CLI / IDE | `.agents/skills/<skill>/` | `~/.agents/skills/<skill>/` | 输入 `$<skill>` 或通过 `/skills` 选择 |
| Claude Code | `.claude/skills/<skill>/` | `~/.claude/skills/<skill>/` | 输入 `/<skill>` 或在对话中触发 |
| Cursor | `.cursor/skills/<skill>/` | `~/.cursor/skills/<skill>/` | 输入 `/<skill>` 或 `@` 选择 |
| Gemini CLI | `.gemini/skills/<skill>/` | `~/.gemini/skills/<skill>/` | `/skills reload` 后在对话中触发 |
| Google Antigravity | `.agents/skills/<skill>/` | — | 输入 `/<skill>` 选择 |
| VS Code + Copilot | `.github/skills/<skill>/` | `~/.copilot/skills/<skill>/` | 输入 `/` 选择或在对话中点名 |
| OpenCode | `.opencode/skills/<skill>/` | `~/.config/opencode/skills/<skill>/` | 让 Agent 用 `skill` 工具加载对应名称 |

> 提示：如果在 ChatGPT / Claude.ai 等网页端通过 ZIP 上传单个 Skill，打包 `skill-evals` 时建议排除历史评测记录与说明文档：
> ```bash
> zip -r skill-evals.zip skill-evals -x "skill-evals/eval/*" "skill-evals/README*.md"
> ```

### 方式二：常用触发示例

- **campus-design**：`使用 campus-design 帮我写一个高校/机构风格的后台管理页面，基于 Tailwind CSS v4。`
- **skill-evals**：`使用 skill-evals 为 ./campus-design/SKILL.md 设计一组配对消融评测用例，只设计不运行。`
- **vaxt-backend**：`按照 vaxt-backend 规范，根据以下 CREATE TABLE DDL 新增一个订单管理模块和单元测试。`
- **vaxt-web**：`按照 vaxt-web 规范新增用户管理列表页，包含查询栏、ScrollCard 表格与删除确认。`

## 本地校验

修改或新增 Skill 后，在仓库根目录运行校验脚本检查 YAML frontmatter、`name` 格式与相对链接：

```bash
./scripts/validate-skills.sh
```

上面的仓库检查使用 Ruby 标准库解析 YAML，并检查相对链接。也可以使用 `skill-evals` 的零依赖 lint 做单项快速检查（500 行预算与本地引用校验，不替代 YAML 校验）：

```bash
python3 skill-evals/scripts/uber_eval.py lint ./campus-design
```
