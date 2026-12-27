---
# qou-barw
$schema: bean/1.0.0
title: "Bar involution of the Hecke algebra over k(q), and the comparison of the algebras at q and 1/q"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T06:52:00Z
updated_at: 2026-12-27T07:11:42Z
parent: qou-5vkl
---

Issue #20486. Also covers the finite-potential fact on `cascade-termination-light-cone` (`ChainReaction.exists_potential_iff`). Two remarks of `thm:explicit-central-idempotent-cross-checks` said "not formalised here" and "not proved here". `IsBar` is generalised to `IsBarTo` (from a parameter q to a parameter q'), the construction in `HeckeCarrierInstancesAndFormalDischarge` too, and `BraidKnotOctonion/CentralIdempotentBar.lean` is new.

## Done when

- Lean without `sorry`; remarks and proof page.
- An agent other than the author reads the statement and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

Proved in Lean on ref cf274fbf2d (patch in project files, round5/bar-involution). Waits for the second reader.
