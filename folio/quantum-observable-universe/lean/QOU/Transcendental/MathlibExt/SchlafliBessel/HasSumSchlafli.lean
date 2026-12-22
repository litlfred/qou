/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumOfEq

/-!
# `hasSum_schlafli`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `hasSum_schlafli`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem hasSum_schlafli (r ν : ℝ) (w : ℂ) :
    HasSum (fun k : ℕ => (((-(r / 2)) ^ k / k ! : ℝ) : ℂ) * hankel (r / 2) (ν + k) w)
      (schlafli r ν w) := by
  have h := (NormedSpace.expSeries_div_hasSum_exp (𝕂 := ℂ) (-(r / 2) * cexp (-w))).mul_right
    (hankel (r / 2) ν w)
  rw [← Complex.exp_eq_exp_ℂ, hankel, ← Complex.exp_add] at h
  have e : -(r / 2 : ℂ) * cexp (-w) + (((r / 2 : ℝ) : ℂ) * cexp w - ν * w) =
      r * Complex.sinh w - ν * w := by
    rw [Complex.sinh]; push_cast; ring
  rw [e] at h
  refine hasSum_of_eq h fun k => ?_
  rw [mul_pow, ← Complex.exp_nat_mul, hankel]
  push_cast
  rw [mul_div_right_comm, mul_assoc, ← Complex.exp_add]
  congr 2
  ring

end MathlibExt.BesselAiry
