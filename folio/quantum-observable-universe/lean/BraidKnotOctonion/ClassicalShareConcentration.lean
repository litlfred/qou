/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.FirstThreeLabels
import BraidKnotOctonion.HookProductFactorial
import BraidKnotOctonion.HookWeightBounds

/-!
# The weighted trace of a 3-cycle is small

Content block:
[`prop:classical-share-limit`](../../mass-archimedean-realisation/classical-share-limit.md).

Let `d` be the number of standard tableaux of `λ ⊢ n` and `θ` the trace of a 3-cycle on `S^λ`. Give
`λ` a weight `w` with `w H² = c`, where `c > 0` is a constant and `H = ∏ [h(□)]` is the balanced
hook product. Call `λ` long if it has a cell with a coordinate larger than `a`.

* `traceSum_le`: if `λ` is not long, all contents are at most `a`, so `(n - 1)(n - 2) θ ≤ a² d`.
  Hence `(n - 1)(n - 2) Σ w θ ≤ a² Σ w d + (n - 1)(n - 2) Σ_long w d`.
* `mul_longSum_le_of_pow_le`: for `u ≥ 1` a long diagram has weight at most `c u^{-(a+1)(a+2)}`,
  while one diagram inside a square gives `c ≤ n^{2n} u^{4 s n} Σ w d` for `n ≤ s²`.
* `mul_longSum_le_of_one`: for `u = 1` the weight is a constant times `d²`. A long diagram has
  `(a + 2)! d² ≤ 2^n n!`, while the largest `d` satisfies `n! ≤ 2^n d²`.

So the long diagrams carry a small part of `Σ w d` if `a` grows like `n`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.ClassicalShare

open Finset QOU.BraidKnot QOU.BraidKnot.SpechtClassification QOU.BraidKnot.FirstThreeLabels
open QOU.BraidKnot.GelfandZetlinTrace QOU.HookWeightBounds
open QOU.HookProductFactorial (hooks)
open QOU.SchurWeyl.PlancherelWeightBar (hookProd)
open QOU.SchurWeyl.TableauCells (cellOf cellOf_mem)

/-- The trace of a 3-cycle on `S^μ`. -/
noncomputable def cycleTrace (μ : YoungDiagram) : ℤ := row μ - hook μ + column μ

/-- The dimension of `S^μ`. -/
noncomputable def dim (μ : YoungDiagram) : ℕ := row μ + 2 * hook μ + column μ

-- The sums below use the enumeration of `FirstThreeLabels`.
attribute [-instance] SeminormalCharacterConnector.instFintypeSYT

variable {m : ℕ}

theorem cycleTrace_le_dim (μ : YoungDiagram) : cycleTrace μ ≤ dim μ := by
  rw [cycleTrace, dim]; push_cast; linarith [Int.natCast_nonneg (hook μ)]

theorem neg_dim_le (i : PartitionIndex (m + 3)) : -(dim i.1 : ℤ) ≤ (m + 1) * cycleTrace i.1 := by
  have h := hook_le i
  zify at h
  rw [cycleTrace, dim]; push_cast; linarith

/-- Short rows and columns make the trace of a 3-cycle small. -/
theorem cycleTrace_le (i : PartitionIndex (m + 3)) {a : ℕ}
    (ha : ∀ x ∈ i.1.cells, x.1 ≤ a ∧ x.2 ≤ a) :
    ((m : ℤ) + 2) * (m + 1) * cycleTrace i.1 ≤ a ^ 2 * dim i.1 := by
  have h1 := sum_sq_last i
  have h2 : ∑ T : SYT i.1, contentVec T (m + 2) * contentVec T (m + 2) ≤
      ∑ _T : SYT i.1, (a : ℤ) ^ 2 := by
    refine sum_le_sum fun T _ => ?_
    have hc := ha _ (cellOf_mem T (k := m + 2 + 1)
      ⟨by omega, (show i.1.cells.card = m + 3 from i.2).ge⟩)
    rw [← sq, sq_le_sq, contentVec, JucysMurphy.cellContent, abs_le, Nat.abs_cast]
    constructor <;> omega
  rw [sum_const, card_univ, card_syt, h1, nsmul_eq_mul] at h2
  rw [cycleTrace, dim]
  push_cast at h2 ⊢
  have h3 : (0 : ℤ) ≤ (m + 2) * (row i.1 + 2 * hook i.1 + column i.1) := by positivity
  linarith

