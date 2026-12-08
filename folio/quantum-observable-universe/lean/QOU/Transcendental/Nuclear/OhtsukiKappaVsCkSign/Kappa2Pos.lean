import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Kappa1Pos

/-!
# `OhtsukiKappaVsCkSign`, step 7 of 11: `kappa2_pos`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T3 kappa2_pos
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign
theorem kappa2_pos : 0 < kappa2 := kappa2Sym_pos Real.pi_pos

end QOU.QBeta.OhtsukiKappaVsCkSign
