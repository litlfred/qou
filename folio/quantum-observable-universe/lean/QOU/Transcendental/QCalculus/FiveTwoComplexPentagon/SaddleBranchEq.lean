import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SaddleClogCubeOfRoots

/-!
# `FiveTwoComplexPentagon`, step 31 of 43: `saddle_branch_eq`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 saddle_branch_eq
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure

/-- **The saddle branch equation, integer pinned.**

    2·log y − 3·log(1−y) = 2πi·n

from the cubic alone plus a window on `2·arg y − 3·arg(1−y)`. The window has
width `4π`, so the bounds needed are crude: for the real root both arguments
vanish (`n = 0`); for `y₁` the expression lies in `(0, 7π/2) ⊂ (0, 4π)` from
`Im y₁ > 0` and `Re y₁ < 1` alone (`n = 1`); for `y₂` it is the mirror
(`n = −1`). -/
theorem saddle_branch_eq {y : ℂ} {n : ℤ} (hy : y ≠ 0) (h1y : (1 : ℂ) - y ≠ 0)
    (hcube : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0)
    (hlo : (2 * (n : ℝ) - 2) * Real.pi < 2 * y.arg - 3 * ((1 : ℂ) - y).arg)
    (hhi : 2 * y.arg - 3 * ((1 : ℂ) - y).arg < (2 * (n : ℝ) + 2) * Real.pi) :
    2 * Complex.log y - 3 * Complex.log (1 - y)
      = 2 * (Real.pi : ℂ) * Complex.I * (n : ℂ) := by
  refine branch_eq_of_window hy h1y (saddle_sq_eq_one_sub_cube hcube) ?_ ?_ <;>
    rwa [branch_im]

end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
