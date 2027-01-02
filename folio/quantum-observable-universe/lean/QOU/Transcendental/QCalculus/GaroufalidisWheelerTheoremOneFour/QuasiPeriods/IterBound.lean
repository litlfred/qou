/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.QuasiPeriods.Gap

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `iter_bound`

The integrand under `y ↦ y + 1` and `y ↦ y + τ`.

Archimedean step: T3 `iter_bound`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- Repeated use of a first order `q`-difference equation costs a bounded factor. -/
theorem iter_bound {q t : ℂ} (hq : ‖q‖ < 1) {SeriesParam ε : ℝ} (hW : 0 ≤ SeriesParam) (hε : 0 < ε) {a b : ι → ℂ} {g : ℕ → ℂ}
    (ha : ∀ i, ‖a i‖ ≤ SeriesParam) (hb : ∀ i, ‖b i‖ ≤ SeriesParam) (hb' : ∀ i n, ε ≤ ‖1 - b i * q ^ n‖)
    (hg : ∀ n, g (n + 1) = t * (∏ i, (1 - a i * q ^ n) / (1 - b i * q ^ n)) * g n) (n : ℕ) :
    ‖g n‖ ≤ Real.exp (Fintype.card ι * (2 * SeriesParam / ε) * (1 - ‖q‖)⁻¹) * ‖t‖ ^ n * ‖g 0‖ := by
  set K := Fintype.card ι * (2 * SeriesParam / ε)
  have hK : 0 ≤ K := by positivity
  have h1 : ∀ i n, ‖(1 - a i * q ^ n) / (1 - b i * q ^ n)‖ ≤ Real.exp (2 * SeriesParam / ε * ‖q‖ ^ n) := fun i n => by
    have h0 := hε.trans_le (hb' i n)
    have h2 : (1 - a i * q ^ n) / (1 - b i * q ^ n) = 1 + (b i - a i) * q ^ n / (1 - b i * q ^ n) := by
      have := norm_pos_iff.1 h0; rw [eq_comm, eq_div_iff this, add_mul, div_mul_cancel₀ _ this]; ring
    rw [h2]
    refine (norm_add_le _ _).trans ?_
    rw [norm_one, add_comm]
    refine le_trans (add_le_add ?_ le_rfl) (Real.add_one_le_exp _)
    rw [norm_div, norm_mul, norm_pow, div_mul_eq_mul_div]
    exact div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_right ((norm_sub_le _ _).trans (by linarith [ha i, hb i])) (by positivity)) hε (hb' i n)
  have h2 : ∀ n, ‖∏ i, (1 - a i * q ^ n) / (1 - b i * q ^ n)‖ ≤ Real.exp (K * ‖q‖ ^ n) := fun n => by
    rw [norm_prod]
    refine (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun i _ => h1 i n).trans ?_
    rw [Finset.prod_const, ← Real.exp_nat_mul, Finset.card_univ]; exact (Real.exp_le_exp.2 (by rw [mul_assoc]))
  have h3 : ∀ n, ‖g n‖ ≤ Real.exp (K * ∑ k ∈ Finset.range n, ‖q‖ ^ k) * ‖t‖ ^ n * ‖g 0‖ := fun n => by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [hg, norm_mul, norm_mul, Finset.sum_range_succ, mul_add, Real.exp_add, pow_succ]
      calc _ ≤ ‖t‖ * Real.exp (K * ‖q‖ ^ n) * (Real.exp (K * ∑ k ∈ Finset.range n, ‖q‖ ^ k) * ‖t‖ ^ n * ‖g 0‖) :=
            mul_le_mul (mul_le_mul_of_nonneg_left (h2 n) (norm_nonneg _)) ih (norm_nonneg _) (by positivity)
        _ = _ := by ring
  refine (h3 n).trans ?_
  gcongr
  rw [← tsum_geometric_of_lt_one (norm_nonneg _) hq]
  exact (summable_geometric_of_lt_one (norm_nonneg _) hq).sum_le_tsum _ fun _ _ => by positivity

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
