# Power BI Agent Kit

让你自己的 Codex、Claude Code、GitHub Copilot 或其他 Agent 具备 Power BI 开发与交付能力，**不依赖 AionUi**。

本项目组合：

- [pbi-cli](https://github.com/MinaSaad1/pbi-cli)：PBIR 报表、视觉对象、筛选器、主题及 DAX Skills
- [Microsoft Power BI Modeling MCP](https://github.com/microsoft/powerbi-modeling-mcp)：微软官方语义模型/TMDL 操作能力
- `power-bi-delivery-memory`：真实项目中沉淀的兼容性经验、验收门禁和问题修复记录
- `power-bi-agent`：串联数据清洗、建模、可视化、验证和交付的总控 Skill

## 快速开始

```powershell
git clone https://github.com/gyuvdvxtjq/powerbi-agent-kit.git
cd "powerbi-agent-kit"
./scripts/bootstrap.ps1 -InstallPbiCli
```

随后直接在这个目录启动自己的 Agent：

```powershell
codex
# 或
claude
```

详细接入方法见 [`INSTALL.md`](INSTALL.md)。

## 支持方式

| Agent | 项目指令 | Skills | MCP |
|---|---|---|---|
| Codex | `AGENTS.md` | `.agents/skills` 自动发现 | `.codex/config.toml` |
| Claude Code | `CLAUDE.md` | 可读取或安装到 `~/.claude/skills` | `.mcp.json` |
| GitHub Copilot / VS Code | `AGENTS.md` | 项目内 Skill 文件 | `.vscode/mcp.json` |
| 其他 Agent | 将 `AGENTS.md` 设为指令 | 注册 `.agents/skills` | `mcp/powerbi-modeling.json` |

## 能力范围

- Power Query M 数据清洗
- TMDL 语义模型、关系、度量值和 DAX
- PBIR 页面、图表、筛选器、主题与格式
- PBIP/TMDL 版本化和交付检查
- Desktop 实际打开、刷新、逐页目检和数值核对
- 常见 pbi-cli、PBIR、TMDL 兼容性问题规避

## 仓库结构

```text
AGENTS.md                         通用/Codex 项目指令
CLAUDE.md                         Claude Code 项目指令
.agents/skills/                   开放 Agent Skills
.codex/config.toml                Codex MCP 配置
.mcp.json                         Claude Code MCP 配置
.vscode/mcp.json                  VS Code/Copilot MCP 配置
mcp/powerbi-modeling.json         通用 MCP 配置示例
assistant/profile.json            助手能力清单与推荐提示词
scripts/                          环境检查和 Skill 安装脚本
third_party/                      第三方许可证与 NOTICE
```

## 安全说明

- 在 Agent 修改语义模型或报表前创建备份。
- 不要提交客户数据、PBIX、Excel、访问令牌或聊天记录。
- LLM 生成的 DAX、M、TMDL 和 PBIR 必须在 Power BI Desktop 中实际验证。
- Microsoft Power BI Modeling MCP 当前处于 Public Preview。

## License

原创内容使用 [MIT License](LICENSE)。第三方内容及署名见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。本项目与 Microsoft 无隶属或背书关系。
