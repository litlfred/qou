import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.IsOpenNotCut
import QOU.Core.ComplexCutDomains
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.HasDerivAtCLiTwoExtRadial
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# `ComplexDilogarithmDeriv`, step 2 of 8: `exists_uniform_lower_bound`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 exists_uniform_lower_bound
-/

namespace QOU.MathlibExt
open Complex MeasureTheory Metric Set Interval

/-! ### The uniform lower bound — the piece Mathlib does not supply -/

set_option maxHeartbeats 1000000 in
/-- **`‖1 − w·z‖` is bounded below, uniformly for `w` near `w₀` and `z ∈ [0,1]`.**

This is the hypothesis `hasDerivAt_integral_of_dominated_loc_of_deriv_le` needs
and the only real work in this file: with it the dominating function is a
constant.

Compactness, not estimates. `ℂ ∖ [1,∞)` is open, so some closed ball around `w₀`
stays inside it; on that ball `mem_slitPlane_one_sub_mul` puts `1 − wz` in
`slitPlane`, which excludes `0`; and a continuous, nowhere-zero function on the
compact `closedBall ×ˢ Icc 0 1` attains a positive minimum. -/
theorem exists_uniform_lower_bound {w₀ : ℂ} (hw₀ : w₀ ∈ notCut) :
    ∃ ε > (0 : ℝ), ∃ δ > (0 : ℝ),
      (∀ w ∈ closedBall w₀ ε, w ∈ notCut) ∧
      ∀ w ∈ closedBall w₀ ε, ∀ z ∈ Icc (0 : ℝ) 1, δ ≤ ‖1 - w * (z : ℂ)‖ := by
  -- a closed ball inside the open set
  obtain ⟨r, hr0, hr⟩ := Metric.isOpen_iff.mp isOpen_notCut w₀ hw₀
  refine ⟨r / 2, by linarith, ?_⟩
  have hsub : closedBall w₀ (r / 2) ⊆ notCut := fun w hw =>
    hr (mem_ball.2 (lt_of_le_of_lt (mem_closedBall.1 hw) (by linarith)))
  -- the compact product on which the norm is minimised
  set K : Set (ℂ × ℝ) := closedBall w₀ (r / 2) ×ˢ Icc (0 : ℝ) 1 with hK
  have hKcomp : IsCompact K := (isCompact_closedBall _ _).prod isCompact_Icc
  have hKne : K.Nonempty :=
    ⟨(w₀, 0), mem_closedBall_self (by linarith), ⟨le_rfl, by norm_num⟩⟩
  have hcont : ContinuousOn (fun p : ℂ × ℝ => ‖1 - p.1 * (p.2 : ℂ)‖) K :=
    (continuous_const.sub (continuous_fst.mul
      (Complex.continuous_ofReal.comp continuous_snd))).norm.continuousOn
  obtain ⟨p, hpK, hmin⟩ := hKcomp.exists_isMinOn hKne hcont
  -- the minimum is positive, because `1 − wz` lands in `slitPlane`
  have hpos : 0 < ‖1 - p.1 * (p.2 : ℂ)‖ := by
    rw [norm_pos_iff]
    exact Complex.slitPlane_ne_zero
      (mem_slitPlane_one_sub_mul (hsub hpK.1) hpK.2.1 hpK.2.2)
  refine ⟨‖1 - p.1 * (p.2 : ℂ)‖, hpos, hsub, ?_⟩
  intro w hw z hz
  have hmem : (w, z) ∈ K := Set.mem_prod.2 ⟨hw, hz⟩
  simpa using hmin hmem
end QOU.MathlibExt
