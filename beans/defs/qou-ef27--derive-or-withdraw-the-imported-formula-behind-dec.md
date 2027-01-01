---
# qou-ef27
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Decuplet Strong Decays And SU3 CG'
status: todo
type: task
priority: normal
tags:
    - accuracy
    - external-formula
    - derivation-gap
    - unstaffed
parent: qou-efd2
created_at: 2026-12-31T15:45:00Z
updated_at: 2027-01-01T05:05:00Z
---

Owner, 2026-12-30, verbatim: *"imported formulas need to be tracked and derived."*

**Rows (status External formula once PR #21758 merges; the row title names the imported formula):**
- ACCURACY.md line 500 (main 2cbe887b92): Baryon decuplet strong decays, exact $SU(3)$ CG weights, & coupling-free $\Sigma^*$ branching ratio

**Lean module:** `QOU.StandardModel.DecupletStrongDecaysAndSU3CGBridge` — `folio/quantum-observable-universe/lean/QOU/StandardModel/DecupletStrongDecaysAndSU3CGBridge.lean`: 6 theorems; hypothesis classes: none.
**Producer:** `computations/standard_model/decuplet_strong_decays_and_su3_cg_bridge_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `codata2022_hbar_MeV_s`, `pdg2024_BR_Sigma_star_Spi_over_Lpi`, `pdg2024_BR_Sigma_star_Spi_over_Lpi_unc`, `pdg2024_Gamma_Delta_Npi_MeV`, `pdg2024_Gamma_Delta_Npi_unc_MeV`, `pdg2024_Gamma_Sigma_star_Lambda_pi_MeV`, `pdg2024_Gamma_Sigma_star_Lambda_pi_unc_MeV`, `pdg2024_Gamma_Sigma_star_Sigma_pi_MeV` …

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
