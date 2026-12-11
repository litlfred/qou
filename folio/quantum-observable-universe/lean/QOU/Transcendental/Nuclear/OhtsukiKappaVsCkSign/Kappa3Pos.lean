import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Kappa2Pos

/-!
# `OhtsukiKappaVsCkSign`, step 8 of 11: `kappa3_pos`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T3 kappa3_pos
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign
theorem kappa3_pos : 0 < kappa3 := kappa3Sym_pos sqrt3_pos Real.pi_pos

end QOU.QBeta.OhtsukiKappaVsCkSign
