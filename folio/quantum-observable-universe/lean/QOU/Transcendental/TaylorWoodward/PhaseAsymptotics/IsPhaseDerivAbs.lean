/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.ContinuousGram

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `IsPhase.deriv_abs`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

theorem IsPhase.deriv_abs (H : IsPhase Φ) : ∀ y ∈ edgeDom, HasDerivAt (fun s => (Φ ∘ absE) (shift y s)) (edgeAngle y) 0 := by
  intro y hy
  have := H.deriv _ (absE_mem hy)
  rw [th_absE] at this
  exact this

end

end QOU.TaylorWoodward
