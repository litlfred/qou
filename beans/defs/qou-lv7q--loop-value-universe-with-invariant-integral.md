---
# qou-lv7q
$schema: bean/1.0.0
title: State the universe with a given loop value for models with an invariant Haar integral in Lean
status: in-progress
type: task
priority: normal
created_at: 2026-12-28T17:50:00Z
updated_at: 2026-12-28T19:22:24Z
parent: qou-5vkl
---

Found by qou-d8mv. thm:universe-with-given-loop-value speaks of models in the sense of def:quantum-observable-universe, whose Hopf-Haar object has an invariant integral (Lean: `QOU.Core.FunctorialModels.QOUModel`). Its Lean theorem `universe_with_given_loop_value_items` is about the older structure `QOU.QuantumObservableUniverse` with a Frobenius form, and `rational_example` starts from the M_2(Q) model. Prove the theorem for `QOUModel`, with the example started from `GroupAlgebraObservableUniverse.exists_qouModel` over Q. The argument for the transfer of the integral is Step 6 of the proof page. Changing the lean.ref is a math PR and needs an owner card.



## 2026-12-28 19:22Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).
