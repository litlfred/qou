/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.CircleSegments.ContinuousTurn

/-!
# Cutting a round circle into arcs at marked points: `turn_eq_iff`

One step of `QOU.Transcendental.MathlibExt.Rado.CircleSegments`.

Archimedean step: T3 `turn_eq_iff`
-/

namespace MathlibExt.Rado

open Set Complex

namespace Arcs

theorem turn_eq_iff {c : ℂ} {ρ : ℝ} (hρ : ρ ≠ 0) {u v : ℝ} :
    turn c ρ u = turn c ρ v ↔ ∃ m : ℤ, u = v + m := by
  unfold turn circ
  constructor
  · intro h
    have h' : exp (((2 * Real.pi * u : ℝ) : ℂ) * I) = exp (((2 * Real.pi * v : ℝ) : ℂ) * I) :=
      mul_left_cancel₀ (by exact_mod_cast hρ) (add_left_cancel h)
    rw [Complex.exp_eq_exp_iff_exists_int] at h'
    obtain ⟨m, hm⟩ := h'
    refine ⟨m, ?_⟩
    have him := congrArg Complex.im hm
    simp at him
    have h2 : 2 * Real.pi * (u - (v + m)) = 0 := by linear_combination him
    rcases mul_eq_zero.1 h2 with h3 | h3
    · exact absurd h3 (by positivity)
    · linarith
  · rintro ⟨m, rfl⟩
    congr 2
    rw [Complex.exp_eq_exp_iff_exists_int]
    exact ⟨m, by push_cast; ring⟩

end Arcs

end MathlibExt.Rado
