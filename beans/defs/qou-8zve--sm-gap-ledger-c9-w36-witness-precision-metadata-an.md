---
# qou-8zve
$schema: bean/1.0.0
title: 'SM gap (ledger C9): W36 witness precision metadata and provenance hash disagree'
status: completed
type: task
priority: low
tags:
    - sm-closure
created_at: 2026-12-13T12:23:39Z
updated_at: 2026-12-13T12:45:00Z
parent: qou-4iop
---

## Gap
W36 witness records compute_dps 70/output_dps 60 in precisionMetadata but work_dps 95/out_dps 85 in parameters; ACCURACY.md hash 3189d4c85e9b differs from scriptHash b5f22c052faf.

## Lean class / file
SM-36 witness (W36)

## What would discharge it
Re-run the producer under the precision gates and regenerate ACCURACY.md provenance. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14055 §7 C9. Epic qou-4iop, milestone qou-htfv.

## 2026-12-13 — diagnosis (thread "Fix SM bookkeeping beans"), measured on main d465bb0cfd
- **Hash half: not a defect.** ACCURACY.md's provenance column is the SHA-256[:12] of the witness FILE (`_sha12_and_json`, `scripts/generate-accuracy-scorecard.py:671`); `sha256sum computations/standard_model/sm-completeness-and-obstructions.witness.json` = `3189d4c85e9b`, matching. `scriptHash b5f22c052faf` is the hash of the PRODUCER. Two different objects, both correct; nothing to regenerate.
- **Precision half: real, and a CLASS defect in `qou_substrate.witness.WitnessBuilder`.** `precisionMetadata` is filled from the module constants `COMPUTE_DPS / OUTPUT_DPS` (`tools/qou-substrate/python/qou_substrate/witness.py:859-867`), not from the live `mp.mp.dps`. The producer calls `set_compute_dps(95)` and serialises at 85, so the block records the package default 70/60 while `parameters` records the truth. Every producer that passes a non-default dps to `set_compute_dps` (the call appears in ~2745 files under computations/) gets the same wrong metadata. Numbers are unaffected: values are computed at 95 dps.
- **Fix (not done here; outside a wording-only PR):** stamp the live `mp.mp.dps` (and the producer's declared output dps) in WitnessBuilder, then re-run W36's producer. Re-running changes the witness file hash in ACCURACY.md, so it lands with a regenerated scorecard. Stays todo for that.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: witness. Verdict: open; card W (producer re-runs move digits). Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-15 — merged in PR #14880

https://github.com/litlfred/qou/pull/14880 (issue #14879). WitnessBuilder now records the live working precision and declared output precision. W36 was re-run with no data change, its precisionMetadata reads 95/85, and ACCURACY.md was regenerated.

## 2026-12-20 follow-up (thread "Drain the stability backlog chores")
PR #16082 merged: precisionMetadata caps output_dps at compute_dps and records output_dps_declared when capped, fixing the negative guard digits the 12-15 change caused on non-mpmath producers.
