/-
# Framing repairs the three-strand failure: the charge is the linking number

A braid closure's crossings split into crossings between two different components and
self-crossings of one component. The writhe `e` (the exponent sum, which a B_n character reads)
is `2·lk + (self-writhe)`, and the self-writhe is the blackboard framing. A Markov stabilisation
`β ↦ β σ_n^{±1}` adds one crossing between the new strand and the strand it joins, which closes into
one component: it is always a self-crossing. So the character minus `u · (self-writhe)`, i.e.
`u · (sum of signs of inter-component crossings) = 2u · lk`, is unchanged by stabilisation, and it is
a link invariant (conjugation does not change the crossings).

On the rung word `σ₀^{2k}` every crossing is inter-component: the corrected charge is `2k u`, the
two-strand character. On the lepton word `σ₁^{2k} σ₂^{-1}` the `σ₂^{-1}` crossing is a self-crossing:
the corrected charge is again `2k u`. So the bridge holds for the framing-corrected charge on both.
-/
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.FramedLinkingCharge

/-- A crossing: its sign and whether it joins two different components. -/
structure Crossing where
  sign : ℤ
  inter : Bool

/-- The character reading: `u` times the exponent sum (the writhe). -/
def character (u : ZMod 5) (l : List Crossing) : ZMod 5 := u * ((l.map (·.sign)).sum : ℤ)

/-- The self-writhe (blackboard framing): the signs of self-crossings. -/
def selfWrithe (l : List Crossing) : ℤ := ((l.filter (fun c => !c.inter)).map (·.sign)).sum

/-- The framing-corrected charge: `u` times the signs of inter-component crossings (= 2u·lk). -/
def corrected (u : ZMod 5) (l : List Crossing) : ZMod 5 :=
  u * (((l.filter (·.inter)).map (·.sign)).sum : ℤ)

/-- **Character = corrected + u · framing.** -/
theorem character_eq (u : ZMod 5) (l : List Crossing) :
    character u l = corrected u l + u * (selfWrithe l : ZMod 5) := by
  induction l with
  | nil => simp [character, corrected, selfWrithe]
  | cons c l ih =>
    simp only [character, corrected, selfWrithe] at ih ⊢
    cases hc : c.inter <;> simp [hc] <;> rw [mul_add, ih] <;> ring

/-- A Markov stabilisation adds one self-crossing of sign `s = ±1`. -/
def stabilise (l : List Crossing) (s : ℤ) : List Crossing := l ++ [⟨s, false⟩]

/-- **The corrected charge is unchanged by stabilisation.** -/
theorem corrected_stabilise (u : ZMod 5) (l : List Crossing) (s : ℤ) :
    corrected u (stabilise l s) = corrected u l := by
  simp [corrected, stabilise, List.filter_append]

/-- **The bare character is not**: it moves by `u · s`. -/
theorem character_stabilise (u : ZMod 5) (l : List Crossing) (s : ℤ) :
    character u (stabilise l s) = character u l + u * (s : ZMod 5) := by
  simp [character, stabilise]; ring

/-- The rung word `σ₀^{2k}`: `2k` positive inter-component crossings. -/
def rung (k : ℕ) : List Crossing := List.replicate (2 * k) ⟨1, true⟩

/-- The lepton word `σ₁^{2k} σ₂^{-1}`: the rung plus one negative self-crossing. -/
def lepton (k : ℕ) : List Crossing := stabilise (rung k) (-1)

theorem corrected_rung (u : ZMod 5) (k : ℕ) : corrected u (rung k) = u * (2 * k : ZMod 5) := by
  simp [corrected, rung]

theorem corrected_lepton (u : ZMod 5) (k : ℕ) :
    corrected u (lepton k) = corrected u (rung k) := corrected_stabilise u _ _

/-- **The corrected charge satisfies the bridge on the lepton words.** -/
theorem corrected_lepton_additive (u : ZMod 5) (k : ℕ) :
    corrected u (lepton k) = corrected u (lepton 1) * (k : ZMod 5) := by
  rw [corrected_lepton, corrected_lepton, corrected_rung, corrected_rung]; push_cast; ring

end QOU.StandardModel.FramedLinkingCharge
