import MathlibExt.WeightFiltration
import QOU.Transcendental.MathlibExt.HermiteLindemann
import QOU.Transcendental.MathlibExt.Polylog.Basic.PolylogOne

/-!
# The weight of classical polylogarithms at algebraic numbers

`value 1` is the set of the logarithms of algebraic numbers, all `λ` with `e^λ` algebraic, and
`value k`, for `k ≥ 2`, the set of the numbers `Li_k(α)` with `α` algebraic and `|α| ≤ 1`. Step `n` of
the filtration `periods n` is spanned over the algebraic numbers by the products of such numbers of
total weight at most `n`. `weight_of_values`:

* `Li_k(α)` lies in step `k`, for `k ≥ 1`;
* every logarithm `λ ≠ 0` of an algebraic number lies in step `1` and not in step `0`;
* `e^α` does not lie in step `0` for algebraic `α ≠ 0`;
* step `0` is the algebraic numbers, the steps increase, and they multiply.

So the filtration grows at `n = 1`. It grows at `n = 2` by a theorem of Roy
(`exists_weight_two`, in the file `PolylogWeightTwo`). Whether it grows at each `n ≥ 3` is open (`GrowsAtEveryStep`).

Archimedean step: T3 `weight_of_values`

-- Ref: [lindemann1882]
-/

set_option autoImplicit false

namespace PolylogWeight

open Complex MathlibExt.WeightFiltration

/-- The algebraic numbers. -/
noncomputable abbrev Alg : Subalgebra ℚ ℂ := algebraicClosure ℚ ℂ |>.toSubalgebra

/-- The values of weight `k`. -/
def value (k : ℕ) : Set ℂ :=
  if k = 1 then {l | IsAlgebraic ℚ (exp l)}
  else {y | ∃ α : ℂ, IsAlgebraic ℚ α ∧ ‖α‖ ≤ 1 ∧ y = Polylog.polylog k α}

/-- Step `n` of the filtration by weight. -/
noncomputable def periods (n : ℕ) : Submodule Alg ℂ := weight Alg value n

/-- The open part: every step from `3` on contains a number that is not in the step before. -/
def GrowsAtEveryStep : Prop := ∀ n, 3 ≤ n → ∃ y ∈ periods n, y ∉ periods (n - 1)

theorem weight_of_values :
    (∀ k α, 1 ≤ k → IsAlgebraic ℚ α → (‖α‖ < 1 ∨ 2 ≤ k ∧ ‖α‖ ≤ 1) →
      Polylog.polylog k α ∈ periods k) ∧
    (∀ l : ℂ, l ≠ 0 → IsAlgebraic ℚ (exp l) → l ∈ periods 1 ∧ l ∉ periods 0) ∧
    (∀ α : ℂ, α ≠ 0 → IsAlgebraic ℚ α → exp α ∉ periods 0) ∧
    (∀ x : ℂ, x ∈ periods 0 ↔ IsAlgebraic ℚ x) ∧
    (∀ m n, m ≤ n → periods m ≤ periods n) ∧
    ∀ m n x y, x ∈ periods m → y ∈ periods n → x * y ∈ periods (m + n) := by
  have zero : ∀ x : ℂ, x ∈ periods 0 → IsAlgebraic ℚ x := fun x hx => by
    obtain ⟨a, rfl⟩ := mem_weight_zero.1 hx
    exact mem_algebraicClosure_iff.1 a.2
  refine ⟨fun k α hk hα h => mem_weight hk ?_, fun l hl h => ⟨mem_weight le_rfl ?_, fun h0 =>
    transcendental_exp (zero l h0) hl h⟩, fun α h0 hα h => transcendental_exp hα h0 (zero _ h),
    fun x => ⟨zero x, fun hx => mem_weight_zero.2 ⟨⟨x, mem_algebraicClosure_iff.2 hx⟩, rfl⟩⟩,
    fun _ _ => weight_mono, fun _ _ _ _ => mul_mem_weight⟩
  · rcases eq_or_ne k 1 with rfl | h1
    · have h2 : ‖α‖ < 1 := h.resolve_right fun h => by omega
      have h3 : (1 : ℂ) - α ≠ 0 := fun h3 => by
        rw [← sub_eq_zero.1 h3, norm_one] at h2; exact lt_irrefl _ h2
      change IsAlgebraic ℚ (exp (Polylog.polylog 1 α))
      rw [Polylog.polylog_one h2, exp_neg, exp_log h3]
      exact (isAlgebraic_one.sub hα).inv
    · rw [value, ite_eq_right h1]
      exact ⟨α, hα, h.elim le_of_lt And.right, rfl⟩
  · exact h

end PolylogWeight
