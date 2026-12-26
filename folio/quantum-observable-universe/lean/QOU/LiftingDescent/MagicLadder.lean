import Mathlib.Data.Set.Basic
import MathlibExt.MagicNumbers

/-!
# QOU.LiftingDescent.MagicLadder — the magic numbers as a set

The seven nuclear magic numbers `{2, 8, 20, 28, 50, 82, 126}` are defined
once, as the finset `MagicNumbers.magicSet`. This module gives the same data
as a `Set ℕ`, with a membership lemma for each number.
-/

namespace QOU.LiftingDescent.MagicLadder

/-- The seven nuclear magic numbers, via coercion of the canonical
    `MagicNumbers.magicSet : Finset ℕ`. -/
def magicLadder : Set ℕ := (MagicNumbers.magicSet : Set ℕ)

theorem two_mem_magicLadder : 2 ∈ magicLadder := by
  unfold magicLadder MagicNumbers.magicSet; simp

theorem eight_mem_magicLadder : 8 ∈ magicLadder := by
  unfold magicLadder MagicNumbers.magicSet; simp

theorem twenty_mem_magicLadder : 20 ∈ magicLadder := by
  unfold magicLadder MagicNumbers.magicSet; simp

theorem twentyeight_mem_magicLadder : 28 ∈ magicLadder := by
  unfold magicLadder MagicNumbers.magicSet; simp

theorem fifty_mem_magicLadder : 50 ∈ magicLadder := by
  unfold magicLadder MagicNumbers.magicSet; simp

theorem eightytwo_mem_magicLadder : 82 ∈ magicLadder := by
  unfold magicLadder MagicNumbers.magicSet; simp

theorem onetwentysix_mem_magicLadder : 126 ∈ magicLadder := by
  unfold magicLadder MagicNumbers.magicSet; simp

end QOU.LiftingDescent.MagicLadder
