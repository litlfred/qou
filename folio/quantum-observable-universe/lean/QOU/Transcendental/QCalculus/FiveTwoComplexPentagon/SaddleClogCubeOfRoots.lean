import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SaddleArgBounds

/-!
# `FiveTwoComplexPentagon`, step 30 of 43: `saddle_clog_cube_of_roots`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 saddle_clog_cube_of_roots
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure

/-- **Link G3's angle identity, with the argument bounds discharged.**

    3·log a₃ + log y₁ = log y₃ + iπ

from root data alone — the symmetric functions, the cubic, three non-vanishing
conditions, the conjugate-pair structure, and two `Im ≥ 0` facts. **No `arg`
hypothesis survives**, and nothing numeric enters: the only quantitative input is
`Re a₃ = 1/2`, which is `saddle_argThree_add_eq_one`. -/
theorem saddle_clog_cube_of_roots {a b : ℂ} {t : ℝ} (ht : 0 < t)
    (hsum : a + b + (t : ℂ) = 2) (hprod : a * b * (t : ℂ) = 1)
    (hC : (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0)
    (ha : a ≠ 0) (h1 : (1 : ℂ) - (t : ℂ) * a ≠ 0) (h2 : a - 1 ≠ 0)
    (ha0 : (1 - (t : ℂ)) / (1 - (t : ℂ) * a) ≠ 0)
    (hconj : (1 - (t : ℂ)) / (1 - (t : ℂ) * b)
      = (starRingEnd ℂ) ((1 - (t : ℂ)) / (1 - (t : ℂ) * a)))
    (him3 : 0 ≤ ((1 - (t : ℂ)) / (1 - (t : ℂ) * a)).im) (hima : 0 ≤ a.im) :
    3 * Complex.log ((1 - (t : ℂ)) / (1 - (t : ℂ) * a)) + Complex.log a
      = ((Real.log t : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I := by
  obtain ⟨b1, b2, b3⟩ := saddle_arg_bounds hsum hprod hC ha h1 h2 hconj him3 hima
  exact saddle_clog_cube ht (saddle_pair_rel hsum hprod) hC h1 ha ha0 b1 b2 b3

end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
