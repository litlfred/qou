---
# qou-d8as
$schema: bean/1.0.0
title: 'Keystone: narrow conj:qdifference-kernel-prolongation-symbol (R(1,x) growth-prune + hyperkähler/twistor route)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T18:18:17Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-frv1
targets:
    - 'conj:qdifference-kernel-prolongation-symbol'
---

## Round 72 Progress (`litlfred/qou#8252`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/FigureEightAPolyPeriodAndTakataHolonomicBrick.lean` (`prolongation_symbol_growth_prune_and_degree_cap`)
- **Summary**: Proved quadratic prolongation symbol second forward difference `R(x + 2) - 2 * R(x + 1) + R(x) = 2 * r2` and degree-cap reduction `r2 = 0 -> R(x) = r0 + r1 * x`.
- **80-dps Probe & Witness**: `computations/probes/figure_eight_a_poly_period_and_takata_holonomic_brick_probe.py` -> `computations/probes/figure-eight-a-poly-period-and-takata-holonomic-brick.witness.json` (`scriptCommitSha: 5c4e30462ed53f77f251c4ddf47409b4459308ef`, PR head `f6277d470f462db4f8fd3f013f12ae4b9781d94b`)
- **PR**: https://github.com/litlfred/qou/pull/8252 (`status: in-progress` pending merge)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change. The latest note above points at batch PR #8252, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** APPLIES (conj:qdifference-kernel-prolongation-symbol, formal mathematics; owner-ungated 2026-07-11). No premise retired.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2027-01-01T16:55:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (epic qou-frv1 drain, Carl 2027-01-01 "drain open conjectures milestones"). Builds on open PR #21415 (5₂ and connected sums), does not duplicate it.

## 2027-01-01T17:30:00Z — drain verdict (thread "5₂ Kashaev: algebraic route and horn split", epic qou-frv1 drain; main 0745b2f493e)
**Re-scope: the keystone block is gone from main; the bean targets a dead label.** `conj:qdifference-kernel-prolongation-symbol` has no folio block on main. Its F3 split (2026-08-08) refuted the GGM/Stokes equivalence (Newton slopes {1/2,1/2} vs {−1,+1}, `newtonSlopes_c1_ne_ggm`), and the survivor is stated in `c1-ggm-bar-parity-faces`. The dead label is still cited by about 10 Lean module docstrings (e.g. `QOU/MassTheory/BindingScalarKernelParityExclusion.lean`, `C1KernelAsShiftSum.lean`, `BorelProperTimeMoment.lean`, `QCalculus/QDifferenceConfluentObstruction.lean`, `mass-habiro-plancherel/prolonged-periods-fixed-depth.lean`) and by the ts notes of four blocks. **Re-scoped task:** (a) a tooling/docs chore that repoints those references to `c1-ggm-bar-parity-faces` or marks them as a recycled label; (b) the one open mathematical remnant, whether the rank-2 binding recurrence's prolongation symbol is determined by the theta growth (BindingScalarKernelParityExclusion line ~77), which gets its own bean if anyone restates it. The R(1,x) growth-prune and the hyperkähler/twistor route have no live target.
