/-!
# Two reductions of named choices (N4 and half of N24)

Neither statement uses a measured value. Both are finite arguments on the structure the
register already names.

* **N4, nucleon quark typing, given the charges of N9, N37 and N42.** A quark is an unknot
  strand carrying a weight of the rank-two fibre `V` (N9). With the hypercharge of N37 and N42
  (`Y = 1/3`, `Q = T₃ + Y/2`) the up weight has charge `2/3` and the down weight `-1/3`. Counted in
  thirds they are `2` and `-1`. A three-quark baryon with `nu` up strands and `nd` down strands has
  charge `2 nu - nd` thirds. The proton and the neutron are the baryons of charge `+1` and `0`,
  which is what the names mean in the model. Then the multiset of weights is forced: `uud` and
  `udd`. The typing is therefore not a further choice. What stays a choice is the word (N3) and the
  hypercharge inputs (N37, N42), on which the charges rest.
  Scope: the *multiset* of weights. Which strand of the Borromean word carries the down weight is
  not decided here.

* **N24, the subtracted vacuum form, given piece-locality N18.** If the mass is additive under
  split union and the unknot is a unit that absorbs itself (`U ⊔ U = U`), the unknot has mass `0`.
  So an unsubtracted slot form, which gives the unknot a nonzero mass, is excluded by N18. What
  N18 does not decide is the overall sign of the subtracted form; that remains in N24.
-/

namespace QOU.StandardModel.NamedChoiceReductions

/-- Charge of a quark strand in thirds of the unit charge: up `+2`, down `-1`. -/
def quarkChargeThirds (isUp : Bool) : Int := if isUp then 2 else -1

/-- Charge in thirds of a baryon with `nu` up strands and `nd` down strands. -/
def baryonChargeThirds (nu nd : Nat) : Int := 2 * (nu : Int) - (nd : Int)

/-- The charge of a baryon is the sum of its strand charges. -/
theorem baryonChargeThirds_eq_sum (nu nd : Nat) :
    baryonChargeThirds nu nd
      = (nu : Int) * quarkChargeThirds true + (nd : Int) * quarkChargeThirds false := by
  simp [baryonChargeThirds, quarkChargeThirds]
  omega

/-- A three-strand baryon of charge `+1` (three thirds) has two up strands and one down strand. -/
theorem proton_typing {nu nd : Nat} (hB : nu + nd = 3)
    (hQ : baryonChargeThirds nu nd = 3) : nu = 2 ∧ nd = 1 := by
  unfold baryonChargeThirds at hQ
  omega

/-- A three-strand baryon of charge `0` has one up strand and two down strands. -/
theorem neutron_typing {nu nd : Nat} (hB : nu + nd = 3)
    (hQ : baryonChargeThirds nu nd = 0) : nu = 1 ∧ nd = 2 := by
  unfold baryonChargeThirds at hQ
  omega

/-- The three-strand baryons have charges `-1, 0, +1, +2` in units of the elementary charge,
and no other. So `+1` and `0` single out the proton and neutron typings. -/
theorem baryon_charge_values {nu nd : Nat} (hB : nu + nd = 3) :
    baryonChargeThirds nu nd = -3 ∨ baryonChargeThirds nu nd = 0 ∨
    baryonChargeThirds nu nd = 3 ∨ baryonChargeThirds nu nd = 6 := by
  unfold baryonChargeThirds
  omega

/-- Piece-locality (N18) in the form used by the vacuum argument: the mass `M` is additive under
the split union `⊔`, and the unknot `u` absorbs itself. -/
structure PieceLocal {L : Type} (union : L → L → L) (M : L → Int) (u : L) : Prop where
  add : ∀ a b, M (union a b) = M a + M b
  unit_absorbs : union u u = u

/-- Under piece-locality the unknot has mass `0`. -/
theorem unknot_mass_zero {L : Type} {union : L → L → L} {M : L → Int} {u : L}
    (h : PieceLocal union M u) : M u = 0 := by
  have h1 := h.add u u
  rw [h.unit_absorbs] at h1
  omega

end QOU.StandardModel.NamedChoiceReductions
