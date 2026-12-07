import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence.QPochZEndpoint

/-!
# `FiveTwoInnerRecurrence`, step 3 of 6: `qPochZ_ne_zero`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerRecurrence.lean`.

Archimedean step: T3 qPochZ_ne_zero
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem qPochZ_ne_zero {N j : ℕ} (hj : j < N) : qPochZ N j ≠ 0 := by
  intro h
  have := norm_qPochZ hj
  rw [h, norm_zero] at this
  exact (sinProd_pos hj).ne' this.symm

end QOU.Knot.FiveTwoHorn
