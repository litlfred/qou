/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpread.IsoPtSwap

set_option autoImplicit false

/-!
# From isosceles labels to all labels: `St.flip`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

theorem St.flip (H : IsPhase Φ) {s t : ℕ} (G : ∀ p, IsoPt p → Good Φ (St s t) p) (p : EdgeSpace) (hp : IsoPt p) :
    Good Φ (St t s) p :=
  (G _ hp.swap).swap23 H hp.swap.1 fun _ h => ⟨h.2, h.1⟩

end Lab

end

end QOU.TaylorWoodward
