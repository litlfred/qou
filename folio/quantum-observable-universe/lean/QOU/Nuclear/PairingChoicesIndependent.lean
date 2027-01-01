import QOU.Nuclear.DeformedLevelPairingShell
import QOU.Nuclear.T1InterfacePairing
import QOU.Nuclear.PauliLadderSpacingFreedom

/-!
# QOU.Nuclear.PairingChoicesIndependent: four nuclear choices that the other premises leave free

Four numbers of the nuclear calculation are choices of the model: the pairing strength (the factor `κ = 3` in
`gap = κ·w/√A`), the pairing window (`lnWindow = 10` doublets on each side), the like-pair bonus `P`, and the
Fermi energy `ε` that sets the spacing of the Pauli ladder. This file proves that none of them follows from the
premises the paper states about it, and that fixing some of them does not fix another.

* `premises_exist`: for every factor `κ > 0`, every non-empty window, every spacing and every mass number, the three
  Lipkin–Nogami premises hold for some gap and some strength.
* `window_matters`: a wider window needs a strictly smaller strength, so two windows are two different models.
* `pairBonus_exists`, `pairBonus_unique`: every bonus occurs, and one shift from an odd-odd parent reads it off.
* `choices_jointly_free`: every combination of the four values occurs together.

The values lie in any ordered commutative ring whose positive elements are units and whose non-negative elements
have square roots. No measured value is used. The result
is relative to the premises listed; a new premise that ties one of these numbers to `q` is not excluded.
-/

namespace QOU.Nuclear.PairingChoicesIndependent

open Finset QOU.Nuclear.DeformedLevelPairing QOU.Nuclear.T1InterfacePairing

section Premises

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- A positive element with an inverse has a positive inverse. -/
theorem exists_pos_inverse (hunit : ∀ x : F, 0 < x → IsUnit x) {x : F} (hx : 0 < x) : ∃ y, 0 < y ∧ x * y = 1 := by
  obtain ⟨y, hy⟩ := (hunit x hx).exists_right_inv
  exact ⟨y, pos_of_mul_pos_right (by rw [hy]; exact one_pos) hx.le, hy⟩

/-- Every strength factor `κ`, window `mw`, spacing `dt` and mass number `A` occurs. The premises are those of
`LNPairingPremises` with `3·w` replaced by `κ·w`, that is with `w` replaced by the `v` with `3·v = κ·w`. -/
theorem premises_exist (hunit : ∀ x : F, 0 < x → IsUnit x) (hroot : ∀ x : F, 0 ≤ x → ∃ y, 0 ≤ y ∧ y ^ 2 = x)
    {κ w : F} (hκ : 0 < κ) (hw : 0 < w) {mw A : ℕ} (hmw : 0 < mw) (hA : 0 < A) (dt : F) :
    ∃ v gap G : F, ∃ r : ℕ → F, 3 * v = κ * w ∧ 0 < G ∧ (A : F) * gap ^ 2 = (κ * w) ^ 2 ∧
      LNPairingPremises F mw v A gap dt G r := by
  have hA' : (0 : F) < A := by exact_mod_cast hA
  obtain ⟨a, ha, hAa⟩ := exists_pos_inverse hunit hA'
  obtain ⟨t, -, ht⟩ := exists_pos_inverse hunit (x := (3 : F)) (by norm_num)
  obtain ⟨f, hf, h4f⟩ := exists_pos_inverse hunit (x := (4 : F)) (by norm_num)
  have hκw : 0 < κ * w := mul_pos hκ hw
  obtain ⟨gap, hgap, hgap2⟩ := hroot ((κ * w) ^ 2 * a) (by positivity)
  have hgsq : (A : F) * gap ^ 2 = (κ * w) ^ 2 := by
    rw [hgap2]; linear_combination (κ * w) ^ 2 * hAa
  have hgpos : 0 < gap ^ 2 := by rw [hgap2]; positivity
  choose r hr hr2 using fun k : ℕ => hroot (((2 * k + 1 : F) * dt) ^ 2 * f + gap ^ 2) (by positivity)
  have hrpos : ∀ k, 0 < r k := fun k => by
    have h : 0 < r k ^ 2 := by rw [hr2]; positivity
    exact lt_of_le_of_ne (hr k) fun h0 => by rw [← h0] at h; simp at h
  have hsum : 0 < ∑ k ∈ range mw, ∏ j ∈ (range mw).erase k, r j :=
    sum_pos (fun k _ => prod_pos fun j _ => hrpos j) ⟨0, mem_range.mpr hmw⟩
  obtain ⟨c, hc, hSc⟩ := exists_pos_inverse hunit hsum
  refine ⟨t * (κ * w), gap, (∏ j ∈ range mw, r j) * c, r, by linear_combination κ * w * ht,
    mul_pos (prod_pos fun j _ => hrpos j) hc, hgsq, hgap, ?_, fun k _ => hrpos k, fun k _ => ?_, ?_⟩
  · rw [hgsq]; linear_combination (-(κ * w) ^ 2 * (3 * t + 1)) * ht
  · rw [hr2]; linear_combination ((2 * k + 1 : F) * dt) ^ 2 * h4f
  · linear_combination (∏ j ∈ range mw, r j) * hSc

