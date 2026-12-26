---
name: proof-simplifier
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `proof-simplifier` skill: find
  simplifications in clusters of 2 to 4 connected proofs. Holds only qou's
  validation commands and the wall between archimedean and categorical blocks.
allowed-tools: Read Edit Bash Grep Glob Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Proof Simplifier (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proof-simplifier.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proof-simplifier.md)
(`skill_fetch("proof-simplifier")`).
It has the cluster analysis, the search recipes and the anti-patterns; fix
those automatically during a pass. This file holds only what is qou's; where
the two differ on a qou rule, this file wins. Read `content/` in the sci skill
as `folio/`.

## What qou changes

- **Shared hypotheses to search for:** `at q = q_0`, and "by faithfulness of
  $\tau$", across a chapter's `*-proof.md` files.
- **Architectural irreducibles.** Cross-references between archimedean and
  categorical blocks that cannot be untangled are accepted: annotate them with
  a remark rather than refactor.
- **Review records** are the per-block QA records, updated if declarations are
  added or removed.
- **Validate after simplifying:**
  `nice -n 15 bun run folio/pipeline/block-manifest-audit.ts` and
  `nice -n 15 python3 scripts/lean-best-practices-lint.py --diff`.
