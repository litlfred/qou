---
# qou-ef57
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind M1 Scissors Mode And Enders Sum Rule'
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
- ACCURACY.md line 794 (main 2cbe887b92): **$M1$ scissors mode, Enders sum rule, & Sm $\beta_2^2$ quadratic scaling** (`0` QOU tuned; uses measured Raman β₂ in the E_sc sum-rule diagnostic and the Sm chain, `selected = none`: self-consistent Strutinsky vortex-Enders $B(M1)$ **`7.85%`** med, sum-rule diagnostic $E_{\mathrm{sc}}$ **`2.67%`** med collapsing rigid-rotor $B(M1)$ error **`34.9x`**, doubly-magic ${}^{40}\mathrm{Ca}/{}^{208}\mathrm{Pb}$ exact `0`, and ${}^{154}\mathrm{Sm}/{}^{148}\mathrm{Sm}$ jump `6.86x`)

**Lean module:** `QOU.Nuclear.M1ScissorsModeAndEndersSumRuleBridge` — `folio/quantum-observable-universe/lean/QOU/Nuclear/M1ScissorsModeAndEndersSumRuleBridge.lean`: 21 theorems; hypothesis classes: none.
**Producer:** `computations/nuclear/m1_scissors_mode_and_enders_sum_rule_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `exp_BM1_muN2`, `exp_BM1_unc_muN2`, `exp_E_sc_MeV`, `exp_E_sc_unc_MeV`

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
