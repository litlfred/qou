import QOU.FluidDynamics.DiscreteQuantumPressure
import QOU.MassTheory.MarkovTraceClosedForm
import HeckeTemperleyLieb.YoungLatticeUpOperator
import HeckeTemperleyLieb.OcneanuWeightWindowInvolution
import BraidKnotOctonion.StaircaseHookMultiset
import Mathlib.Tactic.LinearCombination

/-!
# Quantum pressure on the Young lattice, every item

`tower_quantum_pressure` proves parts (a)-(d) on an abstract induction graph. This file supplies the
Young lattice itself, over a commutative ring in which `q` and every `1 - q^m`, `m ≠ 0`, are units:

* `qdim_pieri`: the hook-content quantum dimensions satisfy
  `∑_(λ + cell) dim_q = [N] dim_q(λ)`;
* `qdim_eq_ocneanuWeight`: `dim_q(λ) = [N]^n ω_λ`, where `ω_λ` is the Markov weight at the parameter
  `z` with `[N] z = q^N`;
* the corner counts: `deg↑ - deg↓ = 1`, the counts with at most `N` rows, the two-row case, and that
  the force at one level is not bounded on the whole lattice.
-/

namespace QOU.FluidDynamics.TowerPressure

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter
open QOU.SchurWeyl.WindowInvolution (sum_hookLength)
open QOU.SchurWeyl.WenzlRingTransfer (isUnit_one_sub_pow)

variable {R : Type*} [CommRing R]

/-- `q^m - q^(-m)` for an integer `m`. -/
def qbr (u : Rˣ) (m : ℤ) : R := ((u ^ m : Rˣ) : R) - ((u ^ (-m) : Rˣ) : R)

/-- The balanced quantum integer `[m] = (q^m - q^(-m)) / (q - q^(-1))`. -/
noncomputable def qn (u : Rˣ) (m : ℤ) : R := qbr u m * Ring.inverse (qbr u 1)

/-- The quantum dimension `∏ [N + j - i] / ∏ [h]` of the shape `μ` for `sl_N`. The common factor
`q - q^(-1)` of numerator and denominator is cancelled. -/
noncomputable def qdim (u : Rˣ) (N : ℕ) (μ : YoungDiagram) : R :=
  (∏ c ∈ μ.cells, qbr u ((N : ℤ) + c.2 - c.1)) *
    Ring.inverse (∏ c ∈ μ.cells, qbr u (hookLength μ c))

theorem pow_mul_qbr (u : Rˣ) (h : ℕ) : (u : R) ^ h * qbr u h = (u : R) ^ (2 * h) - 1 := by
  have hi : (u : R) ^ h * ((u⁻¹ : Rˣ) : R) ^ h = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  simp only [qbr, zpow_natCast, zpow_neg, Units.val_pow_eq_pow_val, ← inv_pow]
  linear_combination -hi

theorem isUnit_qbr {u : Rˣ} (hg : GenericUnits (u : R)) {h : ℕ} (hh : 1 ≤ h) :
    IsUnit (qbr u h : R) := by
  refine isUnit_of_mul_isUnit_right (x := (u : R) ^ h) ?_
  rw [pow_mul_qbr, ← neg_sub]
  exact (isUnit_one_sub_pow hg (by omega)).neg

