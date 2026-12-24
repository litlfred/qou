import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Kappa1Eq

/-!
# `OhtsukiKappaVsCkSign`, step 2 of 11: `kappa2_eq`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T1 kappa2_eq
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign
theorem kappa2_eq : kappa2 = 2 * Real.pi ^ 2 / 27 := rfl

end QOU.QBeta.OhtsukiKappaVsCkSign
