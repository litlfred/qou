/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.QPlancherelSymmetry

/-!
# Two-sided bounds for the balanced hook product

Content block:
[`prop:classical-share-limit`](../../mass-archimedean-realisation/classical-share-limit.md).

Let `u ≥ 1` in an ordered commutative ring, with inverse `v`, let `[k] = u^{k-1} + ⋯ + u^{1-k}`, and
let `E(μ) = Σ (i + j)` over the cells `(i, j)` of a diagram `μ` with `n` cells. Then

`u^{E(μ)} ≤ ∏ [h(□)] ≤ n^n u^{E(μ)}`.

A diagram that contains a cell of content `c` has `2 E(μ) ≥ |c| (|c| + 1)`, because it contains a
row or a column of `|c| + 1` cells. A diagram inside an `s × s` square has `E(μ) ≤ 2 s n`, and such a
diagram exists if `n ≤ s²`.
-/

set_option autoImplicit false

namespace QOU.HookWeightBounds

open Finset QOU.SchurWeyl
open QOU.SchurWeyl.PlancherelWeightBar (qInt hookProd)
open QOU.QBeta.WenzlWeight (nPart)

/-- The sum of the coordinates of the cells. It is `b(μ) + b(μ')`. -/
def energy (μ : YoungDiagram) : ℕ := nPart μ + nPart μ.transpose

theorem energy_eq (μ : YoungDiagram) : energy μ = ∑ x ∈ μ.cells, (x.1 + x.2) := by
  rw [energy, QPlancherelSymmetry.nPart_transpose, nPart, sum_add_distrib]

section Ring

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {u v : R}

theorem le_qInt (hu : 0 ≤ u) (hv : 0 ≤ v) {k : ℕ} (hk : 0 < k) : u ^ (k - 1) ≤ qInt u v k := by
  have h := single_le_sum (f := fun i => u ^ i * v ^ (k - 1 - i)) (s := range k)
    (fun i _ => mul_nonneg (pow_nonneg hu _) (pow_nonneg hv _))
    (mem_range.2 (Nat.sub_lt hk one_pos))
  unfold qInt
  simpa using h

theorem qInt_le (hu : 1 ≤ u) (hv : 0 ≤ v) (hv1 : v ≤ 1) (k : ℕ) : qInt u v k ≤ k * u ^ (k - 1) := by
  have h : ∀ i ∈ range k, u ^ i * v ^ (k - 1 - i) ≤ u ^ (k - 1) := fun i hi =>
    (mul_le_of_le_one_right (pow_nonneg (zero_le_one.trans hu) _) (pow_le_one₀ hv hv1)).trans
      (pow_le_pow_right₀ hu (Nat.le_sub_one_of_lt (mem_range.1 hi)))
  refine (sum_le_sum h).trans_eq ?_
  rw [sum_const, card_range, nsmul_eq_mul]

theorem hookLength_le {μ : YoungDiagram} (c : ℕ × ℕ) : hookLength μ c ≤ μ.cells.card := by
  rw [hookLength, ← card_union_of_disjoint]
  · exact card_le_card (union_subset (filter_subset _ _) (filter_subset _ _))
  · refine disjoint_left.2 fun d h1 h2 => ?_
    have h1 := (mem_filter.1 h1).2
    have h2 := (mem_filter.1 h2).2
    omega

theorem pow_energy_le (hu : 0 ≤ u) (hv : 0 ≤ v) (μ : YoungDiagram) :
    u ^ energy μ ≤ hookProd u v μ := by
  rw [energy, ← QPlancherelSymmetry.prod_pow_hook, hookProd]
  exact prod_le_prod₀ (fun _ _ => pow_nonneg hu _) fun c hc =>
    le_qInt hu hv (QPlancherelProcess.hookLength_pos hc)

theorem hookProd_le (hu : 1 ≤ u) (hv : 0 ≤ v) (hv1 : v ≤ 1) (μ : YoungDiagram) :
    hookProd u v μ ≤ (μ.cells.card : R) ^ μ.cells.card * u ^ energy μ := by
  rw [energy, ← QPlancherelSymmetry.prod_pow_hook, hookProd, ← prod_const, ← prod_mul_distrib]
  have hu0 := zero_le_one.trans hu
  refine prod_le_prod₀ (fun c _ => sum_nonneg fun i _ =>
    mul_nonneg (pow_nonneg hu0 _) (pow_nonneg hv _)) fun c _ => (qInt_le hu hv hv1 _).trans ?_
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.2 (hookLength_le c)) (pow_nonneg hu0 _)

