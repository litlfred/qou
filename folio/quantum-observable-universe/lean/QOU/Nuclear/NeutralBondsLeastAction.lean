import QOU.Nuclear.PortBudgetReading
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.Ring

/-!
# Least action makes every bond neutral (bean qou-6ldx)

Strands `s : S` live in nucleons, `home s : N`. An exchange is a permutation `σ` of the strands: the strand that
starts at `s` ends at `σ s`. The bond from `x` to `y` carries `flux home σ x y` strands. The smallest number of
crossings of a braid with the closed strands of `σ` is the number of moved strands minus the number of loops, `cost σ`:
one loop through `k` strands needs `k - 1` crossings.

* `moved_le_two_mul_cost`: every exchange costs at least half a crossing for each moved strand.
* `moved_eq_two_mul_cost_iff`: equality holds exactly when `σ` is made of swaps, `σ * σ = 1`.
* `neutral_of_swaps`: swaps give the same flux in both directions, so every bond is neutral.
* `moved_lt_two_mul_cost_of_not_neutral`: an exchange with a bond that is not neutral costs strictly more.
* `partners_le_three`: so a nucleon with three strands has at most three bonds.
* `circle`, `circle_flux`: the seven-nucleon circle of `PortBudgetReading` is an exchange of this kind.
* `circle_cost`: on the seven-nucleon circle every exchange costs at least `14` crossings for its `21` strands.
* `cost_lt_of_swaps`, `swaps_weigh_most`, `swaps_weigh_least`: at the same number of moved strands swaps cost least; with a
  factor `z` for each crossing they weigh most for `0 < z < 1` and least for `1 < z`.

The rule compares exchanges that move the same number of strands. The exchange that moves none has cost zero.
-/

namespace QOU.Nuclear.NeutralBondsLeastAction

open Equiv QOU.Nuclear.BondPortNeutrality

variable {S N : Type*} [Fintype S] [DecidableEq S] [DecidableEq N]

/-- The number of strands that go from nucleon `x` to nucleon `y`. -/
def flux (home : S → N) (σ : Perm S) (x y : N) : ℕ :=
  (Finset.univ.filter fun s => home s = x ∧ home (σ s) = y).card

/-- Moved strands minus loops. -/
def cost (σ : Perm S) : ℕ := σ.support.card - Multiset.card σ.cycleType

theorem two_mul_loops_le (σ : Perm S) : 2 * Multiset.card σ.cycleType ≤ σ.support.card := by
  have h := Multiset.card_nsmul_le_sum (s := σ.cycleType) (a := 2)
    (fun n hn => Perm.two_le_of_mem_cycleType hn)
  rw [Perm.sum_cycleType, smul_eq_mul] at h
  omega

/-- Each moved strand costs at least half a crossing. -/
theorem moved_le_two_mul_cost (σ : Perm S) : σ.support.card ≤ 2 * cost σ := by
  have := two_mul_loops_le σ
  unfold cost; omega

theorem all_two_of_card_eq (m : Multiset ℕ) (h2 : ∀ n ∈ m, 2 ≤ n) (h : m.sum = 2 * Multiset.card m) :
    ∀ n ∈ m, n = 2 := by
  induction m using Multiset.induction_on with
  | empty => simp
  | cons a m ih =>
    have ha := h2 a (Multiset.mem_cons_self a m)
    have hm : ∀ n ∈ m, 2 ≤ n := fun n hn => h2 n (Multiset.mem_cons_of_mem hn)
    have hs := Multiset.card_nsmul_le_sum (s := m) (a := 2) hm
    rw [smul_eq_mul] at hs
    rw [Multiset.sum_cons, Multiset.card_cons] at h
    intro n hn
    rcases Multiset.mem_cons.mp hn with rfl | hn
    · omega
    · exact ih hm (by omega) n hn

/-- The least cost is reached exactly by swaps. -/
theorem moved_eq_two_mul_cost_iff (σ : Perm S) : σ.support.card = 2 * cost σ ↔ σ * σ = 1 := by
  have hle := two_mul_loops_le σ
  constructor
  · intro h
    have h2 : ∀ n ∈ σ.cycleType, n = 2 :=
      all_two_of_card_eq _ (fun n hn => Perm.two_le_of_mem_cycleType hn)
        (by rw [Perm.sum_cycleType]; unfold cost at h; omega)
    rw [← pow_two, ← orderOf_dvd_iff_pow_eq_one, ← Perm.lcm_cycleType, Multiset.lcm_dvd]
    exact fun n hn => (h2 n hn) ▸ dvd_rfl
  · intro h
    have h2 : ∀ n ∈ σ.cycleType, n = 2 := by
      intro n hn
      have hd : n ∣ 2 := (Perm.dvd_of_mem_cycleType hn).trans
        (orderOf_dvd_iff_pow_eq_one.mpr (by rw [pow_two]; exact h))
      exact le_antisymm (Nat.le_of_dvd two_pos hd) (Perm.two_le_of_mem_cycleType hn)
    have hs : σ.cycleType.sum = 2 * Multiset.card σ.cycleType := by
      rw [Multiset.eq_replicate_card.mpr h2, Multiset.sum_replicate, Multiset.card_replicate, smul_eq_mul, mul_comm]
    rw [Perm.sum_cycleType] at hs
    unfold cost; omega

