import QOU.Transcendental.MathlibExt.MahlerJensen.NormEvalLeSumNormCoeff
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 9 of 12: `mahlerMeasure_le_max_one_sum_norm_coeff`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mahlerMeasure_le_max_one_sum_norm_coeff
-/


open Real Finset

namespace Polynomial


/-- **A Landau-*type* bound:** `M(p) ≤ max(1, ‖p‖₁)`.

⚠ Weaker than Landau's inequality — see the module header.  This is the sup bound on the
circle, `M(p) = exp ∫ log‖p‖ ≤ sup‖p‖ ≤ ‖p‖₁`, not the Parseval one.

⚠ **The `max 1` is not slack, it is forced.**  The pointwise step is `log ‖p(z)‖ ≤ log S`
with `S = ‖p‖₁`, and that **fails** at a zero of `p` on the unit circle when `S < 1`:
Mathlib's `Real.log 0 = 0`, which exceeds `log S < 0`.  Bounding by `max 1 S` makes the
pointwise inequality hold at every point of the circle and so avoids an a.e. argument.

For a non-zero **integer** polynomial the distinction vanishes, since the leading
coefficient alone contributes at least one — that is `mahlerMeasure_le_sum_int`. -/
theorem mahlerMeasure_le_max_one_sum_norm_coeff (p : ℂ[X]) :
    p.mahlerMeasure ≤ max 1 (∑ i ∈ range (p.natDegree + 1), ‖p.coeff i‖) := by
  set S := ∑ i ∈ range (p.natDegree + 1), ‖p.coeff i‖ with hS
  have hmax : (0 : ℝ) < max 1 S := lt_of_lt_of_le one_pos (le_max_left _ _)
  rcases eq_or_ne p 0 with hp | hp
  · simp [hp, mahlerMeasure_zero, le_of_lt hmax]
  have hci : CircleIntegrable (fun z : ℂ => log ‖p.eval z‖) 0 1 := by
    rw [circleIntegrable_def]
    exact p.intervalIntegrable_mahlerMeasure
  have hbound : ∀ z ∈ Metric.sphere (0 : ℂ) |(1 : ℝ)|,
      log ‖p.eval z‖ ≤ log (max 1 S) := by
    intro z hz
    have hz1 : ‖z‖ = 1 := by simpa using hz
    rcases eq_or_lt_of_le (norm_nonneg (p.eval z)) with h0 | h0
    · -- `p` vanishes at `z`; here `Real.log 0 = 0`, and `0 ≤ log (max 1 S)`.
      rw [← h0, Real.log_zero]
      exact Real.log_nonneg (le_max_left _ _)
    · exact Real.log_le_log h0
        (le_trans (norm_eval_le_sum_norm_coeff hz1) (le_max_right _ _))
  have hlog : p.logMahlerMeasure ≤ log (max 1 S) := by
    rw [logMahlerMeasure_def]
    exact circleAverage_mono_on_of_le_circle hci hbound
  rw [mahlerMeasure, if_pos hp]
  calc rexp p.logMahlerMeasure ≤ rexp (log (max 1 S)) := Real.exp_le_exp.mpr hlog
    _ = max 1 S := Real.exp_log hmax


end Polynomial
