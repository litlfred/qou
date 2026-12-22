/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SumOverResidueClass
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Topology.UniformSpace.UniformConvergence
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryAiZero
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselJHasSum

/-!
# `norm_sinh_sub_le`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `norm_sinh_sub_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem norm_sinh_sub_le {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖Complex.sinh z - z - z ^ 3 / 6‖ ≤ ‖z‖ ^ 4 := by
  have h1 := Complex.exp_bound hz (n := 4) (by norm_num)
  have h2 := Complex.exp_bound (x := -z) (by rwa [norm_neg]) (n := 4) (by norm_num)
  rw [norm_neg] at h2
  have e : Complex.sinh z - z - z ^ 3 / 6 =
      ((cexp z - ∑ m ∈ Finset.range 4, z ^ m / m.factorial) -
        (cexp (-z) - ∑ m ∈ Finset.range 4, (-z) ^ m / m.factorial)) / 2 := by
    rw [Complex.sinh]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    push_cast
    ring
  have h3 : ((Nat.succ 4 : ℕ) : ℝ) * ((Nat.factorial 4 : ℕ) * (4 : ℕ) : ℝ)⁻¹ ≤ 1 := by
    norm_num [Nat.factorial]
  have h4 : 0 ≤ ‖z‖ ^ 4 := by positivity
  rw [e, norm_div, Complex.norm_ofNat]
  have h5 := norm_sub_le (cexp z - ∑ m ∈ Finset.range 4, z ^ m / m.factorial)
    (cexp (-z) - ∑ m ∈ Finset.range 4, (-z) ^ m / m.factorial)
  have h6 := mul_le_mul_of_nonneg_left h3 h4
  linarith

end MathlibExt.BesselAiry
