import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N28: no bicovariant quantum Levi-Civita connection for the central metric on `Γ_1(u)`

What is computed (sympy, exact over `ℚ(q)`; scripts in the README), not formalised:
* `Γ_1(u)` is inner with the bi-invariant `θ` (`da = θa − aθ`, `dξ = θ∧ξ + ξ∧θ`, HS q-alg/9512001
  §5). Any bimodule connection on an inner calculus is `∇ξ = θ⊗ξ − σ_∇(ξ⊗θ) + α(ξ)` with `σ_∇`,
  `α` bimodule maps (derived in the README). For bicovariant `∇`, `α ∈ Hom_YD(V, V⊗V) = 0` and
  `σ_∇ = x P₁₁ + y P₃₃ + cₐ Pₐ + c_b P_b` (four Yetter–Drinfeld blocks of `V ⊗ V`).
* Torsion-free forces `cₐ = c_b = −1` (`Pₐ`, `P_b` are nonzero on `V ⊗ θ`).
* `∇g = 0` for the central metric `g` then gives 19 polynomial equations in `(x, y)`; the Groebner
  basis over `ℚ(q)` is `{1}`. Three of them, with their nonzero `q`-prefactors removed, are
  `A`, `B`, `C` below, and already contradict each other.

`no_bicovariant_qlc` proves that last step. `hs_lc_point`, `hs_lc_not_cotorsion_free` record the
Heckenberger–Schmüdgen Levi-Civita connection of the central metric, which lies in the same
torsion-free bimodule family, and show it is not cotorsion-free.
-/

namespace QOU.PreTranscription.T2NoBicovariantQLC

variable {R : Type*} [CommRing R]

/-- `A`, `B`, `C`: three of the metric-compatibility equations on the torsion-free bicovariant
bimodule family `σ_∇ = x P₁₁ + y P₃₃ − Pₐ − P_b`, with nonzero prefactors stripped. For `q` with
`q² ≠ 1`, `q² ≠ −1`, `q⁴ ≠ −1`, `q⁴ + 4q² + 1 ≠ 0`, `q ≠ 0` (true for transcendental `q`)
they have no common solution. -/
theorem no_bicovariant_qlc [NoZeroDivisors R] (q x y : R) (hq : q ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h2 : q ^ 2 + 1 ≠ 0) (h3 : q ^ 4 + 1 ≠ 0) (h4 : q ^ 4 + 4 * q ^ 2 + 1 ≠ 0)
    (hA : (y + 1) * (q ^ 2 * x + q ^ 2 * y - q ^ 4 - 1) = 0)
    (hB : q ^ 2 * x * y + q ^ 2 * y ^ 2 + 2 * q ^ 2 * y - 2 * q ^ 2 - q ^ 4 - 1 = 0)
    (hC : q ^ 8 * x * y + 2 * q ^ 6 * x * y - 2 * q ^ 6 * x - 2 * q ^ 6 * y - 2 * q ^ 6
      + q ^ 4 * x ^ 2 + 4 * q ^ 4 * x * y + q ^ 4 * y ^ 2 + 2 * q ^ 2 * x * y - 2 * q ^ 2 * x
      - 2 * q ^ 2 * y - 2 * q ^ 2 + x * y = 0) : False := by
  rcases mul_eq_zero.mp hA with hy | hx
  · -- branch `y = −1`
    have hy' : y = -1 := by linear_combination hy
    subst hy'
    have hL : q ^ 2 * x + q ^ 4 + 3 * q ^ 2 + 1 = 0 := by linear_combination -hB
    have hK : q ^ 2 * ((q ^ 2 + 1) ^ 4 * (q ^ 4 + 4 * q ^ 2 + 1)) = 0 := by
      linear_combination q ^ 4 * hC
        - q ^ 2 * (-q ^ 8 - 5 * q ^ 6 + q ^ 4 * x - 7 * q ^ 4 - 5 * q ^ 2 - 1) * hL
    have hne : q ^ 2 * ((q ^ 2 + 1) ^ 4 * (q ^ 4 + 4 * q ^ 2 + 1)) ≠ 0 :=
      mul_ne_zero (pow_ne_zero 2 hq) (mul_ne_zero (pow_ne_zero 4 h2) h4)
    exact hne hK
  · -- branch `q²(x + y) = q⁴ + 1`: then `B` forces `y = 1`
    have hy2 : (q ^ 2 + 1) ^ 2 * (y - 1) = 0 := by linear_combination hB - y * hx
    have hy1 : y = 1 := by
      rcases mul_eq_zero.mp hy2 with h | h
      · exact absurd h (pow_ne_zero 2 h2)
      · linear_combination h
    subst hy1
    have hL : q ^ 2 * x - (q ^ 4 - q ^ 2 + 1) = 0 := by linear_combination hx
    have hK : q ^ 2 * ((q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1)) = 0 := by
      linear_combination q ^ 4 * hC
        - q ^ 2 * (q ^ 8 + q ^ 6 + q ^ 4 * x + 3 * q ^ 4 + q ^ 2 + 1) * hL
    have hne : q ^ 2 * ((q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1)) ≠ 0 :=
      mul_ne_zero (pow_ne_zero 2 hq)
        (mul_ne_zero (mul_ne_zero (pow_ne_zero 2 h1) (pow_ne_zero 2 h2)) h3)
    exact hne hK

