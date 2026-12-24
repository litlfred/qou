---
name: proof-editor
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `proof-editor` skill: the
  coordinator that runs the proof skill suite, merges the findings and
  delivers one action plan. Holds only qou's review records, link rule and
  the sync with the mass-binding algorithms appendix.
allowed-tools: Read Grep Glob Bash Agent
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Proof Editor (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proof-editor.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proof-editor.md)
(`skill_fetch("proof-editor")`).
It has the phases, the synthesis rules, the action-plan format and the
checklist. This file holds only what is qou's; where the two differ on a qou
rule, this file wins. Read `content/` in the sci skill as `folio/`.

## What qou changes

- **Prior review data** is in the per-block QA records (`<block>.qa.json` and
  the attestation stores under `test/attestations/`), not in
  `proof-objects.json`. Record a verdict there with
  `folio/pipeline/qa-agent-entry.ts`.
- **Delivery summary:** [`delivery-summary`](delivery-summary.md).
- **Link every finding** to a GitHub blob URL; default to the `.md` for block
  findings.
- **Glossary pass:** [`glossary-build`](glossary-build.md).
- **MBA-appendix sync (mass / binding / compute scope).** The sci skill asks
  for a downstream-consumer check. In qou, when a finding touches a proposition
  consumed by the **mass-identity**, **per-isotope binding**,
  **confinement-SDP** or **Q_β** branch of the canonical chain (Steps 9a, 9b,
  10, 11), include in the action plan a check that the matching `alg:` block
  under
  [`appendix-mass-binding-algorithms/`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/)
  still cites the (possibly modified) proposition correctly. If the proof edit
  changes the proposition statement or its name, the algorithm block's `uses[]`
  and *Correctness conditions* section must update in the same PR.
