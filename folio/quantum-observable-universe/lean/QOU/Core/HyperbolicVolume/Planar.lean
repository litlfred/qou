import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Complex.Module
import Mathlib.Data.Sign.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Planar identities behind the fan decomposition

* `fan_sign_identity`: over any linearly ordered commutative ring, a generic point lies in a
  triangle exactly as often as the positive fans from a centre cover it minus the negative ones.
* `cross a b = Im(ā b)`, twice the signed area of `(0, a, b)`, with its bilinearity, its scaling
  under `z ↦ z a` and the linear relation between three spoke functions.
* `cone_aux`: barycentric coordinates of a point of a triangle inscribed in a circle, and the
  height identity, in real coordinates.
-/

namespace QOU.HyperbolicVolume

open scoped ComplexConjugate
open Complex

section Signs

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- **The sign identity behind the fan decomposition.** With `s_i` the position of a point
relative to the spokes from `o`, `K_ij` twice the signed areas of the triangles `(o, v_i, v_j)`
and `e_ij = s_j − s_i + K_ij` its position relative to the edges, a generic point lies in the
triangle exactly as often as the positive fans cover it minus the negative ones. -/
theorem fan_sign_identity {s1 s2 s3 K12 K23 K31 : 𝕜}
    (hrel : K23 * s1 + K31 * s2 + K12 * s3 = 0) (harea : 0 < K12 + K23 + K31)
    (h1 : s1 ≠ 0) (h2 : s2 ≠ 0) (h3 : s3 ≠ 0)
    (g12 : s2 - s1 + K12 ≠ 0) (g23 : s3 - s2 + K23 ≠ 0) (g31 : s1 - s3 + K31 ≠ 0) :
    (if 0 < s2 - s1 + K12 ∧ 0 < s3 - s2 + K23 ∧ 0 < s1 - s3 + K31 then 1 else 0 : ℕ)
      + ((if s1 < 0 ∧ 0 < s2 ∧ s2 - s1 + K12 < 0 then 1 else 0)
        + (if s2 < 0 ∧ 0 < s3 ∧ s3 - s2 + K23 < 0 then 1 else 0)
        + (if s3 < 0 ∧ 0 < s1 ∧ s1 - s3 + K31 < 0 then 1 else 0))
    = (if 0 < s1 ∧ s2 < 0 ∧ 0 < s2 - s1 + K12 then 1 else 0)
      + (if 0 < s2 ∧ s3 < 0 ∧ 0 < s3 - s2 + K23 then 1 else 0)
      + (if 0 < s3 ∧ s1 < 0 ∧ 0 < s1 - s3 + K31 then 1 else 0) := by
  have key : (s2 - s1 + K12) * s3 + (s3 - s2 + K23) * s1 + (s1 - s3 + K31) * s2 = 0 := by
    linear_combination hrel
  rcases h1.lt_or_gt with a1 | a1 <;> rcases h2.lt_or_gt with a2 | a2 <;>
    rcases h3.lt_or_gt with a3 | a3 <;> rcases g12.lt_or_gt with b1 | b1 <;>
    rcases g23.lt_or_gt with b2 | b2 <;> rcases g31.lt_or_gt with b3 | b3 <;>
    simp only [a1, a2, a3, b1, b2, b3, not_lt_of_gt, true_and, and_true, if_true,
      if_false, false_and, and_false] <;>
    first
    | rfl
    | (exfalso; nlinarith [key, harea])

