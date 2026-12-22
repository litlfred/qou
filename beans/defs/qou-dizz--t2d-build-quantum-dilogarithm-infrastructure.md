---
# qou-dizz
$schema: bean/1.0.0
title: 'T2D: Build quantum dilogarithm infrastructure'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-03T15:06:35Z
updated_at: 2026-12-22T17:24:00Z
parent: qou-r9ih
---

## Progress Note (2026-11-16, PR #8210)
- Formalized in `folio/quantum-observable-universe/lean/QOU/QBeta/CompactQuantumDilogAndSaddleOffset.lean` (wired into `QOU.lean`, `0` `sorry`, `0` `axiom`, `0 CRITICAL / 0 advisory` across all 8 Lean static vacuity/borrowed-name audits).
- Verified by 80-dps `mpmath` / exact rational probe `computations/probes/compact_quantum_dilog_and_saddle_offset_probe.py` and witness `computations/probes/compact-quantum-dilog-and-saddle-offset.witness.json` (`scriptCommitSha: 4755c87e9f5eee61dab667d125dbf7cba1a93d8b`, `allPassed: true`, `0` raw `float64` fields).
- PR: https://github.com/litlfred/qou/pull/8210 (`539652a881d79d302fbe60283d4f961bd748a742`).

## 2026-11-22 — wave-2 review of the claiming PR (thread "Work dilogarithm and Bloch beans")

The claim on this bean comes from PR #8210 (`QOU/QBeta/CompactQuantumDilogAndSaddleOffset.lean`, opened 2026-11-16/17, still open, `mergeable_state: dirty`). I read every theorem in that file. Each one is an identity in scalar variables over `ℚ` or `ℝ` (`ring` / `linarith` / `field_simp`), and where the bean's claim appears it appears as a hypothesis (for example `#8224` proves `A_ω = 3` from the hypothesis `a_omega_phi = 3`). No theorem touches the bean's actual objects (no `LiTwo`, `blochD`, `Φ_b`, state integral, measure or limit). **So PR #8210 does not discharge this bean.** The W4 triage (PR #8531, `docs/coordination/2026-11-20-batch-pr-triage.md` on that branch) listed it as NEEDS-REWORK for conflicts only, because its scan deliberately does not flag real- or rational-typed one-liners.

Status left unchanged: resetting the claim and closing the PR are the owner's call, and the recommendation went to the coordinator. The work this bean describes is still open, as stated above this note.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** pure mathematics; no retired premise found (grep for photon/trefoil/convention C/census/muon pin/virtual photon: none); claim is hollow (vacuous brick PR, see note above), the open work stands.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T17:21:55Z_ — Claimed by clt-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

COMPLETED: the infrastructure is on main. On main, recompiled from source 2026-12-22, standard axioms: for q > 1 the product Φ_q(z) = ∏_{k>=1} (1 - q^-k z)^-1 converges and is nonzero for |z| < q (`quantumDilog_multipliable`, `quantumDilog_converges_ne_zero`), and satisfies (1-z) Φ_q(qz) = Φ_q(z) for |z| < 1 (`quantumDilog_functional_eq`, `QOU/Transcendental/MassTheory/PhiQConvergence.lean`; its docstring says it could not be checked in a sandbox, it now has been). Noncompact side: `phiBProd` satisfies both Faddeev shift equations and is unique up to a scalar among functions with the same divisor (`phiBProd_uniqueUpToScalar_of_same_divisor`, PR #17306). The classical limit of log Φ_n is proved in every regime and waits on an owner card (qou-icx5, qou-03lh).
