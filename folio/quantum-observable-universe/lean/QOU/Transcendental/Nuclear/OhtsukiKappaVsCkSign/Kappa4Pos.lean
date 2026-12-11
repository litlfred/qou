import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Kappa3Pos

/-!
# `OhtsukiKappaVsCkSign`, step 9 of 11: `kappa4_pos`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T3 kappa4_pos
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign
theorem kappa4_pos : 0 < kappa4 := kappa4Sym_pos Real.pi_pos

end QOU.QBeta.OhtsukiKappaVsCkSign
