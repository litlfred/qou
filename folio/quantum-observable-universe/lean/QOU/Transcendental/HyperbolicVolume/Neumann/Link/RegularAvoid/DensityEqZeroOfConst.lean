import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue

/-!
# `density_eq_zero_of_const`

The density of a map that does not depend on the third coordinate is zero.

Archimedean step: T1 density_eq_zero_of_const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The density of a map that does not depend on the third coordinate is zero. -/
theorem density_eq_zero_of_const {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p)
    (h : ∀ t : ℝ, β (p + t • (Pi.single 2 1 : Fin 3 → ℝ)) = β p) : density β p = 0 := by
  have h1 : ∀ i j, partialDeriv β p 2 i j = 0 := fun i j => by
    have h2 : HasDerivAt (fun t : ℝ => p + t • (Pi.single 2 1 : Fin 3 → ℝ)) (Pi.single 2 1) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (Pi.single 2 1 : Fin 3 → ℝ)).const_add p
    have h3 : HasFDerivAt (fun q => β q i j) (fderiv ℝ (fun q => β q i j) p) (p + (0 : ℝ) • (Pi.single 2 1 : Fin 3 → ℝ)) := by
      rw [zero_smul, add_zero]; exact (hβ i j).hasFDerivAt
    exact (h3.comp_hasDerivAt (0 : ℝ) h2).unique ((hasDerivAt_const (0 : ℝ) (β p i j)).congr_of_eventuallyEq
      (Eventually.of_forall fun t => congrArg (fun g : SL2C => g i j) (h t)))
  simp [density, formH, formE, formF, h1]

end QOU.HyperbolicVolume.Neumann
