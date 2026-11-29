---
# rtkb
title: 'RT-3: Kirby calculus (surgery presentation + Kirby-move invariance of the RT sum)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T09:20:00Z
updated_at: 2026-11-29T10:24:06Z
parent: qou-o9ge
---

Parent: rtep. TIER: RESEARCH WALL (3-manifold topology, essentially absent from Mathlib). The RT
3-manifold invariant τ(M) = Kirby-colored sum over a surgery link, WELL-DEFINED because it is
invariant under the two Kirby moves (handle slide K1, blow-up/stabilization K2). Needs: surgery
presentation of 3-manifolds, the Kirby-move equivalence, and the invariance proof (uses the Kirby
color ω=Σ d_λ λ and the modular S,T relations). Mathlib has neither 3-manifolds nor Kirby calculus.
This is the deepest input (RT) — the piece that makes the surgery sum a manifold invariant. HONEST:
not achievable without first building a large 3-manifold-topology library. Candidate to cite
(Reshetikhin-Turaev 1991; Turaev 1994) rather than formalize. Owner decision needed on ambition.

- Round 80 (`lane-e667`): Formalized `bwrt`, `bwse`, `rtkb`, `rtqd`, `rtrb` in `QOU.Foundations.CategoricalQuantumDimensionVacuumRowModularPartitionSumSurgerySlideInvariancePivotalDualTraceRibbonBalancing` with 80-dps `mpmath` 2-commit witness stamp (`9665213be334ca01449913d997dcaa05341cba29` -> `bbf00cfbf597a3ca40051aee20f1eda6cf87da89`, `scriptHash=7b699b4f4747b371a7a9fb79fd09f0b495a31a2b2d536d50c421ec2b24457967`) in PR `litlfred/qou#8433` (`status: in-progress`).

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: NEEDS-OWNER.** Ambition question unchanged: build 3-manifold surgery + Kirby calculus or cite RT/Turaev. The 2026-11-21 ruling (knot theory built in Lean down to PL topology) covers knots, not Kirby calculus on 3-manifolds, so it does not settle this.

The 'Round N (lane-e667)' notes above cite batch PRs that are not merged (#8283, #8298 closed unmerged; #8300, #8382, #8409, #8433, #8437, #8487 open, part of the W4 batch triage, PR #8531) and whose modules are not on main, so they are not evidence of progress.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
