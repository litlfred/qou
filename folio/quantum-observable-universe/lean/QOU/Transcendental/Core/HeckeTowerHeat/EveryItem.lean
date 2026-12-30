import QOU.Transcendental.Core.HeckeTowerHeat.Convergence
import HeckeTemperleyLieb.OcneanuWeight

/-!
# The heat series over the Hecke tower: every item in one theorem

The series over all partitions converges absolutely in every Banach space for weights up to `D^(n²)`, and the
hook dimensions are weights of this kind.

Archimedean step: T2 heat_series_every_item
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Finset Real

/-- **Every item of the proposition on the heat series.** Let `q > 1`, `t > 0` and `[k] = br q q⁻¹ k`, so that
`(q - q⁻¹) [k] = q^k - q^{-k}`. The rate of a partition is the sum of `[c][c + 1]` over the contents `c` of its
cells. If `‖v μ‖ ≤ D^(|μ|²)` for one constant `D ≥ 1`, the series `Σ exp(-rate μ t) v μ` over all partitions
converges absolutely, so it converges in the Banach space `E`. The hook dimension `[n]!/∏[h]` of a partition of
`n` is positive and at most `(2q)^(n²)`, and `2q ≥ 1`, so these dimensions are allowed as weights. -/
theorem heat_series_every_item {q t : ℝ} (hq : 1 < q) (ht : 0 < t) :
    (∀ k : ℕ, (q - q⁻¹) * br q q⁻¹ k = q ^ k - q⁻¹ ^ k) ∧
    (∀ μ : YoungDiagram, rate (br q q⁻¹) μ = ∑ c ∈ μ.cells, cellRate (br q q⁻¹) ((c.2 : ℤ) - c.1)) ∧
    (∀ c : ℤ, (q - q⁻¹) ^ 2 * cellRate (br q q⁻¹) c = (q ^ c - q ^ (-c)) * (q ^ (c + 1) - q ^ (-(c + 1)))) ∧
    (∀ {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] (D : ℝ), 1 ≤ D →
      ∀ v : YoungDiagram → E, (∀ μ, ‖v μ‖ ≤ D ^ μ.card ^ 2) →
        (Summable fun μ => ‖exp (-(rate (br q q⁻¹) μ * t)) • v μ‖) ∧
          Summable fun μ => exp (-(rate (br q q⁻¹) μ * t)) • v μ) ∧
    1 ≤ 2 * q ∧
    ∀ μ : YoungDiagram,
      0 < (∏ k ∈ range μ.card, br q q⁻¹ (k + 1)) / ∏ c ∈ μ.cells, br q q⁻¹ (QOU.SchurWeyl.hookLength μ c) ∧
      (∏ k ∈ range μ.card, br q q⁻¹ (k + 1)) / ∏ c ∈ μ.cells, br q q⁻¹ (QOU.SchurWeyl.hookLength μ c) ≤
        (2 * q) ^ μ.card ^ 2 := by
  have q0 : (0 : ℝ) < q := by linarith
  have qn : q ≠ 0 := q0.ne'
  have r0 : (0 : ℝ) ≤ q⁻¹ := inv_nonneg.2 q0.le
  have r1 : q⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq.le
  have ge : ∀ k : ℕ, 1 ≤ br q q⁻¹ (k + 1) := fun k => (one_le_pow₀ hq.le).trans (br_succ_ge q0.le r0 k)
  refine ⟨br_mul q q⁻¹, fun μ => rfl, fun c => ?_, fun D hD v hv => ?_, by linarith, fun μ => ?_⟩
  · have b := br_mul q q⁻¹
    cases c with
    | ofNat n =>
      have b1 := b n
      have b2 := b (n + 1)
      simp only [cellRate, Int.ofNat_eq_coe, zpow_neg, zpow_natCast]
      rw [show ((n : ℤ) + 1) = ((n + 1 : ℕ) : ℤ) by push_cast; rfl, zpow_natCast, ← inv_pow, ← inv_pow, ← b1, ← b2]
      ring
    | negSucc n =>
      have b1 := b n
      have b2 := b (n + 1)
      simp only [cellRate, Int.negSucc_eq]
      rw [show -((n : ℤ) + 1) + 1 = -(n : ℤ) by ring, neg_neg, neg_neg, zpow_neg, zpow_neg, zpow_natCast,
        show ((n : ℤ) + 1) = ((n + 1 : ℕ) : ℤ) by push_cast; rfl, zpow_natCast, ← inv_pow, ← inv_pow]
      linear_combination (q - q⁻¹) * br q q⁻¹ n * b2 + (q ^ (n + 1) - q⁻¹ ^ (n + 1)) * b1
  · have h := heat_sum_summable hD hq r0 ht (fun μ => ‖v μ‖) (fun _ => norm_nonneg _) hv
    have h2 : Summable fun μ => ‖exp (-(rate (br q q⁻¹) μ * t)) • v μ‖ := by
      refine h.congr fun μ => ?_
      rw [norm_smul, norm_of_nonneg (exp_pos _).le, mul_comm]
    exact ⟨h2, h2.of_norm⟩
  · have hH : 1 ≤ ∏ c ∈ μ.cells, br q q⁻¹ (QOU.SchurWeyl.hookLength μ c) := by
      have e : ∀ c ∈ μ.cells, 1 ≤ br q q⁻¹ (QOU.SchurWeyl.hookLength μ c) := fun c hc => by
        have h1 : 1 ≤ QOU.SchurWeyl.hookLength μ c := by
          refine le_trans ?_ (Nat.le_add_right _ _)
          exact card_pos.2 ⟨c, mem_filter.2 ⟨hc, rfl, le_rfl⟩⟩
        obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le' h1
        rw [hk]; exact ge k
      calc (1 : ℝ) = ∏ _c ∈ μ.cells, (1 : ℝ) := by rw [prod_const_one]
        _ ≤ _ := prod_le_prod₀ (fun _ _ => zero_le_one) e
    have hP : 0 < ∏ k ∈ range μ.card, br q q⁻¹ (k + 1) := prod_pos fun k _ => zero_lt_one.trans_le (ge k)
    have hH0 := zero_lt_one.trans_le hH
    exact ⟨div_pos hP hH0, dim_le hq.le r0 r1 (div_pos hP hH0).le hH _ (div_mul_cancel₀ _ hH0.ne')⟩

end QOU.Core.HeckeTowerRates
