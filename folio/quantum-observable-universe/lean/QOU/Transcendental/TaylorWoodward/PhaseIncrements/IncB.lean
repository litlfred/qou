/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.TendstoShiftD

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `inc_B`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

theorem inc_B (H : IsPhase Φ) (hp : p ∈ tetDom) (h0 : ∀ᶠ i in l, 0 < h i) (hl : Tendsto h l (𝓝 0))
    (hy : Tendsto y l (𝓝 p)) (c : ℝ) :
    Tendsto (fun i => (Φ (shiftB (y i) (c * h i)) - Φ (y i)) / (2 * h i)) l (𝓝 (c * edgeAngle (swap02 p) / 2)) := by
  have hy' : Tendsto (fun i => swap02 (y i)) l (𝓝 (swap02 p)) := (continuous_swap02.tendsto _).comp hy
  refine (inc_first H (swap02_mem hp) h0 hl hy' c).congr' ?_
  filter_upwards [hy.eventually (isOpen_tetDom.mem_nhds hp),
    (tendsto_shift hl hy' c).eventually (isOpen_tetDom.mem_nhds (swap02_mem hp))] with i i1 i2
  rw [shiftB, H.s02 i2, H.s02 i1]

end increments

end

end QOU.TaylorWoodward
