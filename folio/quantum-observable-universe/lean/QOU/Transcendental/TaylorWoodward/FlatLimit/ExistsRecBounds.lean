/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatRecurrence
import QOU.Transcendental.TaylorWoodward.TurningTheorem

set_option autoImplicit false

/-!
# The limit at a flat tetrahedron

The normalised `6j` symbol, multiplied by the sixth root of the step, converges.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint EdgeSpace

noncomputable section

variable {p q r σ : ℝ} {y y₀ : EdgeSpace}

theorem exists_recBounds (F : Faces4 y₀) : ∃ K δ, 0 ≤ K ∧ 0 < δ ∧ ∀ᶠ z in 𝓝 y₀,
    (∀ h : ℝ, |h| < δ → |gg (shift z h) / √(gg (shift z (2 * h)) * gg z) - 1| ≤ K * h ^ 2) ∧
    ∀ h : ℝ, |h| < δ → |2 * Real.sinh z.1 * angleTop h z / (Real.sinh (z.1 - h) * Real.sinh (z.1 + h)) / gg z - 2 * edgeCos z| ≤ K * h ^ 2 := by
  obtain ⟨C, hC, δ, hδ, h1⟩ := outer_boundF (isCompact_singleton (x := y₀)) (singleton_subset_iff.2 F.dom)
  obtain ⟨C', hC', δ', hδ', h2⟩ := middle_boundF (isCompact_singleton (x := y₀)) (singleton_subset_iff.2 F.dom)
  rw [nhdsSet_singleton] at h1 h2
  refine ⟨C + C', min δ δ', by positivity, lt_min hδ hδ', ?_⟩
  filter_upwards [h1, h2] with z a b
  refine ⟨fun h hh => (a h (lt_of_lt_of_le hh (min_le_left _ _))).trans ?_, fun h hh => (b h (lt_of_lt_of_le hh (min_le_right _ _))).trans ?_⟩ <;>
  · refine mul_le_mul_of_nonneg_right ?_ (sq_nonneg h); linarith

end

end QOU.TaylorWoodward
