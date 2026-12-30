import HeckeTemperleyLieb.CrossingChain

/-!
# The chained elements of a word of crossings

For a word `X₁, …, X_m` in `A = R[σ]/((σ - q)(σ + q⁻¹))`, `chainAt` is the product of the letters after a position and `chainMat`
the product of their transfer matrices. The transfer map is multiplicative, so `chainMat` is the transfer matrix of `chainAt`
(`chainMat_eq`). Used by `QOU/Transcendental/MassTheory/WedderburnFunctionalEveryItem.lean`.
-/

namespace QOU.WedderburnFunctional

open QOU.HeckeTemperleyLieb.CrossingChain QOU.SchurWeyl

variable {R : Type*} [CommRing R] {q qi : R}

/-- The chained element `X_(i) = ∏_{j > i} X_j` (positions counted from `0`). -/
def chainAt (Xs : List (CrossingAlg q qi)) (i : ℕ) : CrossingAlg q qi := (Xs.drop (i + 1)).prod

/-- The chained transfer matrix `M_i = ∏_{j > i} T(X_j)`. -/
def chainMat (Xs : List (CrossingAlg q qi)) (i : ℕ) : Module.End R (R × R) :=
  ((Xs.drop (i + 1)).map transfer).prod

theorem chainMat_eq (Xs : List (CrossingAlg q qi)) (i : ℕ) : chainMat Xs i = transfer (chainAt Xs i) :=
  transfer_prod _

/-- The quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def three (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

end QOU.WedderburnFunctional
