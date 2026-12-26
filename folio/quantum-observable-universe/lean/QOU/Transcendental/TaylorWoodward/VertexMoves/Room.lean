/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TetrahedronLengths
import QOU.Transcendental.TaylorWoodward.PhaseIncrements

set_option autoImplicit false

/-!
# The asymptotics move around a vertex

`Good.vertex_up` and `Good.vertex_down`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {S T : Set Lab} {p : EdgeSpace}

/-- strict inequalities between lengths hold for the labels with some room -/
theorem room {g : EdgeSpace → ℝ} (hg : Continuous g) (hp : 0 < g p) :
    ∀ᶠ z : ℝ × Lab in nearLabels T p, 0 < z.1 ∧ 4 * z.1 < g (pos z.1 z.2) := by
  have h0 := near_h T p
  have hl := h0.mono_right nhdsWithin_le_nhds
  have a : Tendsto (fun z : ℝ × Lab => g (pos z.1 z.2)) (nearLabels T p) (𝓝 (g p)) := (hg.tendsto p).comp (near_pos T p)
  have b : Tendsto (fun z : ℝ × Lab => 4 * z.1) (nearLabels T p) (𝓝 0) := by simpa using hl.const_mul 4
  exact (h0.eventually self_mem_nhdsWithin).and (b.eventually_lt a hp)

end Lab

end

end QOU.TaylorWoodward
