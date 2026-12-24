import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.PairOperator

/-!
# The variational equation along a fundamental solution

Archimedean step: T1 exists_variation
-/

set_option autoImplicit false

open Set Filter Topology
namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The variational equation along a fundamental solution has a solution. -/
theorem exists_variation [CompleteSpace A] {B : ℝ → A} (hB : ContinuousOn B (Icc 0 1)) {κ : ℂ}
    {U : ℝ → A} (hU : IsFundSol (fun t => κ • B t) U) :
    ∃ V : ℝ → A, V 0 = 0 ∧ ∀ t ∈ Icc (0:ℝ) 1,
      HasDerivWithinAt V (κ • B t * V t + B t * U t) (Icc 0 1) t := by
  have hL' : ContinuousOn (fun t => ContinuousLinearMap.mul ℝ A (B t)) (Icc 0 1) :=
    (ContinuousLinearMap.mul ℝ A).continuous.comp_continuousOn hB
  have hL : ContinuousOn (fun t => ContinuousLinearMap.mul ℝ A (κ • B t)) (Icc 0 1) :=
    (ContinuousLinearMap.mul ℝ A).continuous.comp_continuousOn (hB.const_smul κ)
  obtain ⟨W, hW0, hW⟩ := clm_exists (pairOp_continuousOn hL hL') ((1, 0) : A × A)
  have hd1 : ∀ t ∈ Icc (0:ℝ) 1,
      HasDerivWithinAt (fun t => (W t).1) (κ • B t * (W t).1) (Icc 0 1) t := fun t ht => by
    have h := (ContinuousLinearMap.fst ℝ A A).hasFDerivAt.comp_hasDerivWithinAt t (hW t ht)
    exact h
  have hd2 : ∀ t ∈ Icc (0:ℝ) 1,
      HasDerivWithinAt (fun t => (W t).2) (κ • B t * (W t).2 + B t * (W t).1) (Icc 0 1) t :=
    fun t ht => by
      have h := (ContinuousLinearMap.snd ℝ A A).hasFDerivAt.comp_hasDerivWithinAt t (hW t ht)
      exact h
  have hfst : EqOn (fun t => (W t).1) U (Icc 0 1) :=
    linear_eqOn_of_hasDerivWithinAt (X := fun t => κ • B t) (hB.const_smul κ) hd1 hU.2
      ((congrArg Prod.fst hW0).trans hU.1.symm)
  refine ⟨fun t => (W t).2, congrArg Prod.snd hW0, fun t ht => ?_⟩
  rw [← hfst ht]
  exact hd2 t ht

end KZHolonomy
