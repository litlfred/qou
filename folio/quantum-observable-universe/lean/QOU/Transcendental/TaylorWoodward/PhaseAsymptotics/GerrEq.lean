/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.IsPhaseDerivAbs

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `gerr_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

/-- the symmetric error -/
@[irreducible] def serr (Φ : EdgeSpace → ℝ) (h : ℝ) (N : Lab) : ℝ :=
  √√(gram (pos h N)) * labValue h N - Real.cos (Φ (pos h N) / (2 * h) + Real.pi / 4)

theorem gerr_eq {h : ℝ} {N : Lab} (H : pos h N ∈ tetDom) :
    gerr (Φ ∘ absE) h N = waveAmp (pos h N) * serr Φ h N := by
  have d := tetDom_subset H
  have s := sn_pos d
  have := (Real.sqrt_pos.2 s).ne'
  rw [gerr, serr, osc, ← gg_mul_sn d, Real.sqrt_mul (gg_pos d).le, waveAmp, Function.comp, absE_of_mem H]
  field_simp

end Lab

end

end QOU.TaylorWoodward