theorem sum_dim_le : ∑ i : PartitionIndex (m + 3), dim i.1 ≤ (m + 3).factorial := by
  rw [← sum_card_sq]
  refine sum_le_sum fun i _ => ?_
  rw [dim, ← card_syt i, sq]
  exact Nat.le_mul_self _

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {u v : R}

/-- The weighted trace of a 3-cycle. -/
noncomputable def traceSum {n : ℕ} (w : PartitionIndex n → R) : R := ∑ i, w i * cycleTrace i.1

/-- The weighted dimension. -/
noncomputable def dimSum {n : ℕ} (w : PartitionIndex n → R) : R := ∑ i, w i * dim i.1

theorem neg_dimSum_le {w : PartitionIndex (m + 3) → R} (hw : ∀ i, 0 ≤ w i) :
    -dimSum w ≤ (m + 1) * traceSum w := by
  rw [dimSum, traceSum, mul_sum, ← sum_neg_distrib]
  refine sum_le_sum fun i _ => ?_
  have h := (Int.cast_le (R := R)).2 (neg_dim_le i)
  push_cast at h
  have h' := mul_le_mul_of_nonneg_left h (hw i)
  linarith

/-- A diagram with a cell that has a coordinate larger than `a`. -/
def Long (a : ℕ) (μ : YoungDiagram) : Prop := ∃ x ∈ μ.cells, a < x.1 ∨ a < x.2

instance (a : ℕ) : DecidablePred (Long a) := fun μ =>
  inferInstanceAs (Decidable (∃ x ∈ μ.cells, a < x.1 ∨ a < x.2))

/-- The part of the weighted dimension that comes from the long diagrams. -/
noncomputable def longSum {n : ℕ} (a : ℕ) (w : PartitionIndex n → R) : R :=
  ∑ i with Long a i.1, w i * dim i.1

theorem dim_pos (i : PartitionIndex (m + 3)) : 0 < dim i.1 := by
  have h := card_syt_pos i
  rwa [card_syt] at h

theorem traceSum_le {w : PartitionIndex (m + 3) → R} (hw : ∀ i, 0 ≤ w i) (a : ℕ) :
    ((m : R) + 2) * (m + 1) * traceSum w ≤
      a ^ 2 * dimSum w + (m + 2) * (m + 1) * longSum a w := by
  have hm : (0 : R) ≤ (m + 2) * (m + 1) := by positivity
  rw [traceSum, dimSum, longSum, sum_filter, mul_sum, mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun i _ => ?_
  have hd : (0 : R) ≤ w i * dim i.1 := mul_nonneg (hw i) (Nat.cast_nonneg _)
  split_ifs with h
  · have h3 := (Int.cast_le (R := R)).2 (cycleTrace_le_dim i.1)
    push_cast at h3
    have h5 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h3 (hw i)) hm
    exact h5.trans (le_add_of_nonneg_left (mul_nonneg (sq_nonneg _) hd))
  · have h1 := (Int.cast_le (R := R)).2 (cycleTrace_le i (a := a) fun x hx =>
      ⟨not_lt.1 fun h' => h ⟨x, hx, Or.inl h'⟩, not_lt.1 fun h' => h ⟨x, hx, Or.inr h'⟩⟩)
    push_cast at h1
    have h2 := mul_le_mul_of_nonneg_left h1 (hw i)
    linarith

section Weights

variable (huv : u * v = 1) (hu : 1 ≤ u) {w : PartitionIndex (m + 3) → R}
  (hw : ∀ i, 0 ≤ w i) {c : R} (hB : ∀ i, w i * hookProd u v i.1 ^ 2 = c)

include huv hu

theorem inv_mem : 0 ≤ v ∧ v ≤ 1 := by
  have h0 : 0 < u := zero_lt_one.trans_le hu
  have hv : 0 < v := pos_of_mul_pos_right (huv ▸ zero_lt_one) h0.le
  exact ⟨hv.le, huv ▸ le_mul_of_one_le_left hv.le hu⟩

include hw hB

