import Mathlib.Data.Int.Interval
import QOU.Core.HyperbolicVolume.ParabolicColours

/-!
# Horoballs of Gaussian vectors are disjoint

A vector `v = (a, b)` over `ℂ` has the size `N v z t = |a - b z|² + |b|² t²` at the point `(z, t)` of the
upper half space, and its horoball is `N v z t < t`. For two vectors,
`t² |a d - b c|² ≤ N u z t · N v z t` (`dt_mul_le`). So if a point lies in the horoballs of two vectors
over the Gaussian integers, their determinant is zero, and they have the same point at infinity
(`dt_eq_zero_of_mem`).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Complex

/-- The size of the vector `(a, b)` at the point `(z, t)`. -/
def sizeAt (a b z : ℂ) (t : ℝ) : ℝ := normSq (a - b * z) + normSq b * t ^ 2

/-- **Hadamard's inequality** for the Hermitian form of a point of the upper half space. -/
theorem dt_mul_le (a b c d z : ℂ) (t : ℝ) :
    t ^ 2 * normSq (a * d - b * c) ≤ sizeAt a b z t * sizeAt c d z t := by
  have h : sizeAt a b z t * sizeAt c d z t
      = normSq ((a - b * z) * (starRingEnd ℂ) (c - d * z) + b * (starRingEnd ℂ) d * (t ^ 2 : ℝ))
        + t ^ 2 * normSq (a * d - b * c) := by
    simp only [sizeAt, normSq_apply, mul_re, mul_im, sub_re, sub_im, add_re, add_im, conj_re,
      conj_im, ofReal_re, ofReal_im]
    ring
  rw [h]
  linarith [normSq_nonneg ((a - b * z) * (starRingEnd ℂ) (c - d * z)
    + b * (starRingEnd ℂ) d * (t ^ 2 : ℝ))]

/-- **Two Gaussian vectors whose horoballs meet are proportional.** -/
theorem dt_eq_zero_of_mem {u v : Vec GaussianInt} {z : ℂ} {t : ℝ}
    (hu : sizeAt (GaussianInt.toComplex u.a) (GaussianInt.toComplex u.b) z t < t)
    (hv : sizeAt (GaussianInt.toComplex v.a) (GaussianInt.toComplex v.b) z t < t) : dt u v = 0 := by
  have h1 := dt_mul_le (GaussianInt.toComplex u.a) (GaussianInt.toComplex u.b)
    (GaussianInt.toComplex v.a) (GaussianInt.toComplex v.b) z t
  have hnn : ∀ a b : ℂ, 0 ≤ sizeAt a b z t := fun a b =>
    add_nonneg (normSq_nonneg _) (mul_nonneg (normSq_nonneg _) (sq_nonneg t))
  have h2 : t ^ 2 * normSq (GaussianInt.toComplex u.a * GaussianInt.toComplex v.b
      - GaussianInt.toComplex u.b * GaussianInt.toComplex v.a) < t ^ 2 * 1 := by
    refine h1.trans_lt ?_
    rw [mul_one, sq]
    exact mul_lt_mul'' hu hv (hnn _ _) (hnn _ _)
  have h3 := lt_of_mul_lt_mul_left h2 (sq_nonneg t)
  have h4 : GaussianInt.toComplex u.a * GaussianInt.toComplex v.b
      - GaussianInt.toComplex u.b * GaussianInt.toComplex v.a = GaussianInt.toComplex (dt u v) := by
    rw [dt, map_sub, map_mul, map_mul]
  rw [h4, ← GaussianInt.intCast_real_norm] at h3
  have h5 : (dt u v).norm < 1 := by exact_mod_cast h3
  have h6 : 0 ≤ (dt u v).norm := GaussianInt.norm_nonneg _
  exact GaussianInt.norm_eq_zero.1 (by omega)

/-- Finitely many Gaussian integers have bounded norm. -/
theorem finite_normSq_le (r : ℝ) : {x : GaussianInt | normSq (GaussianInt.toComplex x) ≤ r}.Finite := by
  obtain ⟨n, hn⟩ := exists_nat_ge r
  refine Set.Finite.subset (((Set.finite_Icc (-(n : ℤ)) n).prod
    (Set.finite_Icc (-(n : ℤ)) n)).image fun p => (⟨p.1, p.2⟩ : GaussianInt)) fun x hx => ?_
  have h : x.norm ≤ n := by
    have h1 : (x.norm : ℝ) ≤ n := by rw [GaussianInt.intCast_real_norm]; exact hx.trans hn
    exact_mod_cast h1
  rw [Zsqrtd.norm_def] at h
  have key : ∀ a b : ℤ, a * a + b * b ≤ n → -(n : ℤ) ≤ a ∧ a ≤ n := fun a b hab => by
    constructor <;> nlinarith [mul_self_nonneg b, Int.le_self_sq a, Int.le_self_sq (-a)]
  exact ⟨(x.re, x.im), ⟨key x.re x.im (by linarith), key x.im x.re (by linarith)⟩, rfl⟩

end QOU.HyperbolicVolume
