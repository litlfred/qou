/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.NearPos

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `Good.comp`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem Good.comp {S : Set Lab} (G : Good Φ S p) (h0 : Tendsto h l (𝓝[>] 0))
    (hN : Tendsto (fun i => pos (h i) (N i)) l (𝓝 p)) (hS : ∀ᶠ i in l, N i ∈ S ∧ Adm (N i)) :
    Tendsto (fun i => serr Φ (h i) (N i)) l (𝓝 0) := by
  have t := tendsto_near h0 hN hS
  exact G.out.comp t

end Lab

end

end QOU.TaylorWoodward
