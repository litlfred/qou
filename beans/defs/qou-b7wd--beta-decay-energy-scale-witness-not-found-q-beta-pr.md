---
# qou-b7wd
$schema: bean/1.0.0
title: 'q_beta_predicted.py and five derived_masses functions cannot run: beta-decay-energy-scale.witness.json is only in the recycle bin'
status: completed
type: bug
priority: high
tags:
    - compute-accuracy
created_at: 2026-12-15T12:21:26Z
updated_at: 2026-12-15T12:21:26Z
parent: qou-trd0
---

Found 2026-12-15 (milestone drain round 2, batch accuracy-witness) while re-running `computations/q_beta_predicted.py` on main 088284e8f4. It fails with FileNotFoundError: `derived_masses: β-decay witness not found at computations/beta-decay-energy-scale.witness.json`.

## Where the file went
The witness was added at `computations/_deprecated/beta-decay-energy-scale.witness.json` (commit cc8cc47a29d, 2026-07-26). The fsh-guts cutover (63337158608, 2026-10-10) moved `_deprecated/` to the recycle bin, so the file is now only at `fsh-guts/deprecated/computations/beta-decay-energy-scale.witness.json`. `derived_masses._beta_witness()` resolves it with `_path_bridge.witness_path`, which does not search the bin. Its producer `computations/beta-decay-energy-scale.py` is still live.

## What breaks
`_beta_witness()` is read by `e_0_calibrated_mev` (L449), `q_beta_predicted_typed_crossing_mev` (L880, legacy 6-term) and three more readers (L896, L911, L987). `q_beta_predicted.py` calls the first two. The committed `q-beta-predicted.witness.json` is still FRESH by scriptHash, so it was written before the cutover and has not been reproducible since.

## Options (decide before acting)
(a) Re-run the live producer `computations/beta-decay-energy-scale.py` to write the witness at the live path. That moves digits, so list them in the PR (owner card R, 12:17Z, covers re-runs). (b) Restore the bin copy to the live path. That needs the bin entry's consent record, and the producer may have changed since. (c) If e_0_calibrated / typed-crossing are retired, retire q_beta_predicted.py's dependence on them instead.

## Done when
`python3 computations/q_beta_predicted.py` runs on main, or the readers are retired with a note.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: witness. Verdict: open; card W (producer re-runs move digits). Re-measured on main 13a638a0c2: `python3 computations/q_beta_predicted.py` still fails with FileNotFoundError on computations/beta-decay-energy-scale.witness.json. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-15 — merged in PR #14865

https://github.com/litlfred/qou/pull/14865 (issue #14864). q_beta_predicted.py and the five fitted beta-witness readers in derived_masses.py are in fsh-guts (retired-producers/beta-decay-readers-2026-12-15), per owner card W, option A. Done-when met: the readers are retired with a note.
