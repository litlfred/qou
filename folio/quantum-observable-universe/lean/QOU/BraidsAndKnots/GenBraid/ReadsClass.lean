/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularUnique
import QOU.BraidsAndKnots.LinkCarrier

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The closed braid a link reads

A word `l` in the letters `σ_i^{±1}`, `i < m`, is a braid on `m + 1` strands (`wordBraid l`).
Two readings of one polygonal link give words that are rotations of each other
(`Reads.rotate`), and the rotations `u ++ v`, `v ++ u` of a word are conjugate braids
(`u v = u (v u) u⁻¹`). So all readings of one link give **the same closed braid**.

## What is a DEFINITION here

* `wordBraid l` — the braid of a word.

## What is a THEOREM here

* `close_wordBraid_rotate` — rotating a word does not change its closed braid.
* `Reads.close_eq` — all readings of one link give the same closed braid.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open QOU.LinkCarrier FreeGroup

variable {m : ℕ}

/-- **The braid of a word** on `m + 1` strands. -/
def wordBraid (l : List (Fin m × Bool)) : AnyBraid := ⟨m, QuotientGroup.mk (FreeGroup.mk l)⟩

/-- **Rotating a word does not change its closed braid**: `u v = u (v u) u⁻¹`. -/
theorem close_wordBraid_rotate (u v : List (Fin m × Bool)) :
    close (wordBraid (u ++ v)) = close (wordBraid (v ++ u)) := by
  unfold wordBraid
  rw [← mul_mk, ← mul_mk, QuotientGroup.mk_mul, QuotientGroup.mk_mul]
  have e : (QuotientGroup.mk (mk u) * QuotientGroup.mk (mk v) : Braid m) =
      QuotientGroup.mk (mk u) * (QuotientGroup.mk (mk v) * QuotientGroup.mk (mk u)) *
        (QuotientGroup.mk (mk u))⁻¹ := by group
  rw [e]
  exact Quot.sound (MarkovStep.conj m _ _)

/-- **All readings of one link give the same closed braid.** -/
theorem Reads.close_eq {L : PolygonalLink ℝ (Fin 3 → ℝ)} {l l' : List (Fin m × Bool)}
    (hl : Reads L l) (hl' : Reads L l') : close (wordBraid l) = close (wordBraid l') := by
  obtain ⟨u, v, rfl, rfl⟩ := hl.rotate hl'
  exact close_wordBraid_rotate u v

end QOU.MathlibExt.PL
