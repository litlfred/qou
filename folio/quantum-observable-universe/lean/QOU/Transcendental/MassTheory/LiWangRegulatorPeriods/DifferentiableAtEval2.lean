import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Data.Fin.VecNotation

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `differentiableAt_eval2`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 differentiableAt_eval2
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set MvPolynomial

/-- a polynomial in two differentiable functions is differentiable -/
theorem differentiableAt_eval2 (p : MvPolynomial (Fin 2) ℂ) {g h : ℂ → ℂ} {c : ℂ}
    (hg : DifferentiableAt ℂ g c) (hh : DifferentiableAt ℂ h c) :
    DifferentiableAt ℂ (fun w : ℂ => (MvPolynomial.eval (![g w, h w] : Fin 2 → ℂ) p : ℂ)) c := by
  induction p using MvPolynomial.induction_on with
  | C a => simpa using differentiableAt_const a
  | add p q hp hq => simp only [map_add]; exact hp.add hq
  | mul_X p i hp =>
    simp only [map_mul, MvPolynomial.eval_X]
    refine hp.mul ?_
    fin_cases i
    · simpa using hg
    · simpa using hh

end QOU.MassTheory.LiWangRegulatorPeriods