omit [DecidableEq S] in
/-- Swaps send as many strands from `x` to `y` as from `y` to `x`. -/
theorem flux_symm_of_swaps (home : S → N) {σ : Perm S} (h : σ * σ = 1) (x y : N) :
    flux home σ x y = flux home σ y x := by
  have hs : ∀ s, σ (σ s) = s := fun s => by simpa using congrArg (fun τ : Perm S => τ s) h
  unfold flux
  refine Finset.card_bij (fun s _ => σ s) ?_ (fun a _ b _ hab => σ.injective hab) ?_
  · intro s hs'
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hs' ⊢
    exact ⟨hs'.2, by rw [hs]; exact hs'.1⟩
  · intro s hs'
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hs'
    exact ⟨σ s, by simp [hs, hs'.1, hs'.2], hs s⟩

omit [DecidableEq S] in
/-- So every bond is neutral. -/
theorem neutral_of_swaps (home : S → N) {σ : Perm S} (h : σ * σ = 1) (x y : N) :
    Neutral (flux home σ x y) (flux home σ y x) := by
  rw [flux_symm_of_swaps home h x y]
  unfold Neutral
  omega

/-- **An exchange with a bond that is not neutral costs strictly more than half a crossing for each moved strand.** -/
theorem moved_lt_two_mul_cost_of_not_neutral (home : S → N) (σ : Perm S) {x y : N}
    (hn : ¬ Neutral (flux home σ x y) (flux home σ y x)) : σ.support.card < 2 * cost σ :=
  lt_of_le_of_ne (moved_le_two_mul_cost σ) fun h =>
    hn (neutral_of_swaps home ((moved_eq_two_mul_cost_iff σ).mp h) x y)

omit [DecidableEq S] in
/-- **At most three bonds.** If a nucleon has at most three strands, then under swaps it exchanges strands with at most
three others. -/
theorem partners_le_three [Fintype N] (home : S → N) {σ : Perm S} (h : σ * σ = 1) (x : N)
    (h3 : (Finset.univ.filter fun s => home s = x).card ≤ 3) :
    (Finset.univ.filter fun y => y ≠ x ∧ 0 < flux home σ x y + flux home σ y x).card ≤ 3 := by
  suffices hsub : (Finset.univ.filter fun y => y ≠ x ∧ 0 < flux home σ x y + flux home σ y x) ⊆
      (Finset.univ.filter fun s => home s = x).image fun s => home (σ s) from
    ((Finset.card_le_card hsub).trans Finset.card_image_le).trans h3
  intro y hy
  have hp := (Finset.mem_filter.mp hy).2.2
  rw [flux_symm_of_swaps home h y x] at hp
  obtain ⟨s, hs⟩ := Finset.card_pos.mp (show 0 < flux home σ x y by omega)
  have hs' := (Finset.mem_filter.mp hs).2
  exact Finset.mem_image.mpr ⟨s, Finset.mem_filter.mpr ⟨Finset.mem_univ s, hs'.1⟩, hs'.2⟩

/-- The circle is an exchange: strand `j` of nucleon `x` goes to nucleon `x + j + 1`. -/
def circle : Perm (ZMod 7 × Fin 3) where
  toFun s := (s.1 + (s.2.val + 1 : ℕ), s.2)
  invFun s := (s.1 - (s.2.val + 1 : ℕ), s.2)
  left_inv s := by simp
  right_inv s := by simp

theorem circle_flux (x y : ZMod 7) : flux Prod.fst circle x y = PortBudgetReading.strands x y := by
  revert x y; unfold flux circle PortBudgetReading.strands; decide

/-- A loop that leaves every nucleon and uses each bond one way only has at least three strands. -/
theorem three_le_of_one_way (home : S → N) (σ : Perm S)
    (h1 : ∀ x y, flux home σ x y = 0 ∨ flux home σ y x = 0) : ∀ n ∈ σ.cycleType, 3 ≤ n := by
  intro n hn
  have h2 := Perm.two_le_of_mem_cycleType hn
  by_contra hlt
  have hn2 : n = 2 := by omega
  subst hn2
  obtain ⟨c, τ, rfl, hd, hc, hcard⟩ := Perm.mem_cycleType_iff.mp hn
  obtain ⟨a, b, hab, rfl⟩ := Perm.card_support_eq_two.mp hcard
  have ha : τ a = a := (hd a).resolve_left (by simp [hab.symm])
  have hb : τ b = b := (hd b).resolve_left (by simp [hab])
  have e1 : 0 < flux home (swap a b * τ) (home a) (home b) :=
    Finset.card_pos.mpr ⟨a, Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, rfl, by rw [Perm.mul_apply, ha, swap_apply_left]⟩⟩
  have e2 : 0 < flux home (swap a b * τ) (home b) (home a) :=
    Finset.card_pos.mpr ⟨b, Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, rfl, by rw [Perm.mul_apply, hb, swap_apply_right]⟩⟩
  rcases h1 (home a) (home b) with h | h <;> omega

