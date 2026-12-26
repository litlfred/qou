/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpread.GoodSpread

set_option autoImplicit false

/-!
# From isosceles labels to all labels: `St.up`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- the labels with `n₀₂ = n₁₂ + s` and `n₀₃ = n₁₃ + t` -/
def St (s t : ℕ) : Set Lab := {N | N.2.2.1 = N.2.2.2.1 + s ∧ N.2.2.2.2.1 = N.2.2.2.2.2 + t}

theorem St.up (H : IsPhase Φ) (hp : p ∈ tetDom) {s t : ℕ} (G : Good Φ (St s t) p) : Good Φ (St (s + 1) (t + 1)) p :=
  G.vertex_up H hp fun x f a b c d h => by
    obtain ⟨h1, h2⟩ := h
    dsimp only at h1 h2
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> dsimp only <;> omega

end Lab

end

end QOU.TaylorWoodward
