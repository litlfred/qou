import QOU.Core.QPochhammerConvolution
import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic
import QOU.Transcendental.MathlibExt.QEulerSeries
import QOU.Transcendental.MathlibExt.QGamma.DifferentiablePochInf
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight
import QOU.Transcendental.QCalculus.GaroufalidisWheelerSlashReal
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination

/-!
# `GaroufalidisWheelerConnection`: definitions

The overview is in `GaroufalidisWheelerConnection.lean`.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- `x ↦ exp(2πix)` as an additive character. -/
noncomputable def eChar : AddChar ℂ ℂ where
  toFun := e
  map_zero_eq_one' := by simpa using e_int 0
  map_add_eq_mul' := e_add

/-- The `n`-th Fourier coefficient of `g` on the unit interval. -/
noncomputable def circleCoeff (g : ℂ → ℂ) (n : ℤ) : ℂ := ∫ x in (0:ℝ)..1, e (-n * x) * g x

/-- The coefficients of `kernelSeries`. -/
noncomputable def kernelCoeff (r : ℂ) (k : ℕ) : ℂ := (-1) ^ k * r ^ (k ^ 2 + k) * cCoef (r ^ 4) k

/-- The numerator of the Borel transform: an entire function of `ξ`. -/
noncomputable def kernelSeries (r ξ : ℂ) : ℂ := ∑' k, kernelCoeff r k * ξ ^ k

/-- The weighted convolution `Σ_{a+b=k} r^{-4ab} / ((r⁴;r⁴)_a (r⁴;r⁴)_b)`. -/
noncomputable def convCoeff (r : ℂ) (k : ℕ) : ℂ := ∑ x ∈ antidiagonal k,
  (r ^ (4 * x.1 * x.2))⁻¹ * ((qPoch (r ^ 4) x.1)⁻¹ * (qPoch (r ^ 4) x.2)⁻¹)

/-- The coefficients (203) of the Borel transform in the fourth root `r` of `q`. -/
noncomputable def squareCoeff (r : ℂ) (k : ℕ) : ℂ := (-1) ^ k * r ^ (k ^ 2 + k) * convCoeff r k

/-- The Borel transform (203) as a power series in `ξ`. -/
noncomputable def squareSeries (r ξ : ℂ) : ℂ := ∑' k, squareCoeff r k * ξ ^ k

/-- `(a, b) ↦ (a - b, min a b)` -/
def diagEquiv : ℕ × ℕ ≃ ℤ × ℕ where
  toFun x := ((x.1 : ℤ) - x.2, min x.1 x.2)
  invFun y := (y.2 + y.1.toNat, y.2 + (-y.1).toNat)
  left_inv x := by ext <;> simp; all_goals omega
  right_inv y := by ext <;> simp; all_goals omega

/-- `ellipticFactor(y) = (y; q)_∞ (q/y; q)_∞` -/
noncomputable def ellipticFactor (q y : ℂ) : ℂ := pochInf q y * pochInf q (q * y⁻¹)

/-- The terms of `durfeeSum`. -/
noncomputable def durfeeTerm (r : ℂ) (n : ℤ) (k : ℕ) : ℂ :=
  r ^ ((2 * (k : ℤ) - n) ^ 2 + (2 * k - n)) * ((qPoch (r ^ 4) k)⁻¹) ^ 2

/-- The series along the `n`-th diagonal of the product expansion. -/
noncomputable def durfeeSum (r : ℂ) (n : ℤ) : ℂ := ∑' k, durfeeTerm r n k

/-- `p_n = (q^{n+1};q)_∞ = (q;q)_∞/(q;q)_n` -/
noncomputable def tailPoch (q : ℂ) (n : ℕ) : ℂ := pochInf q q * (qPoch q n)⁻¹

/-- The Lambert series `Σ_{j ≥ 1} qʲ/(1 − qʲ)`. -/
noncomputable def lambertSum (q : ℂ) : ℂ := ∑' j : ℕ, q ^ (j + 1) / (1 - q ^ (j + 1))

/-- `logWeight(m,k) = harm k + m + k + 1 - 2λ` -/
noncomputable def logWeight (r : ℂ) (m : ℤ) (k : ℕ) : ℂ := harm (r ^ 4) k + m + k + 1 - 2 * lambertSum (r ^ 4)

/-- The terms of `bilateralSum`. -/
noncomputable def bilateralTerm (r : ℂ) (m : ℤ) (k : ℕ) : ℂ :=
  logWeight r m k * (((qPoch (r ^ 4) k)⁻¹) ^ 2 * r ^ (4 * (k : ℤ) ^ 2 + 4 * k + 4 * m * k))

/-- The `m`-th coefficient of the theta function times the logarithmic series. -/
noncomputable def bilateralSum (r : ℂ) (m : ℤ) : ℂ := ∑' k, bilateralTerm r m k

/-- The shear `(m, k) ↦ (m − k, k)`. -/
def convEquiv : ℤ × ℕ ≃ ℤ × ℕ where
  toFun x := (x.1 - x.2, x.2)
  invFun x := (x.1 + x.2, x.2)
  left_inv x := by simp
  right_inv x := by simp

/-- A term of the discrete Laplace sum, cleared of the common denominator. -/
noncomputable def laplaceNumTerm (r x l : ℂ) (n : ℤ) : ℂ :=
  r ^ (3 * n ^ 2 + n) * l ^ n * x ^ (2 * n) * kernelSeries r (r ^ (2 * n) * x) *
    pochInf (r ^ 4) (r ^ (2 - 4 * n) * (x ^ 2)⁻¹)

/-- the Laplace sum times the common denominator of its terms -/
noncomputable def laplaceNum (r x l : ℂ) : ℂ := ∑' n, laplaceNumTerm r x l n

/-- The logarithmic solution at `t = ∞` as an entire function of `t`. -/
noncomputable def logSeries (r t : ℂ) : ℂ := ∑' k : ℕ, (-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * cCoef (r ^ 4) k * t ^ k

/-- The series `g₀₀` as an entire function of `s = t⁻¹`. -/
noncomputable def inverseSquareSeries (r s : ℂ) : ℂ := ∑' k : ℕ, (-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * ((qPoch (r ^ 4) k)⁻¹) ^ 2 * s ^ (k + 1)

/-- the difference of the two sides of the connection formula, cleared of denominators -/
noncomputable def connectionDefect (r t l : ℂ) : ℂ :=
  jacobiTheta t (r ^ 4) * laplaceNum r (t * l) l +
    pochInf (r ^ 4) (r ^ 4) ^ 2 * inverseSquareSeries r t⁻¹ * (jacobiTheta l (r ^ 2) * ellipticFactor (r ^ 4) (r ^ 2 * (t * l) ^ 2)) -
    logSeries r t * (jacobiTheta (t * l) (r ^ 2) * jacobiTheta (t * l ^ 2 * (r ^ 2)⁻¹) (r ^ 4))

end QOU.QCalculus.GaroufalidisWheelerConnection
