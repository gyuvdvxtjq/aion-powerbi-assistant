# Aion Power BI Assistant

一个可公开复用的 AionUi Power BI 助手配置，组合：

- [pbi-cli](https://github.com/MinaSaad1/pbi-cli)：PBIR 报表、视觉对象、筛选器、主题及 DAX 工作流
- [Microsoft Power BI Modeling MCP](https://github.com/microsoft/powerbi-modeling-mcp)：官方语义模型/TMDL 操作能力
- `power-bi-delivery-memory`：实际交付中沉淀的兼容性经验、验收门禁和问题修复记录
- AionUi 内置 `officecli-xlsx` / `officecli-docx`：Excel 数据准备和交付文档（可选）

目标是让 Agent 协助完成 Excel 数据清洗、Power BI 建模、PBIR 可视化、刷新验证和客户交付，同时保证最终客户只需使用 Power BI Desktop 刷新数据，不依赖开发期 Python 脚本。

## 能力范围

- Power Query M 数据清洗
- TMDL 语义模型、关系、度量值和 DAX
- PBIR 页面、图表、筛选器、主题与格式
- PBIP/TMDL 版本化和交付检查
- Desktop 实际打开、刷新、逐页目检和数值核对
- 常见 pbi-cli、PBIR、TMDL 兼容性问题规避

## 快速开始

```powershell
git clone https://github.com/gyuvdvxtjq/aion-powerbi-assistant.git
cd "aion-powerbi-assistant"
./scripts/bootstrap.ps1 -InstallPbiCli
```

然后按照 [`INSTALL_AIONUI.md`](INSTALL_AIONUI.md) 导入 Skill、MCP 和助手配置。

## 仓库结构

```text
assistant/                 助手元数据与规则
mcp/                       官方 Power BI Modeling MCP 配置
skills/Power BI */         pbi-cli v3.11.1 提供的 Skill
skills/power-bi-delivery-memory/
                            本项目维护的交付经验 Skill
scripts/                    环境检查脚本
third_party/                第三方许可证与 NOTICE
```

## 安全说明

- 在 Agent 修改语义模型或报表前创建备份。
- 不要把客户数据、PBIX、Excel、访问令牌或聊天记录提交到仓库。
- LLM 可能生成错误的 DAX、M、TMDL 或 PBIR；必须在 Power BI Desktop 中实际打开并验证。
- Microsoft Power BI Modeling MCP 当前处于 Public Preview，升级版本前建议先在测试项目验证。

## 版本

- pbi-cli skills: `v3.11.1`
- Microsoft Power BI Modeling MCP npm package: `0.5.0-beta.12`
- Power BI Desktop: 建议使用支持 PBIP/PBIR 的当前版本

## License

本仓库原创内容使用 [MIT License](LICENSE)。第三方内容及署名见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
