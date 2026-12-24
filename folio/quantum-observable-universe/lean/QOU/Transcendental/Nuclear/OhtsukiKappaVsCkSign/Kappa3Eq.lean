import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Kappa2Eq

/-!
# `OhtsukiKappaVsCkSign`, step 3 of 11: `kappa3_eq`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T3 kappa3_eq
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign
theorem kappa3_eq : kappa3 = 1081 * Real.sqrt 3 * Real.pi ^ 3 / 21870 := rfl

end QOU.QBeta.OhtsukiKappaVsCkSign
