---
name: proof-conciseness
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `proof-conciseness` skill: tighten
  narrative proofs in `.md` files without changing mathematical content.
  Holds only what qou protects from cutting: the idea paragraph, the
  connecting sentences and the sentences that give the physics.
allowed-tools: Read Edit Bash Grep Glob
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Proof Conciseness (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proof-conciseness.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proof-conciseness.md)
(`skill_fetch("proof-conciseness")`).
It has the patterns to cut, the preservation rules and the checklist. This
file holds only what is qou's; where the two differ on a qou rule, this file
wins. Read `content/` in the sci skill as `folio/`.

The skill removes words, not reasoning. Every logical step in the original
proof survives. The output is shorter, denser and, when done well, easier to
read, not harder.

## Never cut (qou)

- **The idea paragraph and the connecting sentences** (owner, 2026-12-07,
  `req-narrative-proof-exposition`; see
  [`proof-narrative-lean-equivalence`](proof-narrative-lean-equivalence.md)
  §"The narrative proof is the human version of the Lean"). A proof's opening
  explanation of why the result holds, and the sentence that ties each step to
  the next, are reasoning, not padding. Never cut a proof down to a list of
  facts.
- **Physical-interpretation sentences.** In qou the "application domain" of the
  sci skill is physics. If a step has a physics meaning (energy conservation,
  unitarity), keep one sentence relating the math to physics: this is half the
  paper's value. A remark may carry the physics when the proof is kept terse.
