import QOU.Transcendental.MassTheory.KZHolonomy.Continuity.ContinuousFundSolParam

/-!
# `Continuity`, step 3 of 5: `continuous_kzBraidRep_σ`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.Continuity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Continuity.lean`.

Archimedean step: T1 continuous_kzBraidRep_σ
-/

open Set Filter Topology
namespace KZHolonomy

section Braid

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (c : ℂ)

/-- The image of a braid generator under the KZ holonomy representation is continuous in the
coupling `κ`. -/
theorem continuous_kzBraidRep_σ (j : Fin m) :
    Continuous (fun κ : ℂ => (kzBraidRep ρ κ c (σ j) : A)) := by
  simp only [kzBraidRep_σ]
  refine continuous_const.mul ?_
  set B : ℝ → A := fun t => kzOp ρ c (genPath j t) (genPath' j t)
  have hB : ContinuousOn B (Icc 0 1) := by
    have := continuousOn_genCoeff ρ 1 c j
    simpa only [kzForm_apply, one_smul] using this
  refine continuous_fundSol_param hB (U := fun κ => genFund ρ κ c j) fun κ => ?_
  have h := genFund_spec ρ κ c j
  unfold IsTransport at h
  simpa only [kzForm_apply] using h

end Braid
end KZHolonomy
