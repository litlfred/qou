import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal`: `isOpen_eval_ne_zero`. Statement and proof unchanged. -/

namespace QOU.MathlibExt.PL
open Filter Topology MvPolynomial
section Density
variable {σ : Type*} [Fintype σ]

/-- The non-vanishing set of a real polynomial is open. -/
theorem isOpen_eval_ne_zero (P : MvPolynomial σ ℝ) :
    IsOpen {x : σ → ℝ | eval x P ≠ 0} :=
  isOpen_ne_fun (continuous_mvPolynomial_eval P) continuous_const

end Density
end QOU.MathlibExt.PL
