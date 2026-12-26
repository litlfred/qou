/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.SegmentMem

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `good_univ`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- **The asymptotics at every nondegenerate tetrahedron, for every phase function.** -/
theorem good_univ (H : IsPhase Φ) (hp : p ∈ tetDom) : Good Φ univ p := by
  set s : Set EdgeSpace := (fun q => ((rightEdge q, q) : EdgeSpace)) '' {q | Faces q} with hs
  have edgeCos : IsPreconnected s := convex_faces.isPreconnected.image _ continuousOn_rightEdge
  have ss : s ⊆ tetDom := by rintro _ ⟨q, hq, rfl⟩; exact right_mem hq
  have f1 : Faces ((1, 1, 1, 1, 1) : ℝ × ℝ × ℝ × ℝ × ℝ) := by refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> norm_num
  have g0 : Good Φ univ (rightEdge (1, 1, 1, 1, 1), 1, 1, 1, 1, 1) := good_univ_iso H ⟨right_mem f1, rfl, rfl⟩
  have g1 := good_of_preconnected H edgeCos ss ⟨_, f1, rfl⟩ ⟨_, faces_of_mem hp, rfl⟩ g0
  exact g1.move_univ H (segment_mem hp)

end Lab

end

end QOU.TaylorWoodward
