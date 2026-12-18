import Mathlib.Tactic

/-!
# Which vector slot is charged: from Weinberg mixing and the mass map

The triplet block leaves a free label: which of the two vector slots,
`σ₁⁴` (twist `k = 2`) or `σ₃⁶` (`k = 3`), carries the charged `W±` and which
carries the neutral `Z`. `which_slot_is_W_free` proves that no proved map from
crossings to charge settles it.

This file settles it by another route, from two inputs.

* **Tree-level Weinberg mixing.** `m_W² = cos²θ_W · m_Z²`, i.e.
  `m_W² + sin²θ_W · m_Z² = m_Z²`, with `sin²θ_W > 0`. At the tree value
  `sin²θ_W = 3/8` (the ruled trace form) this reads `8 m_W² = 5 m_Z²`. So the
  charged boson is strictly lighter than the neutral one. This is algebra, with
  no measured value.
* **The block's mass map increases with twist.** The block's masses are built
  from the trace polynomials `2P_m(h) = Σ_{j ≤ m} C(m+j, 2j) h^{2j}`, and those
  increase strictly in `m` for `h ≠ 0` (`twoP_strictMono_step`).

Together: the charged slot is the lighter one, and that is the lower twist
`k = 2`. So `W = σ₁⁴` is forced and the mirror labelling is excluded
(`charged_slot_forced`). The remaining premise is that the block's mass map
(mass increasing with twist) is the physical mass. That is a named choice, but
it is the one the block already uses for `m_Z/m_W`.

Ring-first. No division; `sin²θ_W` enters only through
`8 m_W² = 5 m_Z²` or `m_W² + s·m_Z² = m_Z²`. No `sorry`.
-/

namespace QOU.StandardModel.WZSlotFromMixing

open Finset

section Mixing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Weinberg mixing with nonzero mixing angle: the charged boson is lighter. -/
theorem charged_lighter_of_mixing {mW2 mZ2 s : R} (hs : 0 < s) (hZ : 0 < mZ2)
    (hmix : mW2 + s * mZ2 = mZ2) : mW2 < mZ2 := by
  have : 0 < s * mZ2 := mul_pos hs hZ
  linarith

/-- The same at the tree value `sin²θ_W = 3/8`, cleared of denominators:
    `8 m_W² = 5 m_Z²`. -/
theorem charged_lighter_tree {mW2 mZ2 : R} (hZ : 0 < mZ2)
    (htree : 8 * mW2 = 5 * mZ2) : mW2 < mZ2 := by
  linarith

/-- `2·P_m(h) = Σ_{j ≤ m} C(m+j, 2j) h^{2j}`, the block's binomial trace
    polynomial without its factor `1/2`. -/
def twoP (m : ℕ) (h : R) : R :=
  ∑ j ∈ range (m + 1), ((m + j).choose (2 * j) : R) * h ^ (2 * j)

/-- The trace polynomials increase strictly in `m` whenever `h ≠ 0`. -/
theorem twoP_strictMono_step (m : ℕ) {h : R} (hh : h ≠ 0) :
    twoP m h < twoP (m + 1) h := by
  unfold twoP
  rw [Finset.sum_range_succ (n := m + 1)]
  have hterm : ∀ j ∈ range (m + 1),
      ((m + j).choose (2 * j) : R) * h ^ (2 * j) ≤
        ((m + 1 + j).choose (2 * j) : R) * h ^ (2 * j) := by
    intro j _
    have hp : 0 ≤ h ^ (2 * j) := by rw [pow_mul]; exact pow_nonneg (sq_nonneg h) j
    have hc : ((m + j).choose (2 * j) : R) ≤ ((m + 1 + j).choose (2 * j) : R) := by
      exact_mod_cast Nat.choose_le_choose (2 * j) (by omega)
    exact mul_le_mul_of_nonneg_right hc hp
  have hsum := Finset.sum_le_sum hterm
  have hlast : 0 < ((m + 1 + (m + 1)).choose (2 * (m + 1)) : R) * h ^ (2 * (m + 1)) := by
    have hc : (m + 1 + (m + 1)).choose (2 * (m + 1)) = 1 := by
      rw [show m + 1 + (m + 1) = 2 * (m + 1) by ring, Nat.choose_self]
    rw [hc, Nat.cast_one, one_mul, pow_mul]
    exact pow_pos (by positivity) _
  linarith

end Mixing

/-- **The charged slot is forced.** Take a strictly increasing mass map `m` on
    the two vector slots (`m 4 < m 6`, crossings). Suppose exactly one slot is
    charged, and the charged boson is lighter than the neutral one (Weinberg
    mixing). Then the charged slot is the 4-crossing slot `σ₁⁴`. -/
theorem charged_slot_forced {R : Type*} [LinearOrder R] (mass : ℕ → R)
    (hmono : mass 4 < mass 6) (c n : ℕ) (hslots : (c = 4 ∧ n = 6) ∨ (c = 6 ∧ n = 4))
    (hlighter : mass c < mass n) : c = 4 ∧ n = 6 := by
  rcases hslots with h | ⟨rfl, rfl⟩
  · exact h
  · exact absurd (lt_trans hlighter hmono) (lt_irrefl _)

/-- The mirror labelling (`W` at `σ₃⁶`) contradicts mixing plus the mass map. -/
theorem mirror_excluded {R : Type*} [LinearOrder R] (mass : ℕ → R)
    (hmono : mass 4 < mass 6) : ¬ (mass 6 < mass 4) :=
  fun h => lt_asymm h hmono

end QOU.StandardModel.WZSlotFromMixing
