import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.SegSetLtPi

/-!
# `IdealTetrahedronVolumeConcavity`, step 4 of 11: `hasDerivAt_volSeg`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_volSeg
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set
section Segment
variable (a b u v : ℝ)
variable {a b u v}

/-- **First derivative of the restriction.** -/
theorem hasDerivAt_volSeg {s : ℝ} (hs : s ∈ segSet a b u v) :
    HasDerivAt (volSeg a b u v) (dvolSeg a b u v s) s := by
  obtain ⟨h1, h2, h3⟩ := hs
  obtain ⟨p1, p2, p3⟩ := segSet_lt_pi (a := a) (b := b) (u := u) (v := v) ⟨h1, h2, h3⟩
  have e1 : HasDerivAt (fun t : ℝ => a + t * u) u s := by
    simpa using ((hasDerivAt_id s).mul_const u).const_add a
  have e2 : HasDerivAt (fun t : ℝ => b + t * v) v s := by
    simpa using ((hasDerivAt_id s).mul_const v).const_add b
  have e3 : HasDerivAt (fun t : ℝ => Real.pi - a - b + t * (-u - v)) (-u - v) s := by
    simpa using ((hasDerivAt_id s).mul_const (-u - v)).const_add (Real.pi - a - b)
  exact (((hasDerivAt_Lob h1 p1).comp s e1).add
    ((hasDerivAt_Lob h2 p2).comp s e2)).add ((hasDerivAt_Lob h3 p3).comp s e3)

end Segment
end IdealTetrahedronConcavity
