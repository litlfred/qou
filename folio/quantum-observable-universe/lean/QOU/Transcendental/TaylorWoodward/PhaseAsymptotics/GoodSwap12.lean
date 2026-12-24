/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.SerrSwap12

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `Good.swap12`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem Good.swap12 (H : IsPhase Φ) {S T : Set Lab} (hp : p ∈ tetDom) (G : Good Φ S p)
    (hT : ∀ N ∈ T, Lab.swap12 N ∈ S) : Good Φ T (EdgeSpace.swap12 p) :=
  G.transfer Lab.swap12 (Tendsto.comp (continuous_swap12.tendsto _) (near_pos T (EdgeSpace.swap12 p))) hT
    (fun _ => adm_swap12) (((near_pos T _).eventually (isOpen_tetDom.mem_nhds (swap12_mem hp))).mono fun _ hz => serr_swap12 H hz)

end Lab

end

end QOU.TaylorWoodward
