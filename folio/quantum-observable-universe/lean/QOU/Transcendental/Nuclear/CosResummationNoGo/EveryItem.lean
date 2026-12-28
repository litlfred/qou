import QOU.Transcendental.Nuclear.CosResummationNoGo

/-!
# `2 cos α` is no value of a Laurent character: every item in one theorem

`no_two_cos_alpha_every_item` states together the three items of the page: no quotient of real
polynomials, no linear form with Laurent coefficients on rational coordinates, and no trace of an
element of `H₃(q)` with rational coordinates on the two-dimensional representation equals
`2 cos ((z - 1) h / 2)`, `z = q³/(q² + 1)`, `h = q - q⁻¹`, for all `q > 0`.

Archimedean step: T3 no_two_cos_alpha_every_item
-/

namespace QOU.Transcendental.CosResummationNoGo

open Polynomial Real

/-- **`2 cos α` is no value of a Laurent character.** -/
theorem no_two_cos_alpha_every_item :
    (∀ q : ℝ, alpha q = (q ^ 3 / (q ^ 2 + 1) - 1) * (q - q⁻¹) / 2) ∧
    (∀ p r : ℝ[X], r ≠ 0 →
      ¬ ∀ q, 0 < q → r.eval q ≠ 0 → p.eval q = 2 * Real.cos (alpha q) * r.eval q) ∧
    (∀ (n : ℕ) (c a : Fin n → ℝ[X]) (N : ℕ) (r : ℝ[X]), r ≠ 0 →
      ¬ ∀ q, 0 < q → r.eval q ≠ 0 →
        ∑ i, q⁻¹ ^ N * (c i).eval q * ((a i).eval q / r.eval q) = 2 * Real.cos (alpha q)) ∧
    (∀ (a : Fin 6 → ℝ[X]) (r : ℝ[X]), r ≠ 0 →
      ¬ ∀ q, 0 < q → r.eval q ≠ 0 →
        (QOU.QuarkState.rho q fun i => (a i).eval q / r.eval q).trace =
          2 * Real.cos (alpha q)) :=
  ⟨fun q => by rw [alpha], fun _ _ hr h => no_rational_eq_two_cos_alpha hr h,
    fun _ c a N _ hr h => no_laurent_character_eq_two_cos_alpha c a N hr h,
    fun a _ hr h => no_hecke_element_trace_eq a hr h⟩

end QOU.Transcendental.CosResummationNoGo
