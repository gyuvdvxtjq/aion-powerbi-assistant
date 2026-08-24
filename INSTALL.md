# 使用自己的 Agent

本项目不要求安装 AionUi。克隆仓库后，可以直接使用 Codex、Claude Code、GitHub Copilot 或其他支持项目指令/Skills/MCP 的 Agent。

## 环境要求

- Windows 10/11
- 支持 PBIP/PBIR 的 Power BI Desktop
- Python 3.10+
- Node.js 20+

```powershell
./scripts/bootstrap.ps1 -InstallPbiCli
```

## Codex：克隆后直接使用

Codex 会读取根目录的 `AGENTS.md`、自动发现 `.agents/skills`，并在可信项目中读取 `.codex/config.toml` 中的 MCP 配置。

```powershell
git clone https://github.com/gyuvdvxtjq/powerbi-agent-kit.git
cd "powerbi-agent-kit"
codex
```

示例：

```text
请使用 power-bi-agent，把 D:/data/sales.xlsx 做成一套 Power BI 销售看板。
先分析数据和规划页面，修改前备份，最后在 Desktop 中刷新并核对关键指标。
```

如果 Codex 没有自动启用项目 MCP，可执行：

```powershell
codex mcp add powerbi-modeling -- npx -y @microsoft/powerbi-modeling-mcp@0.5.0-beta.12 --start
```

## Claude Code

Claude Code 可读取仓库的 `CLAUDE.md`，项目 MCP 配置位于 `.mcp.json`。

```powershell
git clone https://github.com/gyuvdvxtjq/powerbi-agent-kit.git
cd "powerbi-agent-kit"
claude
```

首次使用时允许项目 MCP。若 Agent 没有自动发现 Skills，`CLAUDE.md` 会引导它从 `.agents/skills` 读取。

## GitHub Copilot / VS Code

仓库包含 `.vscode/mcp.json`。在 VS Code 中打开仓库，启用 MCP 后，在 Copilot Chat 中要求它先读取：

```text
AGENTS.md
.agents/skills/power-bi-agent/SKILL.md
```

## 安装到用户级 Skills

如果希望在其他项目目录也能调用这些 Skills：

```powershell
# Codex / OpenAI Agent Skills
./scripts/install-skills.ps1 -Agent codex

# Claude Code
./scripts/install-skills.ps1 -Agent claude
```

已有同名 Skill 默认跳过；确认需要覆盖时才添加 `-Force`。

## 其他 Agent

1. 把 `.agents/skills` 注册为 Agent 的 Skill 目录，或者让 Agent读取其中的 `SKILL.md`。
2. 把 `AGENTS.md` 作为项目/系统指令。
3. 按 `mcp/powerbi-modeling.json` 注册 STDIO MCP。
4. 在仓库目录启动 Agent，或把待处理文件的绝对路径交给 Agent。

## 验证

1. 打开一个测试 PBIP/PBIX 的备份副本。
2. 让 Agent 连接模型并列出表和度量值。
3. 新建一个临时度量值，执行 DAX 核对后回滚。
4. 修改测试 PBIR 页面并用 Power BI Desktop 实际打开检查。

> Microsoft Power BI Modeling MCP 仍处于 Public Preview。Agent 修改模型前务必备份。
