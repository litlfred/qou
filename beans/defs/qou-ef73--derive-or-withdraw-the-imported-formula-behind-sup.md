---
# qou-ef73
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Superallowed Ft And Solar PP'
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
- ACCURACY.md line 993 (main 2cbe887b92): Superallowed $0^+\to 0^+$ $\overline{\mathcal{F}t}$ & solar $pp$ fusion $S_{11}(0)$

**Lean module:** `QOU.StandardModel.SuperallowedFtAndSolarPPBridge` — `folio/quantum-observable-universe/lean/QOU/StandardModel/SuperallowedFtAndSolarPPBridge.lean`: 20 theorems; hypothesis classes: none.
**Producer:** `computations/standard_model/superallowed_ft_and_solar_pp_bridge_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `AME_2020_B_d_MeV`, `PDG_2024_G_F_GeV_inv2`, `PDG_2024_V_ub`, `PDG_2024_V_us`, `PDG_2024_g_A`

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
