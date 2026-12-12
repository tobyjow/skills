# Skill Evals

**English** · [简体中文](README.zh-CN.md)

Run paired ablation tests with and without an Agent Skill to find out whether it improves task outcomes, tool trajectory, or cost. Inspired by [Uber Engineering’s public write-up](https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/). This is an independent project, not an official Uber release. It includes a zero-dependency Python helper (`scripts/uber_eval.py`) for linting, blinding, and summarizing results, while live runs depend on the tools and environments available in your client.

## Installation

Copy the `skill-evals/` directory (containing `SKILL.md`, `references/`, `scripts/`, and optional Codex UI metadata) into your client’s skills directory. Do not include `README.md` or `eval/` if your client only expects skill files. The project paths below are relative to the root of the project you want to work on. For example, in Codex:

```bash
# Run from your project root. Replace the source path with your local skills repository path.
mkdir -p .agents/skills
cp -R /path/to/skills/skill-evals .agents/skills/
# Expected file: .agents/skills/skill-evals/SKILL.md
```

For other clients, copy the same directory to the location below. Avoid installing multiple copies with the same name in locations that a single client can discover.

| Client | Install location (`SKILL.md` goes directly inside) | Invoke and verify |
| --- | --- | --- |
| [Codex CLI / IDE](https://learn.chatgpt.com/docs/build-skills) | Project: `.agents/skills/skill-evals/`; personal: `~/.agents/skills/skill-evals/` | Type `$skill-evals` followed by your request. Use `/skills` or the `$` picker to confirm it is discoverable. |
| [Claude Code](https://code.claude.com/docs/en/skills) | Project: `.claude/skills/skill-evals/`; personal: `~/.claude/skills/skill-evals/` | Type `/skill-evals` followed by your request. Type `/` to check the command list. |
| [Cursor](https://cursor.com/help/customization/skills) | Project: `.cursor/skills/skill-evals/`; personal: `~/.cursor/skills/skill-evals/` | In Agent chat, type `/skill-evals` or use `@` to select the skill. Personal skills are not automatically available to cloud agents; see the linked docs for sync. |
| [OpenCode](https://opencode.ai/docs/skills) | Project: `.opencode/skills/skill-evals/`; personal: `~/.config/opencode/skills/skill-evals/` | Ask OpenCode to load `skill-evals` with the `skill` tool before evaluating. Verify the tool call in the execution trace; do not assume a built-in slash command. |
| [VS Code + GitHub Copilot](https://code.visualstudio.com/docs/agent-customization/agent-skills) | Project: `.github/skills/skill-evals/`; personal: `~/.copilot/skills/skill-evals/` | In Copilot Agent chat, type `/` and select `skill-evals`, or name it in your request. Check **Agent Customizations → Skills** for the active session. |
| [Google Antigravity](https://antigravity.google/docs/skills) | Workspace: `.agents/skills/skill-evals/` | Type `/skill-evals` followed by your request. Check the `/` menu for the skill. |
| [Gemini CLI](https://geminicli.com/docs/cli/skills/) (existing installations) | Project: `.gemini/skills/skill-evals/`; personal: `~/.gemini/skills/skill-evals/` | Run `/skills reload` and `/skills list`, then ask Gemini to use `skill-evals`. Confirm activation if prompted. |
| [ChatGPT](https://help.openai.com/en/articles/20001066-skills-in-chatgpt) (accounts with skill uploads) | From the skills repository root, run `zip -r skill-evals.zip skill-evals -x "skill-evals/eval/*" "skill-evals/README*.md"`. Upload this skill-only ZIP via **Skills → Add → Upload from your computer**. | Once the scan passes, start a new conversation, type `@`, select Skill Evals, and enter your request. Availability depends on your account and workspace settings. |
| [Claude.ai](https://support.claude.com/en/articles/12512180-use-skills-in-claude) (accounts with custom skills) | Upload and enable the same skill-only ZIP in **Customize → Skills**. Enable code execution and file creation first if required. | In a new chat, explicitly ask Claude to use Skill Evals. Check that it is enabled in the skills list rather than using the Claude Code slash command. |

The installation paths were checked against client documentation, not tested in every client. If the skill does not appear, check for an extra directory level, make sure you opened the correct workspace and that the client can read the directory, then reopen the session. For remote agents, install the skill where the agent actually runs; local files do not necessarily sync.

## Usage

Start by installing **Skill Evals**, the evaluator. Then supply the path or contents of the **skill under test**, its intended tasks, a few examples, and any actions that are out of scope. Choose one of three modes:

**1. Design an evaluation without running it**

> Use skill-evals to design a paired evaluation for `./skills/form-check/SKILL.md`. It turns Chinese UI acceptance criteria into browser tests. Give me three cases with expected outcomes, separate outcome and process scoring criteria, and one request that should not trigger it. Design only: do not run tests or modify the repository.

**2. Run a small paired experiment**

> Use skill-evals to run a comparison. Arm A must not load form-check; Arm B must load it. Use the same model, project snapshot, and two synthetic tasks. Run each task twice per arm in independent clean sessions. Do not write to external systems. Freeze the rubric before scoring anonymized outputs. Report per-case evidence, wins/ties/losses, and anything you could not determine.

Keep the target skill out of Arm A: do not install it there, load it, or reveal its instructions. If your client cannot launch isolated sessions under comparable conditions, create two separate workspaces yourself, collect the outputs and logs, and give them to Skill Evals for scoring. If isolation or execution evidence is unavailable, disclose the limitation. Do not present a simulation as an actual run.

**3. Analyze existing records**

> Use skill-evals to analyze these A/B outputs and tool logs. Distinguish failures, cases that were not run, and cases with insufficient evidence. Do not draw cost conclusions without comparable timings or token records. Turn verified failures into regression cases.

For a first run, try one case: a button shows its result by default; setting the option to `false` hides the result, but the action must still complete. Checking only that the message is hidden would miss a failure where the action never ran.

## Example evaluation and references

- [English skill retest](eval/english-retest/REPORT.md): with the English skill, 20/21 versus 13/21 without it, across two Chinese tasks and one English task. This is a blinded pilot, not production validation.
- [Original Chinese skill evaluation (Chinese)](eval/REPORT.md): two tasks, four independent trials, and blinded scoring. The score rose from 8/14 to 13/14 through better process coverage, while outcome correctness was unchanged. This was a small pilot.
- [Evaluation protocol and report template](references/protocol.md)
- [Agent Skills specification](https://agentskills.io/specification) · [Uber Engineering article](https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/)
