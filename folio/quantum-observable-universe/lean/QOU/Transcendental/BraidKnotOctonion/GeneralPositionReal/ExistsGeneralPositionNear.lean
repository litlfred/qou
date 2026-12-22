import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal.IsOpenGeneralPosition
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal`: `exists_generalPosition_near`. Statement and proof unchanged. -/

namespace QOU.MathlibExt.PL
open Filter Topology MvPolynomial
section Configurations
variable {ι : Type*}
variable [Fintype ι] [DecidableEq ι]

/-- Every configuration in `ℝ³` has configurations in general position arbitrarily close to it. -/
theorem exists_generalPosition_near (x : ι → Fin 3 → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ y, GeneralPosition y ∧ dist x y < ε := by
  obtain ⟨y, hy, hd⟩ := Metric.mem_closure_iff.1 (dense_generalPosition (ι := ι) x) ε hε
  exact ⟨y, hy, hd⟩

end Configurations
end QOU.MathlibExt.PL
