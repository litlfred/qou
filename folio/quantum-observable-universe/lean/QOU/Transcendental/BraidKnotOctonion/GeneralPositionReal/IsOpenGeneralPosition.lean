import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal.IsOpenDet4NeZero
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal`: `isOpen_generalPosition`. Statement and proof unchanged. -/

namespace QOU.MathlibExt.PL
open Filter Topology MvPolynomial
section Configurations
variable {ι : Type*}
variable [Fintype ι] [DecidableEq ι]

/-- Configurations in general position form an open set. -/
theorem isOpen_generalPosition : IsOpen {x : ι → Fin 3 → ℝ | GeneralPosition x} := by
  have := isOpen_det4_ne_zero (ι := ι) distinctQuads
  convert this using 1
  ext x
  exact generalPosition_iff x

end Configurations
end QOU.MathlibExt.PL
