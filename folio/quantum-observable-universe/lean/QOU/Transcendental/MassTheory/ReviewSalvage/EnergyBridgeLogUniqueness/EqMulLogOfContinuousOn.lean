import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.RealVectorSpace
import QOU.Core.EnergyBridgeLogUniquenessAlgebra

/-!
# `EnergyBridgeLogUniqueness`, step 1 of 2: `eq_mul_log_of_continuousOn`

Split from `QOU.Transcendental.MassTheory.ReviewSalvage.EnergyBridgeLogUniqueness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EnergyBridgeLogUniqueness.lean`.

Archimedean step: T3 eq_mul_log_of_continuousOn
-/

namespace QOU.MassTheory.ReviewSalvage

open Real

/-- **Continuous Cauchy on `(0,∞)`.** -/
theorem eq_mul_log_of_continuousOn {g : ℝ → ℝ} (hg : ContinuousOn g (Set.Ioi 0))
    (hadd : MulToAddOnPos g) : ∀ x : ℝ, 0 < x → g x = g (exp 1) * log x := by
  let h : ℝ →+ ℝ :=
    { toFun := fun t => g (exp t)
      map_zero' := by
        show g (exp 0) = 0
        rw [exp_zero]
        have := hadd 1 1 one_pos one_pos
        rw [one_mul] at this
        linarith
      map_add' := fun s t => by
        show g (exp (s + t)) = g (exp s) + g (exp t)
        rw [exp_add]
        exact hadd _ _ (exp_pos s) (exp_pos t) }
  have hc : Continuous h :=
    hg.comp_continuous continuous_exp (fun t => Set.mem_Ioi.mpr (exp_pos t))
  have key : ∀ t, h t = t * h 1 := by
    intro t
    have := (h.toRealLinearMap hc).map_smul t 1
    simpa only [AddMonoidHom.coe_toRealLinearMap, smul_eq_mul, mul_one] using this
  intro x hx
  have e1 : h (log x) = g x := by
    show g (exp (log x)) = g x
    rw [exp_log hx]
  have e2 : h 1 = g (exp 1) := rfl
  rw [← e1, key, e2, mul_comm]

end QOU.MassTheory.ReviewSalvage
