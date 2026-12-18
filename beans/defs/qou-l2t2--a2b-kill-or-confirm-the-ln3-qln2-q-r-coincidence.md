---
# qou-l2t2
$schema: bean/1.0.0
title: 'A2b: kill-or-confirm the ln[3]_q/ln[2]_q ~ r* coincidence'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T08:37:48Z
updated_at: 2026-12-15T15:55:17Z
parent: qou-v2om
blocked_by:
    - qou-fvzm
---

1.5871 vs r*=1.5852 (0.12%). **ROAST (fatal as stated):** the ratio used SYMMETRIC q-integers by my convenience, NOT derived. The unsymmetrized convention gives 1.6159 (2% miss). So the 0.12% depends entirely on an arbitrary convention choice = shape-probing, which the repo bans. Any probe MUST derive the normalization factor from the Markov moves FIRST, then evaluate -- never select the convention afterwards. Also the q-correction moves the WRONG way: classical log_2 3 (1.58496) fits r* 8x better than the q-deformed ratio, which is backwards if the mechanism were real. Build the probe to KILL this.

## Round 89 Progress (`litlfred/qou#8334`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/QuantumIntegerRatioAndLevelTwoStokesBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all directory-mode static audits).
- **80-dps Probe & Witness**: `computations/probes/quantum_integer_ratio_and_level_two_stokes_brick_probe.py` & `computations/probes/quantum-integer-ratio-and-level-two-stokes-brick.witness.json` (`scriptCommitSha = 4d6630423af48b31069a83d2407a32bd592eec79`, HEAD `c9d68807b57ef2cf531ca6340ce9802c12bf8d5d`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8334, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-A handoff 2026-12-15
Re-checked on main; still open. Ranked and handed to the binding threads; see /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/binding-handoff.md.


## 2026-12-15: killed (thread 'Pinpoint outstanding decay, binding and mass errors')
At q₀ = 1.109978595642739: symmetric 1.5870788 (+0.12%), Gaussian 1.6159296 (+1.94%), log₂3 1.5849625 (−0.015%). Dead on three counts: (1) r* is itself built on the Gaussian bracket (Chevalley graded dimension, pinned in docs/audits/2026-08-01-mu3-target-robustness-audit.md Axis (b)); the consistent ratio misses by 1.9%; (2) that audit fixes r* only to ±8% ([1.50,1.71]), which contains all three values, so 0.12% carries no evidence; (3) the q-correction worsens the classical fit. The structural idea (Markov normalisation carries the extensive piece) is untouched. Note: /mnt/project-files/binding-handoff-2026-12-15/l2t2-log-ratio-coincidence-killed.md
