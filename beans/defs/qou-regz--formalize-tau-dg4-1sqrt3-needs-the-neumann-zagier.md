---
# qou-regz
$schema: bean/1.0.0
title: 'Formalise the Dimofte–Garoufalidis one-loop invariant of 4_1: twice the invariant squares to −3 (|2τ| = √3)'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T02:14:00Z
updated_at: 2026-12-26T21:33:42Z
parent: b9cj
---

Scoped plan for the one leg of PR #4824 §7 that was deliberately **not**
formalized, recorded so the decision is durable rather than re-litigated.

## Why it was not done in #4824

#4824 §7 computed the DG 1-loop torsion numerically (SnapPy, in-session):
`τ_DG(4₁) = √3`, `τ_DG(L6a4) = 64` as calibration, then the honest negative
`τ_DG(8₁₁)/τ_DG(L6a4) = 1.1347` (+3.25%) vs Vol ratio 1.1308 (+2.90%) — the
canonical object does not beat volume for A=3.

The agent formalized the `archimedean_agreement` falsifiability theorems
(landed, sorry-free, axiom-clean) but declined to formalize `τ_DG(4₁)=√3`,
and the reasoning is right: the honest route requires formalizing the
Neumann–Zagier gluing-equation determinant over ℂ. The shortcut —

```lean
axiom tau_41 : tauDG figureEight = Real.sqrt 3   -- ← DO NOT
```

— is exactly the laundering AGENTS.md §"Axiomatization is NOT a Proof"
forbids: it would assert the numeric result as infrastructure and let
downstream Lean consume it as though derived.

## What an honest formalization actually needs

1. **Ideal triangulation as data** — a finite tetrahedron set with face
   pairings; the shape parameters `z_i ∈ ℂ \ {0,1}`.
2. **Gluing equations** — the edge-consistency relations
   `∏_i z_i^{a_ij} (1-z_i)^{b_ij} = ±1` plus the cusp equation. Needs the
   NZ integer matrices `(A|B)` and their symplectic property.
3. **The 1-loop invariant** — `τ = ± det(A·Δ_z + B·Δ_{1/(1-z)}) / 2`
   in Dimofte–Garoufalidis normalization, with the sign/branch convention
   pinned. This is the actual content; Mathlib has none of it.
4. **The 4₁ evaluation** — the two-tetrahedron triangulation with
   `z = e^{iπ/3}`, then `det = √3` by an explicit `ℚ(√-3)` computation.
   Only step 4 is easy; steps 1–3 are the project.

## Estimate and recommendation

Multi-session (steps 1–3 are a small NZ library, not a lemma). **Low
priority**: #4824 §7 already established the negative result that motivated
caring about `τ_DG` — the canonical object does not beat volume for A=3, so
formalizing its value buys no live derivation right now. Revisit only if
`τ_DG` re-enters a production path.

Until then the corpus position is: `τ_DG` values are **numerically
computed** (SnapPy/mpmath, witnessed in
`computations/probes/dg_torsion_binding_ratio_a3_probe.py`), **not Lean-proved**,
and no Lean declaration should assert them.


## Round 81 Execution Note (2026-11-17T08:44:47Z)

- **Status**: `in-progress` (PR awaiting merge; no unilateral closure).
- **PR**: [`litlfred/qou#8288`](https://github.com/litlfred/qou/pull/8288) (`feat/qou-b9cj-6poy-q64u-regz-w3eg-xq3f`, HEAD `3f9d9bb7e2af7c3353cc2779b429d84aae572cda`).
- **Lean Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/NeumannZagierDeterminantAndVassilievMilnorBrick.lean` (wired into `QOU.lean`, compiled with Lean 4.24.0, 0 findings across all 7 static Lean audits).
- **80-dps Probe & Witness**: `computations/probes/neumann_zagier_determinant_and_vassiliev_milnor_brick_probe.py` & `computations/probes/neumann-zagier-determinant-and-vassiliev-milnor-brick.witness.json` (`scriptCommitSha = b4b438fbfa2d06efdb0e7b096ec45a7a03973e2b`, `scriptHash = cf7e93178098`, `outputHash = c7210b5eb72906d3c61c7e19a0c46a0a3457be0f703d99c7dd7475108da381b1`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8288, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.



## 2026-12-26 21:20Z claimed
Claimed by 'Prove volume additivity over blocks' (restart after litlfred 21:15Z: "Restart your siblings").



## 2026-12-26 21:35Z closed (title corrected)
On main since 12-24 (commit b65d217ddf). BraidKnotOctonion/OneLoop defines the Dimofte–Garoufalidis invariant from the gluing equations over any commutative ring and proves Theorem 1.3, that it does not depend on the choices. OneLoop/FigureEight.lean evaluates it for 4₁: twice the invariant is 1 − 2w with w² − w + 1 = 0, and its square is −3. With the ½ in the source's definition the value is √−3/2 up to sign, and √3 is |2τ|. Checked by 'Prove volume additivity over blocks'.
