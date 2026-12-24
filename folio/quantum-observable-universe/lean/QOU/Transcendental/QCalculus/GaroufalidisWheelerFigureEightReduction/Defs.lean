import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet
import QOU.Transcendental.QCalculus.GaroufalidisWheelerCocycleExtension

/-!
# `GaroufalidisWheelerFigureEightReduction`: definitions

The overview is in `GaroufalidisWheelerFigureEightReduction.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

noncomputable section

/-- The bilinear combination (250), normalised to weight `0`. -/
def bilinearJ (z τ : ℂ) : ℂ :=
  g00 (z / τ) (-1 / τ) * g01 z τ - τ⁻¹ * g01 (z / τ) (-1 / τ) * g00 z τ

/-- The formula (251) for `Ω_S` in terms of `J`: the entry `(i, k)` is
`−q t² (−1)^k J(z − i + (1 − k)τ, τ)`. -/
def omegaExt (J : ℂ → ℂ → ℂ) (z τ : ℂ) (i k : Fin 2) : ℂ :=
  -(e τ * e z ^ 2) * ((-1) ^ (k : ℕ) * J (z - (i : ℕ) + (1 - (k : ℕ)) * τ) τ)

/-- The determinant of `Ω_S`. -/
def detOmegaS (z τ : ℂ) : ℂ :=
  τ⁻¹ * (e (-1 / τ))⁻¹ * (e (z / τ))⁻¹ ^ 2 * (e τ * e z ^ 2)

/-- The inverse of `omegaExt`, by Cramer's rule. -/
def omegaExtInv (J : ℂ → ℂ → ℂ) (z τ : ℂ) (i k : Fin 2) : ℂ :=
  (detOmegaS z τ)⁻¹ * ((-1) ^ ((i : ℕ) + (k : ℕ)) * omegaExt J z τ (1 - k) (1 - i))

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
