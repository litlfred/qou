import QOU.Core.AetherParameterAlgebra
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith

/-!
# Uniqueness of the aether deformation parameter

Content block `thm:aether-parameter-unique`. The scalars are an ordered commutative ring `R`, such as `ℝ`, and the
braiding `c` is an element of an `R`-algebra `E` with `R ⊆ E`. No division is used: `q⁻¹` is an element `r` with `q r = 1`.

* `exactly_one_positive`: if `λ₊ λ₋ = -1`, exactly one of `λ₊`, `λ₋` is positive.
* `parameter_of_braiding`: two positive parameters `q`, `q'` for which `c` satisfies the Hecke relation are equal.
* `aether_parameter_every_item`: every item of the theorem.
-/

set_option autoImplicit false

namespace QOU.AetherParameterAlgebra

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **One sign each.** If `λ₊ λ₋ = -1`, exactly one of the two scalars is positive, and the other is negative. -/
theorem exactly_one_positive {lp lm : R} (h : lp * lm = -1) : (0 < lp ∧ lm < 0) ∨ (lp < 0 ∧ 0 < lm) := by
  rcases lt_trichotomy lp 0 with h1 | h1 | h1
  · refine Or.inr ⟨h1, ?_⟩
    by_contra h2
    have := mul_nonneg_of_nonpos_of_nonpos h1.le (not_lt.mp h2)
    linarith
  · rw [h1, zero_mul] at h; linarith
  · refine Or.inl ⟨h1, ?_⟩
    by_contra h2
    have := mul_nonneg h1.le (not_lt.mp h2)
    linarith

