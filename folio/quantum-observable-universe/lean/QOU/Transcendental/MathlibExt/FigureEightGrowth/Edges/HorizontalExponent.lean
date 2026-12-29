import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.ExpoFTop

/-!
# Three edges are negligible: `horizontal_exponent`

A step of `Edges`.

Archimedean step: T3 horizontal_exponent
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- the common value of the theta-side exponent on the horizontal edges, for `v = u + A` -/
theorem horizontal_exponent (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) {A : ℝ} (h0 : 0 ≤ A)
    (h1 : A ≤ u) :
    (u * (A ^ 2 - Real.pi ^ 2) + 4 * Real.pi ^ 2 * A) / 2 +
      u * (u * (u + A) + reLi (-(u + A) - u) + reLi (u - (u + A)) + Real.pi ^ 2 / 6) -
      4 * Real.pi ^ 2 * A ≤ 0 := by
  have hs := sq_lt_two hu hu1
  have hpi := Real.pi_gt_three
  have r0 := realExpo_nonpos hu hu1 hu.le le_rfl
  have r1 : reLi 0 = Real.pi ^ 2 / 6 := by
    unfold reLi; rw [Complex.ofReal_zero, Complex.exp_zero, cLiTwo_one, Complex.ofReal_re]
  unfold realExpo at r0
  rw [sub_self, r1] at r0
  have r2 : reLi (-(u + A) - u) ≤ reLi (-u - u) :=
    reLi_mono (by rw [mem_Iic]; linarith) (by rw [mem_Iic]; linarith) (by linarith)
  have r3 : reLi (u - (u + A)) ≤ Real.pi ^ 2 / 6 := reLi_le (by linarith)
  have k1 : u * (u * (u + A) + reLi (-(u + A) - u) + reLi (u - (u + A)) + Real.pi ^ 2 / 6) ≤
      u * (u * A + Real.pi ^ 2 / 2) := mul_le_mul_of_nonneg_left (by nlinarith) hu.le
  have k2 : u * A ^ 2 ≤ u ^ 2 * A := by nlinarith [mul_nonneg hu.le h0]
  have k3 : u ^ 2 * A ≤ 2 * A := mul_le_mul_of_nonneg_right hs.le h0
  have k4 : 9 * A ≤ Real.pi ^ 2 * A := mul_le_mul_of_nonneg_right (by nlinarith) h0
  nlinarith

end MathlibExt.FigureEightGrowth
