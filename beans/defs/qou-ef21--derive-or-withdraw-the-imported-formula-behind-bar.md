---
# qou-ef21
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Baryon Magnetic Moments And Coleman Glashow'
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
- ACCURACY.md line 494 (main 2cbe887b92): Baryon octet magnetic moments, Coleman–Glashow–Franklin sum rules, & $\mu(\Lambda\Sigma^0)$

**Lean module:** `QOU.StandardModel.BaryonMagneticMomentsAndColemanGlashowBridge` — `folio/quantum-observable-universe/lean/QOU/StandardModel/BaryonMagneticMomentsAndColemanGlashowBridge.lean`: 5 theorems; hypothesis classes: none.
**Producer:** `computations/standard_model/baryon_magnetic_moments_and_coleman_glashow_bridge_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `measured_9_baryon_moments`, `pdg24_muN`, `pdg24_mu_Omega_over_3_mu_Lambda`, `pdg24_octet_trace_muN_85dps`, `pdg24_octet_trace_strictly_positive_proving_ms_gt_mu`, `pdg24_sum_rules_and_strange_mass_closure`, `pdg24_x_mu_over_ms_from_n_85dps`, `pdg24_x_mu_over_ms_from_p_85dps`

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
