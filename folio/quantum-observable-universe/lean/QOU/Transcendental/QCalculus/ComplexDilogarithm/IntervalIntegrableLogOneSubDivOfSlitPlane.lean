import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtZero
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 19 of 23: `intervalIntegrable_log_one_sub_div_of_slitPlane`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 intervalIntegrable_log_one_sub_div_of_slitPlane
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

open MeasureTheory in
/-- **The `cLiTwoExt` integrand is interval-integrable on `[0,1]`** when
`1 − yz` stays in the open right half-plane there. -/
theorem intervalIntegrable_log_one_sub_div_of_slitPlane {y : ℂ}
    (hslit : ∀ z : ℝ, 0 ≤ z → z ≤ 1 → (1 - y * (z : ℂ)) ∈ slitPlane) :
    IntervalIntegrable (fun z : ℝ => Complex.log (1 - y * (z : ℂ)) / (z : ℂ))
      MeasureTheory.volume 0 1 := by
  have hbase : Continuous fun w : ℝ => 1 - y * (w : ℂ) :=
    continuous_const.sub (continuous_const.mul Complex.continuous_ofReal)
  -- derivative of `z ↦ log (1 − yz)` at `0` is `−y`: the removable value
  have hg : HasDerivAt (fun w : ℝ => 1 - y * (w : ℂ)) (-y) 0 := by
    simpa using (Complex.ofRealCLM.hasDerivAt (x := (0 : ℝ))).const_mul y |>.const_sub 1
  have hslit0 : (fun w : ℝ => 1 - y * (w : ℂ)) 0 ∈ slitPlane := by
    simp
  have hderiv : HasDerivAt (fun w : ℝ => Complex.log (1 - y * (w : ℂ))) (-y) 0 := by
    simpa using hg.clog_real hslit0
  -- the continuous extension
  set G : ℝ → ℂ :=
    fun z => if z = 0 then -y else Complex.log (1 - y * (z : ℂ)) / (z : ℂ) with hGdef
  have hcont : ContinuousOn G (Set.Icc (0 : ℝ) 1) := by
    intro z hz
    rcases eq_or_ne z 0 with rfl | hz0
    · refine continuousWithinAt_diff_self.mp ?_
      have hslope := hasDerivAt_iff_tendsto_slope.mp hderiv
      have hmono : nhdsWithin (0 : ℝ) (Set.Icc (0 : ℝ) 1 \ {0})
          ≤ nhdsWithin (0 : ℝ) ({(0 : ℝ)}ᶜ) := nhdsWithin_mono _ fun w hw => hw.2
      have htend : Filter.Tendsto G (nhdsWithin (0 : ℝ) (Set.Icc (0 : ℝ) 1 \ {0}))
          (nhds (-y)) := by
        refine (hslope.mono_left hmono).congr' ?_
        refine Filter.eventuallyEq_of_mem self_mem_nhdsWithin fun w hw => ?_
        have hw0 : w ≠ 0 := hw.2
        simp only [hGdef, if_neg hw0, slope]
        rw [div_eq_inv_mul]
        simp [Complex.ofReal_inv]
      have hG0 : G 0 = -y := by simp [hGdef]
      rw [ContinuousWithinAt, hG0]
      exact htend
    · have hslitz : (1 - y * (z : ℂ)) ∈ slitPlane := hslit z hz.1 hz.2
      have hcz : ContinuousWithinAt
          (fun w : ℝ => Complex.log (1 - y * (w : ℂ)) / (w : ℂ)) (Set.Icc (0 : ℝ) 1) z := by
        refine ContinuousWithinAt.div ?_ ?_ (by simpa using hz0)
        · exact ContinuousAt.comp_continuousWithinAt (g := Complex.log)
            (f := fun w : ℝ => 1 - y * (w : ℂ)) (continuousAt_clog hslitz)
            hbase.continuousWithinAt
        · exact Complex.continuous_ofReal.continuousWithinAt
      refine hcz.congr_of_eventuallyEq ?_ (by simp [hGdef, hz0])
      filter_upwards [(eventually_ne_nhds hz0).filter_mono nhdsWithin_le_nhds] with w hw
      simp [hGdef, hw]
  have hGint : IntervalIntegrable G MeasureTheory.volume 0 1 :=
    (hcont.mono (by rw [Set.uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)])).intervalIntegrable
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le (by norm_num : (0:ℝ) ≤ 1)] at hGint ⊢
  refine hGint.congr_fun (fun w hw => ?_) measurableSet_Ioc
  simp [hGdef, ne_of_gt hw.1]


end QOU.MathlibExt
