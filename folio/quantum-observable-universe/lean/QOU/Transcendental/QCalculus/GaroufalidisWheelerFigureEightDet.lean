import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GAGBCasoratian
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GLDivQ
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.NormETau
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.G00Eq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.G01Eq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.ThetaNeZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GLocated

/-!
# The determinant of `V` in Garoufalidis–Wheeler, Theorem 1.7

-- Ref: [garoufalidis-wheeler-modular] §5.4, eqs. (243)–(244), p. 45.

With `x = t⁻¹`, `A(x) = Σ a_k x^k` and `B(x) = Σ h_k a_k x^k`, the two solutions at `t = ∞` are
`g⁽⁰⁰⁾ = x A(x)` and `g⁽⁰¹⁾ = x (B(x) + λ(x) A(x))`, where `λ` carries the theta quotient and
satisfies `λ(x/q) = λ(x) − 1`. The theta quotient therefore leaves the determinant, which becomes
`−x² q⁻¹ D(x/q)` for the entire function `D(y) = A(qy)A(y) + B(qy)A(y) − A(qy)B(y)`. The two
second-order recurrences give `D(qy) = D(y)`, so `D` is the constant `D(0) = 1`.

The paper prints `det V = q⁻¹ t⁻²`; with `g⁽⁰¹⁾` as in (209) the sign is `−`.

Archimedean step: T3 wronskian_V
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- **The determinant of `V`** (244), off the lattice, as the `q`-Wronskian of the two solutions:
`g⁽⁰⁰⁾(z) g⁽⁰¹⁾(z+τ) − g⁽⁰¹⁾(z) g⁽⁰⁰⁾(z+τ) = −q⁻¹ t⁻²`. -/
theorem wronskian_V {z τ : ℂ} (hτ : 0 < τ.im) (hz : OffLattice z τ) :
    g00 z τ * g01 (z + τ) τ - g01 z τ * g00 (z + τ) τ = -(e τ)⁻¹ * (e z)⁻¹ ^ 2 := by
  have hq0 := e_ne_zero τ
  have hq := norm_e_tau hτ
  have hx := inv_ne_zero (e_ne_zero z)
  have h1 : (e (z + τ))⁻¹ = (e τ)⁻¹ * (e z)⁻¹ := by rw [e_add, mul_inv, mul_comm]
  have hC := gA_gB_casoratian hq0 hq ((e τ)⁻¹ * (e z)⁻¹)
  rw [mul_inv_cancel_left₀ hq0] at hC
  rw [g00_eq, g00_eq, g01_eq hτ, g01_eq hτ, h1, gL_div_q hq0 hq hx (theta_ne_zero hτ hz)]
  linear_combination -(e τ)⁻¹ * (e z)⁻¹ ^ 2 * hC

end QOU.QCalculus.GaroufalidisWheelerFigureEight
