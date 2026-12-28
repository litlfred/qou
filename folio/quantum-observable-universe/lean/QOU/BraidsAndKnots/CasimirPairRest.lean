import QOU.BraidsAndKnots.CasimirPairShift
import QOU.BraidsAndKnots.TitsLift
import QOU.BraidsAndKnots.CasimirRest

/-!
# The Casimir residues without their weights and a product of weights

For operators `x_ab` with the relations of `𝔤𝔩_n`, the residues `x_ab x_ba + x_ba x_ab − (x_aa +
x_bb + c x_aa x_bb)` satisfy the infinitesimal braid relations. On the polynomials in a `k × n`
matrix, with `k c = 2`, they are twice the split Casimir of `𝔰𝔩_k`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §3.
-/

namespace QOU.BraidsAndKnots.CasimirFlatness

open KZHolonomy

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {n : ℕ}

/-- `x_aa + x_bb + c x_aa x_bb`. -/
def weightPair (c : R) (x : Fin n → Fin n → A) (a b : Fin n) : A :=
  x a a + x b b + c • (x a a * x b b)

/-- The Casimir residues without `weightPair`. -/
def casimirPairRest (c : R) (x : Fin n → Fin n → A) (a b : Fin n) : A :=
  casimirK x a b + -weightPair c x a b

theorem casimirPairRest_fourT {x : Fin n → Fin n → A} (hx : GLRelations x) (c : R) :
    General.FourT (casimirPairRest c x) := by
  have hd : ∀ a b, Commute (x a a) (x b b) := fun a b => by
    by_cases hab : a = b
    · rw [hab]
    · exact commute_of_ne hx hab (Ne.symm hab)
  have key : ∀ {z : A} a b, (∀ a, Commute z (x a a)) → Commute z (weightPair c x a b) :=
    fun a b hz => ((hz a).add_right (hz b)).add_right (((hz a).mul_right (hz b)).smul_right c)
  refine (casimirK_fourT hx).add_of_commute (fun a b => ?_)
    (fun a b d e => (key d e fun f => ((key a b fun g => hd f g).symm)).neg_left.neg_right)
    fun a b d e => ((key a b fun f => ?_).symm).neg_left
  · rw [weightPair, weightPair, (hd a b).eq, add_comm (x a a)]
  · refine Commute.symm ?_
    by_cases hde : d = e
    · subst hde; exact ((hd f d).mul_right (hd f d)).add_right ((hd f d).mul_right (hd f d))
    · exact diag_commute_casimirK hx f hde

end QOU.BraidsAndKnots.CasimirFlatness
