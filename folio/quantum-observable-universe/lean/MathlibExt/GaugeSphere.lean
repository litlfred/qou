import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# The unit sphere of a gauge

Let `F` be a real vector space, and let `n` be a function on `F` that is positive outside `0` and
satisfies `n (t x) = t (n x)` for `t > 0` (`Gauge`). Each ray from `0` meets the unit sphere `n = 1`
in one point (`Gauge.proj`). The point opposite to a point `a` of the sphere is the point on the ray
of `-a` (`Gauge.opp`). A line through `0` meets the sphere in `a` and its opposite point only
(`Gauge.eq_or_opp`).

The base is `ℝ`, because the applications are to spheres in real vector spaces.
-/

/-- A gauge: positive outside `0` and homogeneous for positive factors. -/
structure Gauge {F : Type*} [AddCommGroup F] [Module ℝ F] (n : F → ℝ) : Prop where
  pos : ∀ x, x ≠ 0 → 0 < n x
  hom : ∀ t x, 0 < t → n (t • x) = t * n x

namespace Gauge

variable {F : Type*} [AddCommGroup F] [Module ℝ F] {n : F → ℝ} (h : Gauge n)

include h in
theorem zero : n 0 = 0 := by
  have h1 := h.hom 2 0 two_pos
  rw [smul_zero] at h1
  linarith

include h in
theorem ne_zero (x : {x : F // n x = 1}) : x.1 ≠ 0 := fun e => by
  have h1 := x.2
  rw [e, h.zero] at h1
  exact zero_ne_one h1

/-- The projection to the sphere along the rays. -/
noncomputable def proj (x : F) (hx : x ≠ 0) : {x : F // n x = 1} :=
  ⟨(n x)⁻¹ • x, by rw [h.hom _ _ (inv_pos.mpr (h.pos x hx)), inv_mul_cancel₀ (h.pos x hx).ne']⟩

/-- The opposite point. -/
noncomputable def opp (a : {x : F // n x = 1}) : {x : F // n x = 1} :=
  h.proj (-a.1) (neg_ne_zero.mpr (h.ne_zero a))

theorem proj_self (x : {x : F // n x = 1}) (hx : x.1 ≠ 0) : h.proj x.1 hx = x :=
  Subtype.ext (by change (n x.1)⁻¹ • x.1 = x.1; rw [x.2, inv_one, one_smul])

include h in
theorem eq_of_smul {x y : {x : F // n x = 1}} {c : ℝ} (hc : 0 < c) (e : x.1 = c • y.1) :
    x = y := by
  have h1 := h.hom c y.1 hc
  rw [← e, x.2, y.2, mul_one] at h1
  exact Subtype.ext (by rw [e, ← h1, one_smul])

theorem eq_opp {x a : {x : F // n x = 1}} {c : ℝ} (hc : c < 0) (e : x.1 = c • a.1) :
    x = h.opp a := by
  have h1 := h.pos _ (neg_ne_zero.mpr (h.ne_zero a))
  refine h.eq_of_smul (c := -c * n (-a.1)) (mul_pos (neg_pos.mpr hc) h1) ?_
  change _ = _ • ((n (-a.1))⁻¹ • -a.1)
  rw [smul_smul, mul_assoc, mul_inv_cancel₀ h1.ne', mul_one, smul_neg, neg_smul, neg_neg, e]

theorem eq_or_opp {x a : {x : F // n x = 1}} {c : ℝ} (e : x.1 = c • a.1) :
    x = a ∨ x = h.opp a := by
  rcases lt_trichotomy c 0 with h1 | h1 | h1
  · exact Or.inr (h.eq_opp h1 e)
  · exact absurd (by rw [e, h1, zero_smul]) (h.ne_zero x)
  · exact Or.inl (h.eq_of_smul h1 e)

theorem opp_eq (a : {x : F // n x = 1}) : (h.opp a).1 = (-(n (-a.1))⁻¹) • a.1 := by
  rw [neg_smul, ← smul_neg]; rfl

theorem opp_opp (a : {x : F // n x = 1}) : h.opp (h.opp a) = a := by
  have h1 := inv_pos.mpr (h.pos _ (neg_ne_zero.mpr (h.ne_zero a)))
  have h2 := inv_pos.mpr (h.pos _ (neg_ne_zero.mpr (h.ne_zero (h.opp a))))
  refine h.eq_of_smul (mul_pos h2 h1) ?_
  rw [h.opp_eq, h.opp_eq a, smul_smul, neg_mul_neg]

theorem ne_opp (a : {x : F // n x = 1}) : a ≠ h.opp a := fun e => by
  have h1 := inv_pos.mpr (h.pos _ (neg_ne_zero.mpr (h.ne_zero a)))
  have h2 := h.opp_eq a
  rw [← e] at h2
  have h3 : (1 + (n (-a.1))⁻¹) • a.1 = 0 := by
    rw [add_smul, one_smul]
    nth_rw 1 [h2]
    rw [neg_smul, neg_add_cancel]
  exact h.ne_zero a ((smul_eq_zero.mp h3).resolve_left (by linarith))

/-- The segment from `x` to `a` meets the ray of `-a` only if `x` is opposite to `a`. -/
theorem segment_ne {x a : {x : F // n x = 1}} (hx : x ≠ h.opp a) {t c : ℝ}
    (t0 : 0 ≤ t) (t1 : t ≤ 1) (hc : 0 ≤ c) : (1 - t) • x.1 + t • a.1 ≠ -(c • a.1) := fun e => by
  have e1 : (1 - t) • x.1 = (-(t + c)) • a.1 := by
    rw [neg_smul, add_smul, neg_add]
    rw [← e]; abel
  rcases t1.lt_or_eq with h1 | h1
  · have h2 : 0 < 1 - t := sub_pos.mpr h1
    have e2 : x.1 = ((1 - t)⁻¹ * -(t + c)) • a.1 := by
      rw [mul_smul, ← e1, smul_smul, inv_mul_cancel₀ h2.ne', one_smul]
    rcases (add_nonneg t0 hc).eq_or_lt with h3 | h3
    · rw [← h3, neg_zero, mul_zero, zero_smul] at e2
      exact h.ne_zero x e2
    · exact hx (h.eq_opp (mul_neg_of_pos_of_neg (inv_pos.mpr h2) (neg_neg_of_pos h3)) e2)
  · rw [h1, sub_self, zero_smul] at e1
    exact h.ne_zero a ((smul_eq_zero.mp e1.symm).resolve_left (by linarith))

end Gauge
