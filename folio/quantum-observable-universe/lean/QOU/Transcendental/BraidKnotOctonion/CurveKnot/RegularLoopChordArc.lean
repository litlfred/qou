/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopFar
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopDerivLower

/-!
# Chord-arc bound for a regular closed curve with Lipschitz derivative

A regular closed curve whose derivative obeys the Taylor bound has `κ > 0` with
`κ |l| ≤ ‖γ(σ + l) - γ(σ)‖` for `|l| ≤ 1/2` (`IsRegularLoop.exists_chordArc`). For small `|l|` the
tangent term `|l| ‖γ'(σ)‖ ≥ m |l|` dominates the Taylor remainder; for the rest the separation
bound `exists_far` applies.

Archimedean step: T3 IsRegularLoop.exists_chordArc

No `sorry`, no axiom, no empirical input.
-/

open Set
namespace QOU.MathlibExt.PL
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Chord-arc bound for a regular closed curve.** -/
theorem IsRegularLoop.exists_chordArc {γ : ℝ → E} (hγ : IsRegularLoop γ) {L : ℝ} (hL : 0 ≤ L)
    (hT : ∀ a b, ‖γ b - γ a - (b - a) • deriv γ a‖ ≤ 2 * L * (b - a) ^ 2) :
    ∃ κ, 0 < κ ∧ ∀ σ l : ℝ, |l| ≤ 1 / 2 → κ * |l| ≤ ‖γ (σ + l) - γ σ‖ := by
  obtain ⟨m, hm, hmx⟩ := hγ.exists_deriv_lower
  set ρ := min (1 / 4) (m / (4 * (L + 1)))
  have hρ : 0 < ρ := lt_min (by norm_num) (by positivity)
  obtain ⟨η, hη, hfar⟩ := hγ.exists_far (δ := 4 * ρ) (by positivity)
    (by have := min_le_left (1 / 4 : ℝ) (m / (4 * (L + 1))); linarith)
  refine ⟨min (m / 2) (2 * η), lt_min (by positivity) (by positivity), fun σ l hl => ?_⟩
  rcases le_or_gt |l| ρ with hs | hb
  · -- near: the tangent dominates
    have t := hT σ (σ + l)
    rw [show σ + l - σ = l by ring] at t
    have h1 : |l| * m ≤ ‖(l • deriv γ σ : E)‖ := by
      rw [norm_smul, Real.norm_eq_abs]; exact mul_le_mul_of_nonneg_left (hmx σ) (abs_nonneg l)
    have h2 : ‖l • deriv γ σ‖ ≤ ‖γ (σ + l) - γ σ‖ + ‖γ (σ + l) - γ σ - l • deriv γ σ‖ := by
      calc ‖l • deriv γ σ‖ = ‖(γ (σ + l) - γ σ) - (γ (σ + l) - γ σ - l • deriv γ σ)‖ := by
            congr 1; abel
        _ ≤ _ := norm_sub_le _ _
    have hρ2 : ρ ≤ m / (4 * (L + 1)) := min_le_right _ _
    have h3 : 2 * L * l ^ 2 ≤ m / 2 * |l| := by
      have : 2 * L * |l| ≤ m / 2 := by
        have : |l| * (4 * (L + 1)) ≤ m := (le_div_iff₀ (by positivity)).mp (hs.trans hρ2)
        nlinarith [abs_nonneg l]
      rw [← sq_abs]; nlinarith [abs_nonneg l]
    have : m / 2 * |l| ≤ ‖γ (σ + l) - γ σ‖ := by nlinarith
    exact (mul_le_mul_of_nonneg_right (min_le_left _ _) (abs_nonneg l)).trans this
  · -- far: separation
    have hρ1 : ρ ≤ 1 / 4 := min_le_left _ _
    have hfar' : η ≤ ‖γ (σ + l) - γ σ‖ := by
      rcases le_or_gt 0 l with h0 | h0
      · rw [abs_of_nonneg h0] at hb hl
        exact hfar σ (σ + l) (by linarith) (by linarith)
      · rw [abs_of_neg h0] at hb hl
        rw [norm_sub_rev]
        exact hfar (σ + l) σ (by linarith) (by linarith)
    calc min (m / 2) (2 * η) * |l| ≤ 2 * η * (1 / 2) :=
          mul_le_mul (min_le_right _ _) hl (abs_nonneg l) (by positivity)
      _ = η := by ring
      _ ≤ _ := hfar'
end QOU.MathlibExt.PL
