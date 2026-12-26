/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.Words
import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.ClosureLinkCompDeltaEquivUnknot

set_option autoImplicit false

/-!
# A closed braid is a connected sum of itself and the unknot

The trivial braid on one strand closes to the unknot (`closureLink_one_deltaEquiv_unknot`), so the
closure of any braid word is a connected sum of itself and the unknot (`isConnectedSum_unknot`).

This is an existence statement: it exhibits one connected sum with the unknot that gives the
link back. It does not say that every connected sum with the unknot does.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure PolygonalLink

/-- **The trivial braid on one strand closes to the unknot.** -/
theorem closureLink_one_deltaEquiv_unknot :
    DeltaEquiv (closureLink ([] : BraidWord 1)) unknot := by
  have hk : (closureLink ([] : BraidWord 1)).k = 1 := by
    show (reps ([] : BraidWord 1)).card = 1
    have : reps ([] : BraidWord 1) = Finset.univ :=
      Finset.filter_true_of_mem fun r _ s _ => (Subsingleton.elim r s).le
    rw [this]; rfl
  let c : Fin (closureLink ([] : BraidWord 1)).k := ⟨0, by omega⟩
  refine Relation.EqvGen.trans _ _ _ (deltaEquiv_of_dedges_eq ?_)
    (closureLink_comp_deltaEquiv_unknot ([] : BraidWord 1) c (Subsingleton.elim _ _))
  ext e
  constructor
  · rintro ⟨a, ha⟩
    obtain rfl : a = c := Fin.ext (by have := a.isLt; show a.val = 0; omega)
    exact ⟨(0 : Fin 1), ha⟩
  · rintro ⟨_, ha⟩
    exact ⟨c, ha⟩

/-- **The closure of a braid word is a connected sum of itself and the unknot.** -/
theorem isConnectedSum_unknot {k : ℕ} (w : BraidWord (k + 1)) :
    IsConnectedSum (closureLink w) (closureLink w) unknot :=
  (isConnectedSum_closureLink_one w).congr (Relation.EqvGen.refl _) (Relation.EqvGen.refl _)
    closureLink_one_deltaEquiv_unknot

end GeomBraid

end QOU.MathlibExt.PL
