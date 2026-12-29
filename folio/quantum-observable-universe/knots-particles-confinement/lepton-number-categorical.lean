import Mathlib.Algebra.BigOperators.Group.Multiset.Basic
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# QOU.Archimedean.LeptonNumber — lepton number as a sum over the particles present

A state is a finite collection of particles, a multiset. Each particle carries a lepton charge:
`+1` for a lepton (`def:lepton`, items 1 and 2), `-1` for the antiparticle of a lepton, and `0`
for every other particle. The lepton number of a state is the sum of the lepton charges of the
particles present (owner card 2026-12-29, option "Sum over the particles").

The number depends only on the state. It does not depend on the sequence of moves that produced
the state, nor on a normal form or a basis. The earlier definition counted the smoothings along
a chosen sequence, and that count changes when a crossing is changed and changed back.

What is proved here, with no hypothesis about which particles are leptons:

* `leptonNumber_add` — the lepton number of two states taken together is the sum;
* `leptonCharge_bar` — the antiparticle has the opposite lepton charge;
* `leptonNumber_emit` — emitting one lepton and one antilepton, of any two kinds, leaves the
  lepton number unchanged (a beta-decay smoothing: `e⁻` with `ν̄_e`, or `e⁺` with `ν_e`);
* `leptonNumber_path` — along any sequence of states whose steps each keep the lepton number,
  the first and last states have the same lepton number.

LaTeX label: `def:lepton-number-categorical`

## References
- [leitner2026] §6/lepton-number-categorical
-/

namespace QOU.Archimedean

/-- A particle, as lepton number sees it: a lepton of kind `l`, the antiparticle of a lepton of
kind `l`, or another particle `h`. `Λ` is the type of lepton kinds (`def:lepton`: three charged
leptons and the neutrino); `H` is the type of every other particle. -/
inductive Particle (Λ H : Type*)
  | lepton (l : Λ)
  | antilepton (l : Λ)
  | other (h : H)

namespace Particle

variable {Λ H : Type*}

/-- The antiparticle (`def:antiparticle`): it exchanges leptons with antileptons and acts on the
other particles by a given map `barH`. -/
def bar (barH : H → H) : Particle Λ H → Particle Λ H
  | lepton l => antilepton l
  | antilepton l => lepton l
  | other h => other (barH h)

/-- The lepton charge of one particle: `+1`, `-1` or `0`. -/
def leptonCharge : Particle Λ H → ℤ
  | lepton _ => 1
  | antilepton _ => -1
  | other _ => 0

/-- The antiparticle has the opposite lepton charge. -/
theorem leptonCharge_bar (barH : H → H) (p : Particle Λ H) :
    leptonCharge (bar barH p) = -leptonCharge p := by
  cases p <;> simp [bar, leptonCharge]

/-- The antiparticle map is an involution when `barH` is. -/
theorem bar_bar (barH : H → H) (hH : ∀ h, barH (barH h) = h) (p : Particle Λ H) :
    bar barH (bar barH p) = p := by
  cases p <;> simp [bar, hH]

end Particle

open Particle

variable {Λ H : Type*}

/-- **Lepton number** of a state: the sum of the lepton charges of the particles present. -/
def LeptonNumber (S : Multiset (Particle Λ H)) : ℤ :=
  (S.map leptonCharge).sum

/-- The empty state has lepton number `0`. -/
@[simp] theorem leptonNumber_zero : LeptonNumber (0 : Multiset (Particle Λ H)) = 0 := by
  simp [LeptonNumber]

/-- One particle more adds its lepton charge. -/
@[simp] theorem leptonNumber_cons (p : Particle Λ H) (S : Multiset (Particle Λ H)) :
    LeptonNumber (p ::ₘ S) = leptonCharge p + LeptonNumber S := by
  simp [LeptonNumber]

/-- A state of one particle has that particle's lepton charge. -/
@[simp] theorem leptonNumber_singleton (p : Particle Λ H) :
    LeptonNumber ({p} : Multiset (Particle Λ H)) = leptonCharge p := by
  simp [LeptonNumber]

/-- Lepton number is additive: two states taken together have the sum of their lepton numbers. -/
theorem leptonNumber_add (S T : Multiset (Particle Λ H)) :
    LeptonNumber (S + T) = LeptonNumber S + LeptonNumber T := by
  simp [LeptonNumber, Multiset.map_add, Multiset.sum_add]

/-- A state with no lepton and no antilepton has lepton number `0`. -/
theorem leptonNumber_of_others (S : Multiset H) :
    LeptonNumber (S.map (Particle.other (Λ := Λ))) = 0 := by
  induction S using Multiset.induction_on with
  | empty => simp
  | cons h S ih => simp [Multiset.map_cons, leptonCharge, ih]

/-- The antiparticle of a state has the opposite lepton number. -/
theorem leptonNumber_bar (barH : H → H) (S : Multiset (Particle Λ H)) :
    LeptonNumber (S.map (bar barH)) = -LeptonNumber S := by
  induction S using Multiset.induction_on with
  | empty => simp
  | cons p S ih => simp [Multiset.map_cons, leptonCharge_bar, ih]; ring

/-- **Emission of a lepton and an antilepton keeps lepton number.** Adding one lepton of kind `l`
and one antilepton of kind `l'` to a state leaves its lepton number unchanged. The two kinds need
not agree: in beta decay the electron comes with the electron antineutrino. -/
theorem leptonNumber_emit (S : Multiset (Particle Λ H)) (l l' : Λ) :
    LeptonNumber (lepton l ::ₘ antilepton l' ::ₘ S) = LeptonNumber S := by
  simp [leptonCharge]

/-- **Beta decay keeps lepton number.** A step that replaces the hadrons `A` by the hadrons `B`
and emits one lepton and one antilepton, in a state with the further particles `S`, has the same
lepton number before and after. -/
theorem leptonNumber_beta (S : Multiset (Particle Λ H)) (A B : Multiset H) (l l' : Λ) :
    LeptonNumber (S + B.map Particle.other + (lepton l ::ₘ antilepton l' ::ₘ 0)) =
      LeptonNumber (S + A.map Particle.other) := by
  rw [leptonNumber_add, leptonNumber_add, leptonNumber_add, leptonNumber_of_others,
    leptonNumber_of_others]
  simp [leptonCharge]

/-- **The value does not depend on the path.** Let `state 0, state 1, …, state n` be a sequence of
states in which every step keeps the lepton number. Then the first and the last state have the
same lepton number. -/
theorem leptonNumber_path (state : ℕ → Multiset (Particle Λ H)) (n : ℕ)
    (step : ∀ i < n, LeptonNumber (state i) = LeptonNumber (state (i + 1))) :
    LeptonNumber (state 0) = LeptonNumber (state n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [ih (fun i hi => step i (Nat.lt_succ_of_lt hi)), step n (Nat.lt_succ_self n)]

end QOU.Archimedean
