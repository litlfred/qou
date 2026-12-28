import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem

/-!
# `FigureEightResurgence`: definitions

The overview is in `FigureEightResurgence.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

noncomputable section

/-- The Euler coefficient `(−1)ᵐ q^{m(m+1)/2}/(q;q)_m`. -/
def eul (q : ℂ) (m : ℕ) : ℂ := (-1) ^ m * q ^ (m * (m + 1) / 2) / qPochFin q q m

/-- The Lambert term `q^{j+1}/(1 − q^{j+1})`. -/
def lamb (q : ℂ) (j : ℕ) : ℂ := q ^ (j + 1) / (1 - q ^ (j + 1))

/-- `∑ k a_k x^k`, the Euler derivative of `A(x) = ∑ a_k x^k`. -/
def gD (q x : ℂ) : ℂ := ∑' k : ℕ, (k : ℂ) * (gCoef q k * x ^ k)

end

end QOU.QCalculus.FigureEightResurgence
