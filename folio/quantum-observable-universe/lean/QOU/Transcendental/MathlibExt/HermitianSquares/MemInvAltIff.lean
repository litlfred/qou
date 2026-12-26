import MathlibExt.LieCohomology.UnitaryFormCount
import QOU.Transcendental.MathlibExt.UnitaryInvariantForms

/-!
# The two descriptions of the forms fixed by the unitary group

`HermitianSquares.unitaryInvariants` consists of the alternating forms on the self-adjoint elements of
a star algebra that are fixed by the unitary elements. `LieCohomology.invAlt` asks in addition that the
forms are killed by the skew-adjoint elements. For a finite dimensional normed algebra the second
condition follows from the first, by differentiation.

Archimedean step: T3 `HermitianSquares.mem_invAlt_iff`
-/

namespace MathlibExt.HermitianSquares

open LieCohomology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] [FiniteDimensional ℝ A] {F : Type} [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- **The forms fixed by the unitary group and its Lie algebra are those fixed by the group.** -/
theorem mem_invAlt_iff (α : Herm A [⋀^Fin n]→ₗ[ℝ] F) :
    α ∈ invAlt ℝ (commDer ℝ A) (unitarySubst ℝ A) n F ↔ α ∈ unitaryInvariants A F n := by
  constructor
  · rintro ⟨-, h⟩ u hu v
    exact DFunLike.congr_fun (h (sandwich (u : A) (star (u : A))).toLinearMap
      ⟨u, by rw [← left_inv_eq_right_inv u.inv_mul hu, Units.inv_mul], hu, coe_sandwich (u : A)⟩) v
  · refine fun h => ⟨?_, ?_⟩
    · rintro d ⟨x, hx, hd⟩
      ext v
      rw [sumUpdate_apply]
      refine (Finset.sum_congr rfl fun i _ => ?_).trans 
        (sum_update_commutator_eq_zero (unitaryInvariantsEquiv.symm ⟨α, h⟩).2 hx v)
      exact congrArg (fun y => α (Function.update v i y))
        ((proj_coe (d (v i))).symm.trans (congrArg _ (hd _)))
    · rintro a ⟨u, h₁, h₂, ha⟩
      ext v
      refine Eq.trans (congrArg α (funext fun i => Subtype.ext ?_)) (h ⟨u, star u, h₂, h₁⟩ h₂ v)
      exact (ha _).trans (coe_sandwich u (v i)).symm

end MathlibExt.HermitianSquares
