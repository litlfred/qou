---
# qou-icx5
$schema: bean/1.0.0
title: Dilog Part-B cusp cancellation — reg_n(x;q) -> Li2(x)-pi^2/3 (uniform iπ-tower + linear-pole)
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T03:17:08Z
updated_at: 2026-12-22T22:31:00Z
parent: qou-r9ih
---


Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: dilog Part-B cusp cancellation — reg_n(x;q) -> Li2(x)-pi^2/3 (uniform iπ-tower + linear-pole)

## Progress Update (PR #8233)
- **Status**: `in-progress` (awaiting Merge Manager merge of `litlfred/qou#8233` at `0df1f54777395f7641371a1bd56d61fa352927af`).
- **Lean Formalization**: `QOU.QBeta.DilogCuspCancellationAndBorelProperTimeBrick.dilog_part_b_cusp_linear_pole_and_pi_sq_third_cancellation` (Part-B cusp linear-pole counterterm cancellation reg_n = Li2(x) - pi^2/3 + R_n and exact remainder error identity.)
- **80-dps Witness**: `computations/probes/dilog-cusp-cancellation-and-borel-proper-time-brick.witness.json` (`scriptHash: 3bb3c88effd9`, `scriptCommitSha: 162d2914798b1189f0082f4e029eb8fed83ca8ee`).

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8233 (`QOU/QBeta/DilogCuspCancellationAndBorelProperTimeBrick.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8233 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** pure mathematics; no retired premise found (grep for photon/trefoil/convention C/census/muon pin/virtual photon: none); claim is hollow (vacuous brick PR, see note above), the open work stands.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T16:23:46Z_ — Claimed by clt-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PROVED in Lean, not yet in a PR (patches `dilog-branch-point-limit.patch`, `dilog-limit-theorem.patch` in /mnt/project-files/open-conjectures-lane/). `regLog_limit` (`QOU/Transcendental/MassTheory/DilogPartBOffResonance.lean`): for 0 < x < 1, q -> 1+, n(q-1) -> infinity, (1-q) log Φ_n(x;q) less the pole log(xq^k) and the phase iπ of each negative factor tends to Li2(x) - π²/3, uniformly over the q with |1 - xq^k| >= η(q-1). This is the limit of the product itself. The assembly already on main (`tendsto_partB_total_joint_of_no_resonance`, `ae_partB_total_tendsto`) used the tail Σ log(1-q^-j), which is the negative half only when the crossing falls exactly on a power of q; its docstring says the reindexing was left out. `exists_offResonance` shows such q accumulate at 1. Without a distance condition the statement is false (`not_tendsto_boundary_zero`). Owner card posted 2026-12-22; complete on merge.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner approved (card tap 17:51:27Z 2026-12-22, "Open it, make it a theorem"). The PR is prepared (patch: /mnt/project-files/open-conjectures-lane/pr2-dilogarithm-theorem.patch) and opens when #17444 merges, because both use the same branch. Complete this bean when it merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17630 open (issue #17545), owner approved; complete when it merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed: PR #17630 merged 2026-12-22T22:20Z (merge commit 5de19e5b9c).