end Ring

/-- A cell of content `c` forces `|c| (|c| + 1) ≤ 2 E(μ)`. -/
theorem le_two_mul_energy {μ : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ μ.cells) {a : ℕ}
    (ha : a ≤ x.1 ∨ a ≤ x.2) : a * (a + 1) ≤ 2 * energy μ := by
  have h0 : ∑ i ∈ range (a + 1), i ≤ energy μ := by
    rw [energy_eq]
    rcases ha with ha | ha
    · refine (sum_le_sum_of_subset (f := fun x : ℕ × ℕ => x.1 + x.2)
        (s := (range (a + 1)).map ⟨fun i => (i, 0), fun i j h => congrArg Prod.fst h⟩) ?_).trans' ?_
      · intro y hy
        obtain ⟨i, hi, rfl⟩ := mem_map.1 hy
        have := mem_range.1 hi
        exact μ.isLowerSet (show ((i, 0) : ℕ × ℕ) ≤ x from ⟨by dsimp; omega, Nat.zero_le _⟩) hx
      · rw [sum_map]; exact le_rfl
    · refine (sum_le_sum_of_subset (f := fun x : ℕ × ℕ => x.1 + x.2)
        (s := (range (a + 1)).map ⟨fun i => (0, i), fun i j h => congrArg Prod.snd h⟩) ?_).trans' ?_
      · intro y hy
        obtain ⟨i, hi, rfl⟩ := mem_map.1 hy
        have := mem_range.1 hi
        exact μ.isLowerSet (show ((0, i) : ℕ × ℕ) ≤ x from ⟨Nat.zero_le _, by dsimp; omega⟩) hx
      · rw [sum_map]; exact (sum_congr rfl fun i _ => (Nat.zero_add i).symm).le
  have h := sum_range_id_mul_two (a + 1)
  rw [Nat.add_sub_cancel] at h
  linarith [Nat.mul_comm a (a + 1)]

/-- The diagram whose rows have length `s`, filled with `n` cells. -/
def boxDiagram (n s : ℕ) : YoungDiagram where
  cells := (range n ×ˢ range s).filter fun x => x.1 * s + x.2 < n
  isLowerSet := by
    rintro ⟨a, b⟩ ⟨c, d⟩ ⟨h1, h2⟩ h
    simp only [coe_filter, mem_product, mem_range, Set.mem_setOf_eq] at h ⊢
    dsimp only at h1 h2
    have := Nat.mul_le_mul_right s h1
    omega

theorem card_boxDiagram {n s : ℕ} (hs : 0 < s) : (boxDiagram n s).cells.card = n := by
  refine (card_nbij' (t := range n) (fun x => x.1 * s + x.2) (fun k => (k / s, k % s))
    ?_ ?_ ?_ ?_).trans (card_range n)
  · intro x hx
    exact mem_range.2 (mem_filter.1 hx).2
  · intro k hk
    have hk := mem_range.1 hk
    refine mem_filter.2 ⟨mem_product.2 ⟨mem_range.2 ((Nat.div_le_self _ _).trans_lt hk),
      mem_range.2 (Nat.mod_lt _ hs)⟩, ?_⟩
    dsimp only
    rwa [Nat.div_add_mod']
  · intro x hx
    have hx := mem_range.1 (mem_product.1 (mem_filter.1 hx).1).2
    refine Prod.ext ?_ ?_
    · dsimp only
      rw [Nat.mul_comm, Nat.mul_add_div hs, Nat.div_eq_of_lt hx, Nat.add_zero]
    · dsimp only
      rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hx]
  · intro k _
    exact Nat.div_add_mod' k s

theorem energy_boxDiagram_le {n s : ℕ} (hs : 0 < s) (hn : n ≤ s * s) :
    energy (boxDiagram n s) ≤ 2 * s * n := by
  rw [energy_eq]
  refine (sum_le_card_nsmul _ _ (2 * s) fun x hx => ?_).trans_eq ?_
  · obtain ⟨h1, h2⟩ := mem_filter.1 hx
    have h3 := mem_range.1 (mem_product.1 h1).2
    have h4 : x.1 < s := by
      by_contra h
      have := Nat.mul_le_mul_right s (not_lt.1 h)
      omega
    omega
  · rw [card_boxDiagram hs, smul_eq_mul, Nat.mul_comm]

end QOU.HookWeightBounds
