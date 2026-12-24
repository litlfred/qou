---
# qou-evb4
$schema: bean/1.0.0
title: State Proposition 2.5 of futer-gueritaud-angled in Lean as a cited result
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T22:51:15Z
parent: qou-5vkl
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `conj:shared-denominator-cusp-holonomy`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `angled-survey#proposition:2.5` in `library/angled-survey/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidKnotOctonion/ManifoldVolumeBridge.lean:129`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidKnotOctonion/ManifoldVolumePositive.lean:31`
- `folio/quantum-observable-universe/mass-archimedean-realisation/shared-denominator-cusp-holonomy.lean:92`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `angled-survey#proposition:2.5`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.



2026-12-23 17:59Z: claimed by thread "Prove volume additivity over blocks" (recorded by the swarm manager, since that thread cannot push to beans). Statement written in /mnt/project-files/cited-hyperbolic-2026-12-23/; second reader: lane 3.



2026-12-23 19:26Z: one direction PROVED (completenessEquations_of_conditions: a complete metric solves the completeness equations). The converse needs the signs of the SL(2,C) face pairings; the plan is in /mnt/project-files/cited-hyperbolic-2026-12-23/prop-2-5-converse-plan.md. Not pushed; the branch and PR wait on a card to litlfred.



2026-12-23 21:15Z: in PR 18518 (with the steward): evb4 is proved in both directions; ofs4 is stated with complete metrics (gluingEquations, isCritical_iff_complete). Gap against the source: "complete metric" means the hypotheses of Poincaré's theorem, not the quotient manifold, and the incomplete metrics are not constructed.



2026-12-23 22:52Z: proved on main via PR 18518 (merged 21:49 UTC). The remaining gap against the source is filed separately as qou-ywrz.
