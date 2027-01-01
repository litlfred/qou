---
# qou-ef54
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Giant Resonances ISGQRIVGDRAnd TRK'
status: todo
type: task
priority: normal
tags:
    - accuracy
    - external-formula
    - derivation-gap
    - unstaffed
parent: qou-efd4
created_at: 2026-12-31T15:45:00Z
updated_at: 2027-01-01T05:05:00Z
---

Owner, 2026-12-30, verbatim: *"imported formulas need to be tracked and derived."*

**Rows (status External formula once PR #21758 merges; the row title names the imported formula):**
- ACCURACY.md line 791 (main 2cbe887b92): **Zero-fit ISGQR Landau effective mass, IVGDR (`7` nuclei), & exact TRK / GT–SJ crossover** (`0` fit, `selected = none`: finite Landau effective mass collapses bare-$M_N$ ISGQR error **`5.89x`** (`13.12%` → **`2.23%`** med), IVGDR $\eta_{\mathrm{TV}}$ hits `7/7` nuclei at **`2.21%`** med, and GT–SJ crossover lands at $A_{\mathrm{cross}} = 38.6$)

**Lean module:** `QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge` — `folio/quantum-observable-universe/lean/QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean`: 20 theorems; hypothesis classes: none.
**Producer:** `computations/nuclear/giant_resonances_isgqr_ivgdr_and_trk_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `exp_E_ISGQR_MeV`, `exp_E_IVGDR_MeV`, `exp_unc_MeV`

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
