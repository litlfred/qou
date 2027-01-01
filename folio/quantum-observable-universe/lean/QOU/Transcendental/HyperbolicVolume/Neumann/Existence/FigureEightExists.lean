import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.SurgeryExists
import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight

/-!
# The Chern–Simons invariant of the figure-eight knot exists and is zero

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 figureEight_exists_chernSimons
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.KnotComplementVolume

/-- **The invariant of the figure-eight knot complement exists, and it is zero** modulo `π²`. -/
theorem figureEight_exists_chernSimons :
    (∃ x, IsChernSimons rileyGroup₄₁ x) ∧ ∀ x, IsChernSimons rileyGroup₄₁ x → ∃ k : ℤ, x = k * Real.pi ^ 2 := by
  obtain ⟨M, h1, -⟩ := figureEight_exists_surgery
  obtain ⟨x, hx, -⟩ := M.exists_isChernSimons
  exact ⟨⟨x, h1 ▸ hx⟩, fun x hx => figureEight_chernSimons hx⟩

end QOU.HyperbolicVolume.Neumann
