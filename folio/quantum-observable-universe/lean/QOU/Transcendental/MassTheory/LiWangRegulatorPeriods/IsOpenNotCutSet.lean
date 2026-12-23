import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs

/-!
# `LiWangRegulatorPeriods`, step 10 of 51: `isOpen_notCut_set`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 isOpen_notCut_set
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- The complement of the cut is open. -/
theorem isOpen_notCut_set : IsOpen notCut := by
  have : notCut = {w : ℂ | w.im ≠ 0} ∪ {w : ℂ | w.re < 1} := by ext w; rfl
  rw [this]
  exact (isOpen_ne.preimage continuous_im).union (isOpen_lt continuous_re continuous_const)

end QOU.MassTheory.LiWangRegulatorPeriods
