import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Instances.RealVectorSpace
import Mathlib.Tactic
import QOU.Core.BindingLawClassInvariants

/-!
# `BindingLawClassInvariants`, step 1 of 4: `eq_mul_log_of_logAdditive_of_continuousOn`

Split from `QOU.Transcendental.MassTheory.BindingLawClassInvariants` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingLawClassInvariants.lean`.

Archimedean step: T3 eq_mul_log_of_logAdditive_of_continuousOn
-/

namespace QOU.Mass.BindingLawClassInvariants

open Real Set

/-! ## §1 Cauchy: additivity on products + continuity ⇒ `c · log` -/

/-- **Additivity + continuity force the logarithm.** Any continuous solution of
`f (x*y) = f x + f y` on `(0, ∞)` is `c · log` with `c = f e`. -/
theorem eq_mul_log_of_logAdditive_of_continuousOn {f : ℝ → ℝ}
    (hf : IsLogAdditiveOnPos f) (hc : ContinuousOn f (Ioi 0)) :
    ∀ x : ℝ, 0 < x → f x = f (exp 1) * log x := by
  let g : ℝ →+ ℝ :=
    { toFun := fun t => f (exp t)
      map_zero' := by simp [map_one_eq_zero hf]
      map_add' := by
        intro s t
        simp only [exp_add]
        exact hf _ _ (exp_pos s) (exp_pos t) }
  have hg : Continuous g :=
    hc.comp_continuous continuous_exp (fun t => exp_pos t)
  have hlin : ∀ t : ℝ, f (exp t) = t * f (exp 1) := by
    intro t
    have h := map_real_smul g hg t 1
    simpa [g, smul_eq_mul] using h
  intro x hx
  rw [← exp_log hx, hlin, exp_log hx, mul_comm]

end QOU.Mass.BindingLawClassInvariants
