import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Backing for `prop:markov-trace-ratio-exact`

Write `s = q^{1/2}`. The Jones value of a closure of `β ∈ B_n` is
`J = C(n, s) · f^{−w(β)} · tr_M(β)` with `C(n, s) = (−s − s⁻¹)^{n−1}` and the
framing base `f = −s⁻³ = −q^{−3/2}`.

1. Over any field, if `s ≠ 0`, `s² + 1 ≠ 0` (so `C ≠ 0`) and `tr_M(β₂) ≠ 0`,
   then `J₁ / J₂ = f^{w₂ − w₁} · tr_M(β₁)/tr_M(β₂)`, and `J₁/J₂ = tr₁/tr₂` when
   the writhes agree.  (`q > 0` gives `s > 0`, hence both side conditions.)
2. Rescaling the trace by a constant `c`: Gram entries and costs are multiplied
   by `c`, so their ratios are unchanged (`c ≠ 0`); and over an ordered field with
   `c > 0`, a point minimises `t · x` over any feasible set iff it minimises
   `(c t) · x`, and `y` is dual-feasible (`Aᵀ y ≤ t`) iff `c y` is dual-feasible
   for `c t`.
-/

namespace QOU.MassTheory.Backing.MarkovTraceRatioExact

open Finset

section Jones

variable {K : Type*} [Field K]

/-- `J = (−s − s⁻¹)^{n−1} · f^{−w} · tr`, with `f = −s⁻³`. -/
def jonesValue (s : K) (n : ℕ) (w : ℤ) (tr : K) : K :=
  (-s - s⁻¹) ^ (n - 1) * (-s⁻¹ ^ 3) ^ (-w) * tr

theorem strandFactor_ne_zero (s : K) (n : ℕ) (hs : s ≠ 0) (hs1 : s ^ 2 + 1 ≠ 0) :
    (-s - s⁻¹) ^ (n - 1) ≠ 0 := by
  apply pow_ne_zero
  intro h
  apply hs1
  have : s * (-s - s⁻¹) = -(s ^ 2 + 1) := by field_simp; ring
  rw [h, mul_zero] at this
  linear_combination this

/-- **`prop:markov-trace-ratio-exact`, Jones part.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/markov-trace-ratio-exact.md
theorem jones_ratio (s : K) (n : ℕ) (w₁ w₂ : ℤ) (t₁ t₂ : K)
    (hs : s ≠ 0) (hs1 : s ^ 2 + 1 ≠ 0) (ht₂ : t₂ ≠ 0) :
    jonesValue s n w₂ t₂ ≠ 0 ∧
    jonesValue s n w₁ t₁ / jonesValue s n w₂ t₂ = (-s⁻¹ ^ 3) ^ (w₂ - w₁) * (t₁ / t₂) ∧
    (w₁ = w₂ → jonesValue s n w₁ t₁ / jonesValue s n w₂ t₂ = t₁ / t₂) := by
  have hC := strandFactor_ne_zero s n hs hs1
  have hf : (-s⁻¹ ^ 3 : K) ≠ 0 := neg_ne_zero.mpr (pow_ne_zero 3 (inv_ne_zero hs))
  have hJ2 : jonesValue s n w₂ t₂ ≠ 0 :=
    mul_ne_zero (mul_ne_zero hC (zpow_ne_zero _ hf)) ht₂
  have hratio : jonesValue s n w₁ t₁ / jonesValue s n w₂ t₂
      = (-s⁻¹ ^ 3) ^ (w₂ - w₁) * (t₁ / t₂) := by
    rw [div_eq_iff hJ2]
    unfold jonesValue
    have e : (-s⁻¹ ^ 3 : K) ^ (w₂ - w₁) * (-s⁻¹ ^ 3) ^ (-w₂) = (-s⁻¹ ^ 3) ^ (-w₁) := by
      rw [← zpow_add₀ hf]; congr 1; ring
    rw [← e]
    have ht : t₁ / t₂ * t₂ = t₁ := div_mul_cancel₀ t₁ ht₂
    linear_combination (-((-s - s⁻¹) ^ (n - 1) * (-s⁻¹ ^ 3) ^ (w₂ - w₁) *
      (-s⁻¹ ^ 3) ^ (-w₂))) * ht
  refine ⟨hJ2, hratio, fun h => ?_⟩
  rw [hratio, h, sub_self, zpow_zero, one_mul]

