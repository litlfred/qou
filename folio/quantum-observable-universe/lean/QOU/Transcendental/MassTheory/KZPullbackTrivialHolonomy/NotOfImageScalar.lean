import QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy.KzGen3NotScalar
import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ

/-!
# `KZPullbackTrivialHolonomy`, step 6 of 6: `not_of_image_scalar`

Split from `QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 not_of_image_scalar
-/

namespace QOU.Mass.KZPullbackTrivial
open QOU.Mass.KZPullbackKZ QOU.Mass.KohnoAssembly QOU.MathlibExt.OcneanuTrace
variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix QOU.SchurWeyl QOU.MathlibExt.Braid

/-- **No scalar-holonomy realisation, at any coupling.** If `φ` sends one tower generator to a
scalar multiple of the identity, the strengthened `n = 3` hypothesis fails. -/
theorem not_of_image_scalar (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ)
    (t : ℝ) (j : Fin 2) (lam : ℂ) (h1 : φ (T.g (ι j)) = lam • (1 : KZMat3)) :
    ¬ KZPullbackGeneratorsKZ T φ ι c t := by
  intro h
  obtain ⟨u, hu⟩ := h.conj_kz j
  rw [h1] at hu
  apply kzGen3_not_scalar c t j lam
  have : (↑u⁻¹ : KZMat3) * (lam • (1 : KZMat3)) * ↑u =
      (↑u⁻¹ : KZMat3) * (↑u * kzGen3 c t j * ↑u⁻¹) * ↑u := by rw [hu]
  simp only [mul_smul_comm, smul_mul_assoc, mul_one, Units.inv_mul, mul_assoc,
    Units.inv_mul_cancel_left, Units.inv_mul] at this
  rw [this]

end QOU.Mass.KZPullbackTrivial
