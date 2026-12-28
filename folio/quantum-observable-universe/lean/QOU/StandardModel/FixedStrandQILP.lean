import QOU.StandardModel.Particles.Words
import Mathlib.Data.Prod.Lex

/-!
# The q-ILP on a fixed number of strands

`def:fixed-strand-q-ilp`: `n` particle strands and `p` strand–antistrand pairs. A strand and an antistrand each count
`+1`, so every state has `n + 2 p` strands. A pair is inactive when it is in the singlet, active otherwise.

* `totalStrands`, `State`, `cost`: the data, and the cost (crossings, then active pairs, then action).
* `exists_pairs_iff`: a process with `a` strands in and `b` out is possible with enough pairs exactly when `a` and `b`
  have the same parity.
* `beta_decay`, `pion_decay`, `w_decay`, `muon_decay`: the count with a neutrino of one strand.
* `two_strand_neutrino_fails`: with a neutrino of two strands the count fails for beta, pion and W decay.

That the number of strands is conserved, and that the neutrino is one strand, are choices of the model. This file only
counts. It does not say that a process happens.
-/

namespace QOU.StandardModel.FixedStrandQILP

open QOU.StandardModel.Particles QOU.BraidKnot QOU.Knot.BraidClosure

/-- The number of strands: a strand and an antistrand each count `+1`. -/
def totalStrands (n p : ℕ) : ℕ := n + 2 * p

/-- A state on `n` particle strands and `p` pairs: a braid word on all the strands, and the set of active pairs. -/
structure State (n p : ℕ) where
  /-- The braid word on all `n + 2 p` strands. -/
  word : BraidWord (totalStrands n p)
  /-- The pairs that are not in the singlet at the end. -/
  active : Finset (Fin p)

/-- The cost: crossings first, then the number of active pairs, then the action `S`. -/
def cost {n p : ℕ} {R : Type*} (S : State n p → R) (s : State n p) : ℕ ×ₗ ℕ ×ₗ R :=
  toLex (s.word.length, toLex (s.active.card, S s))

/-- There are never more active pairs than pairs. -/
theorem active_le {n p : ℕ} (s : State n p) : s.active.card ≤ p := by
  simpa using Finset.card_le_univ s.active

/-- **Pairs repair the count exactly when the parity agrees.** -/
theorem exists_pairs_iff (a b : ℕ) : (∃ p p', totalStrands a p = totalStrands b p') ↔ a % 2 = b % 2 := by
  unfold totalStrands
  constructor
  · rintro ⟨p, p', h⟩; omega
  · intro h
    rcases le_total a b with hab | hab
    · exact ⟨(b - a) / 2, 0, by omega⟩
    · exact ⟨0, (a - b) / 2, by omega⟩

/-- The coarse strand count of a lepton: three for a charged lepton, one for the neutrino. The word of the neutrino in
`Particles.Words` is a two-strand diagram of the same framed unknot. -/
def leptonCount : Lepton → ℕ
  | .charged _ => 3
  | .neutrino => 1

/-- `n → p e ν̄`: the neutron and two pairs. -/
theorem beta_decay (g : Fin 3) :
    totalStrands 3 2 = 3 + leptonCount (.charged g) + leptonCount .neutrino := rfl

/-- `π → ℓ ν`: the pion and one pair. -/
theorem pion_decay (g : Fin 3) : totalStrands 2 1 = leptonCount (.charged g) + leptonCount .neutrino := rfl

/-- `W → ℓ ν`: the W, one strand and one antistrand, and one pair. -/
theorem w_decay (g : Fin 3) : totalStrands 2 1 = leptonCount (.charged g) + leptonCount .neutrino := rfl

/-- `μ → e ν ν̄`: the muon and one pair. -/
theorem muon_decay (g g' : Fin 3) :
    totalStrands (leptonCount (.charged g)) 1 =
      leptonCount (.charged g') + leptonCount .neutrino + leptonCount .neutrino := rfl

/-- With a neutrino of two strands no number of pairs repairs beta decay, or the decay of the pion and the W. -/
theorem two_strand_neutrino_fails :
    (¬ ∃ p p', totalStrands 3 p = totalStrands (3 + 3 + 2) p') ∧
    (¬ ∃ p p', totalStrands 2 p = totalStrands (3 + 2) p') := by
  constructor <;> rw [exists_pairs_iff] <;> decide

end QOU.StandardModel.FixedStrandQILP
