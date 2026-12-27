---
# qou-ldau
$schema: bean/1.0.0
title: LiftingDescent Lean modules left for the author (interpretive or conditional claims)
status: todo
type: task
created_at: 2026-12-25T21:50:00Z
updated_at: 2026-12-25T21:50:00Z
parent: qou-qm2d
targets:
    - 'thm:motivic-perpetual-obstruction'
---

Follow-up to qou-658f. The owner tapped "Leave them for the author" on 2026-12-25 at 21:44Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM8RdcupmAyPmHLnAhKqkx6X). No block is to be written for these modules without the author.

## Interpretive or conditional modules

Each module's Lean is sorry-free. A block for any of them would restate paper content.

- `QOU.Descent.RegularDimension`: shift-invariant values of Σq^{±2n} sum to −1, so h²·Σ[n]² = 0 iff 2Z = −1. The reading "zeta regularisation gives dim_q A = 0" is interpretive.
- `QOU.LiftingDescent.SpatialDimension` (SpatialDimensionBinder.lean): d as a binder. The 2D Stokes theorem is a hypothesis field, and the claim is that the mass is abelian when Σ has no boundary.
- `QOU.LiftingDescent.PentagonRegroupingJet`: the residual is I^(k+1) in the order-k jet module. The tower-level residual and pentagon ascension stay open (bean qou-hyqk).
- `MotivicCharacterNonvanishing` and `MotivicPerpetualObstructionFromTrace`: the non-vanishing versus non-unit reading of thm:motivic-perpetual-obstruction. Choosing that block's lean.ref is a content decision.
- `FrobeniusNormRoute`: the algebraic half of the norm route to non-unitness (bean qou-lrnd).

## Relink candidates

The coverage script lists these modules as needs-block, but a block names their labels in its source. Deciding which declaration each block's lean.ref should point at is also the author's call: BraneTower, DescentByNaturality, H3BraneTowerScaffold, JetProlongation (both encodings), QuToQou, QuantumCharClassCocycle, PAdicQuantumGroups, skein_generation, tm_eigenspace_decomp, TopologicalMass, TopologicalMassEquality, and the older duplicate encodings listed in qou-658f's triage (DirectLimitAlgebra, GlobalGluing, DescentCondition, ccg_*, MassIdentity, mass_decomposition_categorical, descended_level_zero).

## Ledger

SmoothAlgebra, FineLayers and OneParameter should be `internal` (reasons in PR 19478's body) once `docs/audits/lean-kg-coverage.json` is regenerated, because they have no entry yet. MagicLadder likewise.
