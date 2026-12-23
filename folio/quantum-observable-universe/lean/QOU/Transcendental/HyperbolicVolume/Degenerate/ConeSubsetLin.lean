import QOU.Transcendental.HyperbolicVolume.Degenerate.VolLinNull

set_option autoImplicit false

/-!
# Degenerate ideal tetrahedra: `cone_subset_lin`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Degenerate`.

Archimedean step: T3 `cone_subset_lin`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The cone on four vectors that one nonzero functional kills lies in a null set. -/
theorem cone_subset_lin {Y : Fin 4 → ℝ × ℂ × ℝ} {x : Fin 4 → ℝ} (h : ∀ i, lin x (Y i) = 0) :
    {p : H3 | ∃ μ : Fin 4 → ℝ, liftH p = ∑ i, μ i • Y i} ⊆ {p | lin x (liftH p) = 0} := by
  rintro p ⟨μ, hμ⟩
  show lin x (liftH p) = 0
  rw [hμ, lin_sum]; simp [h]

end QOU.HyperbolicVolume
