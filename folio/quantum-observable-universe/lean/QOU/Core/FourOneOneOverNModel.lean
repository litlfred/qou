/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FourOneEpsJet

/-!
# The 4₁ `1/N` model: Taylor data of the Kashaev main term and its Gaussian moments

Stage 1 of the `1/N` fixed-order cut (Andersen–Hansen order 1). On main,
`abs_log_kashaevProd_sub_main_le` gives `log ⟨4₁⟩-term(k) = Main(θ) + O(1/N²)` uniformly, with
`θ = kπ/N` and

  `Main(θ) = −(2N/π)·Lob θ + log(2N sin θ) + (π/6N)·cot θ`.

Put `ε = π/N`, `θ = 5π/6 + ε d`. All derivatives are cotangent polynomials (`cotPoly`, so
`(log 2 sin)^{(j)} = P_j(cot)` and `Lob^{(j+1)} = −P_j(cot)`), evaluated at `cot(5π/6) = −√3`.
To the order that matters at `1/N` the exponent minus its constant is

  `−√3 ε d²`  (Gaussian)  `− (4/3) ε² d³ − (2√3/3) ε³ d⁴`  (from `Lob`)
  `− √3 ε d − 2 ε² d²`  (from `log(2 sin θ)`)  `− (√3/6) ε`  (from the `cot` term),

and every coefficient here is computed from `gSad`, not typed in (`modelCoeffs_eq`). The Gaussian
moments of `e^{−√3 ε d²}` are `⟨d^{2i}⟩ = (2i−1)!!·(√3/6)^i·ε^{−i}`.

`oneOverNCoeff_eq`: the relative `1/N` correction, in units of `ε`,

  `c₄⟨d⁴⟩ + ½c₃²⟨d⁶⟩ + ½c₁²⟨d²⟩ + c₃c₁⟨d⁴⟩ + c₂′⟨d²⟩ + c₀ = 11√3/108`,

that is `11√3π/(108N) = a₁·h` with `h = 2π/N`. This matches `omega41Quad 1` (`oneOverN_eq_table`), so
the Euler–Maclaurin main-term route agrees with the ε-jet algorithm at order 1. No `ℝ`.
-/

set_option autoImplicit false

namespace QOU.Core.FourOneOneOverNModel

open QOU.Core.FourOneEpsJet

/-- `P_j(cot)` at the saddle `5π/6`. -/
def pSad (j : ℕ) : Q3 := q3smul (1 / 2) (gSad j)

/-- Model coefficients (units of `ε`): `(c₂, c₃, c₄, c₁, c₂′, c₀)` for
`d², d³, d⁴` from `−(2/ε) Lob`, `d, d²` from `log(2 sin)`, and the constant from `(ε/6) cot`. -/
def modelCoeffs : List Q3 :=
  [ pSad 1                                -- c₂ = −(2/ε)·(Lob″/2)·ε² = −Lob″ = P₁
  , q3smul (1 / 3) (pSad 2)               -- c₃ = −(2/ε)·(Lob‴/6)·ε³ = P₂/3
  , q3smul (1 / 12) (pSad 3)              -- c₄ = −(2/ε)·(Lob⁗/24)·ε⁴ = P₃/12
  , pSad 1                                -- c₁ = (log 2 sin)′ = P₁
  , q3smul (1 / 2) (pSad 2)               -- c₂′ = (log 2 sin)″/2 = P₂/2
  , q3smul (1 / 6) (pSad 1) ]             -- c₀ = cot/6 = P₁/6

/-- The Gaussian part is `−√3 ε d²` (`c₂ = P₁ = −√3`); the other five are the corrections. -/
theorem modelCoeffs_eq :
    modelCoeffs = [(0, -1), (-4 / 3, 0), (0, -2 / 3), (0, -1), (-2, 0), (0, -1 / 6)] := by
  decide +kernel

/-- `⟨d^{2i}⟩·ε^i = (2i−1)!!·(√3/6)^i` for the weight `e^{−√3 ε d²}`. -/
def gaussMoment (i : ℕ) : Q3 := q3smul (Nat.doubleFactorial (2 * i - 1) : ℚ) (q3pow (0, 1 / 6) i)

/-- The relative `1/N` coefficient (units of `ε = π/N`): second-order cumulant expansion of
`exp(c₃ε²d³ + c₄ε³d⁴ + c₁εd + c₂′ε²d² + c₀ε)` against the Gaussian weight `e^{−√3 ε d²}`
(odd moments vanish). -/
def oneOverNCoeff : Q3 :=
  match modelCoeffs with
  | [_, c3, c4, c1, c2', c0] =>
    q3add (q3add (q3add (q3mul c4 (gaussMoment 2))
      (q3smul (1 / 2) (q3mul (q3mul c3 c3) (gaussMoment 3))))
      (q3add (q3smul (1 / 2) (q3mul (q3mul c1 c1) (gaussMoment 1)))
        (q3mul (q3mul c3 c1) (gaussMoment 2))))
      (q3add (q3mul c2' (gaussMoment 1)) c0)
  | _ => (0, 0)

/-- **The `1/N` coefficient is `11√3/108` (in units of `π/N`).** -/
theorem oneOverNCoeff_eq : oneOverNCoeff = (0, 11 / 108) := by
  decide +kernel

/-- **Agreement with the ε-jet table at order 1.** -/
theorem oneOverN_eq_table :
    oneOverNCoeff = ((QOU.Core.AllOrdersSaddleAndGenericKnotCuts.omega41Quad 1).rat,
      (QOU.Core.AllOrdersSaddleAndGenericKnotCuts.omega41Quad 1).irrat) := by
  decide +kernel

end QOU.Core.FourOneOneOverNModel
