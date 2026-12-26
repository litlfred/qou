import QOU.Transcendental.Nuclear.CosResummationNoGo.NoLaurentCharacterEqTwoCosAlpha
import QOU.Confinement.NucleonPhotonColourWeights

/-!
# No rational function of `q` is `2 cos ((z − 1) h / 2)`

With `z = q³/(q² + 1)` and `h = q − q⁻¹`, put `α(q) = (z − 1) h / 2`. The trace of an element of
`H₃(q)` with coefficients rational in `q`, on the two-dimensional representation, is a rational
function of `q`. If that element had eigenvalues `e^{± i α}` there for every `q > 0`, the trace would
be `2 cos α(q)`. This file proves that no quotient of polynomials `p / r` with `r ≠ 0` agrees with
`2 cos α` on `q > 0` (`no_rational_eq_two_cos_alpha`): `cos α` has infinitely many zeros there,
because `α(q) ≥ q − 2` for `q ≥ 2`, while `cos α(1) = 1`. Equality is only asked where
`r(q) ≠ 0`.

`no_laurent_character_eq_two_cos_alpha` applies this to any linear form whose coefficients are
Laurent polynomials in `q`, on elements whose coordinates are rational functions of `q`: this
covers every character of a Hecke algebra on its standard basis. `no_hecke_element_trace_eq` is the
case of `H₃(q)` on its two-dimensional representation `rho` (`trace_rho_eq_chi21`): no element of
`H₃(q)` with coefficients rational in `q` has trace `2 cos α(q)` there, so none has the spectrum
`e^{± i α(q)}`.
-/

namespace QOU.Transcendental.CosResummationNoGo

open Polynomial Real
open QOU.QuarkState.NucleonPhotonColourWeights

/-- **No element of `H₃(q)` with rational coefficients has trace `2 cos α` on `V_(2,1)`.** For
normal-form coordinates `a_i(q) / r(q)` (real polynomials, `r ≠ 0`), the trace of the
two-dimensional representation `rho` is not `2 cos α(q)` for all `q > 0` with `r(q) ≠ 0`.
Since an operator with eigenvalues `e^{± i α}` has trace `2 cos α`, no such element has that
spectrum. -/
theorem no_hecke_element_trace_eq (a : Fin 6 → ℝ[X]) {r : ℝ[X]} (hr : r ≠ 0)
    (h : ∀ q, 0 < q → r.eval q ≠ 0 →
      (QOU.QuarkState.rho q fun i => (a i).eval q / r.eval q).trace =
        2 * Real.cos (alpha q)) : False := by
  let c : Fin 6 → ℝ[X] := ![2 * X, X ^ 2 - 1, X ^ 2 - 1, -X, -X, 0]
  refine no_laurent_character_eq_two_cos_alpha c a 1 hr fun q hq hrq => ?_
  rw [← h q hq hrq, trace_rho_eq_chi21 q (ne_of_gt hq)]
  simp only [chi21, Fin.sum_univ_six, c]
  simp
  field_simp
  ring

end QOU.Transcendental.CosResummationNoGo
