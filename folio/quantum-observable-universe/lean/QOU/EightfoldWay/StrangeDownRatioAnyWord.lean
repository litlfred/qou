import QOU.MassTheory.CategoricalMassAtOne
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum.Prime
import QOU.EightfoldWay.StrangeDownRatioFromGenerationWords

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

/-! ## Coloured traces: two labels and one to three colours

A coloured trace at `q = 1` counts the labellings of the strands by `α = Fin 2 × Fin k` that the
permutation fixes. Such a labelling is constant on each closure component, so the count is
`|α|^c = (2k)^c`. For `1 ≤ k ≤ 3` the prime `23` divides no such count. -/

/-- Labellings of `n` strands by `α` fixed by `π`. -/
def FixedLabelling (α : Type*) {n : ℕ} (π : Equiv.Perm (Fin n)) : Type _ :=
  {f : Fin n → α // ∀ i, f (π i) = f i}

lemma fixedLabelling_zpow {α : Type*} {n : ℕ} {π : Equiv.Perm (Fin n)} (f : Fin n → α)
    (hf : ∀ i, f (π i) = f i) (k : ℤ) (i : Fin n) : f ((π ^ k) i) = f i := by
  induction k using Int.induction_on generalizing i with
  | zero => simp
  | succ k ih =>
      rw [zpow_add_one, Equiv.Perm.mul_apply, ih, hf]
  | pred k ih =>
      rw [zpow_sub_one, Equiv.Perm.mul_apply, ih]
      have h := hf (π⁻¹ i)
      simp only [Equiv.Perm.inv_def, Equiv.apply_symm_apply] at h
      exact h.symm

/-- A fixed labelling is a labelling of the closure components. -/
noncomputable def fixedLabellingEquiv (α : Type*) {n : ℕ} (π : Equiv.Perm (Fin n)) :
    FixedLabelling α π ≃ (Components π → α) where
  toFun f := Quotient.lift f.1 (by
    intro a b hab
    have hab' : a ∈ MulAction.orbit (Subgroup.zpowers π) b := hab
    obtain ⟨⟨g, hg⟩, rfl⟩ := hab'
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hg
    exact fixedLabelling_zpow f.1 f.2 k b)
  invFun g := ⟨fun i => g ⟦i⟧, by
    intro i
    have h : π i ∈ MulAction.orbit (Subgroup.zpowers π) i :=
      ⟨⟨π, Subgroup.mem_zpowers π⟩, rfl⟩
    exact congrArg g (Quotient.sound h)⟩
  left_inv _ := rfl
  right_inv g := by
    funext x
    induction x using Quotient.inductionOn
    rfl

/-- **Coloured count at `q = 1`:** two labels and `k` colours give `(2k)^c`. -/
theorem card_fixedLabelling_colour {n : ℕ} (k : ℕ) (π : Equiv.Perm (Fin n)) :
    Nat.card (FixedLabelling (Fin 2 × Fin k) π) = (2 * k) ^ Nat.card (Components π) := by
  rw [Nat.card_congr (fixedLabellingEquiv _ π), Nat.card_fun, Nat.card_eq_fintype_card,
    Fintype.card_prod, Fintype.card_fin, Fintype.card_fin]

/-- `23` divides no `(2k)^c` with `1 ≤ k ≤ 3`. -/
theorem twentythree_not_dvd_colour (k c : ℕ) (hk1 : 1 ≤ k) (hk3 : k ≤ 3) :
    ¬ 23 ∣ (2 * k) ^ c := by
  have hp : Nat.Prime 23 := by norm_num
  intro h
  have := Nat.le_of_dvd (by omega) (hp.dvd_of_dvd_pow h)
  omega

/-- **No two coloured traces (two labels, one to three colours) stand in ratio `23` at
`q = 1`.** -/
theorem coloured_ratio_ne_target {n m : ℕ} (k k' : ℕ) (hk1 : 1 ≤ k) (hk3 : k ≤ 3)
    (π : Equiv.Perm (Fin n)) (π' : Equiv.Perm (Fin m)) :
    Nat.card (FixedLabelling (Fin 2 × Fin k) π)
      ≠ 23 * Nat.card (FixedLabelling (Fin 2 × Fin k') π') := by
  rw [card_fixedLabelling_colour, card_fixedLabelling_colour]
  intro h
  exact twentythree_not_dvd_colour k _ hk1 hk3 ⟨_, h⟩

open Polynomial in
/-- **The whole of `prop:strange-down-ratio-no-word`.** (i) No two braid words, on any numbers of
strands, have trace masses at `q = 1` in ratio `23`, and a jet weight on either side does not
repair it. (ii) No two coloured traces at `q = 1`, with two strand labels and one to three colours
on the numerator side, stand in ratio `23`. (iii) In the generation-word
reading, no two two-strand ring masses (cleared numerators `ringNum`) stand in ratio
`2[3][4] − 1`, with or without a jet weight. -/
theorem no_word_gives_strange_down_ratio :
    (∀ {n m : ℕ} (π : Equiv.Perm (Fin n)) (π' : Equiv.Perm (Fin m)),
      (2 : ℚ) ^ n * ((Nat.card (FixedColouring π) : ℚ) / 2 ^ n)
        ≠ 23 * ((2 : ℚ) ^ m * ((Nat.card (FixedColouring π') : ℚ) / 2 ^ m))) ∧
    (∀ {m : ℕ} (j : ℕ) (x : ℚ) (π' : Equiv.Perm (Fin m)),
      ((1 : ℚ) - 1) ^ (j + 1) * x
        ≠ 23 * ((2 : ℚ) ^ m * ((Nat.card (FixedColouring π') : ℚ) / 2 ^ m))) ∧
    (∀ {n : ℕ} (j : ℕ) (x : ℚ) (π : Equiv.Perm (Fin n)),
      (2 : ℚ) ^ n * ((Nat.card (FixedColouring π) : ℚ) / 2 ^ n)
        ≠ 23 * (((1 : ℚ) - 1) ^ (j + 1) * x)) ∧
    (∀ {n m : ℕ} (k k' : ℕ), 1 ≤ k → k ≤ 3 → ∀ (π : Equiv.Perm (Fin n)) (π' : Equiv.Perm (Fin m)),
      Nat.card (FixedLabelling (Fin 2 × Fin k) π)
        ≠ 23 * Nat.card (FixedLabelling (Fin 2 × Fin k') π')) ∧
    (∀ a c b d : ℕ, StrangeDownRatioFromGenerationWords.ringNum a * X ^ b ≠
      StrangeDownRatioFromGenerationWords.target *
        StrangeDownRatioFromGenerationWords.ringNum c * X ^ d) ∧
    (∀ a c b d j : ℕ, StrangeDownRatioFromGenerationWords.ringNum a * (X - 1) ^ (j + 1) * X ^ b ≠
      StrangeDownRatioFromGenerationWords.target *
        StrangeDownRatioFromGenerationWords.ringNum c * X ^ d) ∧
    (∀ a c b d j : ℕ, StrangeDownRatioFromGenerationWords.ringNum a * X ^ b ≠
      StrangeDownRatioFromGenerationWords.target *
        StrangeDownRatioFromGenerationWords.ringNum c * (X - 1) ^ (j + 1) * X ^ d) :=
  ⟨fun π π' => word_mass_ratio_ne_target π π',
    fun j x π' => jet_up_ne_target j x π',
    fun j x π => jet_down_ne_target j x π,
    fun k k' hk1 hk3 π π' => coloured_ratio_ne_target k k' hk1 hk3 π π',
    StrangeDownRatioFromGenerationWords.no_ring_ratio_eq_target,
    StrangeDownRatioFromGenerationWords.no_ring_ratio_jet_up,
    StrangeDownRatioFromGenerationWords.no_ring_ratio_jet_down⟩

end QOU.EightfoldWay.StrangeDownRatioAnyWord
