import QOU.BraidsAndKnots.UnlinkingByCrossingChanges
import QOU.BraidsAndKnots.ConnectedSum.OneCrossingUnlink
import QOU.BraidsAndKnots.ConnectedSum.Unknot
import QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting

/-!
# The two-strand ladder: every item of the page

`two_strand_ladder_every_item` states all items of `prop:crossing-changes-on-two-strand-ladder`: the
length of the shortest chains between two rungs, the closures of the rungs, the classification of
braids up to crossing changes, the six words on three strands with their closures, and the unlinking
of every link.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting

open QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot QOU.Knot.BraidClosure
open QOU.BraidsAndKnots.UnknottingByCrossingChanges (Crossing close crossings_iff_perm_eq)
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open QOU.MathlibExt.Braid (BraidGroup)
open PolygonalLink GenBraid Relation

/-- A letter as a crossing of three strands. -/
def crossing3 : BraidLetter3 → BraidCrossing 3
  | .s0Pos => ⟨0, true⟩
  | .s0Neg => ⟨0, false⟩
  | .s1Pos => ⟨1, true⟩
  | .s1Neg => ⟨1, false⟩

/-- A word in the letters `σ₀^±`, `σ₁^±` as a braid word on three strands. -/
def word3 (w : List BraidLetter3) : BraidWord 3 := w.map crossing3

/-- The word `σ₀ⁿ` on two strands. Its closure is the torus link `T(2, n)`. -/
def twist2 (n : ℕ) : BraidWord 2 := List.replicate n ⟨0, true⟩

/-- The number of cycles of a permutation of three strands. -/
def cycles3 : StrandPerm3 → ℕ
  | .one => 3
  | .s0 => 2
  | .s1 => 2
  | .s010 => 2
  | .s01 => 1
  | .s10 => 1

theorem word3_repeatS0 : ∀ n, word3 (repeatS0 n) = inclW (twist2 n)
  | 0 => rfl
  | n + 1 => by
    change crossing3 .s0Pos :: word3 (repeatS0 n) = inclC _ :: inclW (twist2 n)
    rw [word3_repeatS0 n]; rfl

/-- The last strand of `σ₀ⁿ σ₁⁻¹` can be removed. -/
theorem closure_repeatS0 (n : ℕ) :
    DeltaEquiv (closureLink (word3 (repeatS0 n ++ [.s1Neg]))) (closureLink (twist2 n)) := by
  have h : word3 (repeatS0 n ++ [.s1Neg]) = stabW (twist2 n) false := by
    have : word3 (repeatS0 n ++ [.s1Neg]) = word3 (repeatS0 n) ++ word3 [.s1Neg] := List.map_append
    rw [this, word3_repeatS0]; rfl
  rw [h]
  exact deltaEquiv_closureLink_stabW _ _

/-- The closures of the six standard words are unlinks. -/
theorem closure_unlinkWord : ∀ p : StrandPerm3,
    DeltaEquiv (closureLink (word3 (unlinkWord p))) (closureLink ([] : BraidWord (cycles3 p)))
  | .one => .refl _
  | .s0 => deltaEquiv_unlink_of_one_crossing (k := 1) ⟨0, true⟩
  | .s1 => deltaEquiv_unlink_of_one_crossing (k := 1) ⟨1, true⟩
  | .s01 => (deltaEquiv_closureLink_stabW (twist2 1) true).trans _ _ _
      (deltaEquiv_unlink_of_one_crossing (k := 0) ⟨0, true⟩)
  | .s10 => ((deltaEquiv_closureLink_append_comm (word3 [.s1Pos]) (word3 [.s0Pos])).trans _ _ _
      (deltaEquiv_closureLink_stabW (twist2 1) true)).trans _ _ _
      (deltaEquiv_unlink_of_one_crossing (k := 0) ⟨0, true⟩)
  | .s010 => ((deltaEquiv_closureLink_append_comm (word3 [.s0Pos, .s1Pos]) (word3 [.s0Neg])).trans _ _ _
      (closureLink_rII [] (word3 [.s1Pos]) (⟨0, false⟩ : BraidCrossing 3))).trans _ _ _
      (deltaEquiv_unlink_of_one_crossing (k := 1) ⟨1, true⟩)

/-- **`prop:crossing-changes-on-two-strand-ladder`**, every item. -/
theorem two_strand_ladder_every_item :
    (∀ g h : ℕ, h ≤ g → ∀ w ∈ [torusLinkBraid, torusKnotBraid],
      BraidReachableIn BraidCrossingChangeModFree (g - h) (w g) (w h) ∧
        ∀ n : ℕ, (BraidReachableIn BraidCrossingChangeModFree n (w g) (w h) → g - h ≤ n) ∧
          (BraidReachableIn BraidCrossingChangeModFree n (w h) (w g) → g - h ≤ n)) ∧
    ((∀ g, DeltaEquiv (closureLink (word3 (torusKnotBraid g))) (closureLink (twist2 (2 * g + 1))) ∧
        DeltaEquiv (closureLink (word3 (torusLinkBraid g))) (closureLink (twist2 (2 * g)))) ∧
      DeltaEquiv (closureLink (word3 (torusKnotBraid 0))) unknot ∧
      DeltaEquiv (closureLink (word3 (torusLinkBraid 0))) (closureLink ([] : BraidWord 2))) ∧
    ((∀ (n : ℕ) (β γ : BraidGroup n),
        ReflTransGen Crossing β γ ↔ braidPerm n β = braidPerm n γ) ∧
      ∀ (n : ℕ) (β : BraidGroup n), ∃ γ : BraidGroup n, ReflTransGen Crossing β γ ∧
        linkOf (close γ) = ⟦closureLink ([] : BraidWord (linkOf (close β)).card)⟧) ∧
    ((∀ w : List BraidLetter3, ∃ n ≤ w.length + 1,
        CrossingChangesTo n w (unlinkWord (strandPerm w))) ∧
      ∀ p, DeltaEquiv (closureLink (word3 (unlinkWord p)))
        (closureLink ([] : BraidWord (cycles3 p)))) ∧
    ∀ L : PolygonalLink ℝ (Fin 3 → ℝ), 0 < L.k →
      ReflTransGen LinkClass.Crossing ⟦L⟧ ⟦closureLink ([] : BraidWord L.k)⟧ :=
  ⟨fun _ _ h => two_strand_ladder_distance h,
    ⟨⟨fun g => ⟨closure_repeatS0 (2 * g + 1), closure_repeatS0 (2 * g)⟩,
      ((closure_repeatS0 1).trans _ _ _
        (deltaEquiv_unlink_of_one_crossing (k := 0) ⟨0, true⟩)).trans _ _ _
        closureLink_one_deltaEquiv_unknot, closure_repeatS0 0⟩,
    ⟨fun _ => crossings_iff_perm_eq, fun _ => braid_reaches_unlink⟩,
    ⟨crossingChanges_reach_unlinkWord, closure_unlinkWord⟩, link_reaches_unlink⟩⟩

end QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting
