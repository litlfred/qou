import QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy.TEqZeroOfQOfSubInv
import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ

/-!
# `KZPullbackTrivialHolonomy`, step 2 of 6: `coupling_eq_zero_of_image_one`

Split from `QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 coupling_eq_zero_of_image_one
-/

namespace QOU.Mass.KZPullbackTrivial
open QOU.Mass.KZPullbackKZ QOU.Mass.KohnoAssembly QOU.MathlibExt.OcneanuTrace
variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **Trivial holonomy forces `q = 1`.** If one tower generator maps to the identity, the
strengthened `n = 3` KZ pull-back hypothesis forces the coupling `t = 0`. -/
theorem coupling_eq_zero_of_image_one (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ)
    (c : ℂ) (t : ℝ) [KZPullbackGeneratorsKZ T φ ι c t] (j : Fin 2)
    (h1 : φ (T.g (ι j)) = 1) : t = 0 := by
  have hq := image_quad T φ ι c t j
  rw [h1, mul_one] at hq
  have hz : (qOf t - (qOf t)⁻¹) • (1 : KZMat3) = 0 := by
    have : (1 : KZMat3) = (qOf t - (qOf t)⁻¹) • (1 : KZMat3) + 1 := hq
    have h0 := congrArg (fun x => x - (1 : KZMat3)) this
    simpa using h0.symm
  rcases eq_zero_or_eq_zero_of_smul_eq_zero hz with h | h
  · exact t_eq_zero_of_qOf_sub_inv h
  · exact absurd h one_ne_zero
end QOU.Mass.KZPullbackTrivial
