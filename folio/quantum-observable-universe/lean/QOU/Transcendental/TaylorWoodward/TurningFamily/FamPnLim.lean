/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamRatioLim

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.pn_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.pn_lim {κ : Type*} {m : Filter κ} {f : κ → ι} {x : κ → ℝ} {y : ℝ} (hf : Tendsto f m l) (hx : Tendsto x m (𝓝 y)) :
    Tendsto (fun k => pn e t a₁ (f k) (x k)) m (𝓝 0) := by
  have := (H.t_lim.comp hf).add ((H.ratio_lim.comp hf).mul hx)
  simpa [pn, pt, un] using this

end

end QOU.TaylorWoodward.TurningPoint
