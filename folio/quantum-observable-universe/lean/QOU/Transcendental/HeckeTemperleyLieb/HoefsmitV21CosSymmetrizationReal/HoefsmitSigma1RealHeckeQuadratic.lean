import QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal
import HeckeTemperleyLieb.HoefsmitV21CosSymmetrization
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# `HoefsmitV21CosSymmetrizationReal`, step 2 of 3: `hoefsmit_sigma1_real_hecke_quadratic`

Split from `QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hoefsmit_sigma1_real_hecke_quadratic
-/


namespace QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal

open QOU.BraidKnot


theorem hoefsmit_sigma1_real_hecke_quadratic (q : ℝ) (hq : q ≠ 0) :
    hoefsmit_sigma1_real q * hoefsmit_sigma1_real q
      = (q - q⁻¹) • hoefsmit_sigma1_real q + 1 := by
  have h := hoefsmit_sigma1_hecke_quadratic q (hoefsmitBReal q) hq.isUnit
    (by positivity : q ^ 2 + 1 ≠ 0).isUnit (hoefsmitBReal_sq q hq)
  rwa [Ring.inverse_eq_inv'] at h


end QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal
