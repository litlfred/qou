/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryRe1

set_option autoImplicit false

/-!
# Comparison in the Airy window: `Airy.im1`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

variable {S S' : ℝ → ℂ} {ω : ℂ}

theorem Airy.im1 (A : Airy S S' ω) (x : ℝ) : HasDerivAt (fun x => (S' x).im) (-x * (S x).im) x := by
  first | exact (imCLM.hasFDerivAt.comp_hasDerivAt x (A.d1 x)) | simpa [Function.comp_def] using (imCLM.hasFDerivAt.comp_hasDerivAt x (A.d1 x)) | (convert (imCLM.hasFDerivAt.comp_hasDerivAt x (A.d1 x)) using 2 <;> simp [Function.comp_def])

end

end QOU.TaylorWoodward.TurningPoint
