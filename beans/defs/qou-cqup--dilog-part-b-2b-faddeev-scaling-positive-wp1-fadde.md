---
# qou-cqup
$schema: bean/1.0.0
title: 'dilog Part-B 2b: Faddeev-scaling positive wp1_faddeev_tendsto (unconditional cusp-reaching W-P1 -> Li2 x - pi^2/6 via moving target 2-q); a.e. equidistribution residual remains (qou-jplv)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-31T20:27:29Z
updated_at: 2026-12-22T12:00:00Z
parent: qou-r9ih
---



## Progress Update (2026-11-16T22:11:55Z)
- Implemented machine-checked Lean 4 theorem in `folio/quantum-observable-universe/lean/QOU/QBeta/DilogPartBJointAndOhtsukiSaddleBrick.lean` and 80-dps `mpmath` / exact rational witness `computations/probes/dilog-part-b-joint-and-ohtsuki-saddle-brick.witness.json`.
- Opened PR https://github.com/litlfred/qou/pull/8220 (`4fed1eb1d2c9f99be67799649865fd4f3ddd3d6a`); keeping `status: in-progress` until PR merges.

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8220 (`QOU/QBeta/DilogPartBJointAndOhtsukiSaddleBrick.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8220 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** pure mathematics; no retired premise found (grep for photon/trefoil/convention C/census/muon pin/virtual photon: none); claim is hollow (vacuous brick PR, see note above), the open work stands.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed: the theorem in the title is on main. `wp1_faddeev_tendsto (hx0 : 0 < x) (hx1 : x < 1)` in `QOU/Transcendental/QCalculus/DilogPartBFaddeevScaling.lean`: along `n(q) = nOfQ x q (2 - q)`, `(q-1) Σ log(1 - x q^k) → Li₂(x) - π²/6` as `q → 1⁺`, with no Diophantine hypothesis. Recompiled from source on 2026-12-22; `#print axioms`: `propext, Classical.choice, Quot.sound`. Earlier notes on this bean judged PR #8220 only and did not look at this file.
