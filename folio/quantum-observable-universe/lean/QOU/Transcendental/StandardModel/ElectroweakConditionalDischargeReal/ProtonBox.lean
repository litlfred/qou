/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic
import QOU.BraidsAndKnots.QSubstrate
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.StandardModel.ElectroweakProtonPinRationalBounds
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal

/-!
# `ElectroweakConditionalDischargeReal`: the proton-pin boxes of `ewNvProton_cut_certified`
(`qou-vewd`, gap G1)

`QOU.StandardModel.ElectroweakConditionalDischarge.ewNvProton_cut_certified` quantifies over
rational boxes for `T`, `H`, `cH`. This module proves that the actual real values at the proton pin
`q_0` lie in those boxes:

* `T  = ewDressedTreeComplexity q_0 + ewBringZeroMode ∈ [262418473706849/10¹², 262418473706851/10¹²]`
* `H  = ewHabiroNorm q_0 ∈ [312543141/3906250000, 80011044097/10¹²]`
* `cH = ewLoopContraction q_0 * ewHabiroNorm q_0 ∈ [1748489689/(5·10¹¹), 3496979379/10¹²]`

Method: the `q_0`-only quantities are enclosed to `10⁻¹⁵` by `norm_num` in
`QOU.StandardModel.ElectroweakProtonPinRationalBounds`; `π` enters only
through `ewBringZeroMode_eq_one_div_pi` and `ewHabiroNorm`, enclosed by `Real.pi_gt_d20` and
`Real.pi_lt_d20` (`1/π ∈ (0.3183098861837906715, 0.3183098861837906716)`). Sorry-free; no
kernel-evaluator shortcuts.

Archimedean step: T3 ewNvProton_boxes (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
-/

set_option autoImplicit false

namespace QOU.StandardModel
namespace ElectroweakConditionalDischarge

open QOU.QInteger (qIntBal)
open QOU.HeckeAlgebra.QSubstrate (q_0)

/-- **The three proton-pin box memberships** — the hypotheses of the `∀ T H cH` clause of
`ewNvProton_cut_certified` hold (as real numbers) at `q_0` and `π`: `T = ewDressedTreeComplexity q_0
+ ewBringZeroMode`, `H = ewHabiroNorm q_0` and `cH = ewLoopContraction q_0 * ewHabiroNorm q_0` lie in
their rational boxes. `1/π` is enclosed by `Real.pi_gt_d20` / `Real.pi_lt_d20`. -/
theorem ewNvProton_boxes :
    ((262418473706849 / 1000000000000 : ℝ) ≤
        ewDressedTreeComplexity q_0 + ewBringZeroMode ∧
      ewDressedTreeComplexity q_0 + ewBringZeroMode ≤ (262418473706851 / 1000000000000 : ℝ)) ∧
    ((312543141 / 3906250000 : ℝ) ≤ ewHabiroNorm q_0 ∧
      ewHabiroNorm q_0 ≤ (80011044097 / 1000000000000 : ℝ)) ∧
    ((1748489689 / 500000000000 : ℝ) ≤ ewLoopContraction q_0 * ewHabiroNorm q_0 ∧
      ewLoopContraction q_0 * ewHabiroNorm q_0 ≤ (3496979379 / 1000000000000 : ℝ)) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := q0_quantity_bounds
  have hp : 0 < Real.pi := Real.pi_pos
  have p1 : (3183098861837906715 / 10000000000000000000 : ℝ) < 1 / Real.pi := by
    rw [lt_div_iff₀ hp]; nlinarith [Real.pi_lt_d20]
  have p2 : 1 / Real.pi < (3183098861837906716 / 10000000000000000000 : ℝ) := by
    rw [div_lt_iff₀ hp]; nlinarith [Real.pi_gt_d20]
  have eH : ewHabiroNorm q_0 = qIntBal q_0 2 / 8 * (1 / Real.pi) := by
    unfold ewHabiroNorm; field_simp
  have eC : ewLoopContraction q_0 * ewHabiroNorm q_0
      = ewLoopContraction q_0 * (qIntBal q_0 2 / 8) * (1 / Real.pi) := by
    unfold ewHabiroNorm; field_simp
  obtain ⟨m1, m2⟩ := mul_enclose h3 h4 p1 p2 (by norm_num) (by norm_num)
  obtain ⟨n1, n2⟩ := mul_enclose h5 h6 p1 p2 (by norm_num) (by norm_num)
  rw [ewBringZeroMode_eq_one_div_pi, eC, eH]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> nlinarith

end ElectroweakConditionalDischarge
end QOU.StandardModel
