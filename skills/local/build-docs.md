---
name: build-docs
roles: [collaborator, owner]
user_invocable: true
description: >
  qou overlay of the folio-assistant-sci `build-docs` skill: build the Lean
  HTML documentation (doc-gen4) locally. Holds only qou's paper, Lake target
  and pinned doc-gen4 revision.
allowed-tools: Bash AskUserQuestion run_command
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# /build-docs (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/build-docs.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/build-docs.md)
(`skill_fetch("build-docs")`).
It has the steps, the portable `sed` and the clean-up. This file holds only
what is qou's; where the two differ on a qou rule, this file wins. Read
`content/` in the sci skill as `folio/`.

## qou's inputs to the sci steps

| sci input | qou value |
|---|---|
| `PAPER` | `quantum-observable-universe` |
| `LEAN_DIR` | `folio/quantum-observable-universe/lean` |
| `DOC_TARGET` | `QOU:docs` |
| `doc-gen4` block | between the `BEGIN doc-gen4` and `END doc-gen4` markers of `lakefile.toml`; keep it commented on `main` and restore the file before committing |

The result is in `folio/quantum-observable-universe/lean/.lake/build/doc`.
