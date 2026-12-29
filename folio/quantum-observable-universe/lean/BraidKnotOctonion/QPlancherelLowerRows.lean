import BraidKnotOctonion.QPlancherelProcess

/-!
# The q-Plancherel mass below a row

Let `0 < q` and let the chain of `QOU.QPlancherelProcess` grow Young diagrams one box at a time.
Rows are numbered from `0`.

* `sum_lower_transition_le`: from every diagram, the next box lands in a row `≥ k` with probability at
  most `q^k`.
* `mean_lowerCells_le`: under `M_{n,q}` the mean number of boxes in the rows `≥ k` is at most `n q^k`.

**Why.** Delete the first `k` rows of `λ`. The hooks of the boxes that remain do not change
(`hook_dropRows`), and an addable box of `λ` in a row `≥ k` is an addable box of what remains. A new
box there lengthens the hooks of the deleted boxes, so passing to the smaller diagram loses a factor
at most `1` for each of them, and the row number gives `q^k`. The transition probabilities of the
smaller diagram sum to one.

The base is any linearly ordered commutative ring in which the `{n}_q`, `n ≥ 1`, are units.
-/

set_option autoImplicit false

namespace QOU.QPlancherelLowerRows

open Finset QOU.SchurWeyl QOU.QPlancherelProcess QOU.Mathlib
open QOU.QBeta.WenzlWeight (nPart hook)

/-! ### Deleting the first rows -/

/-- The diagram `λ` without its first `k` rows. -/
noncomputable def dropRows (k : ℕ) (ν : YoungDiagram) : YoungDiagram where
  cells := ν.cells.preimage (fun x : ℕ × ℕ => (x.1 + k, x.2)) (by
    rintro ⟨a, b⟩ _ ⟨c, d⟩ _ h
    simpa using h)
  isLowerSet := by
    rintro ⟨a, b⟩ ⟨c, d⟩ h hx
    simp only [coe_preimage, Set.mem_preimage, mem_coe, Finset.mem_preimage, YoungDiagram.mem_cells] at hx ⊢
    exact (Finset.mem_preimage (f := fun x : ℕ × ℕ => (x.1 + k, x.2))).2
      (ν.up_left_mem (Nat.add_le_add_right h.1 k) h.2
        ((Finset.mem_preimage (f := fun x : ℕ × ℕ => (x.1 + k, x.2))).1 hx))

theorem mem_dropRows {k : ℕ} {ν : YoungDiagram} {x : ℕ × ℕ} :
    x ∈ dropRows k ν ↔ (x.1 + k, x.2) ∈ ν := by
  rw [← YoungDiagram.mem_cells, ← YoungDiagram.mem_cells]
  simp only [dropRows]
  exact Finset.mem_preimage

theorem rowLen_dropRows (k : ℕ) (ν : YoungDiagram) (i : ℕ) :
    (dropRows k ν).rowLen i = ν.rowLen (i + k) :=
  eq_of_forall_lt_iff fun j => by
    rw [← YoungDiagram.mem_iff_lt_rowLen, ← YoungDiagram.mem_iff_lt_rowLen, mem_dropRows]

theorem colLen_dropRows (k : ℕ) (ν : YoungDiagram) (j : ℕ) :
    (dropRows k ν).colLen j = ν.colLen j - k :=
  eq_of_forall_lt_iff fun i => by
    rw [← YoungDiagram.mem_iff_lt_colLen, mem_dropRows, YoungDiagram.mem_iff_lt_colLen]
    exact Nat.lt_sub_iff_add_lt.symm

theorem hook_dropRows (k : ℕ) (ν : YoungDiagram) (x : ℕ × ℕ) :
    hook (dropRows k ν) x = hook ν (x.1 + k, x.2) := by
  simp only [hook, rowLen_dropRows, colLen_dropRows]
  omega

