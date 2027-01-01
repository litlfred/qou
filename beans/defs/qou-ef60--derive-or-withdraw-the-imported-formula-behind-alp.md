---
# qou-ef60
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Alpha Decay WKBGamow And Geiger Nuttall'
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
- ACCURACY.md line 797 (main 2cbe887b92): **`29.83`-decade $\alpha$-decay WKB Gamow & universal Geiger–Nuttall law** (`0` QOU tuned; uses External-input row F30; at measured Q_α (AME2020), `selected = none`: 45-subshell BCS + exact Thomas–Fermi cusp screening achieves **$R^2 = 0.99924$** across `17` emitters spanning **`29.83` decades** with **`0.351` dex** med (`0.414` dex RMS), and reproduces the $N=126$ ${}^{210}\mathrm{Po} \to {}^{212}\mathrm{Po}$ `13.61`-decade jump with `9.22x` BCS error collapse)

**Lean module:** `QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge` — `folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaDecayWKBGamowAndGeigerNuttallBridge.lean`: 17 theorems; hypothesis classes: none.
**Producer:** `computations/nuclear/nuclear_wave12_alpha_decay_wkb_gamow_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** none found by key name

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
