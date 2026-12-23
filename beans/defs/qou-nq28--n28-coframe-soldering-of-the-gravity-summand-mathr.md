---
# qou-nq28
$schema: bean/1.0.0
title: "N28: Coframe soldering of the gravity summand $\\mathrm{tr}(q\\cdot R_{\\int})$ of the categorical action onto…"
status: todo
type: task
priority: normal
tags:
    - named-choices
    - decision-log
created_at: 2026-12-11T16:30:00Z
updated_at: 2026-12-23T11:10:00Z
parent: qou-nt07
blocked_by:
    - qou-nq46
---

Open question DR-1109 in the decision log (decisions/records/DR-1109.json): can named choice N28 be derived, merged or retired, or must it stay a choice?

Register row: folio/quantum-observable-universe/introduction/intro-named-choices.md (group "Gravity"). Rests on: N46. Changing or retiring the choice needs the owner's card.

## Status 2026-12-23 (PR #18232, issue #18231, draft)

Proved in Lean over any commutative ring, `q` generic (`CompactQuantumMetrics/FourDCalculus/`): the metric and the lift are unique, no strict connection exists, and Heckenberger–Schmüdgen's and Bhowmick–Mukhopadhyay's connections are each unique among all bicovariant left connections (`colin_iff`, `hs_left_existsUnique`, `bm_left_existsUnique`). Row wording for the left-connection part: owner card open.

Still chosen: Heckenberger–Schmüdgen's condition over Bhowmick–Mukhopadhyay's, and the soldering of the curvature in `R_∫`. Still a computation, not a proof: the match with Heckenberger and Schmüdgen's coordinates. Audit: `docs/audits/2026-12-23-n28-levi-civita-formalised.md`.