theorem isAddableCell_dropRows {k : ℕ} {ν : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell ν s)
    (hk : k ≤ s.1) : IsAddableCell (dropRows k ν) (s.1 - k, s.2) := by
  obtain ⟨h0, h1, h2⟩ := hs
  simp only [IsAddableCell, mem_dropRows, Nat.sub_add_cancel hk]
  refine ⟨h0, ?_, h2⟩
  by_cases h : s.1 = k
  · exact Or.inl (by omega)
  · refine Or.inr ?_
    rw [show s.1 - k - 1 + k = s.1 - 1 by omega]
    exact h1.resolve_left (by omega)

theorem dropRows_addCell {k : ℕ} {ν : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell ν s)
    (hk : k ≤ s.1) :
    dropRows k (addCell ν s hs) = addCell (dropRows k ν) (s.1 - k, s.2)
      (isAddableCell_dropRows hs hk) := by
  ext x
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, mem_dropRows, mem_addCell, mem_addCell,
    mem_dropRows, Prod.ext_iff, Prod.ext_iff]
  refine or_congr_left (and_congr_left fun _ => ?_)
  change x.1 + k = s.1 ↔ x.1 = s.1 - k
  omega

/-! ### One step of the chain -/

section Ring

variable {R : Type*} [CommRing R]

/-- The hook factors of the first `k` rows. -/
def upperProd (q : R) (k : ℕ) (ν : YoungDiagram) : R :=
  ∏ c ∈ ν.cells with c.1 < k, qnum q (hookLength ν c)

