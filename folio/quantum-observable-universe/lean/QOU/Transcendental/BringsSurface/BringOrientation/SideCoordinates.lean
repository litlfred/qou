/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringOrientation.BringSetupExistsSideCoordinates
import MathlibExt.BringRealSide
import QOU.BringsSurface.CurveTriangulation.TriangleSides
import QOU.Transcendental.BringsSurface.BringForms.BringSetup

/-!
# The coordinates on a side of the fundamental triangle

On the third side of the fundamental triangle the complex conjugation is the permutation
`(0 3)(2 4)` of the coordinates. So with `x₁ = 1` the coordinates are `z, 1, w, z̄, w̄`. The
coordinate `x₁` vanishes only at the second corner. At the first corner the coordinates are the
powers of a fifth root of unity.

Archimedean step: T3 `BringSetup.exists_corner_root`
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

/-- **The coordinates at the first corner.** -/
theorem BringSetup.exists_corner_root : ∃ l : ℂ, l ^ 5 = 1 ∧ l ≠ 1 ∧ ∃ c : ℂ, c ≠ 0 ∧
    B.F (B.s (corner ℝ 0)) (B.s (corner ℝ 0)) = c • ![l ^ 2, 1, l ^ 4, l ^ 3, l] := by
  obtain ⟨c, hc, hj⟩ := B.exists_conj (corner_mem 0) (e := 2) (corner_ne (by decide))
  obtain ⟨d, hd, hk⟩ := B.exists_conj (corner_mem 0) (e := 1) (corner_ne (by decide))
  have hx := B.coord_one_ne (corner_mem 0) (corner_ne (by decide)) (by simp [corner])
  have hsum := (B.model.isB (B.s (corner ℝ 0))).1
  set x := B.F (B.s (corner ℝ 0)) (B.s (corner ℝ 0)) with hxd
  have j0 : conj (x 0) = c * x 3 := hj 0
  have j1 : conj (x 1) = c * x 1 := hj 1
  have j2 : conj (x 2) = c * x 4 := hj 2
  have j3 : conj (x 3) = c * x 0 := hj 3
  have j4 : conj (x 4) = c * x 2 := hj 4
  have k0 : conj (x 0) = d * x 0 := hk 0
  have k1 : conj (x 1) = d * x 2 := hk 1
  have k2 : conj (x 2) = d * x 1 := hk 2
  have k3 : conj (x 3) = d * x 4 := hk 3
  have k4 : conj (x 4) = d * x 3 := hk 4
  set l := d / c with hl
  have e : ∀ {a b : ℂ}, c * a = d * b → a = l * b := fun {a b} h => by
    rw [hl, div_mul_eq_mul_div, ← h, mul_div_cancel_left₀ _ hc]
  have h4 : x 4 = l * x 1 := e (j2.symm.trans k2)
  have h0 : x 0 = l * x 4 := e (j3.symm.trans k3)
  have h3 : x 3 = l * x 0 := e (j0.symm.trans k0)
  have h2 : x 2 = l * x 3 := e (j4.symm.trans k4)
  have h1 : x 1 = l * x 2 := e (j1.symm.trans k1)
  have h5 : x = x 1 • ![l ^ 2, 1, l ^ 4, l ^ 3, l] := by
    funext i
    fin_cases i
    · show x 0 = x 1 * l ^ 2
      rw [h0, h4]; ring
    · exact (mul_one _).symm
    · show x 2 = x 1 * l ^ 4
      rw [h2, h3, h0, h4]; ring
    · show x 3 = x 1 * l ^ 3
      rw [h3, h0, h4]; ring
    · show x 4 = x 1 * l
      rw [h4]; ring
  refine ⟨l, ?_, fun hl1 => hx ?_, x 1, hx, h5⟩
  · refine mul_right_cancel₀ hx ?_
    rw [one_mul]
    calc l ^ 5 * x 1 = l * (l * (l * (l * (l * x 1)))) := by ring
      _ = x 1 := by rw [← h4, ← h0, ← h3, ← h2, ← h1]
  · rw [Fin.sum_univ_five, h2, h3, h0, h4, hl1] at hsum
    linear_combination hsum / 5

end RiemannSurfaceField
