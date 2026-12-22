import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal.IsOpenEvalNeZero
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal`: `isOpen_forall_eval_ne_zero`. Statement and proof unchanged. -/

namespace QOU.MathlibExt.PL
open Filter Topology MvPolynomial
section Density
variable {σ : Type*} [Fintype σ]

/-- The complement of finitely many polynomial zero sets is open. -/
theorem isOpen_forall_eval_ne_zero {ι : Type*} (s : Finset ι) (P : ι → MvPolynomial σ ℝ) :
    IsOpen {x : σ → ℝ | ∀ i ∈ s, eval x (P i) ≠ 0} := by
  have : {x : σ → ℝ | ∀ i ∈ s, eval x (P i) ≠ 0} = ⋂ i ∈ s, {x | eval x (P i) ≠ 0} := by
    ext x; simp
  rw [this]
  exact isOpen_biInter_finset fun i _ => isOpen_eval_ne_zero (P i)

end Density
end QOU.MathlibExt.PL
