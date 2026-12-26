import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.Zeta.HaberlandPairing.EvalEichler
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# Translation

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 eichler_add_one
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {k w : ℕ} {f g : ℂ → ℂ}

/-- **Translation.** -/
theorem eichler_add_one (hw : Even w) (hf : IsLevelOneCuspForm k f) {z : ℂ} (hz : 0 < z.im) :
    eichler w f (z + 1) = slashTinv (eichler w f z) := by
  refine Polynomial.funext fun x => ?_
  have hz' : 0 < (z + 1).im := by simpa using hz
  rw [eval_eichler hw hf x hz', slashTinv, eval_comp, eval_eichler hw hf _ hz, prim, prim]
  refine setIntegral_congr_fun measurableSet_Ioi fun t (ht : 0 < t) => ?_
  beta_reduce
  rw [show z + 1 + t * I = z + t * I + 1 by ring, hf.2.1 _ (by rw [im_add]; linarith)]
  simp only [eval_sub, eval_X, eval_one]
  ring

end QOU.Transcendental.Zeta.Haberland
