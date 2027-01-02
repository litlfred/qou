/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringOrientation.BringSetupCoordOneNe

/-!
# The coordinates on the third side

Archimedean step: T3 `BringSetup.exists_side_coordinates`
-/

set_option autoImplicit false

open Equiv ComplexConjugate

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.QuinticRoots
    QOU.Brings.TriangleSides

open BringRealSide

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

/-- The coordinates on the third side. -/
theorem BringSetup.exists_side_coordinates {t : Fin 3 → ℝ} (ht : t ∈ Tri) (h2 : t 2 = 0)
    (h0 : t 0 ≠ 0) : ∃ p q r s : ℝ, IsReal p q r s ∧
      B.F (B.s t) (B.s t) 0 / B.F (B.s t) (B.s t) 1 = ⟨p, q⟩ ∧
      B.F (B.s t) (B.s t) 4 / B.F (B.s t) (B.s t) 1 = ⟨r, -s⟩ := by
  have hx := B.coord_one_ne ht h2 h0
  obtain ⟨c, hc, hj⟩ := B.exists_conj ht h2
  set x := B.F (B.s t) (B.s t) with hxd
  have k1 : conj (x 1) = c * x 1 := hj 1
  have k0 : conj (x 0) = c * x 3 := hj 0
  have k2 : conj (x 2) = c * x 4 := hj 2
  have e3 : x 3 / x 1 = conj (x 0 / x 1) := by rw [map_div₀, k0, k1, mul_div_mul_left _ _ hc]
  have e4 : x 4 / x 1 = conj (x 2 / x 1) := by rw [map_div₀, k2, k1, mul_div_mul_left _ _ hc]
  obtain ⟨b1, b2, b3⟩ := (B.model.isB (B.s t)).smul (x 1)⁻¹
  simp only [Pi.smul_apply, smul_eq_mul, Fin.sum_univ_five, ← hxd, inv_mul_eq_div, div_self hx, e3,
    e4] at b1 b2 b3
  refine ⟨(x 0 / x 1).re, (x 0 / x 1).im, (x 2 / x 1).re, (x 2 / x 1).im, ⟨?_, ?_, ?_⟩, rfl, ?_⟩
  · have := congrArg Complex.re b1
    simp only [Complex.add_re, Complex.conj_re, Complex.one_re, Complex.zero_re] at this
    linear_combination this
  · have := congrArg Complex.re b2
    simp only [pow_two, Complex.add_re, Complex.mul_re, Complex.conj_re, Complex.conj_im,
        Complex.one_re,
      Complex.one_im, Complex.zero_re] at this
    linear_combination this
  · have := congrArg Complex.re b3
    simp only [pow_succ, pow_zero, one_mul, Complex.add_re, Complex.mul_re, Complex.mul_im,
      Complex.conj_re, Complex.conj_im, Complex.one_re, Complex.zero_re] at this
    linear_combination this
  · rw [e4]; rfl

end RiemannSurfaceField
