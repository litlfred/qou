import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.ContinuousAtOmegaS
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaNormSqEqMulIm
import QOU.Core.BlochRigidityAlgebra
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Normed.Module.Connected
import QOU.Transcendental.MassTheory.BlochRigidity.Growth
import QOU.Transcendental.MassTheory.BlochRigidity.Vanishing
import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.MassTheory.BlochSuslinComplex.Figure8FromRigidity

/-!
# `Abstract`, step 16 of 23: `omegaS_growth`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omegaS_growth
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **D3a, abstract (growth at `0`).** -/
theorem omegaS_growth (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0) :
    ∃ r : ℝ, 0 < r ∧ ∃ C : ℝ, ∀ y : ℂ, y ≠ 0 → ‖y‖ ≤ r →
      ‖y * S.omegaS φ y‖ * Real.sqrt ‖y‖ ≤ C := by
  set R : ℂ → ℂ := fun y => (1 - 1 / 10) / (1 - y) ^ 2 * S.omegaS φ ((1 - 1 / 10) / (1 - y))
    with hRdef
  have hRc : ContinuousAt R 0 := by
    have hc : ContinuousAt (fun y : ℂ => (1 - 1 / 10) / (1 - y)) 0 :=
      continuousAt_const.div (continuousAt_const.sub continuousAt_id) (by norm_num)
    have hω : ContinuousAt (S.omegaS φ) ((1 - 1 / 10) / (1 - 0)) :=
      continuousAt_omegaS hΦ (by norm_num) (by norm_num)
    have hcomp : ContinuousAt (fun y : ℂ => S.omegaS φ ((1 - 1 / 10) / (1 - y))) 0 :=
      ContinuousAt.comp (f := fun y : ℂ => (1 - 1 / 10) / (1 - y)) hω hc
    show ContinuousAt (fun y : ℂ => (1 - 1 / 10) / (1 - y) ^ 2
      * S.omegaS φ ((1 - 1 / 10) / (1 - y))) 0
    exact (continuousAt_const.div ((continuousAt_const.sub continuousAt_id).pow 2)
      (by norm_num)).mul hcomp
  obtain ⟨δ, hδ, hδR⟩ := Metric.continuousAt_iff.1 hRc 1 one_pos
  set r : ℝ := min (1 / 100) (δ / 2) with hr
  have hr0 : 0 < r := lt_min (by norm_num) (by linarith)
  have hr1 : r ≤ 1 / 100 := min_le_left _ _
  have hrδ : r < δ := lt_of_le_of_lt (min_le_right _ _) (by linarith)
  have hRb : ∀ y : ℂ, y ≠ 0 → ‖y‖ ≤ r → ‖R y‖ ≤ ‖R 0‖ + 1 := by
    intro y _ hy
    have := hδR (x := y) (by rw [dist_zero_right]; linarith)
    rw [dist_eq_norm] at this
    have := norm_sub_norm_le (R y) (R 0)
    linarith
  set A : Set ℂ := Metric.closedBall 0 (11 * r) ∩ {w | r ≤ ‖w‖} with hA
  have hAc : IsCompact A :=
    (isCompact_closedBall 0 (11 * r)).inter_right (isClosed_le continuous_const continuous_norm)
  have hAU : ∀ w ∈ A, w ≠ 0 ∧ w ≠ 1 := by
    intro w hw
    obtain ⟨h1, h2⟩ := hw
    simp only [Metric.mem_closedBall, dist_zero_right] at h1
    simp only [Set.mem_setOf_eq] at h2
    refine ⟨fun h => by rw [h, norm_zero] at h2; linarith, fun h => ?_⟩
    rw [h, norm_one] at h1; linarith
  have hΩc : ContinuousOn (fun w => w * S.omegaS φ w) A := by
    intro w hw
    obtain ⟨h0, h1⟩ := hAU w hw
    exact (continuousAt_id.mul (continuousAt_omegaS hΦ h0 h1)).continuousWithinAt
  obtain ⟨B, hB⟩ := hAc.exists_bound_of_continuousOn hΩc
  have hrel : ∀ y : ℂ, y ≠ 0 → ‖y‖ ≤ r →
      y * S.omegaS φ y = 10 * y * S.omegaS φ (10 * y)
        - 9 * y / (1 - y) * S.omegaS φ (9 * y / (1 - y)) / (1 - y) + y * R y := by
    intro y hy0 hyr
    have hy1 : y ≠ 1 := by intro h; rw [h, norm_one] at hyr; linarith
    have hyx : (1 / 10 : ℂ) ≠ y := by
      intro h; rw [← h] at hyr; norm_num at hyr; linarith
    have h1y : 1 - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
    have hf := first_identityS hΦ h5 (x := 1 / 10) (by norm_num) (by norm_num) hy0 hy1 hyx
    have e1 : y / (1 / 10) = 10 * y := by ring
    have e2 : 10 * y * ((1 - 1 / 10) / (1 - y)) = 9 * y / (1 - y) := by ring
    rw [e1] at hf
    rw [e2] at hf
    simp only [hRdef]
    generalize S.omegaS φ y = W0 at hf ⊢
    generalize S.omegaS φ (10 * y) = W1 at hf ⊢
    generalize S.omegaS φ (9 * y / (1 - y)) = W2 at hf ⊢
    generalize S.omegaS φ ((1 - 1 / 10) / (1 - y)) = W3 at hf ⊢
    have e3 : ((1 : ℂ) - 1 / 10) / (1 / 10 * (1 - y) ^ 2) = 9 / (1 - y) ^ 2 := by
      field_simp; ring
    rw [e3] at hf
    generalize 1 - y = t at hf ⊢
    linear_combination (-y) * hf
  obtain ⟨C, hC⟩ := growth_sqrt (Ω := fun w => w * S.omegaS φ w) hr0 hr1
    (by positivity : (0 : ℝ) ≤ ‖R 0‖ + 1) hrel hRb
    (fun w h1 h2 => hB w ⟨by simpa using h2, h1⟩)
  exact ⟨r, hr0, C, hC⟩

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
