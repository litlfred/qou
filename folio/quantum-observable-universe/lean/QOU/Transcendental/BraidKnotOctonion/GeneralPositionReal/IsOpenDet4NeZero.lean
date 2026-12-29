import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal.IsOpenForallEvalNeZero
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal`: `isOpen_det4_ne_zero`. Statement and proof unchanged. -/

namespace QOU.MathlibExt.PL
open Filter Topology MvPolynomial
section Configurations
variable {ι : Type*}
variable [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem isOpen_det4_ne_zero (Q : Finset (ι × ι × ι × ι)) :
    IsOpen {x : ι → Fin 3 → ℝ | ∀ t ∈ Q, det4 (x t.1) (x t.2.1) (x t.2.2.1) (x t.2.2.2) ≠ 0} := by
  have := (isOpen_forall_eval_ne_zero Q
    (fun t => det4PolyR (R := ℝ) t.1 t.2.1 t.2.2.1 t.2.2.2)).preimage
      (coordsHomeomorph (ι := ι)).continuous
  convert this using 1
  ext x
  simp [coordsHomeomorph, eval_det4PolyR, det4R, det4]

end Configurations
end QOU.MathlibExt.PL
