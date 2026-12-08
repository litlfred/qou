import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Sqrt3Pos

/-!
# `OhtsukiKappaVsCkSign`, step 6 of 11: `kappa1_pos`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T3 kappa1_pos
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign

theorem kappa1_pos : 0 < kappa1 := kappa1Sym_pos sqrt3_pos Real.pi_pos

end QOU.QBeta.OhtsukiKappaVsCkSign
