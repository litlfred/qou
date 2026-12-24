---
# qou-li27
$schema: bean/1.0.0
title: Magnus branching-tower step-4 engine (transfer-matrix contraction on mpfr)
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T17:41:57Z
updated_at: 2026-12-22T11:24:28Z
parent: qou-v2om
---

Tower steps 1-3 validated + merged (#6183): branching H_n->H_{n-1} faithful, bond p(3(A-1)) sub-exp, germ/link locality O(1), sigma_g & A_g single-level-local MPOs. Step 4 = the doubled-Bratteli weighted-trace contraction Sigma_lambda y_lambda tr(rho_lambda Omega2_lambda) over the shape-bond, gated vs flat-sparse A=3/A=4. Build on gmpy2.mpfr (#6273, 3.8x) and bake in S_Z x S_N / S3 block symmetries (identical nucleon tensors computed once). This is what reaches A>>4.

## Round 89 Progress (`litlfred/qou#8334`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/QuantumIntegerRatioAndLevelTwoStokesBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all directory-mode static audits).
- **80-dps Probe & Witness**: `computations/probes/quantum_integer_ratio_and_level_two_stokes_brick_probe.py` & `computations/probes/quantum-integer-ratio-and-level-two-stokes-brick.witness.json` (`scriptCommitSha = 4d6630423af48b31069a83d2407a32bd592eec79`, HEAD `c9d68807b57ef2cf531ca6340ce9802c12bf8d5d`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8334, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

_2026-12-22T11:10:47Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open, released.** No work on main since its last recorded section; what remains is a derivation, a re-scope of content, or a new probe, which needs the owner's pick under the ask-before-changing rule. The owner's lane card (2026-12-22, "Fix the three defects, keep rest") keeps research beans open with a note.
Checked against qou `main` at `7411057e3e`.
