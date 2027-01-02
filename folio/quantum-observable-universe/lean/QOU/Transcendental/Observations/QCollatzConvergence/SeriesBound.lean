import QOU.Transcendental.Observations.QCollatzConvergence.InnerRegion

/-!
# The backward series of a `q`-Collatz orbit

Solving each step for the earlier polynomial expresses `F 0` as a series in the later parities. The
terms of the series are `term w S k`, products of the multipliers `g w i`.

Archimedean step: T2 `series_bound`.
-/

open Complex

namespace QOU.Transcendental.Observations.QCollatz

/-- One backward multiplier. -/
noncomputable def g (w : ℕ → Bool) (i : ℕ) (q : ℂ) : ℂ :=
  if w i then (q + 1) / (q ^ 2 + q + 1) else q + 1

/-- One term of the backward series. -/
noncomputable def term (w : ℕ → Bool) (S : ℂ → ℂ) (k : ℕ) (q : ℂ) : ℂ :=
  (if w k then -S q / (q ^ 2 + q + 1) else 0) * ∏ i ∈ Finset.range k, g w i q

/-- **The backward series is dominated by a geometric one.** -/
theorem series_bound {w : ℕ → Bool} {q : ℂ} {ρ : ℝ} (h0 : 0 < ‖q ^ 2 + q + 1‖)
    (h1 : ‖q + 1‖ ≤ ρ) (h2 : ‖q + 1‖ ≤ ρ * ‖q ^ 2 + q + 1‖) :
    (∀ i, ‖g w i q‖ ≤ ρ) ∧ ∀ (S : ℂ → ℂ) (k : ℕ) (B : ℝ), 0 ≤ B →
      ‖S q‖ ≤ B * ‖q ^ 2 + q + 1‖ → ‖term w S k q‖ ≤ B * ρ ^ k := by
  have hg : ∀ i, ‖g w i q‖ ≤ ρ := by
    intro i
    unfold g; split_ifs
    · rw [norm_div]; exact (div_le_iff₀ h0).2 h2
    · exact h1
  refine ⟨hg, fun S k B hB h3 => ?_⟩
  unfold term
  rw [norm_mul, norm_prod]
  refine mul_le_mul ?_ ?_ (Finset.prod_nonneg fun _ _ => norm_nonneg _) hB
  · split_ifs
    · rw [norm_div, norm_neg]; exact (div_le_iff₀ h0).2 h3
    · simpa using hB
  · calc _ ≤ ∏ _i ∈ Finset.range k, ρ :=
        Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun _ _ => hg _
      _ = ρ ^ k := by simp

end QOU.Transcendental.Observations.QCollatz
