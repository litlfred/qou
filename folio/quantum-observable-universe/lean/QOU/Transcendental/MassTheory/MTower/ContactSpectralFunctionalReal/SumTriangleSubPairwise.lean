import QOU.MassTheory.MTower.ContactSpectralFunctional
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.ContactSpectralFunctionalRealAlgebra

/-!
# `ContactSpectralFunctionalReal`, step 1 of 5: `sum_triangle_sub_pairwise`

Split from `QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ContactSpectralFunctionalReal.lean`.

Archimedean step: T3 sum_triangle_sub_pairwise
-/

set_option autoImplicit false
namespace QOU.MassTheory.MTower.ContactSpectralFunctional

theorem sum_triangle_sub_pairwise {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 2 * Real.log (1 + 3 * z i) < 3 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  have tri : ∀ z : ℝ, 0 < z → 2 * Real.log (1 + 3 * z) < 3 * Real.log (1 + 2 * z) := by
    intro z hz
    have e1 := Real.log_pow (1 + 3 * z) 2
    have e2 := Real.log_pow (1 + 2 * z) 3
    push_cast at e1 e2
    rw [← e1, ← e2]
    exact Real.log_lt_log (by positivity) (triangle_poly_sub_pairwise hz)
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hS (fun i hi => tri _ (hz i hi))

end QOU.MassTheory.MTower.ContactSpectralFunctional
