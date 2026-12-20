import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.HasDerivAtVolSeg

/-!
# `IdealTetrahedronVolumeConcavity`, step 5 of 11: `deriv_volSeg_eventuallyEq`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 deriv_volSeg_eventuallyEq
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set
section Segment
variable (a b u v : ℝ)
variable {a b u v}

/-- `deriv (volSeg ...)` agrees with the closed form near any good parameter. -/
theorem deriv_volSeg_eventuallyEq {s : ℝ} (hs : s ∈ segSet a b u v) :
    deriv (volSeg a b u v) =ᶠ[nhds s] dvolSeg a b u v := by
  filter_upwards [(segSet_isOpen a b u v).mem_nhds hs] with t ht
  exact (hasDerivAt_volSeg ht).deriv

end Segment
end IdealTetrahedronConcavity
