import QOU.Transcendental.QCalculus.FigureEightResurgence.StateConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateStep
import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs

/-!
# The Stokes constant

One step of the chain in `FigureEightResurgence.lean`.

Conjugation exchanges `ζ = −1/b` and `ζ = 1/b`. By the second-order equation the two values add to the value
at `ζ = 0`. So the jump is `2 + 1 = 3` times `i J₀`.

Archimedean step: T3 real_jump
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The jump on the positive real axis**: `i(J₀ + J₋₁) − conj(i(J₀ + J₋₁)) = 3i J₀`. -/
theorem real_jump {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℝ} (hb : 0 < b) :
    I * (J0 G b + Jm G b) - (starRingEnd ℂ) (I * (J0 G b + Jm G b)) = 3 * I * J0 G b := by
  have c0 := state_conj hG hb 0
  have c1 := state_conj hG hb (-(b : ℂ)⁻¹)
  have s := state_step hG (b := b) (by simpa using hb)
  rw [map_zero, neg_zero] at c0
  rw [map_neg, neg_neg, map_inv₀, conj_ofReal] at c1
  rw [map_mul, map_add, conj_I, Jm, J0, c0, c1]
  linear_combination (I * nrm b) * s

end QOU.QCalculus.FigureEightResurgence