/-- If every bond is used one way only, each moved strand costs at least two thirds of a crossing. -/
theorem two_mul_moved_le_of_one_way (home : S → N) (σ : Perm S)
    (h1 : ∀ x y, flux home σ x y = 0 ∨ flux home σ y x = 0) : 2 * σ.support.card ≤ 3 * cost σ := by
  have h := Multiset.card_nsmul_le_sum (s := σ.cycleType) (a := 3) (three_le_of_one_way home σ h1)
  rw [Perm.sum_cycleType, smul_eq_mul] at h
  unfold cost; omega

/-- **The seven-nucleon circle.** Any exchange with its flux costs at least `14` crossings. Ten neutral bonds move `20`
strands with `10`. -/
theorem circle_cost (home : S → ZMod 7) (σ : Perm S)
    (hf : ∀ x y, flux home σ x y = PortBudgetReading.strands x y) (hm : σ.support.card = 21) : 14 ≤ cost σ := by
  have h := two_mul_moved_le_of_one_way home σ (fun x y => by
    rw [hf, hf]; revert x y; unfold PortBudgetReading.strands; decide)
  omega

/-- **Neutral bonds from the fewest crossings.** The bound, its case of equality, neutrality of every bond in that case,
and the limit of three bonds. -/
theorem neutral_bonds_of_least_crossings [Fintype N] (home : S → N) (σ : Perm S) :
    σ.support.card ≤ 2 * cost σ ∧
    (σ.support.card = 2 * cost σ ↔ σ * σ = 1) ∧
    (σ.support.card = 2 * cost σ →
      (∀ x y, Neutral (flux home σ x y) (flux home σ y x)) ∧
      ∀ x, (Finset.univ.filter fun s => home s = x).card ≤ 3 →
        (Finset.univ.filter fun y => y ≠ x ∧ 0 < flux home σ x y + flux home σ y x).card ≤ 3) :=
  ⟨moved_le_two_mul_cost σ, moved_eq_two_mul_cost_iff σ, fun h =>
    have hs := (moved_eq_two_mul_cost_iff σ).mp h
    ⟨neutral_of_swaps home hs, partners_le_three home hs⟩⟩

/-- At the same number of moved strands, swaps cost strictly less than any other exchange. -/
theorem cost_lt_of_swaps {σ τ : Perm S} (hτ : τ * τ = 1) (hσ : σ * σ ≠ 1)
    (hm : σ.support.card = τ.support.card) : cost τ < cost σ := by
  have h1 := (moved_eq_two_mul_cost_iff τ).mpr hτ
  have h2 := lt_of_le_of_ne (moved_le_two_mul_cost σ) (fun h => hσ ((moved_eq_two_mul_cost_iff σ).mp h))
  omega

section Weight

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For `0 < z < 1`, among exchanges that move the same number of strands, one made of swaps weighs more than any other. -/
theorem swaps_weigh_most {z : R} (h0 : 0 < z) (h1 : z < 1) {σ τ : Perm S} (hτ : τ * τ = 1) (hσ : σ * σ ≠ 1)
    (hm : σ.support.card = τ.support.card) : z ^ cost σ < z ^ cost τ :=
  pow_lt_pow_right_of_lt_one₀ h0 h1 (cost_lt_of_swaps hτ hσ hm)

/-- For `1 < z` it weighs less than any other. -/
theorem swaps_weigh_least {z : R} (h1 : 1 < z) {σ τ : Perm S} (hτ : τ * τ = 1) (hσ : σ * σ ≠ 1)
    (hm : σ.support.card = τ.support.card) : z ^ cost τ < z ^ cost σ :=
  pow_lt_pow_right₀ h1 (cost_lt_of_swaps hτ hσ hm)

/-- A weight given by `a * z = b` with `0 < a` is below `1` exactly when `b < a`. With `a = q² + 1`, `b = q³` (rank two)
this is `q³ < q² + 1`; with `a = q⁴ + q² + 1`, `b = q⁵` (rank three) it is `q⁵ < q⁴ + q² + 1`. -/
theorem weight_lt_one_iff {a b z : R} (ha : 0 < a) (hz : a * z = b) : z < 1 ↔ b < a := by
  rw [← hz]
  exact ⟨fun h => by simpa using mul_lt_mul_of_pos_left h ha,
    fun h => lt_of_mul_lt_mul_left (by simpa using h) ha.le⟩

end Weight

end QOU.Nuclear.NeutralBondsLeastAction
