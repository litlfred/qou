import MathlibExt.QBorelLevel.Kernel
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# A kernel of level `δ` decays faster than every geometric sequence

If `|q| > 1`, the numbers `t₋ₙ` of a kernel of level `δ` satisfy `|t₋ₙ| ρⁿ ≤ C` for every `ρ`: the
quotient of the terms `n + δ` and `n` is `|q|⁻ⁿ ρ^δ`, which is at most one from some `n` on.

Archimedean step: T1 exists_kernel_bound
-/

namespace MathlibExt.QBorelLevel

open Finset Filter

/-- The Laurent series `∑ Uₙ zⁿ` with coefficients in a normed space converges near `0` outside
`0`, with at most a pole at `0`: `U ∈ E ⊗ K({z})`. -/
def IsConvLaurent {E : Type*} [NormedAddCommGroup E] (U : ℤ → E) : Prop :=
  (∃ N : ℤ, ∀ n < N, U n = 0) ∧ ∃ C R : ℝ, 0 < R ∧ ∀ n : ℕ, ‖U n‖ ≤ C * R ^ n

variable {K : Type*} [NormedField K]

theorem exists_kernel_bound {q : Kˣ} (hq : 1 < ‖(q : K)‖) {δ : ℕ} (hδ : 0 < δ) {t : ℤ → K}
    (ht : IsLevelKernel q δ t) (ρ : ℝ) (hρ : 0 ≤ ρ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ n : ℕ, ‖t (-n)‖ * ρ ^ n ≤ C := by
  obtain ⟨n₀, hn₀⟩ := ((tendsto_pow_atTop_atTop_of_one_lt hq).eventually_ge_atTop
    (ρ ^ δ)).exists_forall_of_atTop
  have hpos : ∀ i : ℕ, 0 ≤ ‖t (-i)‖ * ρ ^ i := fun i => by positivity
  refine ⟨∑ i ∈ range (n₀ + δ), ‖t (-i)‖ * ρ ^ i, sum_nonneg fun i _ => hpos i, fun n => ?_⟩
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases h : n < n₀ + δ
    · exact single_le_sum (f := fun i : ℕ => ‖t (-i)‖ * ρ ^ i) (fun i _ => hpos i) (mem_range.2 h)
    · obtain ⟨m, rfl⟩ : ∃ m, n = m + δ := ⟨n - δ, by omega⟩
      refine le_trans ?_ (ih m (by omega))
      have h1 := hn₀ m (by omega)
      have hqm : 0 < ‖(q : K)‖ ^ m := pow_pos (by linarith) m
      have h2 := ht.neg_add (m : ℤ)
      push_cast
      rw [h2, norm_mul, zpow_neg, zpow_natCast, Units.val_inv_eq_inv_val, norm_inv,
        Units.val_pow_eq_pow_val, norm_pow, pow_add]
      calc (‖(q : K)‖ ^ m)⁻¹ * ‖t (-m)‖ * (ρ ^ m * ρ ^ δ)
          = (‖t (-m)‖ * ρ ^ m) * ((‖(q : K)‖ ^ m)⁻¹ * ρ ^ δ) := by ring
        _ ≤ (‖t (-m)‖ * ρ ^ m) * 1 := by
            refine mul_le_mul_of_nonneg_left ?_ (hpos m)
            rw [inv_mul_le_iff₀ hqm, mul_one]
            exact h1
        _ = _ := mul_one _

end MathlibExt.QBorelLevel
