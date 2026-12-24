import QOU.Transcendental.QCalculus.ExtendedBloch.IsLiftShiftPt

/-!
# The five-term relation over the upper half plane, and its lifts: `isLift_zeroPt`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem isLift_zeroPt {z : ℂ} (h0 : z ≠ 0) (h1 : z ≠ 1) : IsLift (zeroPt z) :=
  ⟨h0, h1, ⟨0, by simp [zeroPt]⟩, 0, by simp [zeroPt]⟩

end ExtendedBloch
