---
# qou-ef56
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind ISGMRBreathing Mode And Incompressibility'
status: todo
type: task
priority: normal
tags:
    - accuracy
    - external-formula
    - derivation-gap
    - unstaffed
parent: qou-ef00
created_at: 2026-12-31T15:45:00Z
updated_at: 2026-12-31T15:45:00Z
---

Owner, 2026-12-30, verbatim: *"imported formulas need to be tracked and derived."*

**Rows (status External formula once PR #21758 merges; the row title names the imported formula):**
- ACCURACY.md line 793 (main 2cbe887b92): **ISGMR breathing mode & nuclear incompressibility ($K_\infty, K_\tau$)** (`0` QOU tuned; uses CODATA α, `selected = none`: unified RMF hits spherical benchmarks at **`3.27%`** med and ${}^{112\dots 124}\mathrm{Sn}$ isotopic chain at **`3.54%`** med, collapsing linear QHD-I error **`22.1x`** (`78.2%` → `3.54%`) with strictly negative $K_\tau$)

**Lean module:** `QOU.Nuclear.ISGMRBreathingModeAndIncompressibilityBridge` — `folio/quantum-observable-universe/lean/QOU/Nuclear/ISGMRBreathingModeAndIncompressibilityBridge.lean`: 22 theorems; hypothesis classes: none.
**Producer:** `computations/nuclear/isgmr_breathing_mode_and_incompressibility_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `exp_E_ISGMR_MeV`, `exp_E_ISGMR_unc_MeV`, `exp_E_ISGQR_MeV`, `exp_E_ISGQR_unc_MeV`, `exp_ratio_GMR_over_GQR`

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
