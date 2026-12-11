---
# qou-ap4g
$schema: bean/1.0.0
title: 'PROVE(lean): instance:TorusKnotMass — noncomputable instance : TorusKnotMass  [cited manuscript]'
status: scrapped
type: task
priority: normal
tags:
    - lean
    - cited-sorry
    - paper-qou
    - infra-blocked
    - reorg-2026-10-04
created_at: 2026-08-01T23:31:03Z
updated_at: 2026-10-04T15:22:36Z
parent: qou-k1mq
---

**File:** `QOU/BraidKnot/TorusKnotMass.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/content/quantum-observable-universe/lean/QOU/BraidKnot/TorusKnotMass.lean

### `instance:TorusKnotMass`  —  line 123  ·  tier **B** (infra-blocked / open-conjecture)
- **Proposition:** `noncomputable instance : TorusKnotMass `
- **Cited:** `[manuscript]`
  - [manuscript] docs/audits/2026-05-24-pr1122-retraction-and-existing-canonical-adaptation.md
- **Tractability:** §3b conjecture-instance: open QOU torus-knot mass conjecture (compute-backed).
- **Next step:** This sorry IS the open QOU conjecture (§3b instance). No proof attempt — it is the honest open marker. Close only by a genuine derivation, never a fabricated instance.



## Reasons for Scrapping

Duplicate of `cj212` (work-plan reorganisation 2026-10-04). Evidence: [M] 'PROVE(lean): instance:TorusKnotMass' (under qou-k1mq) and 'Conjecture carrier: TorusKnotMass' (under b9cj, §3b) target the same Lean class; keep the §3b carrier as the P2 conjecture-family story.
Content is untouched; only this work item is closed.
