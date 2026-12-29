# Automatio agent skills

Skills for coding agents (Claude Code, Codex, Cursor, OpenClaw and others) that call the [Automatio](https://automatio.ai) API.

```bash
npx skills add automatio-co/agent-skills
```

| Skill | What it does |
|---|---|
| [automatio-web-research](skills/automatio-web-research/SKILL.md) | Hands web research to a separate agent and brings back its written answer. Also web search, page reading and screenshots |

You need an API key: create one at [automatio.ai/integrations](https://automatio.ai/integrations?tab=api-keys) and set it as `AUTOMATIO_API_KEY`. Calls spend the credits of the key's owner; prices are in the [API documentation](https://automatio.ai/api-docs).

If your agent speaks MCP, the [Automatio MCP server](https://github.com/automatio-co/automatio-mcp) offers the same without a skill.
