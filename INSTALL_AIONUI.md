# 在 AionUi 中安装

## 1. 准备运行环境

要求：

- Windows 10/11
- 支持 PBIP/PBIR 的 Power BI Desktop
- Python 3.10+
- Node.js 20+
- AionUi

在 PowerShell 中运行：

```powershell
./scripts/bootstrap.ps1 -InstallPbiCli
```

## 2. 让 AionUi 管家完成导入

打开 AionUi 管家，把下面这段话发给它；将 `<仓库绝对路径>` 替换为本仓库的实际绝对路径：

```text
请安装 <仓库绝对路径> 中的 Power BI 助手：
1. 导入 <仓库绝对路径>/skills 下的全部 Skill。
2. 根据 <仓库绝对路径>/mcp/powerbi-modeling.json 创建并测试 powerbi-modeling MCP；如果同名 MCP 已存在，先复用，不要重复创建。
3. 读取 <仓库绝对路径>/assistant/assistant.json 和 rules.md，创建“Power BI 助手”。
4. 绑定 assistant.json 中 required_skills 的完整列表，并显式绑定 powerbi-modeling MCP。
5. 如果 AionUi 中存在 optional_aionui_builtin_skills，也一并绑定；不存在则跳过，不要报错。
6. 创建后读回助手配置，确认名称、规则、Skill 和 MCP 均已保存。
```

助手配置会用于从该助手创建的**新会话**。已经打开的会话不会自动重新加载新规则、Skill 或 MCP。

## 3. 验证

1. 打开 Power BI Desktop，并打开一个测试 PBIP/PBIX。
2. 从新助手创建新会话。
3. 让助手列出可连接的 Power BI 模型。
4. 在测试模型中新建一个临时度量值并执行 DAX 验证。
5. 使用备份副本测试 PBIR 页面或视觉对象修改。

> 官方 Modeling MCP 仍处于 Public Preview。让 Agent 修改模型前务必备份。
