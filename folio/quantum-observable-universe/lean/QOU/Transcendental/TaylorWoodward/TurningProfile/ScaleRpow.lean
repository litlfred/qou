/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily

set_option autoImplicit false

/-!
# The profile of the oscillating solution

In the Airy window the oscillating solution tends to `x^(-1/4) exp (-2 i / 3 x^(3/2))`, with its difference quotient.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

/-- the scaled oscillating solution -/
def ws (e t : ι → ℝ) (a a₁ Ψ : ι → ℝ → ℝ) (i : ι) (x : ℝ) : ℂ := √(un e t a₁ i) * wave (a i) (Ψ i) (pn e t a₁ i x)

/-- its derivative -/
def ws' (e t : ι → ℝ) (a a₁ Ψ : ι → ℝ → ℝ) (i : ι) (x : ℝ) : ℂ :=
  √(un e t a₁ i) * (((a i (pn e t a₁ i x) * a₁ i (pn e t a₁ i x) / 2 * gap (a i) (pn e t a₁ i x) ^ (-(5 / 4) : ℝ) * (e i / un e t a₁ i) : ℝ) -
    I * (ampl (a i) (pn e t a₁ i x) * (angl (a i) (pn e t a₁ i x) / un e t a₁ i) : ℝ)) * exp (-(I * Ψ i (pn e t a₁ i x))))

/-- the limit of the scaled solution -/
def prof (x : ℝ) : ℂ := (x ^ (-(1 / 4) : ℝ) : ℝ) * exp (-(I * (2 / 3 * x ^ (3 / 2 : ℝ) : ℝ)))

/-- its derivative -/
def prof' (x : ℝ) : ℂ := ((-(1 / 4) * x ^ (-(5 / 4) : ℝ) : ℝ) - I * (x ^ (-(1 / 4) : ℝ) * √x : ℝ)) * exp (-(I * (2 / 3 * x ^ (3 / 2 : ℝ) : ℝ)))

theorem scale_rpow {g δ : ℝ} (hg : 0 < g) (hδ : 0 < δ) (p : ℝ) : (g / δ ^ 2) ^ p = g ^ p * δ ^ (-2 * p) := by
  rw [Real.div_rpow hg.le (by positivity), ← Real.rpow_natCast, ← Real.rpow_mul hδ.le, div_eq_mul_inv, ← Real.rpow_neg hδ.le]
  norm_num

end

end QOU.TaylorWoodward.TurningPoint
