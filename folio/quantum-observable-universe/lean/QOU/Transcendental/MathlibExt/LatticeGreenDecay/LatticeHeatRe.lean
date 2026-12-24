import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.SymbolPos
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableGreen
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# `latticeHeat_re`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 latticeHeat_re
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem latticeHeat_re (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (t : ℝ) (v : ι → ℤ) :
    (latticeHeat S w t v).re
      = ∫ x : UnitAddTorus ι, (mFourier v x).re * exp (-(t * LatticeGreen.symbol S w x)) := by
  have hc : Continuous (LatticeGreen.symbol S w) := by unfold LatticeGreen.symbol; fun_prop
  have hi : Integrable fun x : UnitAddTorus ι =>
      mFourier v x * Complex.exp (-(t * LatticeGreen.symbol S w x)) :=
    Continuous.integrable_of_hasCompactSupport (by fun_prop) (HasCompactSupport.of_compactSpace _)
  have := integral_re hi
  simp only [RCLike.re_eq_complex_re] at this
  rw [latticeHeat, ← this]
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  simp only
  rw [← Complex.ofReal_mul, ← Complex.ofReal_neg, ← Complex.ofReal_exp, Complex.re_mul_ofReal]

end LatticeGreenDecay