/-- The sign identity, with any value in place of `1`. -/
theorem fan_sign_identity' {M : Type*} [AddCommMonoid M] (x : M) {s1 s2 s3 K12 K23 K31 : 𝕜}
    (hrel : K23 * s1 + K31 * s2 + K12 * s3 = 0) (harea : 0 < K12 + K23 + K31)
    (h1 : s1 ≠ 0) (h2 : s2 ≠ 0) (h3 : s3 ≠ 0)
    (g12 : s2 - s1 + K12 ≠ 0) (g23 : s3 - s2 + K23 ≠ 0) (g31 : s1 - s3 + K31 ≠ 0) :
    (if 0 < s2 - s1 + K12 ∧ 0 < s3 - s2 + K23 ∧ 0 < s1 - s3 + K31 then x else 0)
      + ((if s1 < 0 ∧ 0 < s2 ∧ s2 - s1 + K12 < 0 then x else 0)
        + (if s2 < 0 ∧ 0 < s3 ∧ s3 - s2 + K23 < 0 then x else 0)
        + (if s3 < 0 ∧ 0 < s1 ∧ s1 - s3 + K31 < 0 then x else 0))
    = (if 0 < s1 ∧ s2 < 0 ∧ 0 < s2 - s1 + K12 then x else 0)
      + (if 0 < s2 ∧ s3 < 0 ∧ 0 < s3 - s2 + K23 then x else 0)
      + (if 0 < s3 ∧ s1 < 0 ∧ 0 < s1 - s3 + K31 then x else 0) := by
  have h := congrArg (fun n : ℕ => n • x) (fan_sign_identity hrel harea h1 h2 h3 g12 g23 g31)
  simpa only [add_smul, ite_smul, one_smul, zero_smul] using h

/-- A sum that vanishes with a nonzero term has a positive and a negative term. -/
theorem exists_pos_neg {ι : Type*} [Fintype ι] {l : ι → 𝕜} (h : ∑ i, l i = 0) {j : ι}
    (hj : l j ≠ 0) : (∃ i, 0 < l i) ∧ ∃ i, l i < 0 := by
  constructor
  · by_contra hc; push_neg at hc
    exact hj ((Finset.sum_eq_zero_iff_of_nonpos fun i _ => hc i).1 h j (Finset.mem_univ j))
  · by_contra hc; push_neg at hc
    exact hj ((Finset.sum_eq_zero_iff_of_nonneg fun i _ => hc i).1 h j (Finset.mem_univ j))

theorem coe_sign_neg_one_pow_mul (n : ℕ) (d : 𝕜) :
    ((SignType.sign ((-1 : 𝕜) ^ n * d) : SignType) : 𝕜)
      = (-1) ^ n * ((SignType.sign d : SignType) : 𝕜) := by
  rw [sign_mul, SignType.coe_mul, sign_pow, SignType.coe_pow, sign_neg (neg_one_lt_zero)]
  simp

end Signs

/-- The cross product `a × b = Im(ā b)`, twice the signed area of the triangle `(0, a, b)`. -/
def cross (a b : ℂ) : ℝ := (conj a * b).im

theorem cross_eq (a b : ℂ) : cross a b = a.re * b.im - a.im * b.re := by
  simp [cross, mul_im]; ring

/-- `cross a` as a linear functional. -/
def crossL (a : ℂ) : ℂ →ₗ[ℝ] ℝ where
  toFun := cross a
  map_add' x y := by simp only [cross_eq, add_re, add_im]; ring
  map_smul' r x := by simp only [cross_eq, smul_re, smul_im, smul_eq_mul, RingHom.id_apply]; ring

theorem cross_mul_mul (z a b : ℂ) : cross (z * a) (z * b) = normSq z * cross a b := by
  simp only [cross_eq, mul_re, mul_im, normSq_apply]; ring

theorem cross_sub_left (a b c : ℂ) : cross (a - b) c = cross a c - cross b c := by
  simp only [cross_eq, sub_re, sub_im]; ring

theorem cross_sub_right (a b c : ℂ) : cross a (b - c) = cross a b - cross a c := by
  simp only [cross_eq, sub_re, sub_im]; ring

