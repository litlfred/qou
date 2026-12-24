import QOU.Transcendental.MassTheory.KZHolonomy.Continuity.ContinuousKzBraidRepSigma

/-!
# `Continuity`, step 4 of 5: `continuous_kzBraidRep_σ_inv`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.Continuity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Continuity.lean`.

Archimedean step: T1 continuous_kzBraidRep_σ_inv
-/

open Set Filter Topology
namespace KZHolonomy
section Braid
open QOU.MathlibExt.Braid
variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (c : ℂ)

/-- The inverse of the image of a braid generator is continuous in `κ`. -/
lemma continuous_kzBraidRep_σ_inv (j : Fin m) :
    Continuous (fun κ : ℂ => (((kzBraidRep ρ κ c (σ j))⁻¹ : Aˣ) : A)) := by
  have hf := continuous_kzBraidRep_σ ρ c j
  have e : (fun κ : ℂ => (((kzBraidRep ρ κ c (σ j))⁻¹ : Aˣ) : A)) =
      fun κ => Ring.inverse (kzBraidRep ρ κ c (σ j) : A) := by
    funext κ
    rw [Ring.inverse_unit]
  rw [e, continuous_iff_continuousAt]
  intro κ
  exact ContinuousAt.comp (g := Ring.inverse) (f := fun κ : ℂ => (kzBraidRep ρ κ c (σ j) : A))
    (NormedRing.inverse_continuousAt (kzBraidRep ρ κ c (σ j))) hf.continuousAt

end Braid
end KZHolonomy
