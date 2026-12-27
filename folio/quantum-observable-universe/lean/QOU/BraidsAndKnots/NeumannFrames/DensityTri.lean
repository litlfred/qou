import QOU.Core.SlTwoEntries
import QOU.Core.SlTwoForm
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField

/-!
# The logarithmic derivative and the density
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The element `β⁻¹ ∂ₖβ` of `sl₂`. -/
noncomputable def logDeriv (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k : Fin 3) : Fin 3 → ℂ :=
  ![formH (β p) (partialDeriv β p k), formE (β p) (partialDeriv β p k), formF (β p) (partialDeriv β p k)]

theorem density_eq_tri (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) :
    density β p = tri (logDeriv β p 0) (logDeriv β p 1) (logDeriv β p 2) := by
  have aux : ∀ a b c d e f g h i : ℂ, a * (e * i - h * f) - d * (b * i - h * c) + g * (b * f - e * c) =
      a * (e * i - f * h) - d * (b * i - c * h) + g * (b * f - c * e) := fun a b c d e f g h i => by ring
  exact aux _ _ _ _ _ _ _ _ _

end QOU.HyperbolicVolume.Neumann
