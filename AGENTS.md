# Power BI Agent Workspace

This repository turns your coding agent into a Power BI delivery assistant.

## Required workflow

1. Read and follow `.agents/skills/power-bi-agent/SKILL.md` for every Power BI task.
2. Read `.agents/skills/power-bi-delivery-memory/SKILL.md` before building, debugging, validating, refreshing, packaging, or handing off PBIP/PBIR/TMDL projects.
3. Load the relevant focused `Power BI *` skill before using pbi-cli for reports, visuals, pages, filters, themes, DAX, modeling, deployment, diagnostics, documentation, security, partitions, or custom visuals.
4. Use the `powerbi-modeling` MCP for semantic-model and TMDL operations when available.
5. Back up user projects before model or report mutations. Never treat a successful exit code as delivery proof; validate in Power BI Desktop.

## Repository boundaries

- Do not commit customer data, PBIX files, Excel sources, credentials, tokens, or local Power BI state.
- Keep generated customer projects outside this repository unless the user explicitly wants them versioned here.
- Preserve third-party notices when redistributing vendored skills.
