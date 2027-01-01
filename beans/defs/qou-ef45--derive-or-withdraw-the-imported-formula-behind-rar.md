---
# qou-ef45
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Rare Bs Mu Mu And BTo Xs Gamma FCNC'
status: todo
type: task
priority: normal
tags:
    - accuracy
    - external-formula
    - derivation-gap
    - unstaffed
parent: qou-efd3
created_at: 2026-12-31T15:45:00Z
updated_at: 2027-01-01T05:05:00Z
---

Owner, 2026-12-30, verbatim: *"imported formulas need to be tracked and derived."*

**Rows (status External formula once PR #21758 merges; the row title names the imported formula):**
- ACCURACY.md line 522 (main 2cbe887b92): Rare $B$-meson FCNCs: $B_s \to \mu^+\mu^-$, NLO $B \to X_s\gamma$, & `212.1x` $\tau/\mu$ LFU ratio

**Lean module:** `QOU.StandardModel.RareBsMuMuAndBToXsGammaFCNCBridge` — `folio/quantum-observable-universe/lean/QOU/StandardModel/RareBsMuMuAndBToXsGammaFCNCBridge.lean`: 13 theorems; hypothesis classes: none.
**Producer:** `computations/standard_model/rare_bs_mumu_and_b_to_xs_gamma_fcnc_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `flag2024_ref_f_Bd_GeV`, `flag2024_ref_f_Bd_unc_GeV`, `flag2024_ref_f_Bs_GeV`, `flag2024_ref_f_Bs_unc_GeV`, `lhcb_BR_Bd_mumu_upper_95CL`, `lhcb_BR_Bs_ee_upper_95CL`, `lhcb_BR_Bs_tautau_upper_95CL`, `pdg2024_BR_B_Xc_e_nu` …

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
