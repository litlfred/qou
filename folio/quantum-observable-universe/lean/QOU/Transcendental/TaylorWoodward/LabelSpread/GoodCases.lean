/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpread.GoodSwap02

set_option autoImplicit false

/-!
# From isosceles labels to all labels: `Good.cases`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- two families that cover the labels -/
theorem Good.cases {S S' T : Set Lab} (G : Good Φ S p) (G' : Good Φ S' p) (h : ∀ N ∈ T, Adm N → N ∈ S ∨ N ∈ S') :
    Good Φ T p := by
  have : nearLabels T p ≤ nearLabels S p ⊔ nearLabels S' p := by
    unfold nearLabels
    rw [← inf_sup_left, sup_principal]
    exact inf_le_inf_left _ (principal_mono.2 fun z hz => (h _ hz.1 hz.2).imp (fun q => ⟨q, hz.2⟩) fun q => ⟨q, hz.2⟩)
  exact ⟨(tendsto_sup.2 ⟨G.out, G'.out⟩).mono_left this⟩

end Lab

end

end QOU.TaylorWoodward
