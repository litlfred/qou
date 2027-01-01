---
# qou-3jgd
$schema: bean/1.0.0
title: '2A: Borel singularity = period of A-polynomial for 4_1'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-30T01:05:37Z
updated_at: 2026-12-28T05:35:43Z
parent: c7vs
---

## Round 72 Progress (`litlfred/qou#8252`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/FigureEightAPolyPeriodAndTakataHolonomicBrick.lean` (`figure_eight_a_poly_discriminant_and_amphicheiral_recip`)
- **Summary**: Proved parabolic cusp factorization `figureEightAPoly 1 L = (L + 1)^2`, double root `figureEightAPoly 1 (-1) = 0`, and amphicheiral Borel period cancellation `omega_plus + (-omega_plus) = 0`.
- **80-dps Probe & Witness**: `computations/probes/figure_eight_a_poly_period_and_takata_holonomic_brick_probe.py` -> `computations/probes/figure-eight-a-poly-period-and-takata-holonomic-brick.witness.json` (`scriptCommitSha: 5c4e30462ed53f77f251c4ddf47409b4459308ef`, PR head `f6277d470f462db4f8fd3f013f12ae4b9781d94b`)
- **PR**: https://github.com/litlfred/qou/pull/8252 (`status: in-progress` pending merge)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change; open. The latest note above points at batch PR #8252, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** Formal mathematics (volume conjecture, Lean hyperbolic/AJ infrastructure, Mathlib gaps). Checked its premises against owner-rulings.md on main: it uses none of the retired ones (σ₀σ₁ photon, trefoil electron, convention C, z = 1 Q_β base, census selection, absolute mass, muon pin A, substrate-q₀ derivation, virtual photons, SM quark charges). Today's rulings (strand colour states, b = −qX on colour singlets with flavour trace values unchanged, convention D on the baryon sector, photon kept with fixed constant 1) do not reach knot-complement geometry. Its batch-PR notes (Nov 16–18 Round PRs) are all still open and unmerged as of 2026-11-22.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-27 21:48Z partly proved (litlfred/qou#21009 merged)
Proved in Lean:
- Vol(4₁) is the integral of log|L| along a path on the A-polynomial curve.
- The gap between the two critical values of the potential is 2i times that integral.

Still open, kept on this bean:
- the Borel transform continues holomorphically up to that gap;
- it is singular there;
- the Stokes constant 3.

Details are in §4 and §5 of docs/audits/2026-12-07-41-borel-singularity-derivation.md. Claim released.



## 2026-12-28 00:47Z claimed
Claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE) for the three open steps.

## 2026-12-28 claimed (thread "Clear stalled milestone items, part 1", issue litlfred/qou#21098)
Working on the three open steps: continuation up to the gap, singularity, Stokes constant 3. Route: J_m(tau) = state integral at shift m/b, b^2 = tau. J_1 + J_-1 = J_0 (difference equation); the lateral sums are J_0 + J_-1 and J_0 + J_1, and they add to 3 J_0. Then a Cauchy integral over three sectors. Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-28 02:25Z: the Lean proof is complete on branch claude/figure-eight-borel-2026-12-28 (issue #21098): figureEight_borel_singularity. Borel transform converges for |zeta| < V/pi, pole plus logarithm at V/pi, Stokes constant 3, leading coefficient 3^(-1/4). Checks and paper text next. https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

PR #21151 opened and handed to the merge thread at head e42159ab53 (owner card 2026-12-28 03:07Z). Lean figureEight_borel_singularity, paper thm:figure-eight-borel-singularity. Close when merged.

Merged as PR #21151 (2026-12-28). Evidence: QOU.QCalculus.FigureEightResurgence.figureEight_borel_singularity, standard axioms only; paper thm:figure-eight-borel-singularity; audit note section 6. Not covered: further singularities, GGM Conjecture 10 in full, 5_2.



## 2026-12-28 05:36Z: litlfred/qou#21151 merged
The first Borel singularity of the figure-eight knot and its Stokes constant 3 are proved in full in Lean. Closed.
