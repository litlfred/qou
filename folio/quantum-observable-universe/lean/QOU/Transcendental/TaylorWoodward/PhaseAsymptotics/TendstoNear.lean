/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.GerrIff

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `tendsto_near`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

/-- labels in `S` with even faces and edge lengths tending to `p`, while `h` tends to `0` from above -/
def nearLabels (S : Set Lab) (p : EdgeSpace) : Filter (ℝ × Lab) :=
  comap Prod.fst (𝓝[>] 0) ⊓ comap (fun z : ℝ × Lab => pos z.1 z.2) (𝓝 p) ⊓ 𝓟 {z | z.2 ∈ S ∧ Adm z.2}

/-- the asymptotics for the labels in `S` nearLabels `p` -/
structure Good (Φ : EdgeSpace → ℝ) (S : Set Lab) (p : EdgeSpace) : Prop where
  out : Tendsto (fun z : ℝ × Lab => serr Φ z.1 z.2) (nearLabels S p) (𝓝 0)

theorem tendsto_near {S : Set Lab} (h0 : Tendsto h l (𝓝[>] 0)) (hN : Tendsto (fun i => pos (h i) (N i)) l (𝓝 p))
    (hS : ∀ᶠ i in l, N i ∈ S ∧ Adm (N i)) : Tendsto (fun i => (h i, N i)) l (nearLabels S p) :=
  tendsto_inf.2 ⟨tendsto_inf.2 ⟨tendsto_comap_iff.2 h0, tendsto_comap_iff.2 hN⟩, tendsto_principal.2 hS⟩

end Lab

end

end QOU.TaylorWoodward
