/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.FccLambdaLeOne
import QOU.Transcendental.MathlibExt.WatsonFCC.GammaIdentity
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralFinThree
import QOU.Transcendental.MathlibExt.WatsonFCC.LintegralGreen
import QOU.Transcendental.MathlibExt.WatsonFCC.PlaneCube
import QOU.Transcendental.MathlibExt.WatsonFCC.PlaneCubeValue

/-!
# `watsonFCC`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `watsonFCC`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- **Watson's integral for the face-centred cubic lattice** (`WatsonFCC`):
`(2π)⁻³ ∫_{[−π,π]³} dk / (1 − λ(k)) = 9 Γ(1/3)⁶ / (2^{14/3} π⁴)`. -/
theorem watsonFCC : MathlibExt.CitedLattice.WatsonFCC := by
  unfold MathlibExt.CitedLattice.WatsonFCC
  have g13 : 0 < Real.Gamma (1 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have g16 : 0 < Real.Gamma (1 / 6) := Real.Gamma_pos_of_pos (by norm_num)
  have g23 : 0 < Real.Gamma (2 / 3) := Real.Gamma_pos_of_pos (by norm_num)
  have g56 : 0 < Real.Gamma (5 / 6) := Real.Gamma_pos_of_pos (by norm_num)
  have hpi := pi_pos
  rw [integral_eq_lintegral_of_nonneg_ae
    (ae_of_all _ fun k => one_div_nonneg.2 (sub_nonneg.2 (fccLambda_le_one k)))
    (Measurable.aestronglyMeasurable (by unfold MathlibExt.CitedLattice.fccLambda; fun_prop))]
  have h := lintegral_fin_three (fun p => ENNReal.ofReal
    (1 / (1 - (cos p.1 * cos p.2.1 + cos p.2.1 * cos p.2.2 + cos p.1 * cos p.2.2) / 3)))
    (by fun_prop)
  unfold MathlibExt.CitedLattice.fccLambda
  rw [h, lintegral_green, ← plane_cube, plane_cube_value, ← ENNReal.ofReal_mul (by positivity),
    ← ENNReal.ofReal_mul (by positivity), ENNReal.toReal_ofReal (by positivity), gamma_identity]

end MathlibExt.WatsonFCC
