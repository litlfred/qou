---
# qou-hytc
$schema: bean/1.0.0
title: 64 COMPUTED assertion tolerances are still raw float64 — a producer fix, not a serialization one
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-28T19:42:44Z
updated_at: 2026-12-22T21:30:15Z
parent: qou-9nnz
---

Left open deliberately by PR #5910, which drained the other 1232.

## What is left

Of the 1296 raw-float64 `.assertions[].tolerance` fields on `main` at
`60f0937d15`, 1232 were DECLARED literals and are now serialised as such.
The remaining **64 are COMPUTED** — most likely an error budget scaled off
the expected value:

    1025.6028557082007   13221.970394462982   0.0222456607
    130.70734000000002   1.3050938107994625e-12   4.967999999999999

Significant digits split cleanly, with an EMPTY BIN at 6:

    1 sig 1198 | 2 sig 24 | 3 sig 2 | 4 sig 7 | 5 sig 1
    6 sig    0   <- the gap
    7 sig    5 | 8 sig 14 | 9 sig 6 | 16 sig 20 | 17 sig 19

## Why these were NOT converted

`qou_substrate.witness._tolerance_literal` refuses them, on purpose. A
declared threshold written as `"1e-9"` claims one significant digit and
loses nothing. A computed tolerance written as `"1025.6028557082007"`
would claim seventeen digits of a number that reached f64 from an mpf —
which is the laundering the raw-float64 guard exists to stop. Converting
them would drain the ratchet while hiding the defect.

`130.70734000000002` and `4.967999999999999` carry visible
float-arithmetic residue, so at least those two are arithmetic on floats,
not a typed constant.

## The honest fix

Per-producer, one at a time: carry the tolerance as `mpmath.mpf` from
whatever computes it and serialise with `_precision.fmt`, exactly as for
any other computed quantity. There is no shared-path shortcut here —
that is the whole reason this is a separate bean from #5910.

## Also left, and not this bean

* `.assertions[].computed` (84 fields) and `.assertions[].expected` (27)
  in the 1-to-4-field group. Results, not thresholds; same per-producer
  treatment, different field.
* ~200 integral-valued tolerances (`0.0`, `1.0`). Exact in binary64 and
  already excused by the ratchet — nothing to fix.

## Progress 2026-11-17 (PR #8290)

Lifted `computations/tau-lepton-nf.py` to full `mpmath.mpf` (`set_compute_dps()`, `Q_50_DIGIT_STR`, `VOL_FIGURE_EIGHT_50_STR`, `MASS_RATIO_MU_E_STR`, `_precision.fmt`), draining all 4 computed `float64` assertion tolerances and all 64 other raw `float64` fields in `computations/tau-lepton-nf.witness.json` (`68 -> 0` raw `float64`) on PR #8290 (`1c907342f24ac048c99eb24f30832b0b87b024b0`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15: measured again (milestone drain, round 2)
On main today: 9 computed (6+ significant-digit) float64 tolerances in 8 witnesses, down from 64. Only 3 producers are fresh by scriptHash. PR (this round) carries those 3 tolerances as mpf via fmt(), which is the honest fix this bean names: qbeta_5two_v3_from_borel_poles_probe (witness regenerated, tolerance only, values unchanged), qbeta_habiro_residual_probe and q_beta_predicted (source only). The habiro re-run moves σ_theory (bean qou-h9rd), and q_beta_predicted cannot run (bean qou-b7wd). The other 5 witnesses are self-stale and are re-run under card R.

## 2026-12-20: claimed (thread "Drain the stability backlog chores")
Measured on main: 6 computed float tolerances left. Fixing the molecular-trefoil-scan tolerances first (exact decimal strings).

## 2026-12-20: molecular-trefoil-scan done in PR #16166 (narrowed)
Molecular-trefoil-scan tolerances are exact decimal strings now; the producer was re-run and its values are unchanged. Remaining computed float tolerances on main: binding-energy-scale-probe (abs err_qb), aoperator_a5_crosscheck (denom*1e-8; its source comment defers this on purpose), and qbeta-5two-masbaum-block-row (float(trunc_bound)). Each needs a producer re-run. q-beta-predicted is left alone because its producer is retired.

## 2026-12-20: three PRs open, one item left
PR #16166 fixes molecular-trefoil-scan, PR #16172 fixes binding-energy-scale-probe (mpf end to end) and PR #16174 fixes the qbeta-5two-masbaum-block-row tolerance (mpf). Once they merge, these are left: aoperator_a5_crosscheck `denom*1e-8`, which belongs to a float64 fast-path crosscheck by design (its source comment defers it), and q-beta-predicted, whose producer is retired. Done when: the three PRs merge and the owner decides whether the aoperator crosscheck tolerance stays float64.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
PRs #16166, #16172 and #16174 merged. Two computed float tolerances are left on main: aoperator_a5_crosscheck and q-beta-predicted (retired producer).

## 2026-12-22 re-measured (session_01Qmmkt8g4fxNdSNvS5gDFek)
PRs 16166, 16172, 16174 are merged. Two computed float tolerances are left on main, both known exceptions: aoperator_a5_crosscheck (a float64 cross-check by design; owner decides whether it stays) and q-beta-predicted (its producer is retired).

## 2026-12-22 completed on the owner's ruling
Owner card tap 21:24:57Z, "Close both". The one tolerance left, in aoperator_a5_crosscheck, belongs to a float64 fast-path crosscheck by design and is accepted as it is.
