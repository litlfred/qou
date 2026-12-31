---
# qou-7jok
$schema: bean/1.0.0
title: 'Build the JOINT graded tower over 4_1/5_2/B_3 from the Ohtsuki expansions (OhtsukiTowerBarParity.lean) and test for a negative-grade annihilator; kappa_n in Q(sqrt3)*pi^ceil(n/2) so conditions are arithmetic. Blockers: V_0 is COMPLEX volume (Vol + i*CS); each knot expands at its own root of unity'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T23:10:28Z
updated_at: 2026-12-31T15:36:17Z
parent: qou-10v9
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-10 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-16 — Round 46 execution (`Q-10V9-4 = 1`, PR `litlfred/qou#8144`, commit `8fecf0a5bc64b5831742a0515ad6f634a0202925`)

- **Probe & Witness:** `computations/qbeta/joint_ohtsuki_graded_tower_annihilator_probe.py` & `computations/qbeta/joint-ohtsuki-graded-tower-annihilator.witness.json` (60 dps `mpmath` + exact number-field arithmetic, 0 float64 leaks).
- **Lean 4 Formalization:** `folio/quantum-observable-universe/lean/QOU/QBeta/JointOhtsukiGradedTower.lean` (wired into `folio/quantum-observable-universe/lean/QOU.lean`, `0` `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`):
  - **Blocker 1 (`chiral_grade0_parity_blocker`):** $\mathrm{CS}_0(4_1) = \mathrm{CS}_0(\mathbb{B}_3) = 0$ by amphicheirality whereas chiral $5_2$ has $\mathrm{CS}_0(5_2) = -3.0241283765\dots \neq 0$, so annihilating the joint grade-$0$ imaginary part forces $\alpha_{5_2} = 0$.
  - **Blocker 2 (`fiveTwo_cubic_mod2_no_root`, `trace_field_discriminants_pairwise_distinct`, `rational_rung12_det_ne_zero`, `amphicheiral_two_rung_annihilator_trivial`, `joint_three_complement_annihilator_trivial`, `single_rung_q_linear_indep_annihilator_trivial`):** Proves $\mathbb{F}_2$ irreducibility of $y^3 - 2y^2 + 3y - 1$ for $K_{5_2}$ (discriminant $-23$), pairwise distinctness of field discriminants $(-3, -23, -4)$, and triviality $(\alpha_{4_1}, \alpha_{5_2}, \alpha_{\mathbb{B}_3}) = (0, 0, 0)$ of both the 3-complement real grade annihilator ($\det M_{\mathrm{joint}} = -0.7783984096\dots \neq 0$) and the single-rung $\mathbb{Q}$-linear-independence annihilator.



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.

_2026-12-22T11:37:14Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open, released.** No work on main since its last recorded section; what remains is a derivation, a content re-scope or a new probe, which needs the owner's pick (ask-before-changing). Kept open on the owner's lane card (2026-12-22, "Fix the three defects, keep rest").
Checked against qou `main` at `6395eb2455`.

## 2026-12-31T15:36:17Z — closed against main (swarm qou-sw31, mass-tower lane; session https://claude.ai/code/session_01EucfRosd83tRSqn9uD9X2X)

**Completed: the test was run and gives no annihilator.** Evidence: main `2472d11a6f` (merge of #21141, 2026-12-27) carries `folio/quantum-observable-universe/lean/QOU/Nuclear/JointOhtsukiGradedTower.lean` (sorry-free) with the joint graded tower over 4_1 / 5_2 / B_3 and `joint_three_complement_annihilator_trivial` / `single_rung_q_linear_indep_annihilator_trivial`: under amphicheirality of 4_1 and B_3, chirality of 5_2 (CS₀ ≠ 0), a nonzero grade-0/grade-1 determinant on (4_1, B_3), and ℚ-linear independence of the field prefactors, the only annihilating triple is (0, 0, 0). Probe and witness: `computations/qbeta/joint_ohtsuki_graded_tower_annihilator_probe.py`.

Scope, stated so it is not over-read: the theorems are conditional on those hypotheses; the knot values (CS₀(5_2) = −3.024…, det = −0.778…, the linear-independence premise) are not instantiated in Lean. Not pursued further because the consumer is gone: the fitted Q_β c₃..c₁₀ ladder this tower was meant to feed was retired to the Recycle Bin (#20378, #20411, #20431), and "mass is not a volume" (#20716, #20925, #20963, #20971, #21104) removes any reading of the complex-volume tower as a mass term. The tower stays as mathematics.
