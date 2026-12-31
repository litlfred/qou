---
# qou-ef52
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Wave3 Quadrupole BE2 And Rotational'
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
- ACCURACY.md line 782 (main 2cbe887b92): **Zero-fit nuclear quadrupole deformations ($\beta_2$), $B(E2)$, Migdal $E(2_1^+)$, & Grodzins product** (`0` fit, `selected = none`: `6/6` doubly-magic nuclei exact spherical $\beta_2 = 0$, `14/14` rare-earth/actinide rotors strictly prolate & inside Bohr–Mottelson superfluid inertia bracket; `14`-rotor medians **`7.04%`** ($\beta_2$), **`13.82%`** ($B(E2)$), **`15.69%`** ($E(2_1^+)$, **`4.45%`** on 5 mid-shell rare earths), **`4.91%`** (Grodzins $E(2_1^+)\cdot B(E2)$), and `0.98%` $R_{4/2}$ vs $10/3$)

**Lean module:** `QOU.Nuclear.Wave3QuadrupoleBE2AndRotationalBridge` — `folio/quantum-observable-universe/lean/QOU/Nuclear/Wave3QuadrupoleBE2AndRotationalBridge.lean`: 35 theorems; hypothesis classes: Wave3QuadrupoleBE2BridgeClass.
**Producer:** `computations/nuclear/wave3_quadrupole_be2_rotational_probe.py`
**Measured-value keys in the producer (inputs and comparison values not yet separated):** none found by key name

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which of its inputs are model quantities and which are measured.
2. For each formula, either derive its functional form from the model's own objects (the braid and Hecke data, the Markov trace, the three calibrations), as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

The Lean module today proves algebra of the formula over a commutative ring; it does not link the model to the observable (audit of 2026-12-30, 20 rows read).

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

First pass, script-made from the ledger; sharpen item 2 when the row is read.
