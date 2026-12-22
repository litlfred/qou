import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SumCLiTwoExtClosed

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `fiveTwo_saddle_sum_rule`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **The 5₂ saddle sum rule.**

There are three roots of `X³ − 2X² + 3X − 1` — one real in `(0,1)` and a
conjugate pair — and

    Σ Li₂(yⱼ) = −π²/6 − ½·log²y₃ + (2/3)·(arg y₁ − π)²

with `Li₂` the corpus's integral continuation `cLiTwoExt`, which agrees with the
principal branch off `[1,∞)`. This is the quantity the lane calls `A`, and the
right side is the expression the corpus records as the sum rule's target.

The chain: the complex five-term identity (Route 54) at `(y₃, y₁)` and
`(y₃, y₂)`; the anharmonic evaluations (59, 60, 62, 63); the branch equations
from `y² = (1−y)³` (65); the root data (66–68); and the logarithm evaluations
(69). Every step is sorry-free with the standard axioms. -/
theorem fiveTwo_saddle_sum_rule :
    ∃ (t : ℝ) (a : ℂ), 0 < t ∧ t < 1 ∧ 0 < a.im
      ∧ (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0
      ∧ a ^ 3 - 2 * a ^ 2 + 3 * a - 1 = 0
      ∧ ((starRingEnd ℂ) a) ^ 3 - 2 * ((starRingEnd ℂ) a) ^ 2
          + 3 * ((starRingEnd ℂ) a) - 1 = 0
      ∧ cLiTwoExt a + cLiTwoExt ((starRingEnd ℂ) a) + cLiTwoExt (t : ℂ)
        = ((-(Real.pi ^ 2 / 6) - Real.log t ^ 2 / 2
            + (2 / 3) * (a.arg - Real.pi) ^ 2 : ℝ) : ℂ) := by
  obtain ⟨t, h0, h1, hc⟩ := SaddleRoots.exists_real_root
  set S := SaddleRoots.ofRealRoot h0 h1 hc with hS
  refine ⟨t, S.a, h0, h1, S.him, ?_, S.cubic_a, S.cubic_conj_a, ?_⟩
  · exact S.cubic_t
  · have hst : S.t = t := rfl
    have h := S.sum_cLiTwoExt_closed
    rw [hst] at h
    push_cast at h ⊢
    linear_combination h / 2

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
