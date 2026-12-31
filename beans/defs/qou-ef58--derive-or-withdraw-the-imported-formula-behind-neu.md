---
# qou-ef58
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Neutron Skin And Pygmy Dipole Resonance'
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
- ACCURACY.md line 795 (main 2cbe887b92): **neutron skins (`PREX-2` ${}^{208}\mathrm{Pb}$, `CREX` ${}^{48}\mathrm{Ca}$) & Pygmy Dipole Resonance (`PDR`)** (`0` QOU tuned; uses CODATA α, `selected = none`: ${}^{48}\mathrm{Ca}$ skin $\Delta r_{np} = 0.131\;\mathrm{fm}$ (**`+0.29σ`** vs CREX), ${}^{208}\mathrm{Pb}$ bulk/MSC skins `[0.122, 0.193] fm` enclosing Tamii (`-1.35σ` / `+1.49σ`), and PDR ${}^{132}\mathrm{Sn}/{}^{120}\mathrm{Sn}$ exhaustion ratio **`1.94x`**)

**Lean module:** `QOU.Nuclear.NeutronSkinAndPygmyDipoleResonanceBridge` — import shim to `MathlibContrib.Algebra.Order.NeutronSkinAndPygmyDipoleResonanceBridge`.
**Producer:** `computations/nuclear/neutron_skin_and_pygmy_dipole_resonance_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `exp_Delta_r_np_fm`, `exp_Delta_r_np_unc_fm`, `exp_E_PDR_MeV`, `exp_E_PDR_unc_MeV`, `exp_f_PDR_TRK_pct`, `exp_f_PDR_TRK_unc_pct`, `exp_fm`, `exp_residual_MSC_fm` …

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
