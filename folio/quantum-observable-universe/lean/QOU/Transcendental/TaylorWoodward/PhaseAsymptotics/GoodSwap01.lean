/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.SerrSwap01

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `Good.swap01`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem Good.swap01 (H : IsPhase Φ) {S T : Set Lab} (hp : p ∈ tetDom) (G : Good Φ S p)
    (hT : ∀ N ∈ T, Lab.swap01 N ∈ S) : Good Φ T (EdgeSpace.swap01 p) :=
  G.transfer Lab.swap01 (Tendsto.comp (continuous_swap01.tendsto _) (near_pos T (EdgeSpace.swap01 p))) hT
    (fun _ => adm_swap01) (((near_pos T _).eventually (isOpen_tetDom.mem_nhds (swap01_mem hp))).mono fun _ hz => serr_swap01 H hz)

end Lab

end

end QOU.TaylorWoodward
