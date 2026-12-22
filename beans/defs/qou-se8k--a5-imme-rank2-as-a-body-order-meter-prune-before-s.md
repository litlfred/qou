---
# qou-se8k
$schema: bean/1.0.0
title: 'A5: IMME rank<=2 as a body-order meter (prune before searching)'
status: todo
pr: 8327
branch: feat/qou-3lsb-3wxk-ebs6-se8k-wdij
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T08:37:43Z
updated_at: 2026-12-22T10:49:23Z
parent: qou-v2om
---

IMME M(T3)=a+b*T3+c*T3^2 is quadratic because 2-body charge-dependent interactions carry isospin rank<=2; a 3-body force generates rank 3. Measured d/a ~ 1e-7. **ROAST:** IMME constrains the CHARGE-DEPENDENT sector, but the missing extensive term is isoscalar by hypothesis -- so IMME may say nothing about it. Likely re-derives a known negative (option-e already excluded p/n-asymmetry candidates as the magnitude). Downgrade pending that check. Also rank<=2 assumes first-order perturbation theory; isospin mixing generates d too.


## Progress 2026-11-17 (lane-e925)

Formalized in Lean 4 (`v4.24.0`, zero `sorry`) under `QOU.MassTheory` (`AlphaClusterContactCeilingAndDOFCount.lean`, `ExpansionParameterMismatchAndIMMEIsoscalarBlindness.lean`, `NonMonotoneBorromeanWordAndDisjointBlockEpsilonProduct.lean`) and verified at 50 dps in `computations/probes/alpha_contact_expansion_hierarchy_imme_blindness_nonmonotone_block_probe.py` (`computations/probes/alpha-contact-expansion-hierarchy-imme-blindness-nonmonotone-block-probe.witness.json`, `allPassed = true`). Opened PR #8327 (`ready: 826901651d0315e3267e85bf8f3b7fc2527847c3`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8327, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

_2026-12-22T10:40:02Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open research idea, released.** No work on main since its batch PR was closed on 2026-11-20 (the Lean modules that PR named, e.g. `AlphaClusterContactCeilingAndDOFCount.lean`, are not on main). Nothing here is a chore; it needs a derivation or a preregistered probe, which is the owner's call. Listed on this lane's research card (binding front, parent `qou-v2om`).
Checked against qou `main` at `9f00384e0b`.
