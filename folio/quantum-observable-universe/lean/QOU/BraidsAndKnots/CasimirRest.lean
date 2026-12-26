import QOU.BraidsAndKnots.CasimirMonodromyData

/-!
# The residues of the Casimir connection without their weights

`casimirRest_fourT`: let elements `x_{ab}` of a ring satisfy the relations of `𝔤𝔩_n`. The elements `x_ab x_ba + x_ba x_ab − x_aa − x_bb` satisfy the
infinitesimal braid relations.

*Proof.* The elements `x_cc` commute with each other and with the residues `x_ab x_ba + x_ba x_ab`, and those satisfy the relations. ∎
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.BraidsAndKnots.CasimirFlatness

variable {n : ℕ} {A : Type*} [Ring A]

/-- The Casimir residues without their weights. -/
def casimirRest (x : Fin n → Fin n → A) (a b : Fin n) : A := casimirK x a b + (-x a a + -x b b)

theorem casimirRest_fourT {x : Fin n → Fin n → A} (hx : GLRelations x) : General.FourT (casimirRest x) := by
  have hd : ∀ a b, Commute (x a a) (x b b) := fun a b => by
    rcases eq_or_ne a b with rfl | h
    · exact Commute.refl _
    · exact commute_of_ne hx h h.symm
  have hr : ∀ c a b, Commute (x c c) (casimirK x a b) := fun c a b => by
    rcases eq_or_ne a b with rfl | h
    · exact ((hd c a).mul_right (hd c a)).add_right ((hd c a).mul_right (hd c a))
    · exact diag_commute_casimirK hx c h
  have hw : ∀ a b c d, Commute (-x a a + -x b b) (casimirK x c d) := fun a b c d => (hr a c d).neg_left.add_left (hr b c d).neg_left
  have hww : ∀ a b c d, Commute (-x a a + -x b b) (-x c c + -x d d) := fun a b c d =>
    ((hd a c).neg_left.neg_right.add_right (hd a d).neg_left.neg_right).add_left ((hd b c).neg_left.neg_right.add_right (hd b d).neg_left.neg_right)
  have key : ∀ a b c d, Commute (casimirK x a b) (casimirK x c d) → Commute (casimirRest x a b) (casimirRest x c d) := fun a b c d h =>
    (h.add_right (hw c d a b).symm).add_left ((hw a b c d).add_right (hww a b c d))
  have hK := casimirK_fourT hx
  refine ⟨fun a b => by rw [casimirRest, casimirRest, hK.symm, add_comm (-x a a)], fun a b c d h1 h2 h3 h4 => key _ _ _ _ (hK.disj a b c d h1 h2 h3 h4),
    fun a b d h1 h2 h3 => ?_⟩
  rw [casimirRest, casimirRest, casimirRest, add_add_add_comm]
  exact ((hK.tri a b d h1 h2 h3).add_right ((hw a d a b).symm.add_right (hw b d a b).symm)).add_left
    (((hw a b a d).add_right (hw a b b d)).add_right ((hww a b a d).add_right (hww a b b d)))

/-- A ring homomorphism carries the relations of `𝔤𝔩_n` to the relations of `𝔤𝔩_n`. -/
theorem relations_map {B : Type*} [Ring B] (f : A →+* B) {x : Fin n → Fin n → A} (hx : GLRelations x) : GLRelations fun a b => f (x a b) := fun i j k l => by
  have h := congrArg f (hx i j k l)
  rw [map_sub, map_mul, map_mul, map_sub] at h
  rw [h]
  split_ifs <;> simp only [map_zero]

end KZHolonomy
