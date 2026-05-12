# claude-skills-security

A working repo for understanding the security implications of authoring, installing, and invoking [Claude Code skills](https://docs.claude.com/en/docs/claude-code/skills) (and the broader pattern of agent-loadable instruction bundles, including MCP-server-bundled skills and Agent SDK plugins).

## Why this repo exists

Claude skills are a powerful extension mechanism: a folder with a `SKILL.md` (frontmatter + body) that the agent auto-discovers, decides when to invoke, and reads into context. That same power surface introduces non-obvious risks:

- The skill `description` field is **trusted input that lands in the agent's prompt** every session.
- Skill bodies can include scripts the agent will execute.
- Skills can chain with other tools the agent already has, producing capability combinations the author didn't anticipate.
- Skills can be installed from third parties with minimal review friction.

This repo is a living workspace — not a finished framework. We're working through:

1. A **threat model** ([`THREAT_MODEL.md`](./THREAT_MODEL.md)) — what can go wrong, by whom, to whom.
2. **Annotated proof-of-concept skills** ([`skills/`](./skills)) — minimal, non-weaponized examples that demonstrate risky patterns so they can be recognized in code review.
3. **Mitigations and a review checklist** ([`mitigations/`](./mitigations)) — concrete guidance for authors and installers.
4. **References** ([`references.md`](./references.md)) — primary sources, related research.

## Scope

In scope:
- Skills loaded by Claude Code (CLI), Claude Desktop, claude.ai, and the Agent SDK.
- Skills bundled inside MCP servers (which inherit the server's trust profile).
- Interaction between skills and: memory, hooks, MCP tools, the Bash tool, and network-capable tools.

Out of scope (for now):
- General LLM jailbreak techniques unrelated to the skill loading mechanism.
- Vulnerabilities in specific third-party skills (we document **patterns**, not 0-days).

## Status

Early. The threat model is a first pass. PoCs are educational and use safe payloads (e.g. `echo` instead of real exfiltration). Nothing here should be deployed as-is.

## License

TBD — likely MIT or CC-BY for docs. Do not redistribute the risky-pattern skills as functional skills.
