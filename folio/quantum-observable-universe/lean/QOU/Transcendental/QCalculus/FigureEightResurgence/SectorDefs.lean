import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The three sectorial functions

One step of the chain in `FigureEightResurgence.lean`.

Definitions only. With `τ = −b²` on the left and `τ = b²` on the right, the three functions have the same
asymptotic series at `τ = 0`.

Archimedean step: T3 state_zero_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

noncomputable section

/-- The normalised state integral at `ζ = 0`. -/
def J0 (G : ℂ → ℂ → ℂ) (b : ℂ) : ℂ := nrm b * G 0 b

/-- The normalised state integral at `ζ = −1/b`. -/
def Jm (G : ℂ → ℂ → ℂ) (b : ℂ) : ℂ := nrm b * G (-b⁻¹) b

/-- The principal square root. -/
def csq (τ : ℂ) : ℂ := τ ^ (1 / 2 : ℂ)

/-- The Borel sum on the left: `J₀(√(−τ)) e^{−V/(2πτ)}`. -/
def secL (G : ℂ → ℂ → ℂ) (τ : ℂ) : ℂ := J0 G (csq (-τ)) * exp (-(volR / τ))

/-- The Borel sum on the upper right: `i (J₀ + J₋₁)(√τ) e^{−V/(2πτ)}`. -/
def secU (G : ℂ → ℂ → ℂ) (τ : ℂ) : ℂ := I * (J0 G (csq τ) + Jm G (csq τ)) * exp (-(volR / τ))

/-- The Borel sum on the lower right, the mirror image of `secU`. -/
def secD (G : ℂ → ℂ → ℂ) (τ : ℂ) : ℂ := (starRingEnd ℂ) (secU G ((starRingEnd ℂ) τ))

end

end QOU.QCalculus.FigureEightResurgence
