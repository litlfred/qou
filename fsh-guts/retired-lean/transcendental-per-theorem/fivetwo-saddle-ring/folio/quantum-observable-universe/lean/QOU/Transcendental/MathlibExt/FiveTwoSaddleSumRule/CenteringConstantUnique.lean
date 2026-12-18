import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch

/-!
# `FiveTwoSaddleSumRule`, step 4 of 6: `centering_constant_unique`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoSaddleSumRule.lean`.

Archimedean step: T1 centering_constant_unique
-/

namespace FiveTwo
open Complex

/-! ### Bookkeeping consequences of the sum rule

Easy algebra — recorded because they are the two claims the prose makes, and
a claim worth asserting is worth checking. -/

/-- **`π²/2` is the *unique* shift that centers the saddle values.**

Given the sum rule, `Σⱼ (Vⱼ + c) = 0` holds for exactly one `c`, namely
`π²/2`. So the corpus's "extraction convention" — long treated as an
unexplained fudge absorbed by a fit — is forced, not chosen. -/
theorem centering_constant_unique (V : Fin 3 → ℝ) (c : ℝ)
    (hsum : ∑ j, V j = -3 * (Real.pi ^ 2 / 2)) :
    (∑ j, (V j + c)) = 0 ↔ c = Real.pi ^ 2 / 2 := by
  simp only [Fin.sum_univ_three] at hsum ⊢
  constructor <;> intro h <;> linarith

end FiveTwo
