import QOU.Transcendental.Observations.QCltEsseenSharpKernel.IntegralKern

/-!
# `QCltEsseenSharpKernel`, step 12 of 13: `integral_Ioi_kern_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_Ioi_kern_le
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem integral_Ioi_kern_le (hT : 0 < T) {h : ℝ} (hh : 0 < h) :
    ∫ y in Ioi h, kern T y ≤ 2 / (π * T * h) := by
  have hπ := Real.pi_pos
  have hint : IntegrableOn (fun y : ℝ => 2 / (π * T) * y ^ (-2 : ℝ)) (Ioi h) :=
    (integrableOn_Ioi_rpow_of_lt (by norm_num) hh).const_mul _
  calc ∫ y in Ioi h, kern T y ≤ ∫ y in Ioi h, 2 / (π * T) * y ^ (-2 : ℝ) := by
        refine setIntegral_mono_on (integrable_kern hT).integrableOn hint measurableSet_Ioi
          fun y hy => ?_
        have hy0 : 0 < y := lt_trans hh hy
        refine (kern_le_inv_sq hT hy0.ne').trans (le_of_eq ?_)
        rw [Real.rpow_neg hy0.le, Real.rpow_two]
        field_simp
    _ = 2 / (π * T * h) := by
        rw [integral_const_mul, integral_Ioi_rpow_of_lt (by norm_num) hh]
        norm_num
        rw [Real.rpow_neg_one]
        field_simp

end QOU.Observations.QCltEsseenSharpKernel
