import QOU.Transcendental.MathlibExt.BasicForms.FderivOne

/-!
# Invariant forms on the cone without a component along the scalars, step 10 of 11: `d_logContraction_cons`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.d_logContraction_cons`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

/-- The component along the scalars of the differential of the logarithmic contraction. -/
theorem d_logContraction_cons (η : smoothForms F (cone A) (n + 1)) (w : Fin n → Herm A) :
    (SmoothForms.d (N.logContraction η)).1 1 (Fin.cons 1 w) = η.1 1 (Fin.cons 1 w) := by
  have hU := (cone A).isOpen.mem_nhds (one_mem_squares (A := A))
  have h₁ : HasFDerivAt N.toFun (fderiv ℝ N.toFun 1) 1 :=
    ((N.contDiffOn.contDiffAt hU).differentiableAt (by simp)).hasFDerivAt
  have h₂ := ((h₁.log (N.pos 1 one_mem_squares).ne').smul
    (differentiableAt (contraction η) one_mem_squares).hasFDerivAt).congr_of_eventuallyEq
      (f₁ := (N.logContraction η).1) (by
        filter_upwards [hU] with y hy using ofFun_apply _ hy)
  have hc : (contraction η).1 1 = (η.1 1).curryLeft 1 := ofFun_apply _ one_mem_squares
  have hN₁ : N.toFun 1 = 1 := (congrArg N.toFun (one_smul ℝ _)).symm.trans (N.smul_one 1 one_pos)
  rw [d_apply _ one_mem_squares, extDeriv, h₂.fderiv, hN₁, Real.log_one, zero_smul, zero_add,
    inv_one, one_smul, ContinuousAlternatingMap.alternatizeUncurryFin_apply, Fin.sum_univ_succ,
    Finset.sum_eq_zero, add_zero, hc]
  · simp only [Fin.val_zero, pow_zero, one_smul, Fin.cons_zero, ContinuousLinearMap.smulRight_apply,
      N.fderiv_one, Fin.removeNth_zero, Fin.tail_cons]
    rfl
  · intro i _
    have h₃ : (η.1 1).curryLeft 1 (i.succ.removeNth (Fin.cons 1 w : Fin (n + 1) → Herm A)) = 0 := by
      cases n with
      | zero => exact i.elim0
      | succ n =>
        refine (η.1 1).map_eq_zero_of_eq
            (Fin.cons 1 (i.succ.removeNth (Fin.cons 1 w : Fin (n + 2) → _)))
          (i := 0) (j := 1) ?_ (by simp)
        change (1 : Herm A) = (Fin.cons 1 w : Fin (n + 2) → Herm A) (i.succ.succAbove 0)
        rw [Fin.succ_succAbove_zero, Fin.cons_zero]
    rw [hc]
    rw [ContinuousLinearMap.smulRight_apply, ContinuousAlternatingMap.smul_apply, h₃, smul_zero,
      smul_zero]

end HomogeneousFunction

end MathlibExt.HermitianSquares
