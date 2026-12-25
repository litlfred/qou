import QOU.Transcendental.HyperbolicVolume.Generators.SmulHEqOf

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `smulH_Tm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `smulH_Tm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulH_Tm (b : ℂ) (p : H3) : smulH (Tm b) p = transH b p := by
  refine smulH_eq_of (r := 1) (hermAct_eq_smul ?_ ?_ ?_) <;>
    simp only [A00, A01, A11, Tm, liftH, transH, ent_mkSL, e00_ofE, e01_ofE, e10_ofE, e11_ofE, ofReal_add, ofReal_pow, ofReal_one,
      ofReal_norm_sq', map_one, map_zero, map_add, ofReal_ofNat] <;> ring

end QOU.HyperbolicVolume
