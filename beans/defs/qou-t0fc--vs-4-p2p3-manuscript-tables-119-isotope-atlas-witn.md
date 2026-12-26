---
# qou-t0fc
$schema: bean/1.0.0
title: 'VS-4 (P2/P3 Manuscript Tables & 119 Isotope Atlas Witnesses): Migrate 440 Unwired Table-Data Blocks and Regenerate Z00..Z118 Isotope Witnesses'
status: in-progress
type: task
priority: high
created_at: 2026-11-19T07:06:02Z
updated_at: 2026-12-26T02:30:00Z
parent: qou-v6so
---

## Audit Provenance

Grounded in `computations/audits/paper-status-variable-substitution-and-staleness-audit.witness.json` (`computations/audits/paper_status_variable_substitution_and_staleness_audit.py`), linked to `qou-v6so` and `qou-trd0`.

## Defects Identified by the End-to-End Audit

1. **`440 / 443` (`99.32%`) `*-table*-data.md` files and `120 / 365` inline numeric pipe-table `.md` files are unwired static literals:**
   - Only `3 / 443` `*-table*-data.md` files in the entire manuscript (`recomputed-low-isotope-mass-table-table1-data.md`, `master-bond-order-table-table1-data.md`, `predicted-bond-angles-table1-data.md`) use `{{ qou.computations... }}`.
   - High-visibility prose/table blocks carry stale pre-Wave-2 or CODATA-2018 literals:
     - `folio/quantum-observable-universe/standard-model-lagrangians/sm-params-gauge-couplings.md`: cites `137.035999127` against CODATA-2018 `137.035999084` (`+0.313 ppb`, `+0.39 sigma`) instead of CODATA-2022 `137.035999177(21)` (`-0.365 ppb`, `-2.38 sigma`).
     - `folio/quantum-observable-universe/standard-model-lagrangians/em-coupling-bring-zero-mode.md`: stops at 1-loop quadratic Form A (`137.035999313`, `+0.99 ppb`) and omits the Form-B Schwinger cubic (`137.0359991270`, `-0.365 ppb`).
     - `folio/quantum-observable-universe/standard-model-lagrangians/neutron-proton-splitting.md`: hardcodes 1-term `Q_beta = 0.78365 MeV` (`+1330 eV`, `+1700 ppm`) instead of the 2-term Borromean QED result (`0.782468 MeV`, `+139.2 eV`, `+178.5 ppm`).
     - `folio/quantum-observable-universe/appendix-recursive-atlas/recursive-atom-knot-atlas-registry.md`: 4,782-line static table emitted by `atlas_render_canonical_table.py` with CODATA-2018 proton/neutron masses and 1-term QED formulas.
2. **`368` witnesses on disk have stale `scriptHash` and `254` have stale `upstream_witness_hashes` (`sha256` drift):**
   - In particular, all `119` `.ts`-wired `computations/canonical-isotope-witness-Z00.witness.json` .. `Z118.witness.json` files (produced by `computations/canonical_isotope_witness.py`) have stale upstream `sha256` against `m-p-substrate-identity-50dps.witness.json` and `m-p-borromean-verification-50dps.witness.json` and use 1-term QED masses.

## Required Deliverables

1. Upgrade P2/P3 table producers (`borromean_binding_recompute.py`, `atom_electron_mass.py`, `canonical_isotope_witness.py`, `canonical_mass_table_extended.py`, `atlas_render_canonical_table.py`, `mass_table_ppb.py`, `level1-qvalues.py`, `free-neutron-decay.py`, `b_over_a_evaluator.py`, `coulomb_mirror_killswitch_probe.py`, `wlambda_binding_a3_mirror_selection.py`) to the Wave-2 P0 facade (`q_2t`, Form-B $\alpha_{\mathrm{EM}}^{-1}$, 2-term QED + Coulomb/mirror splittings, $E_0^{(\infty)}$, GPMT, and 4-row Hankel $Z_{3A}^{(4)}(q_0)$).
2. Regenerate `canonical-isotope-witness-Z00..Z118.witness.json` and the `368` scriptHash-drifted / `254` upstream-drifted witnesses.
3. Wire `sm-params-gauge-couplings.md`, `em-coupling-bring-zero-mode.md`, `neutron-proton-splitting.md`, and the `*-table*-data.md` files to Liquid `{{ qou.computations... }}` variable substitution.


