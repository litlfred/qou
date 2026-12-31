---
# qou-ef61
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Electroweak F6 F7 Running'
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
- ACCURACY.md line 846 (main 2cbe887b92): Electroweak two-stage custodial LR running (`F6`) & Bloch-$B_3$ Form C `1/α` collapse (`F7`)

**Lean module:** `QOU.StandardModel.ElectroweakF6F7RunningBridge` — import shim to `MathlibContrib.Algebra.Order.ElectroweakF6F7RunningBridge`.
**Producer:** `computations/standard_model/electroweak_f6_f7_running_bridge_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `codata2022_alpha_em_inv_0`, `codata2022_alpha_em_inv_0_unc`, `pdg2024_M_Z_gev`, `pdg2024_alpha_em_inv_MZ`, `pdg2024_alpha_s_MZ`, `pdg2024_sin2_theta_W_MSbar_MZ`, `pdg2024_sin2_theta_W_unc`

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
