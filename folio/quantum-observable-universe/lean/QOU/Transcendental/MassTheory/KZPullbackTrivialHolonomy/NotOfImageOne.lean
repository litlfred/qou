import QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy.CouplingEqZeroOfImageOne
import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ

/-!
# `KZPullbackTrivialHolonomy`, step 3 of 6: `not_of_image_one`

Split from `QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 not_of_image_one
-/

namespace QOU.Mass.KZPullbackTrivial
open QOU.Mass.KZPullbackKZ QOU.Mass.KohnoAssembly QOU.MathlibExt.OcneanuTrace
variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **No trivial-holonomy realisation at `q ≠ 1`.** -/
theorem not_of_image_one (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ)
    {t : ℝ} (ht : t ≠ 0) (j : Fin 2) (h1 : φ (T.g (ι j)) = 1) :
    ¬ KZPullbackGeneratorsKZ T φ ι c t := fun h =>
  ht (by haveI := h; exact coupling_eq_zero_of_image_one T φ ι c t j h1)
end QOU.Mass.KZPullbackTrivial
