import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.LambBracketConstants — the matching constant and the assembly of the bracket

* `matching_derivation`: a photon of mass `λ` with `k = λ sinh θ`, `ω = λ cosh θ`, `v = tanh θ = k/ω`
  in `d` space dimensions has the mode integrand `d v² − v⁴` (longitudinal mode included), and
  `3(d − 1)θ − 3(d − 1)v + v³` is `3` times its primitive. At `v = 1` the constant is
  `−(3(d − 1) − 1)`, that is `−(1 − 1/(3(d − 1)))`: `−5/6` at `d = 3` (`matching_constant`).
* `form_factor_constant`: `8 · 3/8 = 3` and `−3/8 + 3/8 = 0` cleared: the constant of the electric
  slope cancels against the magnetic part.
* `bracket_assembly`: the cutoff `K` and the photon mass `λ` drop out of the sum of the three parts.

Over a commutative ring; `θ`, the logarithms and `ln k₀` are ring elements. The integrals are in
`QOU.Transcendental.Observations`. No measured value.
-/

set_option autoImplicit false

namespace QOU.Observations.LambBracketConstants

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- `D(3(d−1)θ − 3(d−1)v + v³) = 3(d v² − v⁴)` when `Dθ = 1`, `Dv = 1 − v²`. -/
theorem matching_derivation (D : Derivation R A A) (θ v : A) (d : ℕ)
    (hθ : D θ = 1) (hv : D v = 1 - v ^ 2) :
    D ((3 * (d - 1) : A) * θ - (3 * (d - 1) : A) * v + v ^ 3) = 3 * (d * v ^ 2 - v ^ 4) := by
  have hd : D (3 * (d - 1) : A) = 0 := by
    have h : (3 * (d - 1) : A) = ((3 * ((d : ℤ) - 1) : ℤ) : A) := by push_cast; ring
    rw [h]; exact Derivation.map_intCast D _
  simp only [map_add, map_sub, Derivation.leibniz, Derivation.leibniz_pow, hd, hθ, hv, smul_eq_mul,
    nsmul_eq_mul]
  push_cast
  ring

/-- At `v = 1` and `d = 3` the constant is `−5`, over `6`. -/
theorem matching_constant : -(3 * (3 - 1) : R) * 1 + 1 ^ 3 = -5 := by ring

/-- **The bracket.** `L` is the shift in units of `4α(Zα)⁴m/(3πn³)`. Its parts, cleared by `120`:
* low photons, from the resolvent: `ln K − ln k₀` in units of the Rydberg;
* matching of the cutoff to a photon mass: `ln 2K = ln λ + 5/6`;
* the slope of the electric form factor: `ln m − ln λ − 3/8 + a`, `a` the magnetic part;
* the polarisation of the vacuum: `u`.
With `8a = 3`, `5u = −1` and `ln m = ln 2 + ln Ry + ln (Zα)^{−2}` the sum is
`ln (Zα)^{−2} − ln k₀ + 19/30`, and neither `K` nor `λ` is left. -/
theorem bracket_assembly (lnK lnk0 lnRy lnlam lnm ln2 lnZ low slope a u L : R)
    (hlow : low = lnK - lnRy - lnk0)
    (hmatch : 6 * (ln2 + lnK) = 6 * lnlam + 5)
    (hslope : 8 * slope = 8 * (lnm - lnlam) - 3 + 8 * a)
    (ha : 8 * a = 3) (hu : 5 * u = -1)
    (hm : lnm = ln2 + lnRy + lnZ)
    (hL : L = low + (slope + u)) :
    120 * L = 120 * (lnZ - lnk0) + 76 := by
  subst hL hlow hm
  linear_combination 20 * hmatch + 15 * hslope + 15 * ha + 24 * hu

end QOU.Observations.LambBracketConstants
