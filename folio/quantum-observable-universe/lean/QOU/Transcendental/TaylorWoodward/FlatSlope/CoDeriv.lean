/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatSlope.SlopeFlat

set_option autoImplicit false

/-!
# The slope of the cosine at a flat tetrahedron: `co_deriv`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

/-- the coefficient seen from `y`, in the direction in which the tetrahedra have a volume -/
def co (p σ : ℝ) (f : EdgeSpace → ℝ) (y : EdgeSpace) (s : ℝ) : ℝ := p * f (shift y (σ * s))

theorem co_deriv {σ : ℝ} {f : EdgeSpace → ℝ} {s : ℝ} (h : DifferentiableAt ℝ f (shift y (σ * s))) :
    HasDerivAt (co p σ f y) (co p σ (fun z => σ * dx f z) y s) s := by
  have := (HasDerivAt.comp (h₂ := fun s => f (shift y s)) s (hasDerivAt_shift h) ((hasDerivAt_id s).const_mul σ)).const_mul p
  refine this.congr_deriv ?_
  simp only [co]; ring

end EdgeSpace

end

end QOU.TaylorWoodward
