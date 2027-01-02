import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.HasDerivWithinAtIciOfIccZeroOne
import Mathlib.Analysis.ODE.ExistUnique

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `AnalyticChenKZODE`, step 3 of 12: `IsLinearFundSol.eqOn`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T1 IsLinearFundSol.eqOn
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section PicardAndGronwall
variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

omit [CompleteSpace A] [NormOneClass A] in
/-- **Grönwall Uniqueness of the Fundamental Solution** on `[0, 1]`. -/
theorem IsLinearFundSol.eqOn {X U₁ U₂ : ℝ → A} (hXc : ContinuousOn X (Icc 0 1))
    (hU₁ : IsLinearFundSol X U₁) (hU₂ : IsLinearFundSol X U₂) :
    EqOn U₁ U₂ (Icc 0 1) := by
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn hXc
  have hlip : ∀ t ∈ Ico (0 : ℝ) 1,
      LipschitzOnWith C.toNNReal (fun y : A => X t * y) (univ : Set A) := by
    intro t ht
    refine (LipschitzWith.of_dist_le_mul fun x y => ?_).lipschitzOnWith
    rw [dist_eq_norm, dist_eq_norm, ← mul_sub]
    calc ‖X t * (x - y)‖ ≤ ‖X t‖ * ‖x - y‖ := norm_mul_le _ _
      _ ≤ C.toNNReal * ‖x - y‖ := mul_le_mul_of_nonneg_right
          ((hC t (Ico_subset_Icc_self ht)).trans (Real.le_coe_toNNReal C)) (norm_nonneg _)
  exact ODE_solution_unique_of_mem_Icc_right (v := fun t y => X t * y) (s := fun _ => univ) hlip
    hU₁.continuousOn
    (fun t ht => hasDerivWithinAt_Ici_of_Icc_zero_one ht (hU₁.2 t (Ico_subset_Icc_self ht)))
    (fun _ _ => trivial)
    hU₂.continuousOn
    (fun t ht => hasDerivWithinAt_Ici_of_Icc_zero_one ht (hU₂.2 t (Ico_subset_Icc_self ht)))
    (fun _ _ => trivial)
    (hU₁.1.trans hU₂.1.symm)

end PicardAndGronwall
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