theorem hookProd_split (q : R) (k : ℕ) (ν : YoungDiagram) :
    hookProd q ν = upperProd q k ν * hookProd q (dropRows k ν) := by
  rw [hookProd, upperProd, ← prod_filter_mul_prod_filter_not ν.cells (fun c => c.1 < k)]
  congr 1
  symm
  refine prod_bij (fun x _ => (x.1 + k, x.2)) ?_ ?_ ?_ ?_
  · intro x hx
    rw [mem_filter, YoungDiagram.mem_cells]
    exact ⟨mem_dropRows.mp ((YoungDiagram.mem_cells x).mp hx), by simp⟩
  · intro x _ y _ h
    simpa [Prod.ext_iff] using h
  · intro y hy
    rw [mem_filter, YoungDiagram.mem_cells, not_lt] at hy
    have e : ((y.1 - k) + k, y.2) = y := by rw [Nat.sub_add_cancel hy.2]
    exact ⟨(y.1 - k, y.2), (YoungDiagram.mem_cells _).mpr (mem_dropRows.mpr (e.symm ▸ hy.1 :)), e⟩
  · intro x hx
    have hx' := (YoungDiagram.mem_cells _).mpr (mem_dropRows.mp ((YoungDiagram.mem_cells x).mp hx))
    rw [hookLength_eq_hook hx, hookLength_eq_hook hx', hook_dropRows]

/-- The weight with which the chain adds the box `s` to `ν`. -/
noncomputable def boxWeight (q : R) (ν : YoungDiagram) (s : {s : ℕ × ℕ // IsAddableCell ν s}) : R :=
  q ^ s.1.1 * hookProd q ν * Ring.inverse (hookProd q (addCell ν s.1 s.2))

end Ring

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {q : A}

theorem inverse_pos {a : A} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a :=
  pos_of_mul_pos_right (Ring.mul_inverse_cancel a hu ▸ one_pos) ha.le

theorem boxWeight_pos (h0 : 0 < q) (hq : ∀ n, 0 < n → IsUnit (qnum q n)) (ν : YoungDiagram)
    (s : {s : ℕ × ℕ // IsAddableCell ν s}) : 0 < boxWeight q ν s :=
  mul_pos (mul_pos (pow_pos h0 _) (hookProd_pos h0 ν))
    (inverse_pos (hookProd_pos h0 _) (isUnit_hookProd hq _))

theorem qnum_mono (h0 : 0 < q) {m n : ℕ} (h : m ≤ n) : qnum q m ≤ qnum q n :=
  sum_le_sum_of_subset_of_nonneg (range_subset_range.mpr h) fun _ _ _ => (pow_pos h0 _).le

theorem upperProd_pos (h0 : 0 < q) (k : ℕ) (ν : YoungDiagram) : 0 < upperProd q k ν :=
  prod_pos fun _ hc => qnum_pos h0 (hookLength_pos (mem_filter.mp hc).1)

/-- A new box in a row `≥ k` does not shorten the hooks of the first `k` rows. -/
theorem upperProd_le (h0 : 0 < q) {k : ℕ} {ν : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell ν s)
    (hk : k ≤ s.1) : upperProd q k ν ≤ upperProd q k (addCell ν s hs) := by
  have e : (addCell ν s hs).cells.filter (fun c => c.1 < k) = ν.cells.filter fun c => c.1 < k := by
    ext x
    rw [mem_filter, mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_cells, mem_addCell]
    refine ⟨fun h => ⟨h.1.resolve_left fun e => ?_, h.2⟩, fun h => ⟨Or.inr h.1, h.2⟩⟩
    exact absurd h.2 (by rw [e]; omega)
  rw [upperProd, upperProd, e]
  refine prod_le_prod₀ (fun c hc => (qnum_pos h0 (hookLength_pos (mem_filter.mp hc).1)).le)
    fun c hc => qnum_mono h0 ?_
  rw [hookLength_addCell_of_mem ν s hs c ((YoungDiagram.mem_cells c).mp (mem_filter.mp hc).1)]
  exact Nat.le_add_right _ _

theorem boxWeight_le (h0 : 0 < q) (hq : ∀ n, 0 < n → IsUnit (qnum q n)) {k : ℕ} {ν : YoungDiagram}
    (s : {s : ℕ × ℕ // IsAddableCell ν s}) (hk : k ≤ s.1.1) :
    boxWeight q ν s ≤ q ^ k * boxWeight q (dropRows k ν)
      ⟨(s.1.1 - k, s.1.2), isAddableCell_dropRows s.2 hk⟩ := by
  set U := upperProd q k ν with hU
  set U' := upperProd q k (addCell ν s.1 s.2) with hU'
  set H := hookProd q (dropRows k ν) with hH
  set H' := hookProd q (dropRows k (addCell ν s.1 s.2)) with hH'
  have e1 : hookProd q ν = U * H := hookProd_split q k ν
  have e2 : hookProd q (addCell ν s.1 s.2) = U' * H' := hookProd_split q k _
  have u1 : IsUnit (U' * H') := e2 ▸ isUnit_hookProd hq _
  have uH : IsUnit H' := isUnit_hookProd hq _
  have uU : IsUnit U' := isUnit_of_mul_isUnit_left u1
  have pU' : 0 < U' := upperProd_pos h0 k _
  have hle : U * Ring.inverse U' ≤ 1 := by
    rw [← Ring.mul_inverse_cancel U' uU]
    exact mul_le_mul_of_nonneg_right (upperProd_le h0 s.2 hk) (inverse_pos pU' uU).le
  have hpos : 0 ≤ q ^ s.1.1 * H * Ring.inverse H' :=
    (mul_pos (mul_pos (pow_pos h0 _) (hookProd_pos h0 _))
      (inverse_pos (hookProd_pos h0 _) uH)).le
  have hinv : Ring.inverse (U' * H') = Ring.inverse U' * Ring.inverse H' :=
    Ring.mul_inverse_rev U' H' |>.trans (mul_comm _ _)
  calc boxWeight q ν s = (U * Ring.inverse U') * (q ^ s.1.1 * H * Ring.inverse H') := by
        rw [boxWeight, e1, e2, hinv]; ring
    _ ≤ 1 * (q ^ s.1.1 * H * Ring.inverse H') := mul_le_mul_of_nonneg_right hle hpos
    _ = _ := by
        rw [boxWeight, ← dropRows_addCell s.2 hk, ← hH, ← hH', one_mul]
        have : q ^ s.1.1 = q ^ k * q ^ (s.1.1 - k) := by rw [← pow_add]; congr 1; omega
        rw [this]; ring

/-- **The next box lands in a row `≥ k` with probability at most `q^k`.** -/
theorem sum_lower_transition_le (h0 : 0 < q) (hq : ∀ n, 0 < n → IsUnit (qnum q n)) (k : ℕ)
    (ν : YoungDiagram) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell ν s} with k ≤ s.1.1, boxWeight q ν s ≤ q ^ k := by
  have h1 : ∑ t, boxWeight q (dropRows k ν) t = 1 := coherence hq (dropRows k ν)
  calc _ ≤ ∑ s : {s : {s : ℕ × ℕ // IsAddableCell ν s} // k ≤ s.1.1},
        q ^ k * boxWeight q (dropRows k ν)
          ⟨(s.1.1.1 - k, s.1.1.2), isAddableCell_dropRows s.1.2 s.2⟩ := by
        rw [← sum_subtype_eq_sum_filter, subtype_univ]
        exact sum_le_sum fun s _ => boxWeight_le h0 hq s.1 s.2
    _ ≤ q ^ k * ∑ t, boxWeight q (dropRows k ν) t := by
        rw [← mul_sum]
        refine mul_le_mul_of_nonneg_left ?_ (pow_pos h0 k).le
        let g : {s : {s : ℕ × ℕ // IsAddableCell ν s} // k ≤ s.1.1} →
            {t : ℕ × ℕ // IsAddableCell (dropRows k ν) t} := fun s =>
          ⟨(s.1.1.1 - k, s.1.1.2), isAddableCell_dropRows s.1.2 s.2⟩
        have hg : Function.Injective g := ?_
        · exact (sum_map univ ⟨g, hg⟩ (boxWeight q (dropRows k ν))).symm.trans_le
            (sum_le_sum_of_subset_of_nonneg (subset_univ _) fun t _ _ =>
              (boxWeight_pos h0 hq _ t).le)
        · rintro ⟨⟨⟨a, b⟩, _⟩, h⟩ ⟨⟨⟨c, d⟩, _⟩, h'⟩ e
          simp only [g, Subtype.mk.injEq, Prod.mk.injEq] at e h h' ⊢
          omega
    _ = q ^ k := by rw [h1, mul_one]

/-! ### Means along the chain -/

/-- The mean of `F` under the q-Plancherel measure on the diagrams with `n` boxes. -/
noncomputable def mean {R : Type*} [CommRing R] (q : R) (n : ℕ) (F : YoungDiagram → R) : R :=
  ∑ μ : Level n, qPlancherel q μ.1 * F μ.1

theorem qPlancherel_nonneg (h0 : 0 < q) (hq : ∀ n, 0 < n → IsUnit (qnum q n)) (μ : YoungDiagram) :
    0 ≤ qPlancherel q μ := by
  rw [qPlancherel_eq hq]
  exact mul_nonneg (mul_pos (pow_pos h0 _) (inverse_pos (hookProd_pos h0 _)
    (isUnit_hookProd hq _))).le (Nat.cast_nonneg _)

theorem mean_mono (h0 : 0 < q) (hq : ∀ n, 0 < n → IsUnit (qnum q n)) {n : ℕ}
    {F G : YoungDiagram → A} (h : ∀ μ : Level n, F μ.1 ≤ G μ.1) : mean q n F ≤ mean q n G :=
  sum_le_sum fun μ _ => mul_le_mul_of_nonneg_left (h μ) (qPlancherel_nonneg h0 hq _)

section Mean

variable {R : Type*} [CommRing R] {p : R} (hp : ∀ n, 0 < n → IsUnit (qnum p n))
include hp

theorem mean_one (n : ℕ) : mean p n (fun _ => 1) = 1 := by
  simp only [mean, mul_one]
  exact (feray_meliot_proposition_2_1 hp n).2.2

/-- One step of the chain: the mean at time `n + 1` is the mean over `λ` of the mean over the next
box. -/
theorem mean_succ (n : ℕ) (F : YoungDiagram → R) :
    mean p (n + 1) F = mean p n fun ν => ∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
      boxWeight p ν s * F (addCell ν s.1 s.2) := by
  have h : ∀ Λ : Level (n + 1), qPlancherel p Λ.1
      = ∑ μ : Level n, qPlancherel p μ.1 * transition p μ.1 Λ.1 := fun Λ => by
    rw [← law_eq hp (n + 1) Λ, law]
    exact sum_congr rfl fun μ _ => by rw [law_eq hp n μ]
  simp only [mean, h, sum_mul]
  rw [sum_comm]
  refine sum_congr rfl fun μ _ => ?_
  simp only [mul_assoc, ← mul_sum]
  congr 1
  simp only [transition, ite_mul, zero_mul]
  rw [← sum_filter, sum_covers_addable μ fun Λ =>
    p ^ (nPart Λ - nPart μ.1) * hookProd p μ.1 * Ring.inverse (hookProd p Λ) * F Λ]
  refine sum_congr rfl fun s _ => ?_
  rw [QOU.SchurWeyl.nPart_addCell, Nat.add_sub_cancel_left, boxWeight]

end Mean

/-- The number of boxes in the rows `≥ k`. -/
def lowerCells (k : ℕ) (μ : YoungDiagram) : ℕ := #{c ∈ μ.cells | k ≤ c.1}

theorem lowerCells_addCell (k : ℕ) {ν : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell ν s) :
    lowerCells k (addCell ν s hs) = lowerCells k ν + if k ≤ s.1 then 1 else 0 := by
  have hc : (addCell ν s hs).cells = insert s ν.cells := rfl
  have hn : s ∉ ν.cells := fun h => hs.1 ((YoungDiagram.mem_cells s).mp h)
  rw [lowerCells, lowerCells, hc, filter_insert]
  split_ifs with h
  · rw [card_insert_of_notMem fun h' => hn (mem_filter.mp h').1]
  · rfl

/-- **The mean number of boxes in the rows `≥ k` is at most `n q^k`.** -/
theorem mean_lowerCells_le (h0 : 0 < q) (hq : ∀ n, 0 < n → IsUnit (qnum q n)) (k : ℕ) :
    ∀ n : ℕ, mean q n (fun μ => (lowerCells k μ : A)) ≤ n * q ^ k
  | 0 => by
    have h : ∀ μ : Level 0, (lowerCells k μ.1 : A) = 0 := fun μ => by
      rw [lowerCells, card_eq_zero.mp μ.2]; simp
    simp [mean, h]
  | n + 1 => by
    rw [mean_succ hq]
    calc _ ≤ mean q n fun ν => (lowerCells k ν : A) + q ^ k := by
          refine mean_mono h0 hq fun μ => ?_
          have e : ∑ s, boxWeight q μ.1 s = 1 := coherence hq μ.1
          calc _ = (∑ s, boxWeight q μ.1 s) * (lowerCells k μ.1 : A)
              + ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s} with k ≤ s.1.1, boxWeight q μ.1 s := by
                rw [sum_mul, sum_filter, ← sum_add_distrib]
                refine sum_congr rfl fun s _ => ?_
                rw [lowerCells_addCell k s.2]
                split_ifs <;> push_cast <;> ring
            _ ≤ _ := by
                rw [e, one_mul]
                exact add_le_add_right (sum_lower_transition_le h0 hq k μ.1) _
      _ = mean q n (fun μ => (lowerCells k μ : A)) + q ^ k := by
          have := mean_one hq n
          simp only [mean, mul_one] at this
          simp only [mean, mul_add, sum_add_distrib, ← sum_mul, this, one_mul]
      _ ≤ _ := by
          have := mean_lowerCells_le h0 hq k n
          push_cast
          linear_combination this

end QOU.QPlancherelLowerRows
