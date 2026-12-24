/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.Combine

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `tendsto_shift`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

/-! ### Increments of the phase -/

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

theorem tendsto_shift (hl : Tendsto h l (𝓝 0)) (hy : Tendsto y l (𝓝 p)) (c : ℝ) :
    Tendsto (fun i => shift (y i) (c * h i)) l (𝓝 p) := by
  have h1 : Tendsto (fun i => (y i).1 + c * h i) l (𝓝 p.1) := by
    have := ((continuous_fst.tendsto p).comp hy).add (hl.const_mul c)
    rwa [mul_zero, add_zero] at this
  exact h1.prodMk_nhds ((continuous_snd.tendsto p).comp hy)

end increments

end

end QOU.TaylorWoodward
