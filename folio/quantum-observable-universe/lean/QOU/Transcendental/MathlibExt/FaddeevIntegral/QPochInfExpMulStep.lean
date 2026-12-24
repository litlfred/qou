/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormNomeLtOne

/-!
# The shift equation of the denominator product

Archimedean step: T3 `qPochInf_expMul_step`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The shift equation of the denominator product. -/
theorem qPochInf_expMul_step (hb : 0 < b.re) (hi : 0 < b.im) (w : ℂ) :
    qPochInf (expMul b w) (nome b) = (1 - expMul b w) * qPochInf (expMul b (w + b)) (nome b) := by
  rw [qPochInf_eq_mul_shift _ (norm_nome_lt_one hb hi), expMul_add]; rfl

end Complex.Faddeev
