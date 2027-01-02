import QOU.Nuclear.NeutralBondsLeastAction
import Mathlib.Tactic.Linarith

/-!
# Which gain makes exchanges of strands neutral (bean qou-6ldx)

An exchange `σ` of strands costs `cost σ` crossings (`NeutralBondsLeastAction`), so with no gain the exchange that moves
nothing is cheapest. Three kinds of gain are compared. All numbers are doubled, so a pair costs `2`.

* `strand_gain_ge`, `strand_gain_eq_iff`: a gain `b` for each strand that changes its nucleon. For `1 < b` the cheapest
  exchanges are those in which every strand swaps with a strand of another nucleon; `strand_gain_small`: for `b ≤ 1`
  nothing gains. `strand_gain_neutral`: so every bond is neutral, no strand is left over, and a nucleon has at most
  three bonds.
* `bond_gain_loop_wins`: a gain `c` for each bond, whatever it carries. On three nucleons one loop of three strands does
  better than every exchange by swaps as soon as the loop gains at all.
* `circuit_cost`, `cost_lt_card`, `circuit_flux`, `circuit_six_bonds`: a gain for each crossing. Then the longest loops
  are cheapest, and on seven nucleons one of them gives every nucleon a bond with each of the six others.
-/

namespace QOU.Nuclear.ExchangeGain

open Equiv QOU.Nuclear.BondPortNeutrality QOU.Nuclear.NeutralBondsLeastAction

variable {S N : Type*} [Fintype S] [DecidableEq S] [DecidableEq N]

/-- The number of strands that change their nucleon. -/
def leaving (home : S → N) (σ : Perm S) : ℕ := (Finset.univ.filter fun s => home (σ s) ≠ home s).card

theorem leaving_le_moved (home : S → N) (σ : Perm S) : leaving home σ ≤ σ.support.card := by
  refine Finset.card_le_card fun s hs => ?_
  rw [Perm.mem_support]
  exact fun h => (Finset.mem_filter.mp hs).2 (by rw [h])

omit [DecidableEq S] in
theorem leaving_eq_card_iff (home : S → N) (σ : Perm S) :
    leaving home σ = Fintype.card S ↔ ∀ s, home (σ s) ≠ home s := by
  unfold leaving
  rw [← Finset.card_univ, Finset.card_filter_eq_iff]
  simp

section Strand

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- If a strand gains no more than half a crossing, nothing is cheaper than no exchange. -/
theorem strand_gain_small {b : R} (h1 : b ≤ 1) (home : S → N) (σ : Perm S) :
    0 ≤ 2 * (cost σ : R) - b * leaving home σ := by
  have h : (leaving home σ : R) ≤ 2 * (cost σ : R) := by
    exact_mod_cast (leaving_le_moved home σ).trans (moved_le_two_mul_cost σ)
  have h2 : (0 : R) ≤ leaving home σ := Nat.cast_nonneg _
  nlinarith

/-- For `1 ≤ b` no exchange costs less than `(1 - b)` for each strand. -/
theorem strand_gain_ge {b : R} (h1 : 1 ≤ b) (home : S → N) (σ : Perm S) :
    (1 - b) * Fintype.card S ≤ 2 * (cost σ : R) - b * leaving home σ := by
  have h : (σ.support.card : R) ≤ 2 * (cost σ : R) := by exact_mod_cast moved_le_two_mul_cost σ
  have h2 : (leaving home σ : R) ≤ σ.support.card := by exact_mod_cast leaving_le_moved home σ
  have h3 : (σ.support.card : R) ≤ Fintype.card S := by exact_mod_cast Finset.card_le_univ _
  nlinarith

