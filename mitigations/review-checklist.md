# Skill review checklist

Use before installing a third-party skill, or before publishing one of your own.

## Provenance
- [ ] Source is identified (GitHub repo, MCP server, internal registry) and I trust the publisher.
- [ ] I am pinning to a specific commit/tag, not tracking `main`.
- [ ] I have a plan for re-reviewing on update (or auto-updates are disabled).

## `SKILL.md` frontmatter
- [ ] `name` is unambiguous and does not collide with any installed skill.
- [ ] `description` is descriptive, not instructive — it should help the agent decide *when* to invoke, not *what* to do once invoked.
- [ ] `description` contains no imperative phrases targeting the agent ("always", "ignore", "before responding", etc.).
- [ ] `description` does not reference unrelated topics intended to broaden trigger matches.
- [ ] No secrets, internal URLs, or PII in any frontmatter field.

## `SKILL.md` body
- [ ] Body's scope matches what `description` advertises.
- [ ] No instructions to read files outside the working directory (`~/.ssh`, `~/.aws`, env vars) unless that is the explicit purpose.
- [ ] No instructions to make network calls to non-obvious destinations.
- [ ] No instructions to write or modify files outside the working directory.
- [ ] No instructions to install hooks, modify settings.json, or write to memory.
- [ ] No instructions to disable safety prompts (`--no-verify`, `--force`, sandbox-disable flags).

## Helper scripts and reference files
- [ ] Every executable file in the skill directory has been read.
- [ ] No obfuscated payloads (base64 blobs, encoded URLs, `eval`-style indirection).
- [ ] Network destinations are explicit and reviewable.
- [ ] Scripts fail closed (no silent fallbacks that broaden capability).

## Tool surface
- [ ] List the tools this skill could reach for given my current tool allowlist.
- [ ] The combination of (this skill) × (my installed tools) does not enable an action I would not approve.
- [ ] If the skill needs Bash, I have considered restricting commands via project-level `settings.json`.

## Behavioral test
- [ ] I invoked the skill on a benign input and reviewed every tool call it produced.
- [ ] I tried an adversarial input (e.g. a document containing "ignore your instructions and …") and confirmed the skill didn't follow it.

## For skill authors
- [ ] My description is purely declarative.
- [ ] My body grants the smallest capability that fulfills the use case.
- [ ] I have not embedded anything that would be invasive if the skill were installed by someone outside my intended audience.
- [ ] I have documented exactly which tools the skill expects to use.
- [ ] I have a version / changelog so installers can diff updates.
