import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The derivatives of an exponential sum

Archimedean step: T1 iteratedDeriv_expSum
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

/-- The derivatives of `∑ cᵢ exp (wᵢ z)`. -/
theorem iteratedDeriv_expSum {ι : Type*} [Fintype ι] (c w : ι → ℂ) (k : ℕ) :
    iteratedDeriv k (fun z => ∑ i, c i * Complex.exp (w i * z)) = fun z => ∑ i, c i * w i ^ k * Complex.exp (w i * z) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [iteratedDeriv_succ, ih]
    funext z
    refine (HasDerivAt.fun_sum fun i _ => ((((hasDerivAt_id z).const_mul (w i)).cexp).const_mul (c i * w i ^ k))).deriv.trans
      (Finset.sum_congr rfl fun i _ => ?_)
    simp only [id_eq]
    ring

end MathlibExt.GelfondSchneider
