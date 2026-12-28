import QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon
import QOU.BraidsAndKnots.GenBraid.LinkTypes
import QOU.BraidsAndKnots.LinkCarrierMarkovBridge
import QOU.BraidsAndKnots.UnknottingByCrossingChanges

/-!
# The three quotients of braids by the Markov moves are the link types in `ℝ³`

Links appear in the library as three quotients of braids by the Markov moves:

* `LinkCarrier.BraidClosure`, on the braid groups `Braid m`;
* `UnknottingByCrossingChanges.Link`, on the braid groups `BraidGroup n`, where every knot is
  reduced to the unknot by crossing changes;
* `ClosedBraidLink`, on `BraidGroup n` with the first move in the form `ab ~ ba`, where the
  connected sum is defined.

The isomorphism `libraryEquiv m : Braid m ≃* BraidGroup m`, `σᵢ ↦ σᵢ`, carries the moves of the
first onto the moves of the other two: it commutes with adding a strand, conjugation is
conjugation, and `(gbg⁻¹, b)` is the pair `(xy, yx)` for `x = gb`, `y = g⁻¹`. So it induces
bijections `closureEquivLink` and `closureEquivClosedBraid` that send the closure of `b` to the
closure of `libraryEquiv m b`. By Markov's and Alexander's theorems the first quotient is the set
of nonempty polygonal links in `ℝ³` up to isotopy (`GeomBraid.braidClosureEquiv`), hence so are the
other two (`linkEquivLinkTypes`, `closedBraidEquivLinkTypes`).

Refs: [birman1974] Theorem 2.3.
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

open QOU.MathlibExt.Braid (BraidGroup)
open QOU.MathlibExt QOU.MathlibExt.PL QOU.BraidsAndKnots
open CitedBorromeanConnectedSumAndCoendRibbon (ArtinMarkovMove ClosedBraidLink closureClass inclLeft)

/-- The two inclusions `B_{n+1} → B_{n+2}` of the library agree. -/
theorem inclLeft_one (n : ℕ) : inclLeft n 1 = MarkovMoveInvariance.incl n :=
  PresentedGroup.ext fun i =>
    (CitedBorromeanConnectedSumAndCoendRibbon.inclLeft_σ n 1 i).trans
      (MarkovMoveInvariance.incl_σ n i).symm

/-- **Links as in the crossing-change theorem**: the bijection sends the closure of `b` to the
closure of `libraryEquiv m b`. -/
def closureEquivLink : BraidClosure ≃ UnknottingByCrossingChanges.Link where
  toFun := Quot.lift (fun a => Quot.mk _ (anyBraidEquiv a)) fun a b h =>
    (Quot.sound ((markovStep_iff a b).1 h)).symm
  invFun := Quot.lift (fun x => close (anyBraidEquiv.symm x)) fun x y h =>
    (Quot.sound ((markovStep_iff _ _).2 (by simpa using h))).symm
  left_inv := by rintro ⟨a⟩; exact congrArg close (anyBraidEquiv.symm_apply_apply a)
  right_inv := by rintro ⟨x⟩; exact congrArg (Quot.mk _) (anyBraidEquiv.apply_symm_apply x)

@[simp] theorem closureEquivLink_close (a : AnyBraid) :
    closureEquivLink (close a) = UnknottingByCrossingChanges.close (libraryEquiv a.1 a.2) := rfl

theorem closureClass_eq_of_step {x y : Σ n, BraidGroup n}
    (h : MarkovMoveInvariance.MarkovStep x y) : closureClass x.1 x.2 = closureClass y.1 y.2 := by
  cases h with
  | conj n β γ => exact (CitedBorromeanConnectedSumAndCoendRibbon.closureClass_conj n γ β).symm
  | stab n β =>
    have := CitedBorromeanConnectedSumAndCoendRibbon.closureClass_stabPos n β
    rw [inclLeft_one] at this
    exact this.symm
  | stabInv n β =>
    have := CitedBorromeanConnectedSumAndCoendRibbon.closureClass_stabNeg n β
    rw [inclLeft_one] at this
    exact this.symm

theorem close_eq_of_move {x y : Σ n, BraidGroup n} (h : ArtinMarkovMove x y) :
    UnknottingByCrossingChanges.close x.2 = UnknottingByCrossingChanges.close y.2 := by
  cases h with
  | conj n a b =>
    have := UnknottingByCrossingChanges.close_conj (b * a) a
    rwa [← mul_assoc, mul_inv_cancel_right] at this
  | stabPos n β =>
    rw [inclLeft_one]
    exact Quot.sound (MarkovMoveInvariance.MarkovStep.stab n β)
  | stabNeg n β =>
    rw [inclLeft_one]
    exact Quot.sound (MarkovMoveInvariance.MarkovStep.stabInv n β)

/-- The two library forms of the moves generate the same identifications. -/
def linkEquivClosedBraid : UnknottingByCrossingChanges.Link ≃ ClosedBraidLink where
  toFun := Quot.lift (fun x => closureClass x.1 x.2) fun _ _ h => closureClass_eq_of_step h
  invFun := Quot.lift (fun x => UnknottingByCrossingChanges.close x.2) fun _ _ h =>
    close_eq_of_move h
  left_inv := by rintro ⟨x⟩; rfl
  right_inv := by rintro ⟨x⟩; rfl

@[simp] theorem linkEquivClosedBraid_close {n : ℕ} (β : BraidGroup n) :
    linkEquivClosedBraid (UnknottingByCrossingChanges.close β) = closureClass n β := rfl

/-- **Links as in the connected-sum theorem**: the bijection sends the closure of `b` to the
closure of `libraryEquiv m b`. -/
def closureEquivClosedBraid : BraidClosure ≃ ClosedBraidLink :=
  closureEquivLink.trans linkEquivClosedBraid

@[simp] theorem closureEquivClosedBraid_close (a : AnyBraid) :
    closureEquivClosedBraid (close a) = closureClass a.1 (libraryEquiv a.1 a.2) := by
  rw [closureEquivClosedBraid, Equiv.trans_apply, closureEquivLink_close,
    linkEquivClosedBraid_close]

/-- The links of the crossing-change theorem are the nonempty polygonal links in `ℝ³`. -/
noncomputable def linkEquivLinkTypes :
    UnknottingByCrossingChanges.Link ≃ GeomBraid.linkTypes.carrier :=
  closureEquivLink.symm.trans GeomBraid.braidClosureEquiv

/-- The links of the connected-sum theorem are the nonempty polygonal links in `ℝ³`. -/
noncomputable def closedBraidEquivLinkTypes : ClosedBraidLink ≃ GeomBraid.linkTypes.carrier :=
  closureEquivClosedBraid.symm.trans GeomBraid.braidClosureEquiv

end QOU.LinkCarrier
