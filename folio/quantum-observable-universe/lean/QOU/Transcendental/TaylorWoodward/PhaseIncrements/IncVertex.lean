/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.IncD

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `inc_vertex`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

/-- **The increment in the three edges at the vertex `1`.** -/
theorem inc_vertex (H : IsPhase Φ) (hp : p ∈ tetDom) (h0 : ∀ᶠ i in l, 0 < h i) (hl : Tendsto h l (𝓝 0))
    (hy : Tendsto y l (𝓝 p)) (cx cb cd : ℝ) :
    Tendsto (fun i => (Φ (shift (shiftD (shiftB (y i) (cb * h i)) (cd * h i)) (cx * h i)) - Φ (y i)) / (2 * h i)) l
      (𝓝 ((cx * edgeAngle p + cb * edgeAngle (swap02 p) + cd * edgeAngle (swap02 (swap23 p))) / 2)) := by
  have y1 := tendsto_shiftB hl hy cb
  have y2 := tendsto_shiftD hl y1 cd
  have := ((inc_first H hp h0 hl y2 cx).add (inc_B H hp h0 hl hy cb)).add (inc_D H hp h0 hl y1 cd)
  rw [show cx * edgeAngle p / 2 + cb * edgeAngle (swap02 p) / 2 + cd * edgeAngle (swap02 (swap23 p)) / 2 =
    (cx * edgeAngle p + cb * edgeAngle (swap02 p) + cd * edgeAngle (swap02 (swap23 p))) / 2 by ring] at this
  exact this.congr fun i => by ring

end increments

end

end QOU.TaylorWoodward
