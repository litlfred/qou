import QOU.Transcendental.StandardModel.LambRealStateCut.PairAverage

/-!
# The pair average of the vertex trace

Archimedean step: T3 pairAverage_vertex

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

/-- The vertex diagrams on the cut of a pair, one line with squared mass `M`. -/
theorem pairAverage_vertex {w M : ℝ} (hw : w ≠ 0) (hM : 0 < M) (h : 0 < pairMom w M) :
    pairAverage vertexNum w M = ((1 / w * (-2 * (M ^ 2 - 6 * M + 2 * w ^ 2 - 3)
      * Real.arctan (2 * pairMom w M / (1 + M)) + 2 * pairMom w M * (2 * M - 10)) : ℝ) : ℂ) := by
  have hw0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw
  have hr : pairMom w M ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M :=
    Real.sq_sqrt (Real.sqrt_pos.1 h).le
  have hr' : (pairMom w M : ℂ) ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M := by exact_mod_cast hr
  have hk : 2 * ((w : ℂ) * ((1 - M - w ^ 2) / (2 * w))) = 1 - M - w ^ 2 := by field_simp
  have hden : ∀ c : ℝ, (1 + M - 2 * I * (pairMom w M) * c : ℂ) ≠ 0 := fun c h => by
    have := congrArg Complex.re h
    simp at this
    linarith
  have combine : ∀ {N₁ N₂ D₁ D₂ m β g₁ g₂ : ℂ}, D₁ ≠ 0 → D₂ ≠ 0 → m ≠ 0 →
      N₁ * D₂ + N₂ * D₁ = 2 * (β * m + (g₁ + g₂) * (D₁ * D₂)) →
      (N₁ / D₁ + N₂ / D₂) / 2
        = 0 / (D₁ * D₂ / m ^ 2) ^ 2 + β / m / (D₁ * D₂ / m ^ 2) + g₁ + g₂ := by
    intro N₁ N₂ D₁ D₂ m β g₁ g₂ h1 h2 hm h
    rw [div_add_div _ _ h1 h2, zero_div, zero_add]
    have : N₁ * D₂ + D₁ * N₂ = 2 * (β * m + (g₁ + g₂) * (D₁ * D₂)) := by rw [← h]; ring
    rw [this]
    field_simp
    ring
  have hev : ∀ c : ℝ, (pairIntegrand vertexNum w M (pairMom w M) c + pairIntegrand vertexNum w M (pairMom w M) (-c)) / 2
      = ((0 / (1 + (2 * (pairMom w M) / (1 + M)) ^ 2 * c ^ 2) ^ 2
          + (-2 * (M ^ 2 - 6 * M + 2 * w ^ 2 - 3) / (M + 1)) / (1 + (2 * (pairMom w M) / (1 + M)) ^ 2 * c ^ 2)
          + (2 * M - 10) + 0 * c ^ 2 : ℝ) : ℂ) := by
    intro c
    have h1 := hden c
    have h2 := hden (-c)
    have hM1 : (1 + M : ℂ) ≠ 0 := by
      have : (1 + M : ℝ) ≠ 0 := by positivity
      exact_mod_cast this
    have hr2 : ((pairMom w M : ℝ) : ℂ) ^ 2 = -(I * (pairMom w M : ℂ)) ^ 2 := by rw [mul_pow, I_sq]; ring
    simp only [pairIntegrand, vertexNum_pair I_mul_I hk hr']
    push_cast at h2 ⊢
    have e : (1 + (2 * ((pairMom w M : ℝ) : ℂ) / (1 + M)) ^ 2 * c ^ 2)
        = (1 + M - 2 * I * (pairMom w M : ℂ) * c) * (1 + M - 2 * I * (pairMom w M : ℂ) * -c) / (1 + M) ^ 2 := by
      field_simp; linear_combination (4 * ((pairMom w M : ℝ) : ℂ) ^ 2 * c ^ 2) * I_sq
    rw [e, hr2]
    simp only [mul_assoc (2 : ℂ) I, mul_neg, sub_neg_eq_add] at h1 h2 ⊢
    rw [add_comm (M : ℂ) 1]
    generalize I * ((pairMom w M : ℝ) : ℂ) = b at *
    generalize (c : ℂ) = c at *
    generalize (M : ℂ) = M at *
    refine combine h1 h2 hM1 ?_
    ring
  rw [pairAverage_closed (fun a l3 => by unfold vertexNum; fun_prop) hM h hev]
  congr 1
  field_simp
  ring

end QOU.StandardModel.LambRealStateCut
