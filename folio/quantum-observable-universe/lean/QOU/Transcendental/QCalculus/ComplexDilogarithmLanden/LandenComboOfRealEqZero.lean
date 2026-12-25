import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden
import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden.ContinuousOnLandenComboOfReal
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.DilogArgumentMaps

/-!
# `ComplexDilogarithmLanden`, step 6 of 6: `landenCombo_ofReal_eq_zero`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmLanden` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 landenCombo_ofReal_eq_zero
-/

namespace QOU.MathlibExt
open Complex

/-- **Landen's identity on the negative reals**, constant and all:

    Li₂(t) + Li₂(t/(t−1)) + ½·log(1−t)² = 0   for every real `t < 0`.

The derivative is zero by `hasDerivAt_landenCombo`; the constant is `0` because
the combination vanishes at `0` and `Ico t 0` excludes the one point where the
derivative hypotheses fail. -/
theorem landenCombo_ofReal_eq_zero {t : ℝ} (ht : t < 0) :
    landenCombo ((t : ℝ) : ℂ) = 0 := by
  have hzero : landenCombo ((0 : ℝ) : ℂ) = 0 := by
    simp [landenCombo]
  have hderiv : ∀ s ∈ Set.Ico t 0,
      HasDerivWithinAt (fun u : ℝ => landenCombo ((u : ℝ) : ℂ)) 0 (Set.Ici s) s := by
    intro s hs
    have hsneg : s < 0 := hs.2
    have hz1 : (s : ℂ) - 1 ≠ 0 := by
      intro h
      have hre : (s : ℝ) - 1 = 0 := by
        have := congrArg Complex.re h
        simpa using this
      linarith
    have hz0 : (s : ℂ) ≠ 0 := by
      intro h
      have : (s : ℝ) = 0 := by exact_mod_cast congrArg Complex.re h
      linarith
    have hu0 : (s : ℂ) / ((s : ℂ) - 1) ≠ 0 := div_ne_zero hz0 hz1
    have hC := hasDerivAt_landenCombo (ofReal_mem_notCut_of_nonpos hsneg.le) hz0 hz1
      (landenArg_mem_notCut hsneg.le) hu0 (one_sub_ofReal_mem_slitPlane hsneg.le)
    exact (hC.comp_ofReal).hasDerivWithinAt
  have := constant_of_has_deriv_right_zero continuousOn_landenCombo_ofReal hderiv
    0 ⟨ht.le, le_rfl⟩
  rw [hzero] at this
  exact this.symm

end QOU.MathlibExt
