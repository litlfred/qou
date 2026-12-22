/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumOfEq

/-!
# `hasSum_hankel`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for −2 < s < −1. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `hasSum_hankel`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem hasSum_hankel (a s : ℝ) (w : ℂ) :
    HasSum (fun k : ℕ => (a ^ k / k ! : ℝ) * cexp ((k - s) * w)) (hankel a s w) := by
  have h := (NormedSpace.expSeries_div_hasSum_exp (𝕂 := ℂ) (a * cexp w)).mul_right (cexp (-(s * w)))
  rw [← Complex.exp_eq_exp_ℂ, ← Complex.exp_add, ← sub_eq_add_neg] at h
  refine hasSum_of_eq h fun k => ?_
  rw [mul_pow, ← Complex.exp_nat_mul]
  push_cast
  rw [mul_div_right_comm, mul_assoc, ← Complex.exp_add]
  congr 2
  ring

end MathlibExt.BesselAiry
