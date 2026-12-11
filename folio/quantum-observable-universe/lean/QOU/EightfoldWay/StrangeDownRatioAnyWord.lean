import QOU.MassTheory.CategoricalMassAtOne
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum.Prime

/-!
# No single braid word gives the strange/down ratio `2[3][4] − 1`

The γγ and GMOR routes for `m_K²/m_π² = [3][4]` reduce to the quark-scale condition
`μ_s/μ_d = 2[3][4] − 1`, whose value at `q = 1` is `2·3·4 − 1 = 23`
(`MesonGammaGammaRatioEquivalence`, `StrangeDownRatioFromGenerationWords`).

`StrangeDownRatioFromGenerationWords` closed the reading in which the quark word part descends
from the lepton links `T(2,2k)`. Here the word is arbitrary: any braid word on any number of
strands. By `CategoricalMassAtOne.mass_at_one`, the framed trace of `def:mass-identity` takes the
value `2^c` at `q = 1`, where `c` is the number of closure components. So the ratio of two word
masses at `q = 1` is a power of two, and `23` is not one.

The same holds with colour: a trace over `Fin 2` strands and `Fin 3` colours gives `2^a 3^b` at
`q = 1`, and the prime `23` divides no such number. A weight `q^k` is `1` at `q = 1`, and a jet
weight `(q − 1)^(j+1)` is `0` there, so neither repairs it. Only the value at `q = 1` is used; no
measured number enters.

Scope (a): no single word under the trace mass gives the ratio. What is left is a quark that is a
linear combination of words (as the photon is), or a different mass functional.
-/

namespace QOU.EightfoldWay.StrangeDownRatioAnyWord

open QOU.MassTheory.CategoricalMassAtOne

/-- `23` divides no number `2^a 3^b`. -/
theorem twentythree_not_dvd (a b : ℕ) : ¬ 23 ∣ 2 ^ a * 3 ^ b := by
  have hp : Nat.Prime 23 := by norm_num
  intro h
  rcases (Nat.Prime.dvd_mul hp).mp h with h | h
  · have := Nat.le_of_dvd (by norm_num) (hp.dvd_of_dvd_pow h); omega
  · have := Nat.le_of_dvd (by norm_num) (hp.dvd_of_dvd_pow h); omega

/-- **Colour-weighted counts:** `2^a 3^b ≠ 23 · 2^c 3^d`. -/
theorem colour_counts_ne_target (a b c d : ℕ) : 2 ^ a * 3 ^ b ≠ 23 * (2 ^ c * 3 ^ d) := by
  intro h
  exact twentythree_not_dvd a b ⟨_, h⟩

/-- **Powers of two:** `2^a ≠ 23 · 2^c`. -/
theorem pow_two_ne_target (a c : ℕ) : (2 : ℚ) ^ a ≠ 23 * 2 ^ c := by
  intro h
  have h2 : ((2 ^ a : ℕ) : ℚ) = ((23 * 2 ^ c : ℕ) : ℚ) := by push_cast; exact h
  have h' : (2 ^ a * 3 ^ 0 : ℕ) = 23 * (2 ^ c * 3 ^ 0) := by
    simpa using (Nat.cast_injective h2)
  exact colour_counts_ne_target a 0 c 0 h'

/-- **No ratio of word masses is `2[3][4] − 1` at `q = 1`.** For braid words with permutations
`π` (on `n` strands) and `π'` (on `m` strands), the trace masses at `q = 1` never stand in ratio
`23`. -/
theorem word_mass_ratio_ne_target {n m : ℕ} (π : Equiv.Perm (Fin n))
    (π' : Equiv.Perm (Fin m)) :
    (2 : ℚ) ^ n * ((Nat.card (FixedColouring π) : ℚ) / 2 ^ n)
      ≠ 23 * ((2 : ℚ) ^ m * ((Nat.card (FixedColouring π') : ℚ) / 2 ^ m)) := by
  rw [mass_at_one, mass_at_one]
  exact pow_two_ne_target _ _

/-- A jet weight `(q − 1)^(j+1)` on the strange side vanishes at `q = 1`, so it cannot match. -/
theorem jet_up_ne_target {m : ℕ} (j : ℕ) (x : ℚ) (π' : Equiv.Perm (Fin m)) :
    ((1 : ℚ) - 1) ^ (j + 1) * x
      ≠ 23 * ((2 : ℚ) ^ m * ((Nat.card (FixedColouring π') : ℚ) / 2 ^ m)) := by
  rw [mass_at_one, sub_self, zero_pow (Nat.succ_ne_zero j), zero_mul]
  positivity

/-- A jet weight `(q − 1)^(j+1)` on the down side vanishes at `q = 1`, so it cannot match. -/
theorem jet_down_ne_target {n : ℕ} (j : ℕ) (x : ℚ) (π : Equiv.Perm (Fin n)) :
    (2 : ℚ) ^ n * ((Nat.card (FixedColouring π) : ℚ) / 2 ^ n)
      ≠ 23 * (((1 : ℚ) - 1) ^ (j + 1) * x) := by
  rw [mass_at_one, sub_self, zero_pow (Nat.succ_ne_zero j), zero_mul, mul_zero]
  positivity

end QOU.EightfoldWay.StrangeDownRatioAnyWord
