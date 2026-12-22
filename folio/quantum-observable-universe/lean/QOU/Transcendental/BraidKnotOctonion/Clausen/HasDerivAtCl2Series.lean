import QOU.Transcendental.BraidKnotOctonion.Clausen.TendstoLocallyUniformlyOnTsumRpowCos
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Integrals.LogTrigonometric
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.PolylogArgumentAlgebra

/-!
# `Clausen`, step 12 of 50: `hasDerivAt_Cl_2_series`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_Cl_2_series
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **The atom — CLOSED, sorry-free.** `Cl_2'(θ) = -log(2 sin(θ/2))` on
    `(0, 2π)`: the term-by-term derivative of the Fourier-series Clausen — the
    identity the filler file deferred to "Fourier-series infrastructure not in
    Mathlib". Proved by `hasDerivAt_of_tendstoLocallyUniformlyOn` from
    `hasDerivAt_g_r` (brick 4), `tendsto_Cl_2_reg` (brick 1), and
    `tendstoLocallyUniformlyOn_tsum_rpow_cos` (brick 5, the former `hf'`).
    With this the whole file is sorry-free: the Zagier series↔integral bridge
    (`clausen_eq_series`) and the `Cl_2` derivative are machine-proved. -/
theorem hasDerivAt_Cl_2_series {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasDerivAt ClausenFunctionMathlibFiller.Cl_2 (-Real.log (2 * Real.sin (θ / 2))) θ := by
  have hf' := tendstoLocallyUniformlyOn_tsum_rpow_cos
  have hf : ∀ᶠ r in nhdsWithin (1 : ℝ) (Set.Iio 1),
      ∀ x ∈ Set.Ioo (0 : ℝ) (2 * π),
        HasDerivAt (fun t : ℝ => ∑' n : ℕ, Real.sin ((n : ℝ) * t) / (n : ℝ) ^ 2 * r ^ n)
          ((fun (r : ℝ) (t : ℝ) => ∑' n : ℕ, r ^ n * Real.cos ((n : ℝ) * t) / n) r x) x := by
    have hmem : ∀ᶠ r in nhdsWithin (1 : ℝ) (Set.Iio 1), |r| < 1 := by
      have h1 : ∀ᶠ r in nhdsWithin (1 : ℝ) (Set.Iio 1), r < 1 :=
        eventually_mem_nhdsWithin.mono fun r hr => hr
      have h2 : ∀ᶠ r in nhdsWithin (1 : ℝ) (Set.Iio 1), (-1 : ℝ) < r :=
        (isOpen_Ioi.eventually_mem (by norm_num : (1 : ℝ) ∈ Set.Ioi (-1 : ℝ))).filter_mono
          nhdsWithin_le_nhds
      filter_upwards [h1, h2] with r hr1 hr2
      rw [abs_lt]; exact ⟨hr2, hr1⟩
    filter_upwards [hmem] with r hr x _
    exact hasDerivAt_g_r hr x
  have hfg : ∀ x ∈ Set.Ioo (0 : ℝ) (2 * π),
      Filter.Tendsto (fun r : ℝ => ∑' n : ℕ, Real.sin ((n : ℝ) * x) / (n : ℝ) ^ 2 * r ^ n)
        (nhdsWithin 1 (Set.Iio 1)) (nhds (ClausenFunctionMathlibFiller.Cl_2 x)) :=
    fun x _ => tendsto_Cl_2_reg x
  exact hasDerivAt_of_tendstoLocallyUniformlyOn isOpen_Ioo hf' hf hfg ⟨h0, h2⟩


end QOU.Knot
