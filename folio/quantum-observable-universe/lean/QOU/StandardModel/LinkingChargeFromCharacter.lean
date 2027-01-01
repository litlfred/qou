/-
# The linking-charge bridge from a braid-group character

`LinkingChargeBridge` (CkmLinkingChargeLadder, PR #20250) asks that the C₅ charge of the rung
`T(2,2k)` be additive in `k`. Read the charge from the two-strand rung word `σ₀^{2k} ∈ B₂ ≅ ℤ`
by a group character `φ : ℤ →+ ZMod 5` (a 1-dimensional C₅-valued representation of `B₂`).
Then `charge k = φ(2k) = k · φ(2)`, so the additivity clause holds for every character, and the
non-triviality clause is `φ 1 ≠ 0` (2 is a unit mod 5).

The reading must be on the two-strand word. On the three-strand lepton words
`σ₁^{2k} σ₂^{-1}` (writhe `2k - 1`), a character gives `(2k - 1) · u`, which is additive in `k`
only for `u = 0` (`stabilised_not_additive`). A character is not a link invariant: Markov
stabilisation shifts the writhe by one.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.LinkingChargeFromCharacter

/-- Charge of the rung `T(2,2k)` read by a character of `B₂ ≅ ℤ` on the word `σ₀^{2k}`. -/
def rungCharge (φ : ℤ →+ ZMod 5) (k : ℕ) : ZMod 5 := φ (2 * k)

/-- **Additivity holds for every character.** `charge k = charge 1 · k`. -/
theorem rungCharge_additive (φ : ℤ →+ ZMod 5) (k : ℕ) :
    rungCharge φ k = rungCharge φ 1 * (k : ZMod 5) := by
  unfold rungCharge
  have h : (2 * (k : ℤ)) = (k : ℤ) • (2 : ℤ) := by simp [mul_comm]
  rw [h, map_zsmul]
  simp [zsmul_eq_mul, mul_comm]

/-- **Non-triviality is non-triviality of the character on `σ₀`.** -/
theorem rungCharge_one_ne_zero_iff (φ : ℤ →+ ZMod 5) :
    rungCharge φ 1 ≠ 0 ↔ φ 1 ≠ 0 := by
  unfold rungCharge
  have h : φ (2 * ((1 : ℕ) : ℤ)) = 2 * φ 1 := by
    have : (2 * ((1 : ℕ) : ℤ)) = (2 : ℤ) • (1 : ℤ) := by norm_num
    rw [this, map_zsmul]; simp [zsmul_eq_mul]
  rw [h]
  constructor
  · intro h0 h1; exact h0 (by rw [h1, mul_zero])
  · intro h1 h0
    apply h1
    have : (3 : ZMod 5) * (2 * φ 1) = φ 1 := by
      have : (3 : ZMod 5) * 2 = 1 := by decide
      rw [← mul_assoc, this, one_mul]
    rw [← this, h0, mul_zero]

/-- **No-go on the stabilised words.** Reading a character on `σ₁^{2k} σ₂^{-1}` (writhe
`2k - 1`) gives charge `(2k - 1) u`; additivity at `k = 2` forces `u = 0`. -/
theorem stabilised_not_additive (u : ZMod 5)
    (h : ∀ k : ℕ, (2 * (k : ZMod 5) - 1) * u = ((2 * 1 - 1) * u) * (k : ZMod 5)) : u = 0 := by
  have h2 := h 2
  push_cast at h2
  linear_combination h2

end QOU.StandardModel.LinkingChargeFromCharacter
