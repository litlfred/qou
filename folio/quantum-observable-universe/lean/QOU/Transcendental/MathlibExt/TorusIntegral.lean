import QOU.Transcendental.MathlibExt.TorusIntegral.IntegrableInvMulExp

/-!
# An integral over the torus coordinates of a Siegel set

The integral of a power of the ratio of the last by the first coordinate, against the density of the
Haar measure in the coordinates of the torus, is finite over the region of increasing coordinates
when the power is small with respect to the rank.

* `TorusIntegral.integrable_inv_mul_exp`: the integral in one variable.
* `TorusIntegral.integrableOn_region`: the integral over the region.

Archimedean step: T1 `TorusIntegral.integrableOn_region`
-/

namespace MathlibExt.TorusIntegral

open MeasureTheory Set

variable {W : Type*} [Fintype W]

/-- **The integral over the torus coordinates.** On the torus coordinates of a Siegel set, the power
`m` of the quotient of the last by the first coordinate, times the density of the invariant measure,
is integrable if `m` is less than `n` times the sum of the weights of the places. -/
theorem integrableOn_region [Nonempty W] {e : W → ℕ} (he : ∀ w, 1 ≤ e w) {n m : ℕ}
    (hm : m < n * ∑ w, e w) {ρ : ℝ} (hρ : 1 ≤ ρ) (w₀ : W) :
    IntegrableOn (fun r : W → Fin (n + 1) → ℝ => (r w₀ (Fin.last n) * (r w₀ 0)⁻¹) ^ m *
      ∏ w, ∏ j : Fin (n + 1), r w j ^ (e w * (2 * (n - j) + 1) - 1)) (region e n ρ) := by
  have hρ₀ := zero_lt_one.trans_le hρ
  obtain ⟨C, hC⟩ := exists_log_le hm (Real.log_nonneg hρ) w₀
  let ε : ℝ := (Fintype.card (W × Fin (n + 1)) : ℝ)⁻¹
  have hε : 0 < ε := inv_pos.2 (Nat.cast_pos.2 Fintype.card_pos)
  have hint : Integrable (fun r : W → Fin (n + 1) → ℝ => Real.exp C * ∏ w, ∏ j,
      indicator (Ioi (0 : ℝ)) (fun r => r⁻¹ * Real.exp (-ε * |Real.log r|)) (r w j)) :=
    (Integrable.fintype_prod fun _ : W =>
      Integrable.fintype_prod fun _ : Fin (n + 1) => integrable_inv_mul_exp hε).const_mul _
  have hmeas := measurableSet_region (W := W) (e := e) (n := n) (ρ := ρ)
  refine hint.integrableOn.mono' ?_ ((ae_restrict_iff' hmeas).2 (.of_forall fun r hr => ?_))
  · refine Measurable.aestronglyMeasurable ?_
    have h (w : W) (j : Fin (n + 1)) : Measurable fun r : W → Fin (n + 1) → ℝ => r w j :=
      (measurable_pi_apply j).comp (measurable_pi_apply w)
    exact (((h _ _).mul (h _ _).inv).pow_const _).mul (Finset.measurable_prod _ fun w _ =>
      Finset.measurable_prod _ fun j _ => (h w j).pow_const _)
  obtain ⟨h₀, h₁, h₂⟩ := hr
  let s : W → Fin (n + 1) → ℝ := fun w j => Real.log (r w j)
  have hs (w : W) (j : Fin (n + 1)) : r w j = Real.exp (s w j) := (Real.exp_log (h₀ w j)).symm
  have h₃ := hC s (fun w w' i j hij => ?_) ?_
  · have hpow (w : W) (j : Fin (n + 1)) : r w j ^ (e w * (2 * (n - j) + 1) - 1) =
        Real.exp ((e w * (2 * (n - j) + 1) : ℝ) * s w j) * (r w j)⁻¹ := by
      rw [eq_mul_inv_iff_mul_eq₀ (h₀ w j).ne', ← pow_succ, Nat.sub_add_cancel
        (Nat.mul_pos (he w) (Nat.succ_pos _)), hs, ← Real.exp_nat_mul]
      push_cast [Nat.cast_sub (Nat.lt_succ_iff.1 j.2)]
      rfl
    have hq : (r w₀ (Fin.last n) * (r w₀ 0)⁻¹) ^ m =
        Real.exp (m * (s w₀ (Fin.last n) - s w₀ 0)) := by
      rw [hs, hs w₀ 0, ← Real.exp_neg, ← Real.exp_add, ← Real.exp_nat_mul, sub_eq_add_neg]
    have hpos : 0 ≤ (r w₀ (Fin.last n) * (r w₀ 0)⁻¹) ^ m *
        ∏ w, ∏ j : Fin (n + 1), r w j ^ (e w * (2 * (n - j) + 1) - 1) :=
      mul_nonneg (pow_nonneg (mul_nonneg (h₀ _ _).le (inv_nonneg.2 (h₀ _ _).le)) _)
        (Finset.prod_nonneg fun w _ => Finset.prod_nonneg fun j _ => pow_nonneg (h₀ w j).le _)
    rw [Real.norm_of_nonneg hpos, hq]
    simp only [hpow, indicator_of_mem (mem_Ioi.2 (h₀ _ _)), Finset.prod_mul_distrib,
      ← Real.exp_sum]
    rw [← mul_assoc, ← Real.exp_add, mul_comm (∏ w, ∏ j, (r w j)⁻¹), ← mul_assoc, ← Real.exp_add]
    refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 (h₃.trans_eq ?_))
      (Finset.prod_nonneg fun w _ => Finset.prod_nonneg fun j _ => inv_nonneg.2 (h₀ w j).le)
    simp only [sub_eq_add_neg, Finset.mul_sum, neg_mul, Finset.sum_neg_distrib]
    rfl
  · rw [← Real.log_mul (h₀ _ _).ne' hρ₀.ne', mul_comm]
    exact Real.log_le_log (h₀ _ _) (h₁ w w' i j hij)
  · have h₄ : ∑ w, (e w : ℝ) * ∑ j, s w j = Real.log (∏ w, (∏ j, r w j) ^ e w) := by
      rw [Real.log_prod _ _ fun w _ => pow_ne_zero _ (Finset.prod_ne_zero_iff.2 fun j _ =>
          (h₀ w j).ne')]
      refine Finset.sum_congr rfl fun w _ => ?_
      rw [Real.log_pow, Real.log_prod _ _ fun j _ => (h₀ w j).ne']
    rw [h₄, abs_le, ← Real.log_inv]
    have h₅ := (inv_pos.2 hρ₀).trans_le h₂.1
    exact ⟨Real.log_le_log (inv_pos.2 hρ₀) h₂.1, Real.log_le_log h₅ h₂.2⟩

end MathlibExt.TorusIntegral
