import QOU.Transcendental.QCalculus.HabiroTailAction.PhiPos
import QOU.Transcendental.QCalculus.HabiroTailAction.Sqrt5Nonneg

/-!
# `HabiroTailAction`, step 3 of 12: `phi_ne`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 phi_ne
-/

namespace QOU.QBeta.HabiroTailAction
open Real

lemma phi_ne : phi ≠ 0 := ne_of_gt phi_pos

end QOU.QBeta.HabiroTailAction
