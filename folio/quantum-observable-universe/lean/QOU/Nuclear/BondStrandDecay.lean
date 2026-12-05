/-
# A γγ bond decays as a power of the PAIR factor (conditional on per-strand decay)

`qou-jn4w`, the nuclear surface thickness. Folding the production nucleus with a
bond of range `λ̄_π` gives an edge about 1.6× too soft; range `λ̄_π / 2` gives
the observed one. This file isolates what the corpus already fixes and what it
does not.

* **Fixed (sorry-free, imported):** every γγ-produced word has even length
  (`gammaGamma_length_even`). A bond between two nucleons built by pair
  production carries an even number of crossing strands.
* **Not fixed — the class below, no instance:** `StrandDecayMultiplies` says a
  bond word's amplitude is the per-strand decay factor `E` raised to the number
  of crossing letters. Read archimedeanly, `E = exp(-r/λ̄_π)`; nothing here uses
  that reading, and no measured value enters.

Given the class, `amp_gammaGamma_eq_pairPow` shows every γγ bond amplitude is a
power of the pair factor `E²`, and `amp_gammaGamma_le_pair` that a nonempty one
is at most `E²`. Archimedeanly, `E² = exp(-r/(λ̄_π/2))`: the leading bond range is
`λ̄_π / 2`. The result is Conditional on the class, never Derived.
-/
import Mathlib.Tactic
import QOU.Nuclear.GammaGammaSelectedDeltaVanishes

namespace QOU.Nuclear.BondStrandDecay

open QOU.Mass.GammaGammaWordSelection

/-- **Open dictionary (conjecture carrier, no instance).** A bond word's
amplitude is the per-strand decay factor `E` to the power of its crossing
count, with `0 ≤ E ≤ 1`. -/
class StrandDecayMultiplies {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]
    (amp : Word → R) (E : R) : Prop where
  decay_nonneg : 0 ≤ E
  decay_le_one : E ≤ 1
  amp_eq : ∀ w : Word, amp w = E ^ w.length

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Every γγ bond amplitude is a power of the pair factor `E²`. -/
theorem amp_gammaGamma_eq_pairPow (amp : Word → R) (E : R) [StrandDecayMultiplies amp E]
    {w : Word} (h : GammaGammaWord w) : amp w = (E ^ 2) ^ (w.length / 2) := by
  obtain ⟨k, hk⟩ := QOU.QBeta.GammaGammaDelta.gammaGamma_length_even h
  rw [StrandDecayMultiplies.amp_eq (amp := amp) (E := E) w, hk, ← pow_mul]
  congr 1
  omega

/-- A nonempty γγ bond is at most the pair factor `E²`: the bond is never
weaker-decaying than two strands. -/
theorem amp_gammaGamma_le_pair (amp : Word → R) (E : R) [StrandDecayMultiplies amp E]
    {w : Word} (h : GammaGammaWord w) (hne : w ≠ []) : amp w ≤ E ^ 2 := by
  have h0 := StrandDecayMultiplies.decay_nonneg (amp := amp) (E := E)
  have h1 := StrandDecayMultiplies.decay_le_one (amp := amp) (E := E)
  obtain ⟨k, hk⟩ := QOU.QBeta.GammaGammaDelta.gammaGamma_length_even h
  have hk1 : 1 ≤ k := by
    rcases Nat.eq_zero_or_pos k with rfl | hpos
    · exact absurd (List.eq_nil_of_length_eq_zero (by simpa using hk)) hne
    · exact hpos
  rw [StrandDecayMultiplies.amp_eq (amp := amp) (E := E) w, hk]
  calc E ^ (2 * k) ≤ E ^ 2 := pow_le_pow_of_le_one h0 h1 (by omega)
    _ = E ^ 2 := rfl

/-- The one-letter bond that the class would otherwise allow, `E¹`, is never a
γγ bond: odd length is excluded by parity. -/
theorem single_strand_not_gammaGamma (c : Crossing) : ¬ GammaGammaWord [c] :=
  QOU.QBeta.GammaGammaDelta.not_gammaGamma_of_odd_length (by simp)

end QOU.Nuclear.BondStrandDecay
