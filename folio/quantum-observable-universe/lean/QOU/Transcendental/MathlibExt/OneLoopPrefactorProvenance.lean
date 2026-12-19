import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance

/-!
# `prop:one-loop-prefactor-provenance`: the four structural claims, bundled

Collects the declarations of `OneLoopPrefactorInvariance` that the proposition states:
(i) the two-point exponent is invariant under rescaling `c ↦ A c`; (ii) for two manifolds,
`c₁ √τ₁ = c₂ √τ₂` iff the exponent is `-1/2`; (iii) under the saddle condition
`2 sin θ = 1` and the saddle-point formulas for `c_σ` and `|τ_DG|` (hypotheses), `k² = 1/2`;
(iv) in one summation variable, with the saddle in `(π/2, π)`, `cot θ = -√3` and `c_σ⁴ = 1/3`.
No new archimedean step: every component is proved in `OneLoopPrefactorInvariance`.
-/

namespace OneLoopPrefactorInvariance

/-- **`prop:one-loop-prefactor-provenance`**, items (i)–(iv). -/
-- Ref: [leitner2026] prop:one-loop-prefactor-provenance
theorem one_loop_prefactor_provenance :
    (∀ {t₁ t₂ c₁ c₂ A : ℝ}, c₁ ≠ 0 → c₂ ≠ 0 → A ≠ 0 →
      twoPointExponent t₁ (A * c₁) t₂ (A * c₂) = twoPointExponent t₁ c₁ t₂ c₂) ∧
    (∀ {t₁ t₂ c₁ c₂ : ℝ}, 0 < t₁ → 0 < t₂ → 0 < c₁ → 0 < c₂ →
      Real.log t₁ ≠ Real.log t₂ →
      (c₁ * Real.sqrt t₁ = c₂ * Real.sqrt t₂ ↔ twoPointExponent t₁ c₁ t₂ c₂ = -(1 / 2))) ∧
    (∀ {θ c k : ℝ}, 2 * Real.sin θ = 1 →
      c ^ 2 * |Real.cos θ / Real.sin θ| = (2 * Real.sin θ) ^ 2 →
      k = c * Real.sqrt (|Real.cos θ / Real.sin θ| / 2) → k ^ 2 = 1 / 2) ∧
    (∀ {θ c : ℝ}, θ ∈ Set.Ioo (Real.pi / 2) Real.pi → 2 * Real.sin θ = 1 →
      c ^ 2 * |Real.cos θ / Real.sin θ| = (2 * Real.sin θ) ^ 2 →
      Real.cos θ / Real.sin θ = -Real.sqrt 3 ∧ c ^ 4 = 1 / 3) :=
  ⟨fun hc₁ hc₂ hA => exponent_normalisation_invariant hc₁ hc₂ hA,
    fun ht₁ ht₂ hc₁ hc₂ hlog => k_const_iff_exponent_neg_half ht₁ ht₂ hc₁ hc₂ hlog,
    fun hsad hc hk => k_sq_eq_half_of_saddle hsad hc hk,
    fun hθ hsad hc => ⟨saddle_forces_cot hθ hsad, c_pow_four_eq_third hθ hsad hc⟩⟩

end OneLoopPrefactorInvariance
