/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatSlope

set_option autoImplicit false

/-!
# The turning point near a flat tetrahedron

Along an edge, the recurrence of the `6j` symbols has a turning point near a flat tetrahedron.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r σ C c ρ : ℝ}

/-- the coefficient and its derivatives -/
def c0 (p σ : ℝ) (y : EdgeSpace) : ℝ → ℝ := co p σ edgeCos y

/-- the first derivative -/
def c1 (p σ : ℝ) (y : EdgeSpace) : ℝ → ℝ := co p σ (fun z => σ * dx edgeCos z) y

/-- the second derivative -/
def c2 (p σ : ℝ) (y : EdgeSpace) : ℝ → ℝ := co p σ (fun z => σ * (σ * dx (dx edgeCos) z)) y

/-- the third derivative -/
def c3 (p σ : ℝ) (y : EdgeSpace) : ℝ → ℝ := co p σ (fun z => σ * (σ * (σ * dx (dx (dx edgeCos)) z))) y

/-- the phase, measured from the turning point -/
def psi (p q r σ h : ℝ) (y : EdgeSpace) (s : ℝ) : ℝ :=
  p * σ * (phase (shift y (σ * s)) / (2 * h) - Real.pi * foldSum p q r y / (2 * h)) + half p * Real.pi * s / (2 * h)

theorem shift_mem (hσ : σ = 1 ∨ σ = -1) (hy : dist y y₀ < ρ) {s : ℝ} (hs : |s| ≤ ρ) : shift y (σ * s) ∈ Metric.ball y₀ (2 * ρ) := by
  have d : dist (shift y (σ * s)) y ≤ |s| := by
    refine max_le ?_ ?_
    · simp only [shift, Real.dist_eq, add_sub_cancel_left]; rw [abs_mul, (abs_eq zero_le_one).2 hσ, one_mul]
    · simp [shift]
  rw [Metric.mem_ball]
  have := dist_triangle (shift y (σ * s)) y y₀
  linarith

end EdgeSpace

end

end QOU.TaylorWoodward
