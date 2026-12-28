/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringRealSide
import QOU.BringsSurface.CurveTriangulation.TriangleSides
import QOU.Transcendental.BringsSurface.BringForms.BringSetup

/-!
# The coordinates on a side of the fundamental triangle

On the third side of the fundamental triangle the complex conjugation is the permutation
`(0 3)(2 4)` of the coordinates. So with `x₁ = 1` the coordinates are `z, 1, w, z̄, w̄`. The
coordinate `x₁` vanishes only at the second corner. At the first corner the coordinates are the
powers of a fifth root of unity.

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

/-- On a side the complex conjugation permutes the coordinates. -/
theorem BringSetup.exists_conj {t : Fin 3 → ℝ} (ht : t ∈ Tri) {e : Fin 3} (he : t e = 0) :
    ∃ c : ℂ, c ≠ 0 ∧ ∀ i, conj (B.F (B.s t) (B.s t) i) =
      c * B.F (B.s t) (B.s t) (QOU.Brings.ChamberTable.std e i) := by
  obtain ⟨c, hc, h1⟩ := B.S.kappa_spec (B.s t)
  obtain ⟨d, -, h2⟩ := B.S.act_spec (QOU.Brings.ChamberTable.std e) (B.s t)
  rw [← B.std e t ht he, h1] at h2
  have h0 : ∀ i, conj (B.F (B.s t) (B.s t) i) =
      c⁻¹ * d * B.F (B.s t) (B.s t) (QOU.Brings.ChamberTable.std e i) := fun i => by
    have h3 : c * conj (B.F (B.s t) (B.s t) i) =
        d * B.F (B.s t) (B.s t) ((QOU.Brings.ChamberTable.std e)⁻¹ i) := congrFun h2 i
    rw [inv_eq_of_mul_eq_one_left (std_sq e)] at h3
    rw [mul_assoc, ← h3, inv_mul_cancel_left₀ hc]
  refine ⟨c⁻¹ * d, fun h => B.model.ne (B.s t) (funext fun i => ?_), h0⟩
  have h3 := h0 i
  rw [h, zero_mul] at h3
  exact (map_eq_zero _).1 h3

theorem BringSetup.coord_one_ne {t : Fin 3 → ℝ} (ht : t ∈ Tri) (h2 : t 2 = 0) (h0 : t 0 ≠ 0) :
    B.F (B.s t) (B.s t) 1 ≠ 0 := fun h => h0 (by
  have h1 := (forms_zero (B.model.isB (B.s t)) (B.model.ne (B.s t))).2.1.1 (by
    simp [formQ, e5, h])
  rw [(B.tri t ht).1, h2, add_zero] at h1
  exact h1)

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
