import Mathlib.Tactic

/-!
# The three eaten Goldstones as a charge-graded triple

Braided monoidal statement (candidate reading, not a ruling). In `V ⊗ V*` the cup–cap
idempotent `e/[2]` cuts out the singlet (the physical Higgs); its complement `1 - e/[2]` is
the adjoint channel, of quantum dimension `d² - 1` (`HiggsCupCapChannel.complement_qdim`).
This file proves that the complement splits into three charge pieces:

* `piece 1 = q²`, `piece 0 = 1`, `piece (-1) = q⁻²`, one per weight space of the adjoint;
* `pieces_sum`: their quantum dimensions add to `d² - 1`;
* `piece_mirror`: the mirror (`q ↔ q⁻¹`) sends charge `c` to charge `-c`, so it swaps the
  two charged pieces and fixes the neutral one;
* `charge_sum_zero`: the charges `1, 0, -1` add to zero, so the triple is neutral as a whole;
* `piece_at_one`: each piece has dimension `1` at `q = 1`, so the classical count is `3`.

What is proved is the grading of the complement. Matching charge `±1` with the longitudinal
`W±` and charge `0` with the longitudinal `Z` is an IDENTIFICATION, not a theorem here.

Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.GoldstoneChargeGrading

variable {R : Type*} [CommRing R]

/-- The quantum dimension of the charge-`c` piece of the adjoint channel, for `c ∈ {1, 0, -1}`
    (zero outside). Written with `q`, `qi` and `q * qi = 1`, so no division is needed. -/
def piece (q qi : R) : ℤ → R
  | 1 => q ^ 2
  | 0 => 1
  | -1 => qi ^ 2
  | _ => 0

/-- The three charges of the adjoint channel. -/
def charges : Finset ℤ := {1, 0, -1}

theorem charges_card : charges.card = 3 := by decide

/-- The charge pieces add up to the quantum dimension `d² - 1` of the complement,
    with `d = -(q + qi)` the loop value. -/
theorem pieces_sum (q qi : R) (hq : q * qi = 1) :
    ∑ c ∈ charges, piece q qi c = (-(q + qi)) ^ 2 - 1 := by
  have h1 : piece q qi 1 = q ^ 2 := rfl
  have h0 : piece q qi 0 = 1 := rfl
  have hm : piece q qi (-1) = qi ^ 2 := rfl
  rw [charges, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_singleton, h1, h0, hm]
  linear_combination -2 * hq

/-- The mirror `q ↔ qi` sends the charge-`c` piece to the charge-`(-c)` piece. -/
theorem piece_mirror (q qi : R) (c : ℤ) (hc : c ∈ charges) :
    piece qi q c = piece q qi (-c) := by
  simp only [charges, Finset.mem_insert, Finset.mem_singleton] at hc
  rcases hc with rfl | rfl | rfl <;> rfl

/-- The neutral piece is mirror-fixed. -/
theorem neutral_mirror_fixed (q qi : R) : piece qi q 0 = piece q qi 0 := rfl

/-- The charges add to zero: the triple is neutral as a whole. -/
theorem charge_sum_zero : ∑ c ∈ charges, c = 0 := by decide

/-- Exactly two pieces are charged. -/
theorem charged_card : (charges.filter (· ≠ 0)).card = 2 := by decide

/-- At `q = qi = 1` every piece has dimension `1`. -/
theorem piece_at_one (c : ℤ) (hc : c ∈ charges) : piece (1 : R) 1 c = 1 := by
  simp only [charges, Finset.mem_insert, Finset.mem_singleton] at hc
  rcases hc with rfl | rfl | rfl <;> simp [piece]

end QOU.StandardModel.GoldstoneChargeGrading
