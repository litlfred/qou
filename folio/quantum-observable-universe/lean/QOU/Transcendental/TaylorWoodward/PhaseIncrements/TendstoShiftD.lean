/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.TendstoShiftB

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `tendsto_shiftD`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

theorem tendsto_shiftD (hl : Tendsto h l (𝓝 0)) (hy : Tendsto y l (𝓝 p)) (c : ℝ) :
    Tendsto (fun i => shiftD (y i) (c * h i)) l (𝓝 p) :=
  (Lab.continuous_swap23.tendsto _).comp (tendsto_shiftB hl ((Lab.continuous_swap23.tendsto _).comp hy) c)

end increments

end

end QOU.TaylorWoodward