/-- Widening the window by one level at the same gap and spacing strictly lowers the strength. -/
theorem window_matters {mw A : ℕ} {w gap dt G G' : F} {r : ℕ → F} (hG : 0 < G)
    (h : LNPairingPremises F mw w A gap dt G r) (h' : LNPairingPremises F (mw + 1) w A gap dt G' r) : G' < G := by
  have hr : 0 < r mw := h'.root_pos mw (Nat.lt_succ_self _)
  have hP : 0 < ∏ j ∈ range mw, r j := prod_pos fun j hj => h.root_pos j (mem_range.mp hj)
  have hS : ∑ k ∈ range (mw + 1), ∏ j ∈ (range (mw + 1)).erase k, r j
      = r mw * (∑ k ∈ range mw, ∏ j ∈ (range mw).erase k, r j) + ∏ j ∈ range mw, r j := by
    rw [sum_range_succ, range_add_one, erase_insert notMem_range_self, mul_sum]
    congr 1
    refine sum_congr rfl fun k hk => ?_
    rw [erase_insert_of_ne (by rintro rfl; exact notMem_range_self hk),
      prod_insert fun hm => notMem_range_self (mem_of_mem_erase hm)]
  have e := h.strength_eq
  have e' := h'.strength_eq
  rw [hS, prod_range_succ] at e'
  by_contra hle
  push Not at hle
  have hpos : 0 < r mw * (∑ k ∈ range mw, ∏ j ∈ (range mw).erase k, r j) + ∏ j ∈ range mw, r j := by
    rw [← hS]
    exact sum_pos (fun k _ => prod_pos fun j hj => h'.root_pos j (mem_range.mp (mem_of_mem_erase hj)))
      ⟨0, mem_range.mpr (Nat.succ_pos _)⟩
  have h1 := mul_le_mul_of_nonneg_right hle hpos.le
  have h2 : G * (r mw * (∑ k ∈ range mw, ∏ j ∈ (range mw).erase k, r j) + ∏ j ∈ range mw, r j)
      = (∏ j ∈ range mw, r j) * r mw + G * ∏ j ∈ range mw, r j := by
    linear_combination r mw * e
  rw [h2, e'] at h1
  linarith [mul_pos hG hP]

end Premises

section Bonus

variable {R : Type*} [CommRing R]

/-- Every like-pair bonus occurs. -/
theorem pairBonus_exists (P : R) : ∃ correction : ℕ → ℕ → R, Nonempty (PairBonus R P correction) :=
  ⟨fun N Z => P * (pairCount N Z : R), ⟨⟨fun _ => 0, fun _ _ => (add_zero _).symm⟩⟩⟩

/-- One correction carries only one bonus. -/
theorem pairBonus_unique {P P' : R} {correction : ℕ → ℕ → R} (h : PairBonus R P correction)
    (h' : PairBonus R P' correction) : P = P' :=
  (qbeta_shift_oddOdd (h := h) 0 0).symm.trans (qbeta_shift_oddOdd (h := h') 0 0)

end Bonus

/-- **The four choices are free together.** For every strength factor `κ > 0`, window `mw > 0`, like-pair bonus `P` and
Fermi energy `ε` there is a model with exactly these values. So no one of them follows from the other three and the
premises listed. -/
theorem choices_jointly_free {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (hunit : ∀ x : F, 0 < x → IsUnit x) (hroot : ∀ x : F, 0 ≤ x → ∃ y, 0 ≤ y ∧ y ^ 2 = x) {κ w : F} (hκ : 0 < κ)
    (hw : 0 < w) {mw : ℕ} (hmw : 0 < mw) (dt : ℕ → F) (P ε : F) :
    (∀ A : ℕ, 0 < A → ∃ v gap G : F, ∃ r : ℕ → F, 3 * v = κ * w ∧ 0 < G ∧ (A : F) * gap ^ 2 = (κ * w) ^ 2 ∧
      LNPairingPremises F mw v A gap (dt A) G r) ∧
    (∃ correction : ℕ → ℕ → F, Nonempty (PairBonus F P correction)) ∧
    ∃ (spacing : ℕ → F) (correction : ℕ → ℕ → F), PauliLadderFermiSpacing.FermiSpacing F ε spacing correction :=
  ⟨fun _ hA => premises_exist hunit hroot hκ hw hmw hA _, pairBonus_exists P,
    PauliLadderSpacingFreedom.fermiSpacing_exists (fun n hn => hunit _ (by exact_mod_cast hn)) ε⟩

end QOU.Nuclear.PairingChoicesIndependent
