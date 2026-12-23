/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.OneCrossing
import QOU.BraidsAndKnots.ConnectedSum.Words

set_option autoImplicit false

/-!
# A braid word split along one shared strand closes to a connected sum

`closed_braid_connected_sum` collects the three statements of
`prop:closed-braid-connected-sum` for closed braids as polygonal links in `ℝ³`:

1. a word in the generators on the positions `0, …, k` followed by a word in the generators on the
   positions `k, …, k + b` closes to a connected sum of the closures of the two words;
2. the closure of one crossing of either sign on two strands is the unknot;
3. every link is a connected sum of itself and the unknot when it is a closed braid, and any
   connected sum of a link with the unknot is that link again.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure PolygonalLink

/-- **Closed braids and the connected sum.** -/
theorem closed_braid_connected_sum :
    (∀ {k b : ℕ} (w₁ : BraidWord (k + 1)) (w₂ : BraidWord (b + 1)),
      IsConnectedSum (closureLink (splitWord w₁ w₂)) (closureLink w₁) (closureLink w₂)) ∧
    (∀ b : Bool, DeltaEquiv (closureLink ([⟨0, b⟩] : BraidWord 2)) unknot) ∧
    (∀ {k : ℕ} (w : BraidWord (k + 1)),
      IsConnectedSum (closureLink w) (closureLink w) unknot) ∧
    (∀ L L₁ : PolygonalLink ℝ (Fin 3 → ℝ), IsConnectedSum L L₁ unknot → DeltaEquiv L L₁) :=
  ⟨fun w₁ w₂ => isConnectedSum_closureLink w₁ w₂, closureLink_one_crossing,
    fun w => isConnectedSum_unknot w, fun _ _ h => h.deltaEquiv_of_unknot⟩

end GeomBraid

end QOU.MathlibExt.PL
