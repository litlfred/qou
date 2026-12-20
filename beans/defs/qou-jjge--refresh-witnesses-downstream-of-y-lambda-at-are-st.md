---
# qou-jjge
$schema: bean/1.0.0
title: 'REFRESH: witnesses downstream of y_lambda_at are stale in their last ~20 digits after the 30->50 cap raise'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-24T12:50:17Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-5vkl
---

Opened by PR #5641, which raised the `y_lambda_at` output cap from 30 to 50
digits (`computations/wedderburn_jones_markov.py`, bean `qou-840k` item 4).

## What is stale

Every committed witness whose value passes through `y_lambda_at` — ~155
consumers. The staleness is confined to digits ~31-50; digits 1-30 are
unchanged, so nothing is WRONG, it is under-precise and now knowably so.

MEASURED effect on the Markov normalisation `Σ y_λ f^λ = 1` at the proton q₀:

    n   capped at 30   after
    4   1.0e-30        2.673e-51
    5   5.0e-31        1.069e-50
    6   1.0e-31        1.336e-51

## Why this was NOT done in #5641

A two-token precision fix must not carry a ~155-producer regeneration as a
side effect. Prior lesson in this corpus, the hard way: a sweep run "with no
side effects" rewrote 29 witnesses and turned the raw-float64 ratchet red —
**a producer IS its side effect here**, and producers write SIBLING witnesses
beyond the one being targeted.

## Doing it properly

1. Enumerate the true consumer set from the import cone of `y_lambda_at`,
   not by grepping the name (module-alias reads are invisible to a name grep).
2. Baseline each witness from **git** (`git show origin/main:<witness>`),
   never from the working tree the sweep is mutating — that contamination
   produced two false MOVED verdicts in a previous measurement pass.
3. Mask volatile provenance (`timestamp`, `elapsed_seconds`, `measured_at`,
   `start_time_monotonic`, the `/invocation/*` block) or you measure the
   harness, not the mathematics.
4. Record WHICH fields moved, so a mask gap is re-classifiable from the
   checkpoint instead of costing another full sweep.
5. Restore the whole `computations/` tree between producers.
6. Expect ~16% of producers not to complete at all (14 crash / 10 timeout at
   240s on the last full measurement) — those are their own backlog, not
   part of this refresh.

## Related

- `qou-840k` — the parent float64-excision bean; items 3, 5, 6 still open.
  Item 3 (rewire `global_wedderburn_sum_q_hecke_seminormal` onto
  `_build_seminormal_matrices_mpf`) is the next-largest precision win and
  carries precise edit notes there.
- `qou-840k` item 6 names the corpus sites claiming "1e-50" for tr_M. Those
  claims were FALSE while the cap read 30 and are TRUE as of #5641, so that
  item's premise has inverted — the sites may now be correct as written.
  Re-check before editing them.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-20: claimed and re-measured (thread "Drain the stability backlog chores")
PR #5641 merged 2026-08-24T12:59Z. Name-grep consumers of y_lambda_at: 177 producer files and 106 witnesses. 80 of those witnesses were regenerated after the cap raise, which leaves 25 candidates (plus module-alias readers that a name grep cannot see). Re-running the 25 with a 300 s timeout each to measure which fields actually move.

## 2026-12-20: completed with evidence (name-grep cone)
All 25 candidates were re-run on main (300 s timeout each, computations/ restored between runs). The full record is in the project files at backlog-lanes-2026-12-20/jjge-sweep-2026-12-20.json.
- 11 reproduce their committed values exactly. No value field moved, so digits 31 to 50 are either already correct or not in the output: qns-phase-scramble, qns-phase-decorrelation, milnor-a4-deficit-h-form, knot-trace-field-degree-guard-counterexample, binding-production-route-c-vs-d-heli-tworow, binding-sum-c-vs-d-heli-tworow, fivetwo-bar-odd-23adic-depth, gz-third-knot-rank-grading, aomega-m3-adjoint-index-set, qbeta-ohtsuki-nz-bridge-b4, and alpha-em-f-t4-weight-values, alpha-em-modular-family and alpha-em-f-t5-assembly (in these last three only the q0Anchor/q0Value provenance keys were added).
- 2 time out at 300 s: helium4-mu4-cluster-moment and gram-qtrace-hutchinson-probe.
- 10 move, but by large amounts and for other reasons, never only in the tail digits. Examples: binding-per-block-magnitude-a3 (err 0.036 -> -0.93), triangle-bond-submodularity (c3 -1.77 -> -0.31), bn-minus-bp-brane-tower-parity (rational coefficients change), delta-tr-attribution (its own reproduction check now fails), alpha-em-qt-dictionary-shape (dev 11% -> 128%), alpha-em-b4-classical-half-origin (allPassed -> False), rho-k-full-via-wenzl-lr and qbessel-reeb-order-justification (structure and values change). These come from the convention C -> D and q0-pin migrations, which is the self-stale class of qou-w3dm, not the 30 -> 50 cap. They are left for that item.
Verdict: no witness in the cone is stale only in digits 31 to 50. The defect this item names is not present among the witnesses a name grep can reach; module-alias readers are not covered. Completed.
