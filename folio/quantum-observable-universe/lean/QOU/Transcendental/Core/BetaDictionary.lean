import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# Positive weights as Boltzmann weights at inverse temperature `log q`

For `q > 1` and positive weights `y l`, the energies `−log (y l) / log q` are the only ones whose
Boltzmann weights at inverse temperature `log q` are the `y l`. This file states every item of the
page in one theorem, with the series of `log q / (1 − q⁻¹)` and its bounds.

Archimedean step: T2 `beta_dictionary_every_item`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Core.BetaDictionary

/-- **Every item of the page.** For `q > 1` and positive weights `y`: `log q > 0`; the energy
`E = −log y / log q` is the only solution of `exp (−(log q) E) = y`; a larger weight has the smaller
energy, so a block has the largest weight exactly when it has the least energy; and the sums of the
two forms of the weights agree for all degeneracies `d`. With `ℏ = 1 − q⁻¹`, the number
`log q / ℏ` is the sum of `ℏ ^ k / (k + 1)`, it differs from `1 + ℏ / 2` by at least `ℏ² / 3` and
at most `q ℏ² / 3`, and it is greater than `1`. -/
theorem beta_dictionary_every_item {Λ : Type*} [Fintype Λ] (q : ℝ) (hq : 1 < q) (y d : Λ → ℝ)
    (hy : ∀ l, 0 < y l) :
    0 < Real.log q ∧
    (∀ l (E : ℝ), Real.exp (-Real.log q * E) = y l ↔ E = -(Real.log (y l) / Real.log q)) ∧
    (∀ l m, -(Real.log (y l) / Real.log q) ≤ -(Real.log (y m) / Real.log q) ↔ y m ≤ y l) ∧
    (∀ l, (∀ m, y m ≤ y l) ↔
      ∀ m, -(Real.log (y l) / Real.log q) ≤ -(Real.log (y m) / Real.log q)) ∧
    ∑ l, d l * Real.exp (-Real.log q * -(Real.log (y l) / Real.log q)) = ∑ l, d l * y l ∧
    HasSum (fun k : ℕ => (1 - q⁻¹) ^ k / (k + 1)) (Real.log q * (1 / (1 - q⁻¹))) ∧
    (1 - q⁻¹) ^ 2 / 3 ≤ Real.log q * (1 / (1 - q⁻¹)) - 1 - (1 - q⁻¹) / 2 ∧
    Real.log q * (1 / (1 - q⁻¹)) - 1 - (1 - q⁻¹) / 2 ≤ q * (1 - q⁻¹) ^ 2 / 3 ∧
    1 < Real.log q * (1 / (1 - q⁻¹)) := by
  have hl : 0 < Real.log q := Real.log_pos hq
  have q0 : 0 < q := one_pos.trans hq
  have hE : ∀ l (E : ℝ),
      Real.exp (-Real.log q * E) = y l ↔ E = -(Real.log (y l) / Real.log q) := by
    intro l E
    rw [← Real.exp_log (hy l), Real.exp_eq_exp, Real.log_exp, ← neg_div, eq_div_iff hl.ne']
    constructor <;> intro h <;> linarith
  have hord : ∀ l m,
      -(Real.log (y l) / Real.log q) ≤ -(Real.log (y m) / Real.log q) ↔ y m ≤ y l := by
    intro l m
    rw [neg_le_neg_iff, div_le_div_iff_of_pos_right hl, Real.log_le_log_iff (hy m) (hy l)]
  set h := 1 - q⁻¹ with hh
  have h0 : 0 < h := by rw [hh]; linarith [inv_lt_one_of_one_lt₀ hq]
  have h1 : h < 1 := by rw [hh]; linarith [inv_pos.2 q0]
  have hqh : q * (1 - h) = 1 := by rw [hh, sub_sub_cancel, mul_inv_cancel₀ q0.ne']
  have hs : HasSum (fun k : ℕ => h ^ k / (k + 1)) (Real.log q * (1 / h)) := by
    have k1 := Real.hasSum_pow_div_log_of_abs_lt_one (x := h) (by rwa [abs_of_pos h0])
    have k2 : -Real.log (1 - h) = Real.log q := by
      rw [hh, sub_sub_cancel, Real.log_inv, neg_neg]
    rw [k2] at k1
    have k3 := k1.mul_right (1 / h)
    have k4 : (fun k : ℕ => h ^ (k + 1) / ((k : ℝ) + 1) * (1 / h)) =
        fun k : ℕ => h ^ k / ((k : ℝ) + 1) := by
      funext k
      rw [pow_succ, mul_one_div, div_right_comm, mul_div_cancel_right₀ _ h0.ne']
    rwa [k4] at k3
  have h2 : HasSum (fun k : ℕ => h ^ (k + 2) / ((k + 2 : ℕ) + 1))
      (Real.log q * (1 / h) - 1 - h / 2) := by
    have k1 := (hasSum_nat_add_iff' (f := fun k : ℕ => h ^ k / ((k : ℝ) + 1)) 2).2 hs
    have k2 : ∑ i ∈ Finset.range 2, h ^ i / ((i : ℝ) + 1) = 1 + h / 2 := by
      rw [Finset.sum_range_succ, Finset.sum_range_one]
      norm_num
    rw [k2] at k1
    rw [sub_sub]
    exact k1
  have h3 : HasSum (fun k : ℕ => h ^ 2 / 3 * h ^ k) (h ^ 2 / 3 * (1 - h)⁻¹) :=
    (hasSum_geometric_of_lt_one h0.le h1).mul_left _
  have hlow : h ^ 2 / 3 ≤ Real.log q * (1 / h) - 1 - h / 2 := by
    have k1 := le_hasSum h2 0 fun k _ => by positivity
    refine le_trans (le_of_eq ?_) k1
    norm_num
  refine ⟨hl, hE, hord, fun l => forall_congr' fun m => (hord l m).symm, ?_, hs, hlow, ?_, ?_⟩
  · exact Finset.sum_congr rfl fun l _ => by rw [(hE l _).2 rfl]
  · have k1 := hasSum_le (fun k : ℕ => ?_) h2 h3
    · refine k1.trans (le_of_eq ?_)
      rw [inv_eq_of_mul_eq_one_left hqh]
      ring
    · have k2 : h ^ 2 / 3 * h ^ k = h ^ (k + 2) / 3 := by ring
      rw [k2]
      refine div_le_div_of_nonneg_left (by positivity) (by norm_num) ?_
      push_cast
      linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  · have : 0 < h ^ 2 / 3 := by positivity
    linarith

end QOU.Transcendental.Core.BetaDictionary