## 2026-11-20 W13 (#8526, PR #8539)

Correction: 2/443 table-data files use Liquid (not 3; wired ones are recomputed-low-isotope-mass-table-table1-data and sigma-shell-from-beta-chain-derivation-table-data). 119 Z-witnesses confirmed. Blocked on the facade owner ask on #8526. Not touched.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: content/exposition (owner-scoped). Verdict: open; content-wide reorg or QA drain under its own owner card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-20 re-check (thread "Drain the stability backlog chores")
The blocker named last (#8526, the coordinator work plan) is closed (2026-11-27). The work is a content-wide wiring of table-data blocks to witnesses and changes paper content, so it needs its own owner card under the ask-before-changing rule. Not claimed here; the stale-scriptHash half overlaps qou-w3dm (1,147 self-stale on main today).

## 2026-12-24 re-measured on main 6dec31ca1a8 (thread "Clear stalled milestone items, part 1")
The stale printed numbers named in this item are gone: sm-params-gauge-couplings.md (now in appendix-standard-model) no longer quotes the 2018 value of 1/alpha; em-coupling-bring-zero-mode.md and neutron-proton-splitting.md no longer print 137.035999313 or 0.78365; recursive-atom-knot-atlas-registry.md is not on main; the audit script is not on main. 137.035999313 is printed only in the comparison table, labelled as the truncation. What is left is wiring: 5 of 423 table-data files read stored results. Not ready for an owner card: nobody has a list of cells whose printed number would change. Next step: compare each table that names a stored result with that result; wire the ones where the printed digits agree, and put only the ones that differ on a card, old number beside new.

## 2026-12-26 slice (thread "Compute fourth-order 1/Z for lithium-like atoms", claimed 12-19 on the coordinator's word)
Atlas registry calibration rows (lines 113/120/127) printed CODATA-2018 m_e/m_p/m_n labelled "CODATA exact"; they now read the codata-2022 library (PR 19573, corpus-derived). AUTO regions untouched. Remaining: the table-data wiring, per the 12-24 next step (compare each table with its stored result, wire where digits agree, card only the differences). Not started here; claim released.

## 2026-12-26 claimed (thread "Finish library ingests and translations", coordinator 01:09Z)
Scope: the table-data wiring step. Compare each table that names a stored result with that result; wire where the printed digits agree; card only the differences, old beside new.

## 2026-12-26 wiring pass, PR #19590
- Wired 11 table blocks (153 cells) to their stored results. The rendered output is identical to the printed text, except for four typos against exact closed forms in two cyclotomic tables and one trailing-zero cell.
- Numbers differ, sent to the owner on cards:
  - recomputed-low-isotope-mass-table-table3: the stored result is the retired short-model Δ (0.4447 MeV); the table shows the full-twist Δ (0.9294 MeV). Also, the table's χ_(2,1)(Δ) = −0.09002 contradicts the prose, which says χ_(2,1)(Δ) = 0.
  - qvalue-observation-table: the table is convention C; the stored result is convention D.
- Still to do: gg-hadron-datum-table. 145 cells agree; 3 differ in the last digit (28.29567→28.29566, 0.01645655→0.01645654, 0.998419657→0.998419678). Needs a per-row map.
- Of 423 table-data blocks, only 15 name a stored result in their own .ts. Most other tables name none, so there is nothing to compare them with.

## 2026-12-26 progress
- PR 19593 merged (gamma-gamma hadron table last digits).
- PR 19786 (n-p channel table re-derived on full-twist words, sympy producer) with merge steward.
- PR 19830: Q-value table on convention D, convention C to fsh-guts (owner card 12:12Z "A: show convention D, bin C"). Checks clean, with merge steward.
- Follow-up: appendix-mass-binding-algorithms/qvalue-derivation-chain.md still states the convention-C headline (MAE 4.4%, F_shell 0.5904).
