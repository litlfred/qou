---
# qou-ef55
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Halo Borromean Nuclei And Soft E1'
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
- ACCURACY.md line 792 (main 2cbe887b92): **$1n$/$2n$ Borromean halo nuclei (${}^{11}\mathrm{Be}, {}^{19}\mathrm{C}, {}^{6}\mathrm{He}, {}^{11}\mathrm{Li}, {}^{14}\mathrm{Be}$) & soft $E1$** (`0` QOU tuned; uses measured AME2020 S_n/S_2n in the halo radii and CODATA α in α_D, `selected = none`: Borromean ${}^{11}\mathrm{Li}$ matter radius $R_m = 3.166\;\mathrm{fm}$ (**`-0.43σ`** vs Tanihata), ${}^{19}\mathrm{C}$ WS radius $R_m = 3.127\;\mathrm{fm}$ (**`-0.04σ`**), exact $8/5$ soft-$E1$ peak, and ${}^{11}\mathrm{Li}$ per-nucleon $\alpha_D/A = 11.19\times$ ${}^{208}\mathrm{Pb}$)

**Lean module:** `QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge` — `folio/quantum-observable-universe/lean/QOU/Nuclear/HaloBorromeanNucleiAndSoftE1Bridge.lean`: 20 theorems; hypothesis classes: none.
**Producer:** `computations/nuclear/halo_borromean_nuclei_and_soft_e1_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `exp_B_E1_e2fm2`, `exp_B_E1_unc_e2fm2`, `exp_E_peak_MeV`, `exp_R_ch_fm`, `exp_R_ch_unc_fm`, `exp_R_m_fm`, `exp_R_m_unc_fm`

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
