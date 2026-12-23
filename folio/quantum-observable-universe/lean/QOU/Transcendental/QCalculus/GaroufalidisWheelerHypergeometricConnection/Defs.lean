import QCalculus.QPartialFractions
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DifferentiableE
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.PochInfEqZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaDiff
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaProduct
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometric
import QOU.Transcendental.MathlibExt.QEulerSeries.TendstoCPoch
import QOU.Transcendental.MathlibExt.QGamma.DifferentiablePochInf
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.Convex

/-!
# `GaroufalidisWheelerHypergeometricConnection`: definitions

The overview is in `GaroufalidisWheelerHypergeometricConnection.lean`.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- the parameters avoid the resonances -/
structure Generic (q : ℂ) (a b : ι → ℂ) : Prop where
  q0 : q ≠ 0
  q1 : ‖q‖ < 1
  a0 : ∀ i, a i ≠ 0
  b0 : ∀ i, b i ≠ 0
  inj : ∀ i j (n m : ℕ), a i * q ^ n = a j * q ^ m → i = j ∧ n = m

end

section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- the residue constants -/
noncomputable def residueConst (q : ℂ) (a b : ι → ℂ) (j : ι) : ℂ :=
  (∏ i, pochInf q (b i / a j)) / ((∏ i ∈ univ.erase j, pochInf q (a i / a j)) * pochInf q q)

end

/-- `e_m = Σ_i θ_i/(1 − A q^{m−i})` -/
noncomputable def kroneckerCoeff (q A : ℂ) (m : ℤ) : ℂ := ∑' i : ℤ, thetaCoeff q i * (1 - A * q ^ (m - i))⁻¹

/-- the tail of `e₀` is continuous on a neighbourhood of `‖A‖ = 1` -/
noncomputable def kroneckerTail (q A : ℂ) : ℂ := ∑' i : ℤ, if i = 0 then 0 else thetaCoeff q i * (1 - A * q ^ (0 - i))⁻¹

section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- the series at `t = 0` -/
noncomputable def seriesAtZero (q : ℂ) (a b : ι → ℂ) (t : ℂ) : ℂ :=
  ∑' k : ℕ, (∏ i, cPoch q (a i) k) / (∏ i, cPoch q (b i) k) * t ^ k

end

section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- the series at `t = ∞` -/
noncomputable def seriesAtInfinity (q : ℂ) (a b : ι → ℂ) (j : ι) (s : ℂ) : ℂ := ∑' m : ℕ, coeffAtInfinity q a b j m * s ^ m

end

section
variable {n : ℕ} (p : Param n) (τ : ℂ)

/-- the parameters of the `j`-th column -/
noncomputable def columnA (j i : Fin (n + 1)) : ℂ := e τ * a p i / b τ p j

end

section
variable {n : ℕ} (p : Param n) (τ : ℂ)

/-- The denominator parameters `q b_i/b_j` of the `j`-th column. -/
noncomputable def columnB (j i : Fin (n + 1)) : ℂ := e τ * b τ p i / b τ p j

end

section
variable {n : ℕ}

/-- the parameters are off the resonances (column `j`) -/
structure NonResonant (p : Param n) (τ : ℂ) (j : Fin (n + 1)) : Prop where
  aa : ∀ i k (r m : ℕ), a p i * e τ ^ r = a p k * e τ ^ m → i = k ∧ r = m
  ab : ∀ i (s : ℤ), a p i * e τ ^ s ≠ b τ p j
  bb : ∀ i (m : ℕ), 1 - e τ * b τ p i / b τ p j * e τ ^ m ≠ 0
  al : ∀ i, jacobiTheta (a p i) (e τ) ≠ 0
  bn : ∀ i, pochInf (e τ) (b τ p i) ≠ 0
  bt : j ≠ 0 → jacobiTheta (b τ p j) (e τ) ≠ 0

end

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