end Jones

section Scaling

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {ι κ : Type*} [Fintype ι] [Fintype κ]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Ratios of Gram entries / costs are unchanged by a global rescaling `c ≠ 0`. -/
theorem ratio_scale_invariant (c a b : K) (hc : c ≠ 0) : (c * a) / (c * b) = a / b :=
  mul_div_mul_left a b hc

/-- A point minimises `t · x` over `F` iff it minimises `(c t) · x`, for `c > 0`. -/
theorem argmin_scale_invariant (c : K) (hc : 0 < c) (t : ι → K) (F : Set (ι → K))
    (xs : ι → K) :
    (∀ x ∈ F, ∑ i, t i * xs i ≤ ∑ i, t i * x i) ↔
      (∀ x ∈ F, ∑ i, (c * t i) * xs i ≤ ∑ i, (c * t i) * x i) := by
  simp only [mul_assoc, ← Finset.mul_sum]
  exact forall₂_congr fun x _ => (mul_le_mul_iff_of_pos_left hc).symm

omit [Fintype ι] in
/-- `y` is dual feasible for `(A, t)` iff `c y` is dual feasible for `(A, c t)`. -/
theorem dual_feasible_scale (c : K) (hc : 0 < c) (A : κ → ι → K) (t : ι → K)
    (y : κ → K) :
    (∀ j, ∑ i, A i j * y i ≤ t j) ↔ (∀ j, ∑ i, A i j * (c * y i) ≤ c * t j) := by
  refine forall_congr' fun j => ?_
  have : ∑ i, A i j * (c * y i) = c * ∑ i, A i j * y i := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  rw [this, mul_le_mul_iff_of_pos_left hc]

/-- **`prop:markov-trace-ratio-exact`, bundled.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/markov-trace-ratio-exact.md
theorem markov_trace_ratio_exact (s : K) (n : ℕ) (w₁ w₂ : ℤ) (t₁ t₂ : K)
    (hs : 0 < s) (ht₂ : t₂ ≠ 0) (c : K) (hc : 0 < c)
    (G : ι → ι → K) (t : ι → K) (A : κ → ι → K) (F : Set (ι → K)) (xs : ι → K)
    (y : κ → K) :
    jonesValue s n w₁ t₁ / jonesValue s n w₂ t₂ = (-s⁻¹ ^ 3) ^ (w₂ - w₁) * (t₁ / t₂) ∧
    (w₁ = w₂ → jonesValue s n w₁ t₁ / jonesValue s n w₂ t₂ = t₁ / t₂) ∧
    (∀ i j k l, (c * G i j) / (c * G k l) = G i j / G k l) ∧
    (∀ i j, (c * t i) / (c * t j) = t i / t j) ∧
    ((∀ x ∈ F, ∑ i, t i * xs i ≤ ∑ i, t i * x i) ↔
      (∀ x ∈ F, ∑ i, (c * t i) * xs i ≤ ∑ i, (c * t i) * x i)) ∧
    ((∀ j, ∑ i, A i j * y i ≤ t j) ↔ (∀ j, ∑ i, A i j * (c * y i) ≤ c * t j)) := by
  have hs1 : s ^ 2 + 1 ≠ 0 := ne_of_gt (add_pos (pow_pos hs 2) one_pos)
  obtain ⟨-, h1, h2⟩ := jones_ratio s n w₁ w₂ t₁ t₂ hs.ne' hs1 ht₂
  exact ⟨h1, h2, fun _ _ _ _ => ratio_scale_invariant c _ _ hc.ne',
    fun _ _ => ratio_scale_invariant c _ _ hc.ne',
    argmin_scale_invariant c hc t F xs, dual_feasible_scale c hc A t y⟩

end Scaling

end QOU.MassTheory.Backing.MarkovTraceRatioExact
