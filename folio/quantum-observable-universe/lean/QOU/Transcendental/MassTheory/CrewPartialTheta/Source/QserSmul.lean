import QOU.Transcendental.MassTheory.CrewPartialTheta.Source.PtsZero

/-!
# Resurgence of partial theta series: the functions of the source: `qser_smul`

A step of `Source`.

Archimedean step: T2 qser_smul
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

theorem qser_smul (k : ℂ) {g g' : ℤ → ℂ} (h : ∀ n, g n = k * g' n) (p : ℝ) (z : ℂ) :
    qser (sq g) p z = k * qser (sq g') p z := by
  simp only [qser, ← tsum_mul_left]
  refine tsum_congr fun n => ?_
  have : MathlibExt.PartialTheta.sq g n = k * MathlibExt.PartialTheta.sq g' n := by
    unfold MathlibExt.PartialTheta.sq; split_ifs <;> simp [h]
  rw [this]; ring

end QOU.MassTheory.CrewPartialTheta
