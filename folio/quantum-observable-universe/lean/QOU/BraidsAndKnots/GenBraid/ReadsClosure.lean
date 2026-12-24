/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.BentRead
import BraidKnotOctonion.Topology.PL.Braiding.BentWord
import BraidKnotOctonion.Topology.PL.Braiding.BentSectors
import BraidKnotOctonion.Topology.PL.Braiding.Reads

set_option autoImplicit false

/-!
# The closure of a word reads the word (part R3 of Markov's theorem)

The closure of every braid word `w` on `m + 1` strands is Δ-equivalent to a braided link that
reads `w`: the bent closure of `bentBraid w (1 / 4) (2 (m + 1) + 1)` (`deltaEquiv_bentAng`),
which is a generic angular closed braid (`Bridge.BentWord.generic`, `Bridge.det2_pos`,
`Bridge.sectorsDisjoint`) whose word is `w` (`Bridge.BentWord.word_eq`).

## What is a THEOREM here

* `GeomBraid.exists_reads_closureLink` — **the closure of `w` is Δ-equivalent to a braided link
  that reads `w`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure Bridge

variable {m : ℕ}

/-- **R3: the closure of every braid word is Δ-equivalent to a braided link that reads the
word.** -/
theorem exists_reads_closureLink (w : BraidWord (m + 1)) :
    ∃ A : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv (closureLink w) A ∧ A.IsBraided ∧
      Reads A (w.map BentWord.toLetter) := by
  have hG := bentBraid_good w
  have hR : Reads (passClosure (2 * w.length + 1 + 5) (endPerm w)
      (angVert (dirS (bentBraid w (1 / 4) quarter_mem (cS (m + 1)) (cS_pos (m + 1))))
        (datS (bentBraid w (1 / 4) quarter_mem (cS (m + 1)) (cS_pos (m + 1))))) (by omega)
      (angS_passInjective hG (bentBraid_distinct w _ _ _ _))) (w.map BentWord.toLetter) :=
    ⟨2 * w.length + 1 + 5, by omega, endPerm w,
      dirS (bentBraid w (1 / 4) quarter_mem (cS (m + 1)) (cS_pos (m + 1))),
      datS (bentBraid w (1 / 4) quarter_mem (cS (m + 1)) (cS_pos (m + 1))), angS_passInjective hG (bentBraid_distinct w _ _ _ _),
      fun p k _ => datS_pos hG p k, det2_pos hG, sectorsDisjoint hG,
      BentWord.generic w (cS_pos (m + 1)), rfl, BentWord.word_eq w (cS_pos (m + 1))⟩
  exact ⟨_, deltaEquiv_bentAng w, hR.isBraided, hR⟩

end GeomBraid

end QOU.MathlibExt.PL
