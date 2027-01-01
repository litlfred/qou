---
# qou-ef53
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Isobaric Analog IMME'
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
- ACCURACY.md line 787 (main 2cbe887b92): **Zero-fit Isobaric Analog States (IAS), IMME ($a, b, c, d, e$), & $\rho^0\text{-}\omega$ Nolen–Schiffer resolution** (`0` fit, `selected = none`: derived $\theta_{\rho\omega} = -4494.9\;\mathrm{MeV}^2$ (**`+0.042σ`** vs `-4520 ± 600 MeV²`); `8/8` IAS/mirror benchmarks collapse **`3.73x`** (`7.54%` → **`2.02%`**); `37` AME2020 mirrors `2.06%`; bound-4 IMME $b$ collapses **`4.71x`** to **`1.66%`** & invariant $c$ `3.52%`)

**Lean module:** `QOU.Nuclear.IsobaricAnalogIMMEBridge` — `folio/quantum-observable-universe/lean/QOU/Nuclear/IsobaricAnalogIMMEBridge.lean`: 24 theorems; hypothesis classes: none.
**Producer:** `computations/nuclear/isobaric_analog_imme_nolen_schiffer_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** `AME2020_37_mirror_doublets`, `exp_exact_fd_keV`, `exp_quad_benchmark_keV`

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
