import QOU.Transcendental.Observations.E0ScaleChart.NegLogTauEPos

/-!
# `E0ScaleChart`, step 7 of 9: `logUnit_ne_aux`

Split from `QOU.Transcendental.Observations.E0ScaleChart` so that each module carries one archimedean step.
The file's overview is in `E0ScaleChart.lean`. Statement and proof unchanged.

Archimedean step: T3 logUnit_ne_aux
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0ScaleChart
open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity

theorem logUnit_ne_aux {me : ℝ} (hme : me ≠ 0) (w : ℝ → ℝ) (hw : ∀ q : ℝ, 1 < q → w q ≠ 0)
    (hwc : ContinuousAt w 1) (hw1 : w 1 = 0) :
    ¬ ∀ᶠ q in 𝓝[>] (1 : ℝ), me / (-Real.log (tauE q)) = me / w q := by
  intro hev
  apply not_eventually_eq_of_vanish _ w negLogTauE_continuousAt negLogTauE_one_ne hwc hw1
  have hI : Set.Ioo (1 : ℝ) (6 / 5) ∈ 𝓝[>] (1 : ℝ) := Ioo_mem_nhdsGT (by norm_num)
  filter_upwards [hev, hI] with q hq hqI
  have hl := (negLogTauE_pos hqI.1 hqI.2).ne'
  rw [div_eq_div_iff hl (hw q hqI.1)] at hq
  exact (mul_left_cancel₀ hme hq).symm

end QOU.Transcendental.Observations.E0ScaleChart
