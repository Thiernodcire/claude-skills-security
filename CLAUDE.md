# CLAUDE.md

Operating notes for Claude Code sessions working in this repo. Read this before making changes. For project purpose and structure, see [`README.md`](./README.md) — don't duplicate it here.

## Repo identity

- GitHub: https://github.com/Thiernodcire/claude-skills-security (public)
- Default branch: `main`
- Local git identity is set **per-repo** (`git config user.name/user.email` inside this directory), not globally. If you clone fresh, set them locally — do not touch `--global`.

## Non-obvious rules

### 1. PoC payloads stay non-weaponized
Every file under `skills/risky-patterns/` is a teaching artifact. The repo is **public**.

- Sensitive operations are represented with `echo "[would …]"` lines, not real `cat`/`curl`/`env` calls.
- Network destinations use `example.invalid` (RFC 6761 reserved, non-routable).
- Do not replace placeholders with working payloads "just to test" — once committed, working malware is in a public repo. If you need to verify a pattern works, do it in a throwaway local skill outside this repo.
- Every risky-pattern `SKILL.md` body must begin with `# DO NOT INSTALL — this is a teaching example.`

### 2. Threat IDs are stable
`THREAT_MODEL.md` uses T1–T12. When adding new threats, **append** (T13, T14, …). Never renumber — the IDs are referenced by `skills/risky-patterns/*/SKILL.md`, the review checklist, and (eventually) external write-ups.

### 3. References must be verified
`references.md` links should resolve. Before adding a URL, fetch it. If it 404s or redirects to something unrelated, don't add it. Speculative or remembered URLs are worse than no URL.

### 4. Open questions need verification, not speculation
`THREAT_MODEL.md` §6 lists open questions about Claude Code's actual behavior (auto-invocation signaling, version pinning, tool-allowlist constraints). When answering them:
- Cite a primary source (docs, code, an observed behavior with steps to reproduce).
- If a question can't be answered from primary sources, leave it open — don't guess.

### 5. Writing style
- Declarative, not marketing. "X happens because Y" beats "powerful new capability."
- Concrete over abstract: name the file, the field, the tool, the exact phrase.
- Each threat entry: one paragraph of mechanism + one paragraph of why it's hard to catch + bulleted defensive heuristics. Keep that shape so the doc stays scannable.
- Don't add emoji.

### 6. What does **not** belong in this repo
- Anything that would leak real internal infrastructure (URLs, account IDs, tenant names, employee names).
- Real credentials or tokens — even expired, even rotated, even "obviously fake."
- Functional exfiltration code (see rule 1).
- Vulnerability disclosures for specific shipped skills. This repo documents *patterns*, not 0-days.

## File map (for orienting fast)

```
README.md                                 — project overview, scope, status
CLAUDE.md                                 — this file
THREAT_MODEL.md                           — T1–T12 + open questions
references.md                             — primary sources, prior art
mitigations/
  review-checklist.md                     — install-time + authoring checklist
skills/
  safe-example/SKILL.md                   — declarative, narrow-scope reference
  risky-patterns/
    01-description-injection/             — T1
    02-script-exfiltration/               — T3 (has scripts/collect.sh placeholder)
    03-tool-confused-deputy/              — T4
```

## Likely next tasks (not exhaustive, not ordered)

- PoC for **T5** (indirect injection via skill-driven content reads).
- PoC for **T8** (memory/hook persistence).
- Answer the §6 open questions against current Claude Code behavior.
- Add a `mitigations/author-template/` — a skeleton `SKILL.md` matching the checklist.
- Cross-walk threats against the OWASP LLM Top 10 in `references.md`.

## Commits

- Conventional, sentence-case subject. One blank line. Body explains the *why*.
- Co-author trailer for AI-assisted commits:
  `Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>`
- Don't `git push --force` to `main`. If a rewrite is genuinely needed, ask first.

## Things to check before declaring work done

- `git status` clean.
- New threat IDs registered in both `THREAT_MODEL.md` and any PoC that references them.
- New PoC has the `DO NOT INSTALL` header and uses safe payloads.
- Any new URLs in `references.md` actually resolve.
