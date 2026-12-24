/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.IncFirst

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `IsPhase.s02`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

theorem IsPhase.s02 (H : IsPhase Φ) {z : EdgeSpace} (hz : z ∈ tetDom) : Φ (swap02 z) = Φ z := by
  rw [show swap02 z = swap12 (swap01 (swap12 z)) from rfl, H.s12 _ (swap01_mem (swap12_mem hz)), H.s01 _ (swap12_mem hz), H.s12 _ hz]

end increments

end

end QOU.TaylorWoodward
