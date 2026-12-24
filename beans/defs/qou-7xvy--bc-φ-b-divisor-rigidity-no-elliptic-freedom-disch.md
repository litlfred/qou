---
# qou-7xvy
$schema: bean/1.0.0
title: 'b/c: Φ_b divisor rigidity (no elliptic freedom) — discharge hr_entire via PhiBProd'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T03:14:45Z
updated_at: 2026-12-22T14:35:00Z
parent: qou-r9ih
---

INPUT 1 CLOSED (PR #4296, PhiBProdProductConvergence.lean): phiBProd meromorphic unconditionally on Im b²>0. Both routes (divisor hr_entire / boundedness hbdd) now reduce to the SAME sole open input: the Φ_b divisor-rigidity / state-integral growth estimate (Écalle–Borel contour integration) — a Mathlib infra gap (no contour-integration API). Ratio double-periodicity (ratio_ib/ibinv_periodic), period basis (exists_period_basis), localization (DoublyPeriodicBoundedLocalization), and the conditional assembly (PhiBProdUniquenessAssembly #4232) are all in place. Remaining = the growth estimate itself. See docs/audits/2026-07-25-faddeev-uniqueness-keystone-state.md.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-25 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Progress Update (PR #8230)
- **Status**: `in-progress` (awaiting Merge Manager merge of `litlfred/qou#8230` at `1bb9d799f645494190e9e4834f3982913ab5e918`).
- **Lean Formalization**: `QOU.QBeta.PentagonTwoRouteAndC1RamifiedStokesBrick.phi_b_prod_divisor_rigidity_exponential_elimination` (Divisor rigidity exponential elimination for doubly-periodic quadratic log ansatz across 0 -> w1 -> 2*w1.)
- **80-dps Witness**: `computations/probes/pentagon-two-route-and-c1-ramified-stokes-brick.witness.json` (`scriptHash: ad15e8ab2a08`, `scriptCommitSha: 4eaeef60b72e32fbaaef92149ff8588e4dde4090`).

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8230 (`QOU/QBeta/PentagonTwoRouteAndC1RamifiedStokesBrick.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8230 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** pure mathematics; no retired premise found (grep for photon/trefoil/convention C/census/muon pin/virtual photon: none); claim is hollow (vacuous brick PR, see note above), the open work stands.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

With the divisor as hypothesis, `hr_entire` is discharged for `phiBProd`: `phiBProd_uniqueUpToScalar_of_same_divisor` (branch `claude/project-thread-b1d7sm`, commit da1248c30b, waiting for the owner's card). It needs no contour-integration estimate. What is left for this bean is only to show that a given second solution, such as the state-integral form, has the same divisor or the growth bound.
