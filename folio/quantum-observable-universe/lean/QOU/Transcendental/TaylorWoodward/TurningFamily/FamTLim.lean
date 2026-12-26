/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningLocal

set_option autoImplicit false

/-!
# Families of recurrences with a turning point

Uniform limits of gap, angle and phase in the Airy window as the step tends to zero.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

/-- a family of recurrences at a turning point, with steps going to zero -/
structure Fam (l : Filter ι) (C c ρ T : ℝ) (e t : ι → ℝ) (a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ) : Prop where
  loc : ∀ᶠ i in l, Local C c ρ T (e i) (t i) (a i) (a₁ i) (a₂ i) (a₃ i) (Ψ i)
  lim : Tendsto e l (𝓝 0)
  hρ : 0 < ρ
  hC : 1 ≤ C
  hc : 0 < c
  hT : 0 ≤ T

/-- the unit of length of the member `i` -/
def un (e t : ι → ℝ) (a₁ : ι → ℝ → ℝ) (i : ι) : ℝ := unit (e i) (t i) (a₁ i)

/-- the point with the coordinate `x` in the member `i` -/
def pn (e t : ι → ℝ) (a₁ : ι → ℝ → ℝ) (i : ι) (x : ℝ) : ℝ := pt (e i) (t i) (a₁ i) x

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.t_lim : Tendsto t l (𝓝 0) := by
  refine squeeze_zero_norm' (a := fun i => T * e i) (H.loc.mono fun i h => h.tT) ?_
  simpa using H.lim.const_mul T

end

end QOU.TaylorWoodward.TurningPoint