theorem weight_le (i : PartitionIndex (m + 3)) : w i ≤ c * v ^ (2 * energy i.1) := by
  obtain ⟨hv, -⟩ := inv_mem huv hu
  have hu0 : 0 ≤ u := zero_le_one.trans hu
  have h1 : u ^ (2 * energy i.1) ≤ hookProd u v i.1 ^ 2 := by
    rw [Nat.mul_comm, pow_mul]
    exact pow_le_pow_left₀ (pow_nonneg hu0 _) (pow_energy_le hu0 hv _) 2
  calc w i = w i * u ^ (2 * energy i.1) * v ^ (2 * energy i.1) := by
        rw [mul_assoc, ← mul_pow, huv, one_pow, mul_one]
    _ ≤ w i * hookProd u v i.1 ^ 2 * v ^ (2 * energy i.1) :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h1 (hw i)) (pow_nonneg hv _)
    _ = _ := by rw [hB]

theorem longSum_le (hc : 0 ≤ c) (a : ℕ) :
    longSum a w ≤ c * v ^ ((a + 1) * (a + 2)) * (m + 3).factorial := by
  obtain ⟨hv, hv1⟩ := inv_mem huv hu
  have hE : 0 ≤ c * v ^ ((a + 1) * (a + 2)) := mul_nonneg hc (pow_nonneg hv _)
  have h1 : ∑ i : PartitionIndex (m + 3), (dim i.1 : R) ≤ (m + 3).factorial := by
    exact_mod_cast (sum_dim_le (m := m))
  refine le_trans ?_ (mul_le_mul_of_nonneg_left h1 hE)
  rw [longSum, mul_sum]
  refine (sum_le_sum fun i hi => ?_).trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
    fun i _ _ => mul_nonneg hE (Nat.cast_nonneg _))
  refine mul_le_mul_of_nonneg_right ((weight_le huv hu hw hB i).trans
    (mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one hv hv1 ?_) hc)) (Nat.cast_nonneg _)
  obtain ⟨x, hx, h⟩ := (mem_filter.1 hi).2
  exact le_two_mul_energy (a := a + 1) hx h

theorem le_mul_dimSum {s : ℕ} (hs : 0 < s) (hn : m + 3 ≤ s * s) :
    c ≤ ((m + 3 : ℕ) : R) ^ (2 * (m + 3)) * u ^ (4 * s * (m + 3)) * dimSum w := by
  obtain ⟨hv, hv1⟩ := inv_mem huv hu
  have hu0 : 0 ≤ u := zero_le_one.trans hu
  let i : PartitionIndex (m + 3) := ⟨boxDiagram (m + 3) s, card_boxDiagram hs⟩
  have hc : i.1.cells.card = m + 3 := i.2
  have h1 := hookProd_le hu hv hv1 i.1
  rw [hc] at h1
  have h0 : 0 ≤ hookProd u v i.1 := (pow_nonneg hu0 _).trans (pow_energy_le hu0 hv _)
  have h2 : hookProd u v i.1 ^ 2 ≤
      ((m + 3 : ℕ) : R) ^ (2 * (m + 3)) * u ^ (4 * s * (m + 3)) := by
    refine (pow_le_pow_left₀ h0 h1 2).trans ?_
    rw [mul_pow, ← pow_mul, ← pow_mul, Nat.mul_comm (m + 3) 2]
    refine mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hu ?_) (pow_nonneg (Nat.cast_nonneg _) _)
    have := energy_boxDiagram_le hs hn
    calc energy i.1 * 2 ≤ 2 * s * (m + 3) * 2 := Nat.mul_le_mul_right 2 this
      _ = 4 * s * (m + 3) := by ring
  have hd : (1 : R) ≤ dim i.1 := by exact_mod_cast dim_pos i
  have h3 : w i ≤ dimSum w :=
    (le_mul_of_one_le_right (hw i) hd).trans (single_le_sum
      (f := fun i : PartitionIndex (m + 3) => w i * (dim i.1 : R))
      (fun j _ => mul_nonneg (hw j) (Nat.cast_nonneg _)) (mem_univ i))
  calc c = hookProd u v i.1 ^ 2 * w i := by rw [mul_comm, hB]
    _ ≤ _ := mul_le_mul h2 h3 (hw i) (mul_nonneg (pow_nonneg (Nat.cast_nonneg _) _)
        (pow_nonneg hu0 _))

