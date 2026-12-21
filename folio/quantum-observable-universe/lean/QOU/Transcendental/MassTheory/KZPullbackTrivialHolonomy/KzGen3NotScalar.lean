import QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy
import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ

/-!
# `KZPullbackTrivialHolonomy`, step 5 of 6: `kzGen3_not_scalar`

Split from `QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kzGen3_not_scalar
-/

namespace QOU.Mass.KZPullbackTrivial
open QOU.Mass.KZPullbackKZ QOU.Mass.KohnoAssembly QOU.MathlibExt.OcneanuTrace
variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix QOU.SchurWeyl QOU.MathlibExt.Braid

/-- **The KZ monodromy generator is never scalar**, at any real coupling. -/
theorem kzGen3_not_scalar (c : ℂ) (t : ℝ) (j : Fin 2) (lam : ℂ) :
    kzGen3 c t j ≠ lam • (1 : KZMat3) := by
  intro h
  obtain ⟨U, hU⟩ := kz_conj_jimbo_real (m := 2) c t
  have h1 := hU (Hecke.σ ℂ (qOf t) (qOf t)⁻¹ 2 j)
  rw [jimboRep_σ] at h1
  have h2 : kzHeckeRep 2 c t (Hecke.σ ℂ (qOf t) (qOf t)⁻¹ 2 j) = lam • (1 : KZMat3) := h
  rw [h2, mul_smul_comm, mul_one] at h1
  have h3 : strandBraid (qOf t) (qOf t)⁻¹ j = lam • (1 : KZMat3) := by
    have := congrArg (· * ((U⁻¹ : KZMat3ˣ) : KZMat3)) h1
    simp only [smul_mul_assoc, Units.mul_inv, mul_assoc] at this
    simpa using this.symm
  exact strandBraid_not_scalar _ _ j lam h3
end QOU.Mass.KZPullbackTrivial
