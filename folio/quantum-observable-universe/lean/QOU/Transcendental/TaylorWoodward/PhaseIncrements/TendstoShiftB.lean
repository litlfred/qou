/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.ContinuousSwap02

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `tendsto_shiftB`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

theorem tendsto_shiftB (hl : Tendsto h l (𝓝 0)) (hy : Tendsto y l (𝓝 p)) (c : ℝ) :
    Tendsto (fun i => shiftB (y i) (c * h i)) l (𝓝 p) :=
  (continuous_swap02.tendsto _).comp (tendsto_shift hl ((continuous_swap02.tendsto _).comp hy) c)

end increments

end

end QOU.TaylorWoodward
