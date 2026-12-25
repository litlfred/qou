/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayDirCube
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `im_rayDir_pow`

Part of the proof of Johansson's Lemma 3.9: the Airy function on the ray. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `im_rayDir_pow`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem im_rayDir_pow (k : ℕ) :
    (rayDir ^ (3 * k + 1)).im = (-1) ^ k * (√3 / 2) ∧
    (rayDir ^ (3 * k + 2)).im = (-1) ^ k * (√3 / 2) ∧ (rayDir ^ (3 * k + 3)).im = 0 := by
  have hk : ∀ j, rayDir ^ (3 * k + j) = (((-1) ^ k : ℝ) : ℂ) * rayDir ^ j := fun j => by
    rw [pow_add, pow_mul, rayDir_cube]; push_cast; rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [hk, Complex.im_ofReal_mul, pow_one]; rfl
  · rw [hk, Complex.im_ofReal_mul]
    congr 1
    simp [rayDir, pow_two]; ring
  · rw [hk, Complex.im_ofReal_mul, rayDir_cube]; simp

end MathlibExt.BesselAiry
