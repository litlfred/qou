---
# qou-kn46
$schema: bean/1.0.0
title: raw-float64 ratchet baseline is calibrated on STALE witnesses, so a refresh reads as a regression
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-24T07:39:37Z
updated_at: 2026-12-20T11:53:00Z
parent: qou-9nnz
---

MEASURED on branch claude/q0-anchor-flip-tranche-2026-08-19, 2026-08-24.

## What happened

The q0 migration re-ran ~150 producers. The raw-float64 ratchet went RED:

    NEW dirty witnesses            : 0
    REGRESSED (count increased)    : 5

All five were attributed to this branch (`git diff origin/main HEAD -- <w>`
showed CHANGED-HERE for each). But **none of the five producers changed on
this branch** -- `git diff --quiet origin/main HEAD -- <producer>` was clean
for all five.

## The actual cause

main's committed witnesses were written by OLDER producer versions. The
current producers emit more float64 fields than the committed witnesses
record. So the baseline, which is computed from the committed witnesses,
is calibrated **below the producers' true output**.

Consequence: the ratchet under-reports the real backlog, and it bills the
first agent to re-run a stale producer for a defect that has been sitting
in main's producer the whole time. This is the mirror image of qou-qrsp
(baseline drains while the producer defect stays); here the baseline is
*low* and a truthful refresh reads as a regression.

## Second finding: the detector cannot distinguish exact-int-as-float

Every one of the 63 "gained" fields was an exact integer whose JSON type
flipped, with ZERO precision change:

    0 -> 0.0    (toffoli conclusions/classical_limit_q_equals_1/Phi)
    0 -> -0.0   (sublemma value_im -- signed-zero artifact)
    1 -> 1.0    (t35 unknot_markov_trace; toffoli gram_matrix_at_q0[0][0])
    2 -> 2.0    (six-term S_lambda for D  -- this is A=2, a nucleon count)
    4 -> 4.0    (six-term S_lambda for He4 -- A=4)
    6 -> 6.0    (nv factor_value, 3! = |S_3|)
    5730 -> 5730.0 (t35 C-14 half-life in years)

`witness_raw_float64_audit.py` counts `isinstance(x, float)`, which is
correct as far as it goes -- `0.0` IS a float64 in the witness -- but it
cannot tell a leaked float64 computation from an exact integer that
happened to be serialized with a decimal point. Both are equally red.

## Suggested fixes

1. **Baseline**: regenerate it from a fresh producer sweep rather than from
   the committed witnesses, or record per-file the producer sha the count
   was measured at, so a refresh-driven delta is distinguishable from a
   genuine leak. (See the witness_staleness_triage.py precedent in AGENTS.md
   -- same class of problem, same fix shape.)
2. **Detector**: annotate fields where `float(x).is_integer()` separately
   from genuinely-fractional float64. That does NOT excuse them (an exact
   integer should still be serialized as an int), but it turns a red
   "precision regression" into an accurate "exactness regression", which
   is a different and much cheaper fix.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8357, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.

## Re-measure 2026-12-19 (Get length from unit epsilon thread)

Ran `python3 computations/witness_raw_float64_audit.py --strict --no-write` on current main.

- Second finding (exact-int-as-float) is RESOLVED in the detector: `_exact_integral_pair` and the integral-valued-float reclassification (246,959 fields in 613 witnesses) now report these separately and do not count them as precision findings. Nothing left to do on suggested fix 2.
- First finding (baseline calibrated below true producer output) is NOT re-measured: it needs a producer re-run sweep (~760 witnesses), and a re-run here has a weaker environment (no pyhecke_native, mpmath 1.3.0), so the result would not be comparable. Today: 760 baseline files / 15,118 fields, REGRESSED 0, NEW dirty 2 (`benchmarks/kratzer-zf3c.witness.json` 21 fields, `probes/n12_bring_exact/bring-123-completeness.witness.json` 2 fields), both from other recent threads, not from a stale-producer refresh.
- Suggested fix 1 (record the producer sha per baseline file so a refresh delta is distinguishable) is still unimplemented. Stays todo; needs the full-environment sweep.

## 2026-12-20 fix 1 up (tooling lane, session https://claude.ai/code/session_01Qmmkt4tjYwXRkDpmxdQaM7)
qou PR 16094 (issue 16093): the baseline records `producerHashes` (backfilled 707/747, no count changed), and each REGRESSED line says whether its witness came from the baseline's producer or from a re-run. The gate verdict is unchanged. With both fixes in, close this bean when 16094 merges. A full-environment producer sweep is not needed for the bean any more.

## 2026-12-20 closed
PR 16094 merged 2026-12-20T11:51Z (fix 1). Fix 2 had already landed (integral-float reclassification).