/-- The long diagrams for `u ≥ 1`. -/
theorem mul_longSum_le_of_pow_le (hc : 0 ≤ c) {s a j : ℕ} (hs : 0 < s) (hn : m + 3 ≤ s * s)
    (h : (j : R) * (m + 3).factorial * ((m + 3 : ℕ) : R) ^ (2 * (m + 3)) *
      u ^ (4 * s * (m + 3)) ≤ u ^ ((a + 1) * (a + 2))) :
    (j : R) * longSum a w ≤ dimSum w := by
  obtain ⟨hv, hv1⟩ := inv_mem huv hu
  have hD : 0 ≤ dimSum w := sum_nonneg fun i _ => mul_nonneg (hw i) (Nat.cast_nonneg _)
  have hj : (0 : R) ≤ j := Nat.cast_nonneg _
  have hf : (0 : R) ≤ (m + 3).factorial := Nat.cast_nonneg _
  have hE : 0 ≤ v ^ ((a + 1) * (a + 2)) := pow_nonneg hv _
  have h1 := mul_le_mul_of_nonneg_left (longSum_le huv hu hw hB hc a) hj
  have h2 := mul_le_mul_of_nonneg_left (le_mul_dimSum huv hu hw hB hs hn)
    (mul_nonneg (mul_nonneg hj hf) hE)
  have h3 := mul_le_mul_of_nonneg_right h (mul_nonneg hE hD)
  have h4 : u ^ ((a + 1) * (a + 2)) * (v ^ ((a + 1) * (a + 2)) * dimSum w) = dimSum w := by
    rw [← mul_assoc, ← mul_pow, huv, one_pow, one_mul]
  rw [h4] at h3
  linarith

end Weights

/-- The number of standard tableaux, in the notation of the hook length formula. -/
theorem dim_mul_hooks (i : PartitionIndex (m + 3)) : dim i.1 * hooks i.1 = (m + 3).factorial := by
  have h := HookProductFactorial.num_mul_hooks i.1
  rw [show i.1.cells.card = m + 3 from i.2, QOU.Mathlib.numStandardYoungTableaux_eq_natCard,
    Nat.card_eq_fintype_card] at h
  rw [← h, dim, ← card_syt i]

/-- The long diagrams have few tableaux. -/
theorem sum_long_cube_le {a j : ℕ} (h : j ^ 2 * 16 ^ (m + 3) ≤ (a + 2).factorial) :
    j * ∑ i : PartitionIndex (m + 3) with Long a i.1, dim i.1 ^ 3 ≤
      ∑ i : PartitionIndex (m + 3), dim i.1 ^ 3 := by
  haveI : Nonempty (PartitionIndex (m + 3)) := ⟨⟨boxDiagram (m + 3) 1, card_boxDiagram one_pos⟩⟩
  obtain ⟨i₀, -, hM⟩ := exists_max_image univ (fun i : PartitionIndex (m + 3) => dim i.1)
    univ_nonempty
  set M := dim i₀.1
  have hsq : ∑ i : PartitionIndex (m + 3), dim i.1 ^ 2 = (m + 3).factorial := by
    rw [← sum_card_sq]
    exact sum_congr rfl fun i _ => by rw [card_syt, dim]
  have h1 : (m + 3).factorial ≤ 2 ^ (m + 3) * M ^ 2 := by
    rw [← hsq]
    refine (sum_le_card_nsmul _ _ (M ^ 2) fun i hi => Nat.pow_le_pow_left (hM i hi) 2).trans ?_
    rw [card_univ, smul_eq_mul]
    exact Nat.mul_le_mul_right _ (HookProductFactorial.card_partitionIndex_le _)
  have h2 : ∀ i : PartitionIndex (m + 3), Long a i.1 → 2 ^ (m + 3) * j * dim i.1 ≤ M := by
    rintro i ⟨x, hx, hxa⟩
    have h3 := HookProductFactorial.factorial_mul_factorial_le hx (b := a + 2) (by omega)
    rw [show i.1.cells.card = m + 3 from i.2] at h3
    have h4 : (a + 2).factorial * dim i.1 ^ 2 ≤ 2 ^ (m + 3) * (m + 3).factorial := by
      refine Nat.le_of_mul_le_mul_left ?_ (m + 3).factorial_pos
      calc _ = (a + 2).factorial * (m + 3).factorial * dim i.1 ^ 2 := by ring
        _ ≤ 2 ^ (m + 3) * hooks i.1 ^ 2 * dim i.1 ^ 2 := Nat.mul_le_mul_right _ h3
        _ = 2 ^ (m + 3) * (dim i.1 * hooks i.1) ^ 2 := by ring
        _ = _ := by rw [dim_mul_hooks]; ring
    refine (Nat.pow_le_pow_iff_left two_ne_zero).1 ?_
    refine Nat.le_of_mul_le_mul_left ?_ (show 0 < 4 ^ (m + 3) by positivity)
    have h16 : (16 : ℕ) ^ (m + 3) = 4 ^ (m + 3) * (2 ^ (m + 3)) ^ 2 := by
      rw [← pow_mul, mul_comm (m + 3) 2, pow_mul, ← mul_pow]; rfl
    have h44 : (4 : ℕ) ^ (m + 3) = 2 ^ (m + 3) * 2 ^ (m + 3) := by rw [← mul_pow]; rfl
    calc _ = j ^ 2 * 16 ^ (m + 3) * dim i.1 ^ 2 := by rw [h16]; ring
      _ ≤ (a + 2).factorial * dim i.1 ^ 2 := Nat.mul_le_mul_right _ h
      _ ≤ 2 ^ (m + 3) * (2 ^ (m + 3) * M ^ 2) := h4.trans (Nat.mul_le_mul_left _ h1)
      _ = _ := by rw [h44]; ring
  refine Nat.le_of_mul_le_mul_left ?_ (show 0 < 2 ^ (m + 3) by positivity)
  calc _ = ∑ i : PartitionIndex (m + 3) with Long a i.1,
        2 ^ (m + 3) * j * dim i.1 * dim i.1 ^ 2 := by
        rw [mul_sum, mul_sum]; exact sum_congr rfl fun i _ => by ring
    _ ≤ ∑ i : PartitionIndex (m + 3) with Long a i.1, M * dim i.1 ^ 2 :=
        sum_le_sum fun i hi => Nat.mul_le_mul_right _ (h2 i (mem_filter.1 hi).2)
    _ ≤ ∑ i : PartitionIndex (m + 3), M * dim i.1 ^ 2 := sum_le_sum_of_subset (filter_subset _ _)
    _ = M * (m + 3).factorial := by rw [← mul_sum, hsq]
    _ ≤ M * (2 ^ (m + 3) * M ^ 2) := Nat.mul_le_mul_left _ h1
    _ = 2 ^ (m + 3) * M ^ 3 := by ring
    _ ≤ _ := Nat.mul_le_mul_left _ (single_le_sum
        (f := fun i : PartitionIndex (m + 3) => dim i.1 ^ 3) (fun _ _ => Nat.zero_le _)
        (mem_univ i₀))

