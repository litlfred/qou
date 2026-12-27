import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3JetCutUnconditional
import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.EvenPartAbsLe

/-!
# `FormCTwoLoopIndependence`: `evenPart_hasDerivAt`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 evenPart_hasDerivAt
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Core.BlochDefectJet
open QOU.Archimedean.BlochDefectExactJet
open QOU.Archimedean.BlochDefectCalculus (blochDefectJetExpansion)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.AlphaEmFormCUnconditionalJetAndSunset (deltaB3_jet_cut_unconditional)

/-- **`E` is differentiable at the classical point.** -/
theorem evenPart_hasDerivAt : HasDerivAt evenPart 0 0 := by
  rw [hasDerivAt_iff_isLittleO_nhds_zero]
  simp only [zero_add, evenPart_zero, sub_zero, smul_zero]
  set g : ℝ → ℝ := fun x => 2 * |x * Real.log x| + (2 * |Real.log 2| + 3 + Real.pi ^ 2) * |x|
    with hg
  have hgc : Continuous g := by
    have := Real.continuous_mul_log
    rw [hg]; fun_prop
  have hg0 : Tendsto g (𝓝 0) (𝓝 0) := by
    have := hgc.tendsto 0
    simpa [hg] using this
  rw [Asymptotics.isLittleO_iff]
  intro c hc
  filter_upwards [hg0.eventually (Iio_mem_nhds hc), Ioo_mem_nhds (by norm_num : (-1 : ℝ) < 0)
    (by norm_num : (0 : ℝ) < 1)] with x hx hx1
  have key : |evenPart x| ≤ |x| * g x := by
    rcases lt_trichotomy x 0 with h | h | h
    · have := evenPart_abs_le (ħ := -x) (by linarith) (by linarith [hx1.1])
      have e : |-x * Real.log x| = |x * Real.log x| := by rw [neg_mul, abs_neg]
      rw [evenPart_neg, Real.log_neg_eq_log, e] at this
      rw [hg]; simp only []; rw [abs_of_neg h]; exact this
    · subst h; simp [evenPart_zero]
    · have := evenPart_abs_le h hx1.2
      rw [hg]; simp only []; rw [abs_of_pos h]; exact this
  rw [Real.norm_eq_abs, Real.norm_eq_abs, mul_comm c]
  exact key.trans (mul_le_mul_of_nonneg_left (le_of_lt hx) (abs_nonneg x))

end QOU.Archimedean.FormCTwoLoopIndependence
