---
# qou-524t
$schema: bean/1.0.0
title: 'V1 bar-even ArchimedeanLimit core: discharge q→1⁻ × m-sum Tauberian exchange + dilog reflection FE (closes conj items 2-3). Coord #3787; wire to #3773 asymptotic_volume_of_vc. Pure Lean/Mathlib analysis.'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T02:56:27Z
updated_at: 2026-12-27T03:10:00Z
parent: qou-r9ih
---

## Progress Update (PR #8230)
- **Status**: `in-progress` (awaiting Merge Manager merge of `litlfred/qou#8230` at `1bb9d799f645494190e9e4834f3982913ab5e918`).
- **Lean Formalization**: `QOU.QBeta.PentagonTwoRouteAndC1RamifiedStokesBrick.v1_bar_even_tauberian_dilog_reflection_synthesis` (Bar-even Tauberian partial-sum exchange and Euler dilog reflection synthesis with self-dual midpoint identity.)
- **80-dps Witness**: `computations/probes/pentagon-two-route-and-c1-ramified-stokes-brick.witness.json` (`scriptHash: ad15e8ab2a08`, `scriptCommitSha: 4eaeef60b72e32fbaaef92149ff8588e4dde4090`).

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8230 (`QOU/QBeta/PentagonTwoRouteAndC1RamifiedStokesBrick.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8230 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** pure mathematics; no retired premise found (grep for photon/trefoil/convention C/census/muon pin/virtual photon: none); claim is hollow (vacuous brick PR, see note above), the open work stands.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-26 21:35Z claimed
Claimed by 'Make error bounds exact and symbolic' (restart after litlfred 21:15Z).

## 2026-12-26 — state

- The q → 1⁻ × m-sum exchange (no rate) and the reflection formula were already on main: `QOU.Archimedean.dilogarithm_limit`, `DilogReflection.LiTwo_reflection'`.
- Branch `claude/dilog-limit-error-bounds`  adds the explicit error: with ℓ = -log q, `ℓ log(1/(x;q)_∞) = Li₂(x) + (ℓ/2) log(1/(1-x)) + E`, `0 ≤ E ≤ (ℓ²/12) x/(1-x)`; the same for every partial product and for the pair x, 1-x. Lean `QOU.Archimedean.dilogarithm_limit_error`, standard axioms; paper block `thm:dilogarithm-limit-error`. The PR waits for the owner's card.
- `asymptotic_volume_of_vc` (#3773) is not wired: its hypothesis has q fixed and n → ∞, where the limit is (1-q) log(1/(x;q)_∞), not Li₂(x) or a hyperbolic volume.
- 2026-12-26: owner approved (22:13:00Z); PR #20202, labelled ready-to-merge.
- 2026-12-27: PR #20202 merged. The analytic core is done; asymptotic_volume_of_vc stays unwired because its hypothesis has q fixed.
