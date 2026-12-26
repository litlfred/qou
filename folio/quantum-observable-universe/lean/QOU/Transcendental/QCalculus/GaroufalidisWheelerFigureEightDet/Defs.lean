import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.FMinus1Eq
import QCalculus.GaroufalidisWheelerCutPlane
import QOU.Core.CutLimit
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableTheta
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaZero
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# `GaroufalidisWheelerFigureEightDet`: definitions

The overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)

noncomputable section


variable {q : ℂ}

/-- `a_k = (−1)^k q^{k(k+1)/2}/(q;q)_k²`. -/
def gCoef (q : ℂ) (k : ℕ) : ℂ := (-1) ^ k * q ^ (k * (k + 1) / 2) / qPochFin q q k ^ 2

/-- `A(x) = Σ a_k x^k`. -/
def gA (q x : ℂ) : ℂ := ∑' k, gCoef q k * x ^ k

/-- `B(x) = Σ h_k a_k x^k`, `h_k = Σ_{j ≤ k} (1 + qʲ)/(1 − qʲ)`. -/
def gB (q x : ℂ) : ℂ := ∑' k, harm q k * gCoef q k * x ^ k

/-- `λ(x) = E₁/2 − 1/2 − θ'(x)/θ(x)`. -/
def gL (q x : ℂ) : ℂ := E1 q / 2 - 1 / 2 - thetaPrime x q / jacobiTheta x q

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
