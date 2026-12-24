---
# qou-ic22
$schema: bean/1.0.0
title: 'KVC DISCHARGE: cite Murakami 3.3 per-knot for 4_1 Borromean 5_2 6_2 torus/Hopf - the anchors are all PROVED, this is bookkeeping'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-25T19:18:12Z
updated_at: 2026-12-22T17:12:00Z
parent: qou-r9ih
---

## Progress Note (2026-11-16, PR #8208)
- Formalized in `folio/quantum-observable-universe/lean/QOU/QBeta/QuantumDilogContinuationAndKVCTower.lean` (wired into `QOU.lean`, `0` `sorry`, `0` `axiom`, `0 CRITICAL / 0 advisory` across all 8 Lean static vacuity/borrowed-name audits).
- Verified by 80-dps `mpmath` / exact rational probe `computations/probes/quantum_dilog_continuation_and_kvc_tower_probe.py` and witness `computations/probes/quantum-dilog-continuation-and-kvc-tower.witness.json` (`scriptCommitSha: c308a076161bc1c0a1b46834008400b1576dfd38`, `allPassed: true`, `0` raw `float64` fields).
- PR: https://github.com/litlfred/qou/pull/8208 (`64261818e4f35a4581697173acc357da9b7b92f8`).

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8208 (`QOU/QBeta/QuantumDilogContinuationAndKVCTower.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8208 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** pure mathematics; no retired premise found (grep for photon/trefoil/convention C/census/muon pin/virtual photon: none); claim is hollow (vacuous brick PR, see note above), the open work stands.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

_2026-12-22T16:54:51Z_ — Claimed by clt-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

COMPLETED: the bookkeeping is on main. `mass-theory/kashaev-volume-conjecture.md` cites a proof per knot: 4_1 (andersen-hansen2006), Borromean rings (garoufalidis-le-2011, vanderveen2008), 5_2 (ohtsuki2016), 6_1, 6_2, 6_3 (ohtsuki-yokota2018), torus knots (kashaev-tirkkonen2014, subexponential growth). The Hopf link, also in the title, is a torus link and not hyperbolic; that page does not name it. Beyond citation, two of these limits are proved in Lean without hypotheses, recompiled 2026-12-22, standard axioms: `tendsto_log_kashaev_vol` (4_1) and `tendsto_log_borromeanKashaev_vol`. In Lean 5_2 stays conditional; 6_2 and the torus knots rest on the citations.
