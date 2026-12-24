import QOU.Transcendental.MathlibExt.ConeNormalisation.NormaliseSmul

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function, step 10 of 11: `pull_normalise_act`

The overview is in `QOU.Transcendental.MathlibExt.ConeNormalisation`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.pull_normalise_act`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- The pullback along the action of a unit. -/
noncomputable abbrev pullAct (g : Aˣ) : smoothForms F (cone A) n →ₗ[ℝ] smoothForms F (cone A) n :=
  pull (sandwich (g : A) (star (g : A)) : Herm A →L[ℝ] Herm A)
    (ContinuousLinearMap.contDiff _).contDiffOn ((action A).mapsTo g)

/-- The pullback along the normalisation. -/
noncomputable def pullNormalise : smoothForms F (cone A) n →ₗ[ℝ] smoothForms F (cone A) n :=
  pull N.normalise N.contDiffOn_normalise N.normalise_mapsTo

/-- **The normalisation is compatible with the action of the units.** -/
theorem pull_normalise_act (g : Aˣ) (η : smoothForms F (cone A) n) :
    pullAct g (N.pullNormalise η) = N.pullNormalise (pullAct (N.unit g) η) := by
  have h₁ : MapsTo (fun y => N.normalise ((action A).act g y)) (cone A) (cone A) :=
    N.normalise_mapsTo.comp ((action A).mapsTo g)
  have h₂ : ContDiffOn ℝ ∞ (fun y => N.normalise ((action A).act g y)) (cone A) :=
    N.contDiffOn_normalise.comp ((action A).contDiffOn g) ((action A).mapsTo g)
  refine (pull_pull _ _ _ _ h₂ h₁ (fun _ _ => rfl) η).trans
    (pull_pull _ _ _ _ h₂ h₁ (fun y hy => N.normalise_act g hy) η).symm

end HomogeneousFunction

end MathlibExt.HermitianSquares