/-- The long diagrams for `u = 1`. -/
theorem mul_longSum_le_of_one {w : PartitionIndex (m + 3) → R} {c : R} (hc : 0 ≤ c)
    (hB : ∀ i, w i * hookProd 1 1 i.1 ^ 2 = c) {a j : ℕ}
    (h : j ^ 2 * 16 ^ (m + 3) ≤ (a + 2).factorial) : (j : R) * longSum a w ≤ dimSum w := by
  have hF : (0 : R) < ((m + 3).factorial : R) ^ 2 :=
    pow_pos (Nat.cast_pos.2 (Nat.factorial_pos _)) 2
  have key : ∀ i : PartitionIndex (m + 3),
      ((m + 3).factorial : R) ^ 2 * (w i * dim i.1) = c * ((dim i.1 ^ 3 : ℕ) : R) := by
    intro i
    have h1 : hookProd (1 : R) 1 i.1 = hooks i.1 := by
      simp [hookProd, hooks, QOU.SchurWeyl.PlancherelWeightBar.qInt]
    rw [← dim_mul_hooks i, ← hB i, h1]
    push_cast
    ring
  refine le_of_mul_le_mul_left ?_ hF
  have h1 : ((m + 3).factorial : R) ^ 2 * longSum a w =
      c * ((∑ i : PartitionIndex (m + 3) with Long a i.1, dim i.1 ^ 3 : ℕ) : R) := by
    rw [longSum, mul_sum, Nat.cast_sum, mul_sum]
    exact sum_congr rfl fun i _ => key i
  have h2 : ((m + 3).factorial : R) ^ 2 * dimSum w =
      c * ((∑ i : PartitionIndex (m + 3), dim i.1 ^ 3 : ℕ) : R) := by
    rw [dimSum, mul_sum, Nat.cast_sum, mul_sum]
    exact sum_congr rfl fun i _ => key i
  rw [mul_left_comm, h1, h2, mul_left_comm]
  refine mul_le_mul_of_nonneg_left ?_ hc
  exact_mod_cast sum_long_cube_le h

end QOU.BraidKnot.ClassicalShare
