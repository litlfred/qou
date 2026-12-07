import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# `LogEnergyUniqueness`, step 1 of 3: `eq_mul_log_of_mul_add`

Split from `QOU.Transcendental.MassTheory.LogEnergyUniqueness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogEnergyUniqueness.lean`.

Archimedean step: T3 eq_mul_log_of_mul_add
-/

namespace QOU.MassTheory.LogEnergyUniqueness

open Real

/-- **Cauchy on (0, ∞).** A function continuous on (0, ∞) that turns products of positive
numbers into sums is `c · log`, with `c = g (exp 1)`. -/
theorem eq_mul_log_of_mul_add {g : ℝ → ℝ}
    (hmul : ∀ x y, 0 < x → 0 < y → g (x * y) = g x + g y)
    (hcont : ContinuousOn g (Set.Ioi 0)) :
    ∀ x, 0 < x → g x = g (exp 1) * log x := by
  let f : ℝ →+ ℝ :=
    { toFun := fun t => g (exp t)
      map_zero' := by
        have h := hmul 1 1 one_pos one_pos
        rw [mul_one] at h
        show g (exp 0) = 0
        rw [exp_zero]
        linarith
      map_add' := fun s t => by
        show g (exp (s + t)) = g (exp s) + g (exp t)
        rw [exp_add]
        exact hmul _ _ (exp_pos s) (exp_pos t) }
  have hf : Continuous f :=
    hcont.comp_continuous continuous_exp (fun t => exp_pos t)
  intro x hx
  have h := map_real_smul f hf (log x) 1
  simp only [smul_eq_mul, mul_one] at h
  have hx' : g x = f (log x) := by
    show g x = g (exp (log x))
    rw [exp_log hx]
  rw [hx', h]
  show log x * g (exp 1) = g (exp 1) * log x
  ring

end QOU.MassTheory.LogEnergyUniqueness
