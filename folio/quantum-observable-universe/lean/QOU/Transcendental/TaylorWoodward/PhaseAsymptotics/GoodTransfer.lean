/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.ContinuousSwap23

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `Good.transfer`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

/-- carrying the asymptotics along a map of the labels -/
theorem Good.transfer {S T : Set Lab} {p' : EdgeSpace} (σ : Lab → Lab) (G : Good Φ S p)
    (hq : Tendsto (fun z : ℝ × Lab => pos z.1 (σ z.2)) (nearLabels T p') (𝓝 p)) (hS : ∀ N ∈ T, σ N ∈ S)
    (ad : ∀ N, Adm N → Adm (σ N)) (e : ∀ᶠ z : ℝ × Lab in nearLabels T p', serr Φ z.1 (σ z.2) = serr Φ z.1 z.2) :
    Good Φ T p' := by
  have g : Tendsto (fun z : ℝ × Lab => serr Φ z.1 (σ z.2)) (nearLabels T p') (𝓝 0) :=
    G.comp (h := Prod.fst) (N := fun z : ℝ × Lab => σ z.2) (near_h T p') hq (((eventually_principal.2 fun _ h => h).filter_mono inf_le_right : ∀ᶠ z in nearLabels T p', z.2 ∈ T ∧ Adm z.2).mono fun _ q => ⟨hS _ q.1, ad _ q.2⟩)
  exact ⟨g.congr' e⟩

end Lab

end

end QOU.TaylorWoodward
