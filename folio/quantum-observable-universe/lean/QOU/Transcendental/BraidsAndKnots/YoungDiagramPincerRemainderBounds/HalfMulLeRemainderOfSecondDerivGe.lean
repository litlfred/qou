import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.TiltedCumulant3EqCentered
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 10 of 22: `half_mul_le_remainder_of_second_deriv_ge`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 half_mul_le_remainder_of_second_deriv_ge
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds

open QOU.BraidsAndKnots
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge
open QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.SecondMomentKernelVanishes
open HeckeTemperleyLieb.MixedCumulantTiltBounds

/-- General twice-differentiable lower Taylor remainder bound on `[0, 1]`:
if `g 0 = 0` and `m ≤ g'' θ` for all `θ ∈ [0, 1]`, then `(1 / 2) * m ≤ g 1 - g' 0`. -/
theorem half_mul_le_remainder_of_second_deriv_ge
    (g g' g'' : ℝ → ℝ) (m : ℝ)
    (hg0 : g 0 = 0)
    (hd1 : ∀ θ : ℝ, HasDerivAt g (g' θ) θ)
    (hd2 : ∀ θ : ℝ, HasDerivAt g' (g'' θ) θ)
    (hlo : ∀ θ ∈ Set.Icc (0 : ℝ) 1, m ≤ g'' θ) :
    (1 / 2 : ℝ) * m ≤ g 1 - g' 0 := by
  let Ψ' : ℝ → ℝ := fun θ => g' θ - g' 0 - m * θ
  have hdΨ' : ∀ θ : ℝ, HasDerivAt Ψ' (g'' θ - m) θ := by
    intro θ
    have hm : HasDerivAt (fun t : ℝ => m * t) m θ := by
      simpa using (hasDerivAt_id θ).const_mul m
    exact ((hd2 θ).sub_const (g' 0)).sub hm
  have hdiffΨ' : Differentiable ℝ Ψ' := fun θ => (hdΨ' θ).differentiableAt
  have hmonoΨ' : MonotoneOn Ψ' (Set.Icc 0 1) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc 0 1) hdiffΨ'.continuous.continuousOn
      hdiffΨ'.differentiableOn ?_
    intro θ hθ
    rw [(hdΨ' θ).deriv]
    have hmem : θ ∈ Set.Icc (0 : ℝ) 1 := interior_subset hθ
    linarith [hlo θ hmem]
  let Ψ : ℝ → ℝ := fun θ => g θ - θ * g' 0 - (1 / 2 : ℝ) * m * θ ^ 2
  have hdΨ : ∀ θ : ℝ, HasDerivAt Ψ (Ψ' θ) θ := by
    intro θ
    have hlin : HasDerivAt (fun t : ℝ => t * g' 0) (g' 0) θ := by
      simpa using (hasDerivAt_id θ).mul_const (g' 0)
    have hquad : HasDerivAt (fun t : ℝ => (1 / 2 : ℝ) * m * t ^ 2) (m * θ) θ := by
      have hp := ((hasDerivAt_id θ).pow 2).const_mul ((1 / 2 : ℝ) * m)
      convert hp using 1
      · first | rfl | (funext t; simp only [Pi.mul_apply, Pi.pow_apply, id])
      try simp only [id]
      ring
    exact ((hd1 θ).sub hlin).sub hquad
  have hdiffΨ : Differentiable ℝ Ψ := fun θ => (hdΨ θ).differentiableAt
  have hmonoΨ : MonotoneOn Ψ (Set.Icc 0 1) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc 0 1) hdiffΨ.continuous.continuousOn
      hdiffΨ.differentiableOn ?_
    intro θ hθ
    rw [(hdΨ θ).deriv]
    have hmem : θ ∈ Set.Icc (0 : ℝ) 1 := interior_subset hθ
    have h0mem : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
    have hle := hmonoΨ' h0mem hmem hmem.1
    have hΨ'0 : Ψ' 0 = 0 := by simp [Ψ']
    linarith
  have h01 : Ψ 0 ≤ Ψ 1 := hmonoΨ ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ zero_le_one
  have hΨ0 : Ψ 0 = 0 := by simp [Ψ, hg0]
  have hΨ1 : Ψ 1 = g 1 - g' 0 - (1 / 2 : ℝ) * m := by
    dsimp only [Ψ]
    ring
  linarith


end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
