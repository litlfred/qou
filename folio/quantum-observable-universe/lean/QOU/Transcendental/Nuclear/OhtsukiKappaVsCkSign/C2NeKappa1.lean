import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Kappa4Pos

/-!
# `OhtsukiKappaVsCkSign`, step 10 of 11: `c2_ne_kappa1`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T1 c2_ne_kappa1
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign

/-- **Concrete: `c₂ = −1 ≠ κ₁` (sign).** -/
theorem c2_ne_kappa1 : (-1 : ℝ) ≠ kappa1 := by
  have := kappa1_pos
  linarith

end QOU.QBeta.OhtsukiKappaVsCkSign