/-- The numerator of one cell of the Markov weight at the parameter with `[N] z = q^N`. -/
theorem cell_numerator (u : Rˣ) {z : R} {N : ℕ} (hz : z * qbr u N = (u : R) ^ N * qbr u 1)
    (i j : ℕ) :
    ((u : R) ^ (2 * i) * ((u : R) ^ 2 - 1 - u * z) + (u : R) ^ (2 * j + 1) * z) * qbr u N
      = (u : R) ^ (i + j + 1) * qbr u ((N : ℤ) + j - i) * qbr u 1 := by
  have huv : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := u.mul_inv
  have hp : ∀ k : ℕ, (u : R) ^ k * ((u⁻¹ : Rˣ) : R) ^ k = 1 := fun k => by
    rw [← mul_pow, huv, one_pow]
  have e : (qbr u ((N : ℤ) + j - i) : R) = (u : R) ^ N * (u : R) ^ j * ((u⁻¹ : Rˣ) : R) ^ i
      - ((u⁻¹ : Rˣ) : R) ^ N * ((u⁻¹ : Rˣ) : R) ^ j * (u : R) ^ i := by
    have e1 : u ^ ((N : ℤ) + j - i) = u ^ N * u ^ j * (u⁻¹) ^ i := by
      rw [zpow_sub, zpow_add, zpow_natCast, zpow_natCast, zpow_natCast, inv_pow]
    have e2 : u ^ (-((N : ℤ) + j - i)) = (u⁻¹) ^ N * (u⁻¹) ^ j * u ^ i := by
      rw [zpow_neg, e1]; simp only [mul_inv, inv_pow, inv_inv]
    simp only [qbr, e1, e2, Units.val_mul, Units.val_pow_eq_pow_val]
  have e0 : (qbr u N : R) = (u : R) ^ N - ((u⁻¹ : Rˣ) : R) ^ N := by
    simp only [qbr, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  have e3 : (qbr u 1 : R) = (u : R) - ((u⁻¹ : Rˣ) : R) := by simp [qbr]
  rw [e0, e3] at hz
  rw [e, e0, e3]
  linear_combination ((u : R) ^ (2 * j + 1) - (u : R) ^ (2 * i + 1)) * hz
    + (u : R) ^ (2 * i) * ((u : R) ^ N - ((u⁻¹ : Rˣ) : R) ^ N) * huv
    - (u : R) * ((u : R) - ((u⁻¹ : Rˣ) : R)) * (u : R) ^ N * (u : R) ^ (2 * j) * hp i
    + (u : R) * ((u : R) - ((u⁻¹ : Rˣ) : R)) * ((u⁻¹ : Rˣ) : R) ^ N * (u : R) ^ (2 * i) * hp j

/-- **The quantum dimension is `[N]^n` times the Markov weight.** -/
theorem qdim_eq_ocneanuWeight {u : Rˣ} (hg : GenericUnits (u : R)) {N : ℕ} {z : R}
    (hz : z * qn u N = (u : R) ^ N) (μ : YoungDiagram) :
    qdim u N μ = qn u N ^ μ.cells.card * ocneanuWeight (u : R) z μ := by
  have h1 : (qbr u 1 : R) * Ring.inverse (qbr u 1) = 1 :=
    Ring.mul_inverse_cancel _ (by simpa using isUnit_qbr hg le_rfl)
  have hz' : z * qbr u N = (u : R) ^ N * qbr u 1 := by
    rw [qn] at hz
    linear_combination (qbr u 1) * hz - z * qbr u N * h1
  have hH : IsUnit (∏ c ∈ μ.cells, (qbr u (hookLength μ c) : R)) :=
    Finset.prod_induction _ _ (fun _ _ => IsUnit.mul) isUnit_one fun c hc =>
      isUnit_qbr hg (by
        have := QOU.QBeta.WenzlWeight.one_le_hook hc
        rwa [hookLength_eq_hook hc])
  have hnum := Finset.prod_congr (s₁ := μ.cells) rfl fun c _ => cell_numerator u hz' c.1 c.2
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_const,
    Finset.prod_const, Finset.prod_pow_eq_pow_sum] at hnum
  have hden : ∏ c ∈ μ.cells, ((u : R) ^ (2 * hookLength μ c) - 1)
      = (u : R) ^ (∑ c ∈ μ.cells, (c.1 + c.2 + 1)) * ∏ c ∈ μ.cells, qbr u (hookLength μ c) := by
    rw [← sum_hookLength, ← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun c _ => (pow_mul_qbr u _).symm
  have hE : IsUnit ((u : R) ^ (∑ c ∈ μ.cells, (c.1 + c.2 + 1))) := u.isUnit.pow _
  rw [ocneanuWeight, hden, qdim, qn, mul_pow, Ring.mul_inverse_rev' (Commute.all _ _)]
  have hE1 := Ring.mul_inverse_cancel _ hE
  have h1n : (qbr u 1 : R) ^ μ.cells.card * Ring.inverse (qbr u 1) ^ μ.cells.card = 1 := by
    rw [← mul_pow, h1, one_pow]
  linear_combination (-(Ring.inverse (qbr u 1) ^ μ.cells.card
      * Ring.inverse (∏ c ∈ μ.cells, (qbr u (hookLength μ c) : R))
      * Ring.inverse ((u : R) ^ (∑ c ∈ μ.cells, (c.1 + c.2 + 1))))) * hnum
    - (∏ c ∈ μ.cells, (qbr u ((N : ℤ) + c.2 - c.1) : R))
      * Ring.inverse (∏ c ∈ μ.cells, (qbr u (hookLength μ c) : R))
      * ((qbr u 1 : R) ^ μ.cells.card * Ring.inverse (qbr u 1) ^ μ.cells.card * hE1 + h1n)

theorem isUnit_qn {u : Rˣ} (hg : GenericUnits (u : R)) {N : ℕ} (hN : 1 ≤ N) :
    IsUnit (qn u N : R) :=
  (isUnit_qbr hg hN).mul (by simpa using (isUnit_qbr hg le_rfl).ringInverse)

theorem card_addCellOrSelf {ν : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell ν s) :
    (addCellOrSelf ν s).cells.card = ν.cells.card + 1 := by
  rw [addCellOrSelf_of hs]
  exact Finset.card_insert_of_notMem fun h => hs.1 ((YoungDiagram.mem_cells _).1 h)

/-- **The Markov rule on the Young lattice**, as a sum over the addable cells. -/
theorem weight_markov {q z : R} (hq : IsUnit q) (hg : GenericUnits q) (ν : YoungDiagram) :
    ∑ s ∈ addableCells ν, ocneanuWeight q z (addCellOrSelf ν s) = ocneanuWeight q z ν := by
  rw [← QOU.MassTheory.MarkovTraceClosedForm.ocneanuWeight_branch z hq hg ν,
    ← Finset.sum_coe_sort (addableCells ν)]
  exact Fintype.sum_equiv (Equiv.subtypeEquivRight (fun c => mem_addableCells ν c)) _ _
    fun _ => rfl

/-- **Pieri's rule for the quantum dimensions.** -/
theorem qdim_pieri {u : Rˣ} (hg : GenericUnits (u : R)) {N : ℕ} (hN : 1 ≤ N) (ν : YoungDiagram) :
    ∑ s ∈ addableCells ν, qdim u N (addCellOrSelf ν s) = (qn u N : R) * qdim u N ν := by
  have hz : (u : R) ^ N * Ring.inverse (qn u N) * qn u N = (u : R) ^ N := by
    rw [mul_assoc, Ring.inverse_mul_cancel _ (isUnit_qn hg hN), mul_one]
  rw [qdim_eq_ocneanuWeight hg hz ν, ← weight_markov u.isUnit hg ν, Finset.mul_sum,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun s hs => ?_
  rw [qdim_eq_ocneanuWeight hg hz, card_addCellOrSelf ((mem_addableCells ν s).1 hs), pow_succ]
  ring

/-! ## Corner counts -/

/-- The addable cells of `ν` that keep at most `N` rows. -/
def addableUpTo (N : ℕ) (ν : YoungDiagram) : Finset (ℕ × ℕ) :=
  (addableCells ν).filter fun c => c.1 < N

theorem mem_addableRows (ν : YoungDiagram) (i : ℕ) :
    i ∈ addableRows ν ↔ i < ν.colLen 0 + 1 ∧ (i = 0 ∨ ν.rowLen i < ν.rowLen (i - 1)) := by
  simp [addableRows]

theorem card_addableUpTo (N : ℕ) (ν : YoungDiagram) :
    (addableUpTo N ν).card = ((addableRows ν).filter (· < N)).card := by
  rw [addableUpTo, addableCells, Finset.filter_image, Finset.card_image_of_injOn]
  intro a _ b _ h
  simpa using congrArg Prod.fst h

theorem rowLen_eq_zero {ν : YoungDiagram} {i : ℕ} (h : ν.colLen 0 ≤ i) : ν.rowLen i = 0 := by
  by_contra hne
  have h1 : (i, 0) ∈ ν := YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero hne)
  have := YoungDiagram.mem_iff_lt_colLen.1 h1
  omega

theorem rowLen_pos {ν : YoungDiagram} {i : ℕ} (h : i < ν.colLen 0) : 0 < ν.rowLen i :=
  YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 h)

/-- The row below the diagram is always addable. -/
theorem colLen_mem_addableRows (ν : YoungDiagram) : ν.colLen 0 ∈ addableRows ν := by
  rw [mem_addableRows]
  refine ⟨Nat.lt_succ_self _, ?_⟩
  rcases Nat.eq_zero_or_pos (ν.colLen 0) with h | h
  · exact Or.inl h
  · right
    rw [rowLen_eq_zero le_rfl]
    exact rowLen_pos (by omega)

/-- With at most `N` rows allowed, the up-degree is the down-degree plus one, or the down-degree if
the diagram already has `N` rows. -/
theorem card_addableUpTo_eq {N : ℕ} {ν : YoungDiagram} (h : ν.colLen 0 ≤ N) :
    (addableUpTo N ν).card = (cornerCells ν).card + if ν.colLen 0 = N then 0 else 1 := by
  rw [card_addableUpTo, card_cornerCells]
  have hc := card_addableRows ν
  split_ifs with hN
  · have : (addableRows ν).filter (· < N) = (addableRows ν).erase (ν.colLen 0) := by
      ext i
      rw [mem_filter, mem_erase, mem_addableRows]
      omega
    rw [this, card_erase_of_mem (colLen_mem_addableRows ν)]
    omega
  · rw [Finset.filter_true_of_mem fun i hi => ?_, hc]
    have := (mem_addableRows ν i).1 hi
    omega

theorem card_addableUpTo_bounds {N : ℕ} (hN : 1 ≤ N) (ν : YoungDiagram) :
    1 ≤ (addableUpTo N ν).card ∧ (addableUpTo N ν).card ≤ N := by
  rw [card_addableUpTo]
  constructor
  · refine Finset.card_pos.2 ⟨0, mem_filter.2 ⟨(mem_addableRows ν 0).2 ⟨by omega, Or.inl rfl⟩, hN⟩⟩
  · calc _ ≤ (range N).card := Finset.card_le_card fun i hi =>
        mem_range.2 (mem_filter.1 hi).2
      _ = N := card_range N

/-- For two rows, there is a single addable cell exactly when the rows are equal, and then the
number of cells is even. -/
theorem two_rows {ν : YoungDiagram} (h : ν.colLen 0 ≤ 2) :
    ((addableUpTo 2 ν).card = 1 ↔ ν.rowLen 0 = ν.rowLen 1) ∧
      ν.cells.card = ν.rowLen 0 + ν.rowLen 1 := by
  constructor
  · rw [card_addableUpTo]
    have h0 : 0 ∈ (addableRows ν).filter (· < 2) :=
      mem_filter.2 ⟨(mem_addableRows ν 0).2 ⟨by omega, Or.inl rfl⟩, by omega⟩
    have hle := ν.rowLen_anti 0 1 (by omega)
    rw [Finset.card_eq_one]
    constructor
    · rintro ⟨a, ha⟩
      by_contra hne
      have hlt : ν.rowLen 1 < ν.rowLen 0 := by omega
      have hc : 0 < ν.colLen 0 :=
        YoungDiagram.mem_iff_lt_colLen.1 (YoungDiagram.mem_iff_lt_rowLen.2 (by omega : 0 < _))
      have h1 : 1 ∈ (addableRows ν).filter (· < 2) :=
        mem_filter.2 ⟨(mem_addableRows ν 1).2 ⟨by omega, Or.inr hlt⟩, by omega⟩
      rw [ha, mem_singleton] at h0 h1
      omega
    · intro he
      refine ⟨0, Finset.eq_singleton_iff_unique_mem.2 ⟨h0, fun i hi => ?_⟩⟩
      obtain ⟨hi1, hi2⟩ := mem_filter.1 hi
      by_contra hne
      obtain rfl : i = 1 := by omega
      have := ((mem_addableRows ν 1).1 hi1).2
      simp only [one_ne_zero, false_or, Nat.sub_self] at this
      omega
  · have hs : ν.cells = (range (ν.rowLen 0)).image (fun j => (0, j)) ∪
        (range (ν.rowLen 1)).image (fun j => (1, j)) := by
      ext ⟨i, j⟩
      simp only [YoungDiagram.mem_cells, mem_union, mem_image, mem_range, Prod.mk.injEq]
      constructor
      · intro hm
        have hi : i < ν.colLen 0 := YoungDiagram.mem_iff_lt_colLen.1
          (ν.up_left_mem le_rfl (Nat.zero_le j) hm)
        have hj := YoungDiagram.mem_iff_lt_rowLen.1 hm
        rcases (by omega : i = 0 ∨ i = 1) with rfl | rfl
        · exact Or.inl ⟨j, hj, rfl, rfl⟩
        · exact Or.inr ⟨j, hj, rfl, rfl⟩
      · rintro (⟨k, hk, rfl, rfl⟩ | ⟨k, hk, rfl, rfl⟩) <;>
          exact YoungDiagram.mem_iff_lt_rowLen.2 hk
    rw [hs, card_union_of_disjoint, card_image_of_injective, card_image_of_injective, card_range,
      card_range]
    · intro a b hab; simpa using hab
    · intro a b hab; simpa using hab
    · rw [Finset.disjoint_left]
      rintro ⟨i, j⟩ h1 h2
      simp only [mem_image, Prod.mk.injEq] at h1 h2
      obtain ⟨_, _, rfl, _⟩ := h1
      obtain ⟨_, _, h3, _⟩ := h2
      omega

/-- The diagram with one row of `n` cells. -/
def rowYD (n : ℕ) : YoungDiagram where
  cells := (range n).image fun j => (0, j)
  isLowerSet := by
    rintro ⟨i, j⟩ ⟨i', j'⟩ ⟨h1, h2⟩ h
    simp only [coe_image, Set.mem_image, mem_coe, mem_range, Prod.mk.injEq] at h ⊢
    obtain ⟨k, hk, rfl, rfl⟩ := h
    simp only at h1 h2
    exact ⟨j', by omega, by omega, rfl⟩

theorem mem_rowYD (n i j : ℕ) : (i, j) ∈ rowYD n ↔ i = 0 ∧ j < n := by
  rw [← YoungDiagram.mem_cells, rowYD]
  simp only [mem_image, mem_range, Prod.mk.injEq]
  constructor
  · rintro ⟨k, hk, rfl, rfl⟩; exact ⟨rfl, hk⟩
  · rintro ⟨rfl, hj⟩; exact ⟨j, hj, rfl, rfl⟩

/-- **The force is not bounded on the whole lattice.** The staircase with `k` rows has `k` corners;
the one-row diagram with the same number of cells has one. -/
theorem corners_unbounded (k : ℕ) (hk : 1 ≤ k) : ∃ μ ν : YoungDiagram,
    μ.cells.card = ν.cells.card ∧ (cornerCells μ).card = k ∧ (cornerCells ν).card = 1 := by
  have hc : 1 ≤ (QOU.BraidKnot.HookSum.staircaseYD k).cells.card :=
    Finset.card_pos.2 ⟨(0, 0), (YoungDiagram.mem_cells _).2
      ((QOU.BraidKnot.HookSum.mem_staircaseYD k 0 0).2 (by omega))⟩
  refine ⟨QOU.BraidKnot.HookSum.staircaseYD k,
    rowYD (QOU.BraidKnot.HookSum.staircaseYD k).cells.card, ?_, ?_, ?_⟩
  · rw [rowYD, card_image_of_injective _ fun a b h => by simpa using h, card_range]
  · rw [card_cornerCells, cornerRows, QOU.BraidKnot.HookSum.staircaseYD_colLen,
      Finset.filter_true_of_mem fun i hi => ?_, card_range]
    · omega
    · rw [QOU.BraidKnot.HookSum.staircaseYD_rowLen, QOU.BraidKnot.HookSum.staircaseYD_rowLen]
      have := mem_range.1 hi
      omega
  · set n := (QOU.BraidKnot.HookSum.staircaseYD k).cells.card
    rw [Finset.card_eq_one]
    refine ⟨(0, n - 1), Finset.eq_singleton_iff_unique_mem.2 ⟨?_, ?_⟩⟩
    · rw [mem_cornerCells, IsCornerCell, mem_rowYD, mem_rowYD, mem_rowYD]; omega
    · rintro ⟨i, j⟩ h
      rw [mem_cornerCells, IsCornerCell, mem_rowYD, mem_rowYD, mem_rowYD] at h
      simp only [Prod.mk.injEq]
      omega

/-! ## The pressure on the Young lattice -/

/-- The pressure of the amplitude `a` at `ν` for the edges from `ν` to the shapes `t s`, `s ∈ S`. -/
noncomputable def pressure (S : Finset (ℕ × ℕ)) (t : ℕ × ℕ → YoungDiagram) (a : YoungDiagram → R)
    (ν : YoungDiagram) : R :=
  -(∑ s ∈ S, (a (t s) - a ν)) * Ring.inverse (a ν)

theorem pressure_eq {S : Finset (ℕ × ℕ)} {t : ℕ × ℕ → YoungDiagram} {a : YoungDiagram → R}
    {ν : YoungDiagram} {c : R} (ha : IsUnit (a ν)) (h : ∑ s ∈ S, a (t s) = c * a ν) :
    pressure S t a ν = S.card - c := by
  have hi := Ring.mul_inverse_cancel _ ha
  rw [pressure, Finset.sum_sub_distrib, h, Finset.sum_const, nsmul_eq_mul]
  linear_combination ((S.card : R) - c) * hi

end QOU.FluidDynamics.TowerPressure

namespace QOU.FluidDynamics.DiscreteQuantumPressure

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter TowerPressure

universe v w

/-- **Quantum pressure on a tower of algebras, every item.** Parts (a)-(d) on every finite induction
graph over every commutative ring; then the Young lattice, over a commutative ring with a unit `q`
such that `1 - q^m` is a unit for every `m ≠ 0`: the quantum dimensions, the Markov weights and the
standard dimensions are eigenvectors, and their pressures are the up- or down-degree minus the
eigenvalue; then the corner counts. -/
theorem tower_quantum_pressure_every_item {V : Type v} [Fintype V] {R : Type w} [CommRing R] :
    ((∀ (κ : V → V → R) (a : V → R) (lvl : V → ℕ) (g : ℕ → R) (c : R) (A : V),
        (∀ B, κ A B ≠ 0 → lvl B = lvl A + 1) → IsUnit (a A) → IsUnit (g (lvl A)) →
        ∑ B, κ A B * a B = c * a A →
        qp κ (fun B => g (lvl B) * a B) A =
          (∑ B, κ A B) - g (lvl A + 1) * Ring.inverse (g (lvl A)) * c) ∧
      (∀ (κ : V → V → R) (a : V → R) (c : R) (A B : V), IsUnit (a A) → IsUnit (a B) →
        ∑ C, κ A C * a C = c * a A → ∑ C, κ B C * a C = c * a B →
        qp κ a B - qp κ a A = (∑ C, κ B C) - (∑ C, κ A C)) ∧
      (∀ (κ : V → V → R) (ω f : V → R) (c c' : R) (A : V), IsUnit (ω A) → IsUnit (f A) →
        ∑ B, κ A B * ω B = c * ω A → ∑ B, κ B A * f B = c' * f A →
        qp κ ω A - qp (fun X Y => κ Y X) f A = ((∑ B, κ A B) - (∑ B, κ B A)) - (c - c')) ∧
      ∀ (κ : V → V → R) (ω f : V → R) (s t : Finset V),
        (∀ A ∈ s, ∑ B ∈ t, κ A B * ω B = ω A) → (∀ B ∈ t, ∑ A ∈ s, κ A B * f A = f B) →
        ∑ A ∈ s, f A * ω A = ∑ B ∈ t, f B * ω B) ∧
    (∀ u : Rˣ, GenericUnits (u : R) → ∀ N : ℕ, 1 ≤ N → ∀ ν : YoungDiagram,
      ∑ s ∈ addableCells ν, qdim u N (addCellOrSelf ν s) = (qn u N : R) * qdim u N ν ∧
      (∀ z : R, z * qn u N = (u : R) ^ N →
        qdim u N ν = qn u N ^ ν.cells.card * ocneanuWeight (u : R) z ν) ∧
      (∀ z : R, ∑ s ∈ addableCells ν, ocneanuWeight (u : R) z (addCellOrSelf ν s)
        = ocneanuWeight (u : R) z ν) ∧
      (IsUnit (qdim u N ν : R) → pressure (addableCells ν) (addCellOrSelf ν) (qdim u N) ν
        = (addableCells ν).card - (qn u N : R)) ∧
      ∀ z : R, IsUnit (ocneanuWeight (u : R) z ν) → IsUnit (numStandardYoungTableaux ν : R) →
        0 < ν.cells.card →
        pressure (addableCells ν) (addCellOrSelf ν) (ocneanuWeight (u : R) z) ν
            = (addableCells ν).card - 1 ∧
          pressure (cornerCells ν) (eraseCornerOrSelf ν)
              (fun μ => (numStandardYoungTableaux μ : R)) ν
            = pressure (addableCells ν) (addCellOrSelf ν) (ocneanuWeight (u : R) z) ν - 1) ∧
    (∀ ν : YoungDiagram, 0 < ν.cells.card →
      numStandardYoungTableaux ν
        = ∑ c ∈ cornerCells ν, numStandardYoungTableaux (eraseCornerOrSelf ν c)) ∧
    ((∀ ν : YoungDiagram, (addableCells ν).card = (cornerCells ν).card + 1) ∧
      (∀ (N : ℕ) (ν : YoungDiagram), 1 ≤ N → ν.colLen 0 ≤ N →
        (addableUpTo N ν).card = (cornerCells ν).card + (if ν.colLen 0 = N then 0 else 1) ∧
        1 ≤ (addableUpTo N ν).card ∧ (addableUpTo N ν).card ≤ N) ∧
      (∀ ν : YoungDiagram, ν.colLen 0 ≤ 2 →
        ((addableUpTo 2 ν).card = 1 ↔ ν.rowLen 0 = ν.rowLen 1) ∧
          ((addableUpTo 2 ν).card = 1 → Even ν.cells.card)) ∧
      ∀ k : ℕ, 1 ≤ k → ∃ μ ν : YoungDiagram, μ.cells.card = ν.cells.card ∧
        (cornerCells μ).card = k ∧ (cornerCells ν).card = 1) := by
  refine ⟨tower_quantum_pressure, fun u hg N hN ν => ⟨qdim_pieri hg hN ν,
    fun z hz => qdim_eq_ocneanuWeight hg hz ν, fun z => weight_markov u.isUnit hg ν,
    fun h => pressure_eq h (qdim_pieri hg hN ν), fun z h hf hν => ?_⟩, branching_finset,
    card_addableCells_eq_card_cornerCells_succ,
    fun N ν hN h => ⟨card_addableUpTo_eq h, card_addableUpTo_bounds hN ν⟩,
    fun ν h => ⟨(two_rows h).1, fun h1 => ?_⟩, corners_unbounded⟩
  · have e1 := pressure_eq (S := addableCells ν) (t := addCellOrSelf ν) (c := 1) h
      (by rw [one_mul, weight_markov u.isUnit hg ν])
    have e2 := pressure_eq (S := cornerCells ν) (t := eraseCornerOrSelf ν)
      (a := fun μ => (numStandardYoungTableaux μ : R)) (c := 1) hf
      (by
        have h2 := congrArg (Nat.cast : ℕ → R) (branching_finset ν hν)
        rw [Nat.cast_sum] at h2
        rw [one_mul]; exact h2.symm)
    refine ⟨e1, ?_⟩
    rw [e1, e2, card_addableCells_eq_card_cornerCells_succ]
    push_cast
    ring
  · rw [(two_rows h).2, (two_rows h).1.1 h1]
    exact ⟨_, rfl⟩

end QOU.FluidDynamics.DiscreteQuantumPressure
