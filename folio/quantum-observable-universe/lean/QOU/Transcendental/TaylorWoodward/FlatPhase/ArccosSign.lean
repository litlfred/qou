/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.SignsNhds

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `arccos_sign`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

/-- the angle belonging to a sign -/
def half (v : ℝ) : ℝ := (1 - v) / 2

theorem arccos_sign {v : ℝ} (h : v = 1 ∨ v = -1) : Real.arccos v = Real.pi * half v := by
  rcases h with rfl | rfl <;> simp [half]

end EdgeSpace

end

end QOU.TaylorWoodward
