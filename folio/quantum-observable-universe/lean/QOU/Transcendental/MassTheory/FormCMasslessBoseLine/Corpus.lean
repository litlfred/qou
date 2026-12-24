import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DeltaEqDeltaB3

/-!
# `FormCMasslessBoseLine`, step 5 of 5: `diracZeroModeLine_corpus`

Split from `QOU.Transcendental.MassTheory.FormCMasslessBoseLine` so that each module carries one
archimedean step. The overview is in `FormCMasslessBoseLine.lean`.

Archimedean step: T2 diracZeroModeLine_corpus
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMasslessBoseLine

open Real
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCMellinOrder (planeNorm)

/-- **Consistency.** The class is inhabited at the corpus Dirac weight `w = q⁻¹`, with
`δ = Δ_{B₃}(q)` and `E = q⁻¹|k|`. -/
theorem diracZeroModeLine_corpus {q : ℝ} (hq : 0 < q) :
    DiracZeroModeLine q (deltaB3 q) q⁻¹ (fun p => q⁻¹ * planeNorm p) where
  q_pos := hq
  w_pos := inv_pos.mpr hq
  zero_mode p := ⟨mul_nonneg (inv_pos.mpr hq).le (Real.sqrt_nonneg _), by ring⟩
  slot_eq := by
    beta_reduce
    rw [deltaB3_eq_diracLine hq (inv_pos.mpr hq)]
    field_simp

end FormCMasslessBoseLine
end QOU.Archimedean
