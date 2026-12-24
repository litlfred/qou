---
# qou-rmn7
$schema: bean/1.0.0
title: Witness the recomputed-low-isotope-mass-table table2/3 literals (20) from the tr-m-q-hecke-seminormal producer
status: completed
type: task
priority: normal
tags:
    - compute-parity
    - witness
    - unstaffed
created_at: 2026-12-10T20:00:00Z
updated_at: 2026-12-19T11:58:56Z
parent: qou-10v9
---

Opened 2026-12-10 by the compute-parity sibling (owner card 2026-12-10, verbatim "Witnesses for paper-only numbers"; audit `/coord/compute-uncited.md` §4 and §0). Rule: write a witness only from a production producer (`skills/local/witnessed-values.md`); never change a reported value without its witness; a re-run that moves a number in a block goes to a draft PR with before/after.

**Gap.** `mass-endomorphism/recomputed-low-isotope-mass-table-table{2,3}-data` carry 20 literals with no witness.

**Producer candidate.** the producer of the `tr-m-q-hecke-seminormal` table data witness.

**Done when.** Witnessed and cited; mismatches in a draft PR.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.



## 2026-12-19 re-measure (thread Drain witness hygiene beans)
The blocks moved to observations/ (Vol III rename). table1-data already cites tr-m-q-hecke-seminormal; table2/3/4 cite nothing. That witness does NOT carry the table2/3 numbers (its data keys are cross_check_table, jing_liu_2021_cross_check, method), so the producer candidate in this bean is wrong.
- table2: the LO 'predicted' masses are plain constituent sums of CODATA anchors (D 1877.837509 = m_p + m_n), so the column is arithmetic on inputs, not a prediction; several binding witnesses carry 1877.8375 (binding-K-direct, hecke-channel-binding, deuteron-from-scratch-ledger).
- table3: values are tr_M * E0 with E0 ~ 4.186 MeV (0.4447/0.10624), the order-zero E0. Main now carries other E0 values (gg-gluon-segment re-runs at 4.545), and cal-3 Q_beta just moved to CODATA 2022 (8bebfd5ad). Witnessing table3 needs the Q_beta/E0 owner to say which E0 the table means.
Left todo.


## 2026-12-19 table2 witnessed (PR 15771, commit 04f058cca4)
New producer computations/low_isotope_lo_constituent_table.py (CODATA 2022 via qou_substrate.codata) emits computations/low-isotope-lo-constituent-table.witness.json; table2 block cites it. Moved: masses 1-6 keV (2018 -> 2022); 4He CODATA 3727.379378 -> 3727.379412 (old literal matched no edition); 4He binding 28.295 -> 28.296. Delta / rel err unchanged. table3 still open: needs which E0 the table means (order-zero 4.186 vs current).


## 2026-12-19 table3 witnessed (PR 15771, commit ac44870bfc)
The E0 question was settled by the corpus: rem:recomputed-low-isotope-mass-table defines 'the order-zero scale E0 = m_e/(q0(q0-1))'. New producer computations/low_isotope_np_channel_table.py (proton q0, CODATA 2022 m_e, mpmath) emits computations/low-isotope-np-channel-table.witness.json; every cell matches the table at displayed precision, no value moves. Both tables now witnessed and cited.
