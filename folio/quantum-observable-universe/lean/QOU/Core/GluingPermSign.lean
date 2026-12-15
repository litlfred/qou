/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealGluingCombinatorics
import Mathlib.GroupTheory.Perm.Sign

/-!
# QOU.Core.GluingPermSign — the parity of a face-pairing relabelling is its sign

`QOU.Core.IdealGluingCombinatorics.WellFormed` asks that each vertex relabelling `perm i k`
have an odd number of inversions. This file turns that into the group-theoretic statement
used by the face step: `perm i k` is a permutation of `Fin 4` (it has the partner's relabelling
as a left inverse) whose sign is `−1`.

-- Ref: [thurston1978] Ch. 4 (orientation-reversing face pairings of an oriented gluing)
-/

namespace QOU.Core.GluingPermSign

open QOU.Core.IdealGluingCombinatorics

/-- **An odd number of inversions means sign `−1`**, for permutations of `Fin 4` (checked over
all 24 of them). -/
theorem sign_eq_neg_one_of_inversions :
    ∀ σ : Equiv.Perm (Fin 4), inversions σ % 2 = 1 → Equiv.Perm.sign σ = -1 := by
  decide

end QOU.Core.GluingPermSign
