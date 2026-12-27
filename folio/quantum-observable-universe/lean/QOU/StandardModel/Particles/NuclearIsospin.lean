import QOU.StandardModel.Particles.Composites

set_option autoImplicit false

/-!
# `QOU.StandardModel.Particles.NuclearIsospin` — nuclear isospin beside weak isospin

`def:nuclear-isospin`: the up and the down quark are the two weights `I₃ = ±1/2` of a module `F`
kept distinct from the weak doublet `V`. A left-handed quark has `T₃ = I₃`; a right-handed quark
has `T₃ = 0` and keeps its `I₃`. The charge `Q = I₃ + B/2` with `B = 1/3` is the electroweak
charge `T₃ + Y` for both handednesses.

All values are integers: weights are doubled, charge and hypercharge are taken six times. That `F`
is a separate label is a choice of the model (named choice N71). Nothing here derives it, and
nothing here says how `F` crosses.
-/

namespace QOU.StandardModel.Particles.NuclearIsospin

/-- The handedness of a quark. -/
inductive Hand
  | left
  | right
  deriving DecidableEq

/-- **Up or down quark** with a handedness: a weight of `F` (`true` for up, `false` for down). -/
structure LightQuark where
  /-- `true` for the weight `I₃ = +1/2` (up), `false` for `I₃ = -1/2` (down). -/
  up : Bool
  /-- The handedness. -/
  hand : Hand
  deriving DecidableEq

namespace LightQuark

/-- Twice the nuclear isospin, `2I₃`. It does not depend on the handedness. -/
def twoI3 (x : LightQuark) : ℤ := if x.up then 1 else -1

/-- Twice the weak isospin, `2T₃`: the weight `2I₃` on a left-handed quark, `0` on a right-handed
one. -/
def twoT3 (x : LightQuark) : ℤ :=
  match x.hand with
  | .left => x.twoI3
  | .right => 0

/-- Six times the weak hypercharge `Y`: `Y = 1/6` on the left-handed doublet, `2/3` on the
right-handed up quark and `-1/3` on the right-handed down quark. -/
def sixY (x : LightQuark) : ℤ :=
  match x.hand with
  | .left => 1
  | .right => if x.up then 4 else -2

/-- Six times the charge `Q = I₃ + B/2`, with `B = 1/3`. -/
def sixQ (x : LightQuark) : ℤ := 3 * x.twoI3 + 1

/-- `Q = I₃ + B/2` is the electroweak charge `T₃ + Y`, for both handednesses. -/
theorem sixQ_eq_electroweak (x : LightQuark) : x.sixQ = 3 * x.twoT3 + x.sixY := by
  rcases x with ⟨_ | _, _ | _⟩ <;> rfl

/-- `T₃ + B/2` is the charge exactly for the left-handed quarks. So the charge formula with `B`
needs `I₃`, not `T₃`, on a right-handed quark. -/
theorem sixQ_eq_twoT3_iff (x : LightQuark) : x.sixQ = 3 * x.twoT3 + 1 ↔ x.hand = .left := by
  rcases x with ⟨_ | _, _ | _⟩ <;> decide

/-- Two left-handed quarks whose weak weights differ by one step (`2T₃` by `2`) have nuclear
isospins that differ by the same step. -/
theorem twoI3_sub_of_left (x y : LightQuark) (hx : x.hand = .left) (hy : y.hand = .left) :
    x.twoI3 - y.twoI3 = x.twoT3 - y.twoT3 := by
  simp [twoT3, hx, hy]

/-- The weights of `F` on the up and the down quark are the strand weights of the Borromean
content. -/
theorem twoI3_eq_weight (h : Hand) :
    (LightQuark.mk true h).twoI3 = upQuark.weight ∧
      (LightQuark.mk false h).twoI3 = downQuark.weight := ⟨rfl, rfl⟩

end LightQuark

end QOU.StandardModel.Particles.NuclearIsospin
