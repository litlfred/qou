---
# qou-ef80
$schema: bean/1.0.0
title: 'Derive or withdraw the imported formula behind Precision Electron GMinus2 Exact Three Loop And Truncation'
status: todo
type: task
priority: normal
tags:
    - accuracy
    - external-formula
    - derivation-gap
    - unstaffed
parent: qou-efd5
created_at: 2026-12-31T16:00:00Z
updated_at: 2027-01-01T05:05:00Z
---

Owner, 2026-12-30, verbatim: *"imported formulas need to be tracked and derived."* Owner card tap 2026-12-31 (relayed), on the 12 further rows: *"A Same treatment (Recommended)"*.

**Rows:** 1 row(s) of ACCURACY.md citing this module; added between 2026-12-30 and 2026-12-31. Ledger: `docs/audits/2026-12-30-imported-formula-ledger-bridge-rows.md` section 10 (follow-up PR to #21758).

**Lean module:** `QOU.StandardModel.PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge` — `folio/quantum-observable-universe/lean/QOU/StandardModel/PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge.lean`: 5 theorems; hypothesis classes: LaportaAKNFourFiveLoopPremise, MassDependentHadronicElectroweakPremise, Fan2023AndRecoilAlphaPremise.

**What a derivation from the model has to show.**
1. Name each formula the row uses and cite its source; say which inputs are model quantities and which are measured.
2. Derive each formula's functional form from the model's own objects as a theorem with a non-vacuous Lean statement that mentions the model quantity, or state the missing step as a named conjecture.
3. Replace every measured input other than the three calibrations by a model value, or tag it External input.
4. If neither 2 nor 3 can be done, withdraw the row from the scored tables.

First check whether the row evaluates an imported formula at all: some of these module names point at model constructions, and the row may need a different status word.

**Rules.** No new fitted or selected quantity. Preregister any probe. Literature first.

Script-made, not read by hand.
