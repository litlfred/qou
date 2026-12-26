/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.IncB

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `inc_D`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

theorem inc_D (H : IsPhase Φ) (hp : p ∈ tetDom) (h0 : ∀ᶠ i in l, 0 < h i) (hl : Tendsto h l (𝓝 0))
    (hy : Tendsto y l (𝓝 p)) (c : ℝ) :
    Tendsto (fun i => (Φ (shiftD (y i) (c * h i)) - Φ (y i)) / (2 * h i)) l (𝓝 (c * edgeAngle (swap02 (swap23 p)) / 2)) := by
  have hy' : Tendsto (fun i => swap23 (y i)) l (𝓝 (swap23 p)) := (Lab.continuous_swap23.tendsto _).comp hy
  refine (inc_B H (swap23_mem hp) h0 hl hy' c).congr' ?_
  filter_upwards [hy.eventually (isOpen_tetDom.mem_nhds hp),
    (tendsto_shiftB hl hy' c).eventually (isOpen_tetDom.mem_nhds (swap23_mem hp))] with i i1 i2
  rw [shiftD, H.s23 _ i2, H.s23 _ i1]

end increments

end

end QOU.TaylorWoodward