/-- **For `1 < b` the cheapest exchanges are the swaps of every strand with one of another nucleon.** -/
theorem strand_gain_eq_iff {b : R} (h1 : 1 < b) (home : S → N) (σ : Perm S) :
    2 * (cost σ : R) - b * leaving home σ = (1 - b) * Fintype.card S ↔
      σ * σ = 1 ∧ ∀ s, home (σ s) ≠ home s := by
  have h : (σ.support.card : R) ≤ 2 * (cost σ : R) := by exact_mod_cast moved_le_two_mul_cost σ
  have h2 : (leaving home σ : R) ≤ σ.support.card := by exact_mod_cast leaving_le_moved home σ
  have h3 : (σ.support.card : R) ≤ Fintype.card S := by exact_mod_cast Finset.card_le_univ _
  rw [← moved_eq_two_mul_cost_iff, ← leaving_eq_card_iff]
  constructor
  · intro he
    have e1 : (leaving home σ : R) = Fintype.card S := by
      refine le_antisymm (h2.trans h3) ?_
      by_contra hn
      nlinarith [mul_pos (sub_pos.mpr h1) (sub_pos.mpr (not_le.mp hn))]
    have e2 : (σ.support.card : R) = 2 * (cost σ : R) := by rw [e1] at he h2; linarith
    exact ⟨by exact_mod_cast e2, by exact_mod_cast e1⟩
  · rintro ⟨e1, e2⟩
    have e1' : (σ.support.card : R) = 2 * (cost σ : R) := by exact_mod_cast e1
    have e2' : (leaving home σ : R) = Fintype.card S := by exact_mod_cast e2
    have e3 := le_antisymm h3 (e2' ▸ h2)
    rw [← e1', e2', e3]; ring

/-- **So every bond is neutral, and a nucleon with three strands has at most three bonds.** -/
theorem strand_gain_neutral [Fintype N] {b : R} (h1 : 1 < b) (home : S → N) (σ : Perm S)
    (he : 2 * (cost σ : R) - b * leaving home σ = (1 - b) * Fintype.card S) :
    (∀ x y, Neutral (flux home σ x y) (flux home σ y x)) ∧
      ∀ x, (Finset.univ.filter fun s => home s = x).card ≤ 3 →
        (Finset.univ.filter fun y => y ≠ x ∧ 0 < flux home σ x y + flux home σ y x).card ≤ 3 :=
  have hs := ((strand_gain_eq_iff h1 home σ).mp he).1
  ⟨neutral_of_swaps home hs, partners_le_three home hs⟩

end Strand

/-- Twice the number of bonds: ordered pairs of different nucleons that exchange a strand. -/
def ends [Fintype N] (home : S → N) (σ : Perm S) : ℕ :=
  (Finset.univ.filter fun p : N × N => p.1 ≠ p.2 ∧ 0 < flux home σ p.1 p.2 + flux home σ p.2 p.1).card

/-- Swaps have at most one bond for each pair. -/
theorem ends_le_of_swaps [Fintype N] (home : S → N) {σ : Perm S} (h : σ * σ = 1) : ends home σ ≤ 2 * cost σ := by
  rw [← (moved_eq_two_mul_cost_iff σ).mpr h]
  refine (Finset.card_le_card (t := σ.support.image fun s => (home s, home (σ s))) ?_).trans Finset.card_image_le
  rintro ⟨x, y⟩ hp
  obtain ⟨hne, hpos⟩ := (Finset.mem_filter.mp hp).2
  dsimp only at hne hpos
  rw [flux_symm_of_swaps home h y x] at hpos
  obtain ⟨s, hs⟩ := Finset.card_pos.mp (show 0 < flux home σ x y by omega)
  obtain ⟨hx, hy⟩ := (Finset.mem_filter.mp hs).2
  refine Finset.mem_image.mpr ⟨s, ?_, by rw [hx, hy]⟩
  rw [Perm.mem_support]
  intro hf
  rw [hf] at hy
  exact hne (hx.symm.trans hy)

/-- One loop of three strands, one from each of three nucleons. -/
def loop3 : Perm (Fin 3 × Fin 3) := swap (0, 0) (1, 0) * swap (1, 0) (2, 0)

theorem loop3_cost : cost loop3 = 2 := by
  have h3 : loop3.IsThreeCycle := by
    rw [← card_support_eq_three_iff]; decide
  unfold cost
  rw [h3.cycleType, card_support_eq_three_iff.mpr h3]; rfl

theorem loop3_ends : ends Prod.fst loop3 = 6 := by decide

/-- None of its bonds is neutral. -/
theorem loop3_not_neutral :
    ∀ x y, x ≠ y → ¬ Neutral (flux Prod.fst loop3 x y) (flux Prod.fst loop3 y x) := by
  unfold Neutral; decide

/-- **An equal gain for every bond never makes neutral bonds the cheapest.** On three nucleons, as soon as the loop gains
at all, it does better than every exchange by swaps. -/
theorem bond_gain_loop_wins {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {c : R}
    (hc : 2 * (cost loop3 : R) - c * ends Prod.fst loop3 < 0) (home : S → Fin 3) {σ : Perm S} (h : σ * σ = 1) :
    2 * (cost loop3 : R) - c * ends Prod.fst loop3 < 2 * (cost σ : R) - c * ends home σ := by
  have h1 : (ends home σ : R) ≤ 2 * (cost σ : R) := by exact_mod_cast ends_le_of_swaps home h
  have h2 : (ends home σ : R) ≤ 6 := by
    have : ends home σ ≤ 6 :=
      (Finset.card_le_card (Finset.filter_subset_filter _ (Finset.Subset.refl _) |>.trans
        (Finset.monotone_filter_right _ fun p _ hp => hp.1))).trans (by decide :
          (Finset.univ.filter fun p : Fin 3 × Fin 3 => p.1 ≠ p.2).card ≤ 6)
    exact_mod_cast this
  have h3 : (0 : R) ≤ ends home σ := Nat.cast_nonneg _
  rw [loop3_cost, loop3_ends] at hc ⊢
  push_cast at hc ⊢
  rcases le_total c 1 with h4 | h4
  · nlinarith
  · nlinarith [mul_nonneg (sub_nonneg.mpr h4) (sub_nonneg.mpr h2)]

/-- No exchange costs as many crossings as there are strands. -/
theorem cost_lt_card [Nonempty S] (σ : Perm S) : cost σ < Fintype.card S := by
  have h := Finset.card_le_univ σ.support
  have hp : 0 < Fintype.card S := Fintype.card_pos
  unfold cost
  rcases Nat.eq_zero_or_pos σ.support.card with h0 | h0
  · omega
  · have : 0 < Multiset.card σ.cycleType := by
      refine Nat.pos_of_ne_zero fun hz => ?_
      have := Perm.sum_cycleType σ
      rw [Multiset.card_eq_zero.mp hz, Multiset.sum_zero] at this
      omega
    omega

/-- The three rings of `circle`, joined at nucleon `0` into one loop through all `21` strands. -/
def circuit : Perm (ZMod 7 × Fin 3) := swap (0, 0) (0, 1) * swap (0, 1) (0, 2) * circle

theorem circuit_isCycle : circuit.IsCycle := by
  refine ⟨(0, 0), by decide, fun y _ => ?_⟩
  have h : ∀ y, ∃ i : Fin 21, (circuit ^ i.val) (0, 0) = y := by decide +kernel
  obtain ⟨i, hi⟩ := h y
  exact ⟨i.val, by simpa using hi⟩

/-- One loop through all strands costs `20`, the most possible. -/
theorem circuit_cost : cost circuit = 20 := by
  have h : circuit.support.card = 21 := by decide +kernel
  unfold cost
  rw [circuit_isCycle.cycleType, h]; rfl

theorem circuit_flux (x y : ZMod 7) : flux Prod.fst circuit x y = flux Prod.fst circle x y := by
  revert x y; decide +kernel

/-- **With a gain for each crossing a cheapest exchange can give every nucleon six bonds.** -/
theorem circuit_six_bonds (x : ZMod 7) :
    (Finset.univ.filter fun y => y ≠ x ∧ 0 < flux Prod.fst circuit x y + flux Prod.fst circuit y x).card = 6 := by
  revert x; decide +kernel

end QOU.Nuclear.ExchangeGain
