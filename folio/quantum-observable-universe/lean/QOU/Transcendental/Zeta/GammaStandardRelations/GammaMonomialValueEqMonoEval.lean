import MathlibExt.GammaRationalRelations
import QOU.Transcendental.Zeta.GammaMultiplication
import QOU.Transcendental.Zeta.GammaMultiplication.GaussMultiplication
import QOU.Core.AlgebraicNatCastCpowRat
import QOU.Core.GammaStandardAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral

/-!
# `GammaStandardRelations`, step 1 of 11: `gammaMonomialValue_eq_monoEval`

Split from `QOU.Transcendental.Zeta.GammaStandardRelations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaStandardRelations.lean`.

Archimedean step: T1 gammaMonomialValue_eq_monoEval
-/

namespace QOU.Transcendental.Zeta.GammaStandard

open GammaRational Complex
open scoped Real

noncomputable section

/-- The value `π^{b/2} ∏_a Γ(a)^{m_a}` of a Γ-monomial. -/
def gammaMonomialValue (v : GammaMonomial) : ℂ :=
  (π : ℂ) ^ ((v.2 : ℂ) / 2) * v.1.prod (fun a k => Gamma (a : ℂ) ^ k)

/-- `gammaMonomialValue` is `monoEval` at the pair `(a ↦ Γ(a), π^{1/2})`. -/
theorem gammaMonomialValue_eq_monoEval (v : GammaMonomial) :
    gammaMonomialValue v =
      monoEval (fun a : ℚ => Gamma (a : ℂ)) ((π : ℂ) ^ ((1 : ℂ) / 2)) v := by
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [gammaMonomialValue, monoEval]
  congr 1
  rw [cpow_def_of_ne_zero hpi, cpow_def_of_ne_zero hpi, ← Complex.exp_int_mul]
  congr 1
  ring

end
end QOU.Transcendental.Zeta.GammaStandard
