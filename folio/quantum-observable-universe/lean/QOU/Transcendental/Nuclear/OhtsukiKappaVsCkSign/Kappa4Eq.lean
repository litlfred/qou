import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign.Kappa3Eq

/-!
# `OhtsukiKappaVsCkSign`, step 4 of 11: `kappa4_eq`

Split from `QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OhtsukiKappaVsCkSign.lean`.

Archimedean step: T1 kappa4_eq
-/

namespace QOU.QBeta.OhtsukiKappaVsCkSign
open Real
open QOU.QBeta.OhtsukiKappaSign
theorem kappa4_eq : kappa4 = 98 * Real.pi ^ 4 / 729 := rfl

end QOU.QBeta.OhtsukiKappaVsCkSign
