/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexMoves

set_option autoImplicit false

/-!
# From isosceles labels to all labels

`isosceles_spread`: at an isosceles tetrahedron the asymptotics for the isosceles labels give those for all labels
nearby, of both parities.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

def swap02 (y : Lab) : Lab := (y.2.2.2.1, y.2.2.2.2.1, y.2.2.1, y.1, y.2.1, y.2.2.2.2.2)

theorem Good.swap02 (H : IsPhase Φ) {S T : Set Lab} (hp : p ∈ tetDom) (G : Good Φ S p)
    (hT : ∀ N ∈ T, Lab.swap02 N ∈ S) : Good Φ T (EdgeSpace.swap02 p) := by
  have g1 := G.swap12 H (T := {N | Lab.swap12 N ∈ S}) hp fun _ h => h
  have g2 := g1.swap01 H (T := {N | Lab.swap12 (Lab.swap01 N) ∈ S}) (swap12_mem hp) fun _ h => h
  exact g2.swap12 H (swap01_mem (swap12_mem hp)) hT

end Lab

end

end QOU.TaylorWoodward
