import QOU.Transcendental.MassTheory.DilogLimitError

/-!
# The dilogarithm limit with its error: the three statements together

The statement of `thm:dilogarithm-limit-error`. The overview is in
`QOU/Transcendental/MassTheory/DilogLimitError.lean`.

Archimedean step: T1 `dilogarithm_limit_error`
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.QPochhammer

/-- **The dilogarithm limit with its error.** For `0 < q < 1` and `ℓ = -log q`: the partial products,
    the infinite product, and the pair `x`, `1 - x`. -/
-- Ref: [leitner2026] thm:dilogarithm-limit-error
theorem dilogarithm_limit_error {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) :
    (∀ x : ℝ, 0 ≤ x → x < 1 → ∀ n : ℕ,
      -Real.log q * Real.log (partialProductLocal q x n)
          - (LiTwo x - LiTwo (x * q ^ n))
          - -Real.log q / 2 * (-Real.log (1 - x) - -Real.log (1 - x * q ^ n)) ∈
        Set.Icc 0 (Real.log q ^ 2 / 12 * (x / (1 - x) - x * q ^ n / (1 - x * q ^ n)))) ∧
    (∀ x : ℝ, 0 ≤ x → x < 1 →
      Real.log q * Real.log (∏' k : ℕ, (1 - x * q ^ k)) - LiTwo x
          - Real.log q / 2 * Real.log (1 - x) ∈
        Set.Icc 0 (Real.log q ^ 2 / 12 * (x / (1 - x)))) ∧
    (∀ x : ℝ, 0 < x → x < 1 →
      Real.log q * (Real.log (∏' k : ℕ, (1 - x * q ^ k))
            + Real.log (∏' k : ℕ, (1 - (1 - x) * q ^ k)))
          - (Real.pi ^ 2 / 6 - Real.log x * Real.log (1 - x))
          - Real.log q / 2 * (Real.log x + Real.log (1 - x)) ∈
        Set.Icc 0 (Real.log q ^ 2 / 12 * (x / (1 - x) + (1 - x) / x))) :=
  ⟨fun _ h0 h1 n => log_partialProduct_bounds hq0 hq1 h0 h1 n,
    fun _ h0 h1 => log_qPochhammer_infinite_bounds hq0 hq1 h0 h1,
    fun _ h0 h1 => log_qPochhammer_reflection_bounds hq0 hq1 h0 h1⟩

end QOU.Archimedean
