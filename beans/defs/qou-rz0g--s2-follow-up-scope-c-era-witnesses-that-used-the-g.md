---
# qou-rz0g
$schema: bean/1.0.0
title: 'S2 follow-up: scope C-era witnesses that used the Gram inverse'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T11:39:53Z
updated_at: 2026-12-19T11:25:51Z
parent: qou-10v9
---

Follow-up to `qou-cds2` (S2). Distinct from — check these before starting —
`qou-emyt` (convention C is a producer-layer problem, 70 producers / 86
witnesses), `qou-eea0` (the campaign that drained the bulk), `qou-cdh3` (the
14 structural + symbolic C witnesses that remain).

## The question

Under convention C the Gram inverse `G_INV` was computed from a **non-TL
trace**. Convention D's radical is the Temperley–Lieb ideal, so the D form
is singular and what replaces `G_INV` is the inverse **on the quotient**
`H_n/rad` (`gram_quotient_inverse`, the Moore–Penrose pseudoinverse).

Those two objects differ **exactly on the radical**. That is not a small
difference and it is not a limit: a C-era witness that consumed `G_INV` is
**not a D approximation** of anything. It is a value from a different form.

## What is and is not being claimed

**No claim is being made that any specific witness is wrong.** The survey
has not been done. This bean exists to *scope* it, and the scoping is the
whole deliverable — an agent that starts regenerating witnesses off this
bean has skipped the point.

## Why the existing C-witness beans do not cover it

`qou-emyt` / `qou-eea0` / `qou-cdh3` key on **convention-C markers** — a C
`z` value, a structural dead-block signature, a symbolic `√q` form. A
witness that consumed `G_INV` need carry **none** of those: it can record a
perfectly ordinary-looking derived number whose only C dependence is that
`G_INV` was in its call chain. The existing detectors are value-keyed; this
one has to be **call-graph-keyed**.

Compare `qou-cdh2`, which measured the reach of the `pyhecke.gram.z` symbol
(13 re-exporters + 13 consumers). The same shape of audit is needed for
`G_INV`, and it is a different symbol with a different reach.

## What to do

1. **Enumerate the consumers of the C-era `G_INV`,** not of `z` — module
   re-exports included. `qou-m7py` records that `gram.py` exported `G_INV`
   **at import** into `constants.py`, `atom.py`, `molecular.py`, `sdp.py`
   and nine corpus consumers, so the reach is import-time and wide.
   Note `G_INV` no longer exists (`test_gram_values.py:169` asserts it must
   not be resurrected), so this is a **historical** call-graph question —
   walk the git history of the consumers, not just the current tree.
2. For each consumer, find the witnesses it produced while `G_INV` was live.
3. Classify each: (a) the quantity is radical-independent, so C and D agree
   and the witness stands; (b) the quantity pairs through the radical, so
   the recorded number is a different form's answer and the witness must be
   regenerated or retired; (c) undetermined — say so.
4. **Report the survey before regenerating anything.** A regeneration
   cascade launched off an unmeasured scope is exactly what `qou-cdh3`'s
   two gates exist to prevent.

## Provenance

Filed 2026-08-16 from an agent that could not reach the `beans` CLI.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8359, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.


## 2026-12-19 survey (thread Drain witness hygiene beans) — scope only, nothing regenerated
Method: deepened main to 2026-08-01. G_INV (= np.linalg.inv of the C-era H3 Gram) was defined in tools/pyhecke/python/pyhecke/gram.py until 6086572c4e (2026-08-15, gram.py -> convention D + quotient inverse). At 6086572c4e^ I listed every .py (outside _deprecated/) matching G_INV, G_inv, inv(G) or gram_inverse( — 23 files — and classified each by what G is and what it emits.

Not the Hecke Gram (out of scope): alpha_em_b3_conformal_inheritance, alpha_em_b5_assembly (2x2 toy), bring_genus4_epstein_theta_factorized, bring_genus4_polarized_epstein_detprime, bring_polarized_epstein_determinant (lattice Gram of the period matrix).
Re-export / tests / tooling only: substrate/hecke_core.py, hecke_core_legacy.py, qou-mass mirror, pyhecke __init__/atom (comment only), tests, convention-c-producer-audit, gram_radical_exact_probe (which itself measured G_INV had zero arithmetic consumers).
Rust path, not C (af8e9a957c): pyhecke_n_generic, delta_lambda_full_variance_phase5e_1 (call since removed).
H3-Gram consumers, classified:
- confinement-operator-selection.py: (a) migrated to D with safe_inverse guard; witness recomputed 2026-12-13, stands.
- gram-matrix-dual.py: (a) migrated; inverse renamed gram_quotient_inverse (on H3/rad); witness 2026-12-16, det exactly 0, stands.
- probes/frobenius_repose_probe.py: (a) migrated (no inv(G); G singular noted); witness 2026-08-30, after the migration, stands.
- probes/b3_dense_sdp_wedderburn_projector.py: (b) LIVE, print-only, no witness. Still calls np.linalg.inv(G) on gram-matrix-dual's now-singular D Gram, so its 'G^-1 [Gram resolvent]' row is a different form's answer; its 'eigs(G) ... 1 negative, indefinite' print is C-era. Its REFUTED verdict also rests on the diag(t) and G rows, which do not use the inverse, so the conclusion does not depend on the bad row. Fix would be to use gram_quotient_inverse or drop the row; not done (print-only, owner ruling on retiring probes applies).
- probe_option_e_h3_entry_point.py: (c) dead: crashes on a missing upstream (delta-lambda-bar-invariance-probe.witness.json) before inverting; no committed witness.
- probes/delta_lambda_master_formula_h3_probe.py: (c) dead: reads the 'gram_inverse' key that gram-matrix-dual no longer has (KeyError); no committed witness.
Deprecated producers (confinement-lp, four-term-photon-to-atoms, knot-ops-on-6he, nuclear-binding-lp, tbeta-dual-action, hecke_startup_cache) have no live witness under computations/.
Result: no committed witness outside _deprecated/ carries a C-era G_INV value. Three probes are broken or partly wrong and emit no witness; they are candidates for the retire rule (b3 projector, option-e entry point, master-formula h3), left for whoever owns the Delta_lambda probes.
