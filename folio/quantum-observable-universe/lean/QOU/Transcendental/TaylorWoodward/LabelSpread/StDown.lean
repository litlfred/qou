/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpread.StUp

set_option autoImplicit false

/-!
# From isosceles labels to all labels: `St.down`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

theorem St.down (H : IsPhase Φ) (hp : p ∈ tetDom) {s t : ℕ} (G : Good Φ (St s (t + 1)) p) : Good Φ (St (s + 1) t) p :=
  G.vertex_down H hp fun x f a b c d h => by
    obtain ⟨h1, h2⟩ := h
    dsimp only at h1 h2
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> dsimp only <;> omega

end Lab

end

end QOU.TaylorWoodward
