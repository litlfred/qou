/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryIm0

set_option autoImplicit false

/-!
# Comparison in the Airy window: `Airy.re1`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

variable {S S' : ℝ → ℂ} {ω : ℂ}

theorem Airy.re1 (A : Airy S S' ω) (x : ℝ) : HasDerivAt (fun x => (S' x).re) (-x * (S x).re) x := by
  simpa [Function.comp_def] using (reCLM.hasFDerivAt.comp_hasDerivAt x (A.d1 x))

end

end QOU.TaylorWoodward.TurningPoint
