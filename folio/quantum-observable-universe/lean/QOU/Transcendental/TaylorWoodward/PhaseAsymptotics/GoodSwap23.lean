/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.SerrSwap23

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `Good.swap23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem Good.swap23 (H : IsPhase Φ) {S T : Set Lab} (hp : p ∈ tetDom) (G : Good Φ S p)
    (hT : ∀ N ∈ T, Lab.swap23 N ∈ S) : Good Φ T (EdgeSpace.swap23 p) :=
  G.transfer Lab.swap23 (Tendsto.comp (continuous_swap23.tendsto _) (near_pos T (EdgeSpace.swap23 p))) hT
    (fun _ => adm_swap23) (((near_pos T _).eventually (isOpen_tetDom.mem_nhds (swap23_mem hp))).mono fun _ hz => serr_swap23 H hz)

end Lab

end

end QOU.TaylorWoodward