/-- The edge function in terms of the spoke functions: `e_ij = s_j − s_i + K_ij`. -/
theorem cross_edge (o vi vj w : ℂ) :
    cross (vj - vi) (w - vi)
      = cross (vj - o) (w - o) - cross (vi - o) (w - o) + cross (vi - o) (vj - o) := by
  simp only [cross_eq, sub_re, sub_im]; ring

/-- The linear relation between the three spoke functions. -/
theorem cross_relation (a b c w : ℂ) :
    cross b c * cross a w + cross c a * cross b w + cross a b * cross c w = 0 := by
  simp only [cross_eq]; ring

/-- Barycentric coordinates of a point of a triangle inscribed in a circle, and the height
identity, in real coordinates. -/
theorem cone_aux (x1 y1 x2 y2 x3 y3 zx zy t ox oy R : ℝ)
    (e1 : (x1 - ox) ^ 2 + (y1 - oy) ^ 2 = R ^ 2) (e2 : (x2 - ox) ^ 2 + (y2 - oy) ^ 2 = R ^ 2)
    (e3 : (x3 - ox) ^ 2 + (y3 - oy) ^ 2 = R ^ 2)
    (hC : (x2 - x1) * (y3 - y1) - (y2 - y1) * (x3 - x1) ≠ 0) :
    let C := (x2 - x1) * (y3 - y1) - (y2 - y1) * (x3 - x1)
    let E12 := (x2 - x1) * (zy - y1) - (y2 - y1) * (zx - x1)
    let E23 := (x3 - x2) * (zy - y2) - (y3 - y2) * (zx - x2)
    let E31 := (x1 - x3) * (zy - y3) - (y1 - y3) * (zx - x3)
    1 = E23 / C + E31 / C + E12 / C ∧
    zx = E23 / C * x1 + E31 / C * x2 + E12 / C * x3 ∧
    zy = E23 / C * y1 + E31 / C * y2 + E12 / C * y3 ∧
    zx ^ 2 + zy ^ 2 + t ^ 2 = ((zx - ox) ^ 2 + (zy - oy) ^ 2 + t ^ 2 - R ^ 2)
      + E23 / C * (x1 ^ 2 + y1 ^ 2) + E31 / C * (x2 ^ 2 + y2 ^ 2) + E12 / C * (x3 ^ 2 + y3 ^ 2) := by
  intro C E12 E23 E31
  have hsum : E23 + E31 + E12 = C := by simp only [C, E12, E23, E31]; ring
  have hre : E23 * x1 + E31 * x2 + E12 * x3 = C * zx := by simp only [C, E12, E23, E31]; ring
  have him : E23 * y1 + E31 * y2 + E12 * y3 = C * zy := by simp only [C, E12, E23, E31]; ring
  have hkey : E23 * (x1 ^ 2 + y1 ^ 2) + E31 * (x2 ^ 2 + y2 ^ 2) + E12 * (x3 ^ 2 + y3 ^ 2)
      = C * (zx ^ 2 + zy ^ 2 - ((zx - ox) ^ 2 + (zy - oy) ^ 2) + R ^ 2) := by
    linear_combination E23 * e1 + E31 * e2 + E12 * e3 + (2 * ox) * hre + (2 * oy) * him
      + (R ^ 2 - ox ^ 2 - oy ^ 2) * hsum
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← add_div, ← add_div, hsum, div_self hC]
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, hre,
      mul_div_cancel_left₀ _ hC]
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_div, him,
      mul_div_cancel_left₀ _ hC]
  · have h' : E23 / C * (x1 ^ 2 + y1 ^ 2) + E31 / C * (x2 ^ 2 + y2 ^ 2)
        + E12 / C * (x3 ^ 2 + y3 ^ 2)
        = C * (zx ^ 2 + zy ^ 2 - ((zx - ox) ^ 2 + (zy - oy) ^ 2) + R ^ 2) / C := by
      rw [← hkey]; ring
    rw [mul_div_cancel_left₀ _ hC] at h'
    linarith


end QOU.HyperbolicVolume
