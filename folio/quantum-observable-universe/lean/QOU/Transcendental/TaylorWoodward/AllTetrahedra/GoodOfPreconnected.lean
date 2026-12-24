/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.BoxGood

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `good_of_preconnected`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace} {r : ℝ}

/-- the asymptotics spread over a preconnected set -/
theorem good_of_preconnected (H : IsPhase Φ) {s : Set EdgeSpace} (hs : IsPreconnected s) (hd : s ⊆ tetDom) {u v : EdgeSpace}
    (hu : u ∈ s) (hv : v ∈ s) (G : Good Φ univ u) : Good Φ univ v := by
  refine hs.induction₂' (fun x y => Good Φ univ x → Good Φ univ y) (fun x hx => ?_) (fun x y z _ _ _ h1 h2 h => h2 (h1 h)) hu hv G
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 isOpen_tetDom x (hd hx)
  have hB : ∀ y, Box x r y → y ∈ tetDom := fun y hy => hb (mem_ball_iff.2 hy)
  filter_upwards [mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds x hr)] with y hy
  have c : Box x r x := mem_ball_iff.1 (Metric.mem_ball_self hr)
  exact ⟨box_good H hB c (mem_ball_iff.1 hy), box_good H hB (mem_ball_iff.1 hy) c⟩

end Lab

end

end QOU.TaylorWoodward