/-- Two positive scalars with inverses `r`, `r'` and `q - r = q' - r'` are equal. -/
theorem eq_of_sub_inv_eq {q r q' r' : R} (hq : 0 < q) (hq' : 0 < q') (h : q * r = 1) (h' : q' * r' = 1)
    (e : q - r = q' - r') : q = q' := by
  have h1 : (q - q') * (q * q' + 1) = 0 := by linear_combination q * q' * e + q' * h - q * h'
  rcases mul_eq_zero.mp h1 with h2 | h2
  · exact sub_eq_zero.mp h2
  · have := mul_pos hq hq'; linarith

variable {E : Type*} [Ring E] [Algebra R E]

/-- **The braiding determines the parameter.** If `c` satisfies the Hecke relation with the positive parameters `q` and `q'`,
then `q = q'`. -/
theorem parameter_of_braiding (hE : Function.Injective (algebraMap R E)) {c : E} {q r q' r' : R}
    (hq : 0 < q) (hq' : 0 < q') (h : q * r = 1) (h' : q' * r' = 1)
    (hc : (c - algebraMap R E q) * (c + algebraMap R E r) = 0)
    (hc' : (c - algebraMap R E q') * (c + algebraMap R E r') = 0) : q = q' := by
  have key : ∀ {x y : R}, x * y = 1 → (c - algebraMap R E x) * (c + algebraMap R E y) = 0 →
      c * c - algebraMap R E (x - y) * c = 1 := by
    intro x y hxy hx
    have e1 : (c - algebraMap R E x) * (c + algebraMap R E y)
        = c * c + c * algebraMap R E y - algebraMap R E x * c - algebraMap R E x * algebraMap R E y := by noncomm_ring
    rw [e1, ← map_mul, hxy, map_one, ← Algebra.commutes y c, sub_eq_zero] at hx
    rw [← hx, map_sub, sub_mul]; abel
  have k1 := key h hc
  have k2 := key h' hc'
  have h3 : algebraMap R E ((q - r) - (q' - r')) * c = 0 := by
    rw [map_sub, sub_mul, sub_eq_zero]
    exact sub_right_injective (k1.trans k2.symm)
  have h4 : algebraMap R E ((q - r) - (q' - r')) = 0 := by
    calc algebraMap R E ((q - r) - (q' - r'))
        = algebraMap R E ((q - r) - (q' - r')) * (c * (c - algebraMap R E (q - r))) := by
          rw [mul_sub, ← Algebra.commutes (q - r) c, k1, mul_one]
      _ = 0 := by rw [← mul_assoc, h3, zero_mul]
  exact eq_of_sub_inv_eq hq hq' h h' (sub_eq_zero.mp (hE (by rw [h4, map_zero])))

/-- **The aether deformation parameter is unique, every item.** Let the braiding `c` satisfy `(c - λ₊)(c - λ₋) = 0` with scalars
`λ₊ λ₋ = -1` in an ordered commutative ring.

1. Exactly one of `λ₊`, `λ₋` is positive.
2. For every `q` with inverse `r` such that `c` satisfies the Hecke relation `(c - q)(c + r) = 0` and `q > 0`, the pair
   `{q, -r}` is the pair `{λ₊, λ₋}`, and `q` is its positive member.
3. There is exactly one such `q`. So the parameter depends on the braiding alone. -/
theorem aether_parameter_every_item (hE : Function.Injective (algebraMap R E)) {c : E} {lp lm : R} (hl : lp * lm = -1)
    (hc : (c - algebraMap R E lp) * (c - algebraMap R E lm) = 0) :
    ((0 < lp ∧ lm < 0) ∨ (lp < 0 ∧ 0 < lm)) ∧
    (∀ q r : R, 0 < q → q * r = 1 → (c - algebraMap R E q) * (c + algebraMap R E r) = 0 →
      (q = lp ∧ -r = lm) ∨ (q = lm ∧ -r = lp)) ∧
    ∃! q : R, 0 < q ∧ ∃ r, q * r = 1 ∧ (c - algebraMap R E q) * (c + algebraMap R E r) = 0 := by
  have hc2 : (c - algebraMap R E lm) * (c - algebraMap R E lp) = 0 := by
    rw [← hc, sub_mul, sub_mul, mul_sub, mul_sub, mul_sub, mul_sub, ← Algebra.commutes lp c, ← Algebra.commutes lm c,
      ← map_mul, ← map_mul, mul_comm lm lp]
    abel
  have p1 : lp * (-lm) = 1 := by linear_combination -hl
  have p2 : lm * (-lp) = 1 := by linear_combination -hl
  have c1 : (c - algebraMap R E lp) * (c + algebraMap R E (-lm)) = 0 := by rw [map_neg, ← sub_eq_add_neg]; exact hc
  have c2 : (c - algebraMap R E lm) * (c + algebraMap R E (-lp)) = 0 := by rw [map_neg, ← sub_eq_add_neg]; exact hc2
  have hs := exactly_one_positive hl
  have inv_unique : ∀ {q r s : R}, q * r = 1 → q * s = 1 → r = s := fun {q r s} h1 h2 => by
    linear_combination s * h1 - r * h2
  refine ⟨hs, fun q r hq h hcq => ?_, ?_⟩
  · rcases hs with ⟨h1, _⟩ | ⟨_, h1⟩
    · have e := parameter_of_braiding hE hq h1 h p1 hcq c1
      subst e
      exact Or.inl ⟨rfl, by rw [inv_unique h p1, neg_neg]⟩
    · have e := parameter_of_braiding hE hq h1 h p2 hcq c2
      subst e
      exact Or.inr ⟨rfl, by rw [inv_unique h p2, neg_neg]⟩
  · rcases hs with ⟨h1, _⟩ | ⟨_, h1⟩
    · exact ⟨lp, ⟨h1, _, p1, c1⟩, fun q ⟨hq, r, h, hcq⟩ => parameter_of_braiding hE hq h1 h p1 hcq c1⟩
    · exact ⟨lm, ⟨h1, _, p2, c2⟩, fun q ⟨hq, r, h, hcq⟩ => parameter_of_braiding hE hq h1 h p2 hcq c2⟩

/-- **The positive eigenvalue is canonical.** If `p` is a positive element of `{q, -r}`, `q r = 1` and `q > 0`, then `p = q`. -/
theorem aether_parameter_unique {q r p : R} (hq : 0 < q) (h : q * r = 1) (hp : p = q ∨ p = -r) (hpos : 0 < p) : p = q := by
  rcases hp with rfl | rfl
  · rfl
  · rcases exactly_one_positive (show q * (-r) = -1 by linear_combination -h) with ⟨_, h2⟩ | ⟨h1, _⟩
    · exact absurd h2 (not_lt.mpr hpos.le)
    · exact absurd h1 (not_lt.mpr hq.le)

/-- For a unit `q` with inverse `r`, exactly one of `q`, `-r` is positive, and a positive element of the pair is `q` when `q > 0`. -/
theorem aether_parameter_unique' {q r : R} (h : q * r = 1) :
    (0 < q ↔ ¬ 0 < -r) ∧ (0 < q → ∀ p : R, (p = q ∨ p = -r) → 0 < p → p = q) := by
  refine ⟨?_, fun hq p hp hpos => aether_parameter_unique hq h hp hpos⟩
  rcases exactly_one_positive (show q * (-r) = -1 by linear_combination -h) with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨fun _ => not_lt.mpr h2.le, fun _ => h1⟩
  · exact ⟨fun h3 => absurd h3 (not_lt.mpr h1.le), fun h3 => absurd h2 h3⟩

end Ordered

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/substrate-parameter-unique.ts
end QOU.AetherParameterAlgebra