/-- The Heckenberger–Schmüdgen compatibility (with Woronowicz's `σ` in place of `σ_∇`), restricted
to the torsion-free bimodule family, contains the equations `2q²y = q⁴ + 1` and
`−q⁸ + 2q⁶ − 2q⁴x − 2q⁴y + 2q⁴ + 2q² − 1 = 0`; these fix the point. -/
theorem hs_lc_point (q x y : R) (hy : -q ^ 4 + 2 * q ^ 2 * y - 1 = 0)
    (hx : -q ^ 8 + 2 * q ^ 6 - 2 * q ^ 4 * x - 2 * q ^ 4 * y + 2 * q ^ 4 + 2 * q ^ 2 - 1 = 0) :
    2 * q ^ 2 * y = q ^ 4 + 1 ∧ 2 * q ^ 4 * x = -q ^ 8 + q ^ 6 + 2 * q ^ 4 + q ^ 2 - 1 := by
  constructor
  · linear_combination hy
  · linear_combination -hx - q ^ 2 * hy

/-- Cotorsion-freeness on the torsion-free family is the single linear equation
`L(x,y) = q²x − (q⁴ + q² + 1) y + 2q² = 0`. At the HS point, `2q² L = −2 (q⁴ − 1)²`, so the HS
Levi-Civita connection is not cotorsion-free unless `q⁴ = 1`. -/
theorem hs_lc_not_cotorsion_free (q x y : R) (hy : 2 * q ^ 2 * y = q ^ 4 + 1)
    (hx : 2 * q ^ 4 * x = -q ^ 8 + q ^ 6 + 2 * q ^ 4 + q ^ 2 - 1) :
    2 * q ^ 2 * (q ^ 2 * x - (q ^ 4 + q ^ 2 + 1) * y + 2 * q ^ 2) = -2 * (q ^ 4 - 1) ^ 2 := by
  linear_combination hx - (q ^ 4 + q ^ 2 + 1) * hy

/-- Classical check: at `q = 1` the point `x = y = 1` (the classical flip, `σ_∇ = P_sym − P_anti`)
satisfies `A`, `B`, `C` and the cotorsion line, so the obstruction is purely quantum. -/
theorem classical_point_ok :
    ((1 : R) + 1) * (1 ^ 2 * 1 + 1 ^ 2 * 1 - 1 ^ 4 - 1) = 0 ∧
    (1 : R) ^ 2 * 1 * 1 + 1 ^ 2 * 1 ^ 2 + 2 * 1 ^ 2 * 1 - 2 * 1 ^ 2 - 1 ^ 4 - 1 = 0 ∧
    (1 : R) ^ 2 * 1 - (1 ^ 4 + 1 ^ 2 + 1) * 1 + 2 * 1 ^ 2 = 0 := by
  refine ⟨by ring, by ring, by ring⟩

end QOU.PreTranscription.T2NoBicovariantQLC

#print axioms QOU.PreTranscription.T2NoBicovariantQLC.no_bicovariant_qlc
#print axioms QOU.PreTranscription.T2NoBicovariantQLC.hs_lc_point
#print axioms QOU.PreTranscription.T2NoBicovariantQLC.hs_lc_not_cotorsion_free
#print axioms QOU.PreTranscription.T2NoBicovariantQLC.classical_point_ok
