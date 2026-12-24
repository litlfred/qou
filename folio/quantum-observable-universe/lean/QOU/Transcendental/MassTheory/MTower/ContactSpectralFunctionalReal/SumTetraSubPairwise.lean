import QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal.SumTriangleSubPairwise

/-!
# `ContactSpectralFunctionalReal`, step 2 of 5: `sum_tetra_sub_pairwise`

Split from `QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ContactSpectralFunctionalReal.lean`.

Archimedean step: T3 sum_tetra_sub_pairwise
-/

set_option autoImplicit false
namespace QOU.MassTheory.MTower.ContactSpectralFunctional

theorem sum_tetra_sub_pairwise {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (z : ι → ℝ)
    (hz : ∀ i ∈ S, 0 < z i) :
    ∑ i ∈ S, 3 * Real.log (1 + 4 * z i) < 6 * ∑ i ∈ S, Real.log (1 + 2 * z i) := by
  have tet : ∀ z : ℝ, 0 < z → 3 * Real.log (1 + 4 * z) < 6 * Real.log (1 + 2 * z) := by
    intro z hz
    have e2 := Real.log_pow (1 + 2 * z) 2
    push_cast at e2
    have h : Real.log (1 + 4 * z) < 2 * Real.log (1 + 2 * z) := by
      rw [← e2]
      exact Real.log_lt_log (by positivity) (tetra_poly_sub_pairwise hz)
    linarith
  rw [Finset.mul_sum]
  exact Finset.sum_lt_sum_of_nonempty hS (fun i hi => tet _ (hz i hi))

end QOU.MassTheory.MTower.ContactSpectralFunctional
