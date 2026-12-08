import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Kappa4Eq

/-!
# `OhtsukiKappaVsCkSign`, step 5 of 11: `sqrt3_pos`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T3 sqrt3_pos
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign

theorem sqrt3_pos : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)

end QOU.QBeta.OhtsukiKappaVsCkSign
