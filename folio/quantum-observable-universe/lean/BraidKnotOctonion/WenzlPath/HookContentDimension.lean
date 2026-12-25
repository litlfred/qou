import BraidKnotOctonion.WenzlPath.TraceParameters
import BraidKnotOctonion.HookProductMonoidBridge
import BraidKnotOctonion.SYTBetaGapVandermonde

/-!
# Hook lengths, contents and differences of rows

For every map `f` from `ℕ` to a commutative monoid and every Young diagram `μ` with at most `k` rows,

`∏_c f(k + j - i) · ∏_{r<s<k} f(s - r) = ∏_c f(h(c)) · ∏_{r<s<k} f(μ_r - μ_s + s - r)`,

where `c = (i, j)` runs over the boxes of `μ` (`prod_content_mul`). For `f(d) = u^d - u^{-d}` this says
that the hook-content product of a diagram is the quantum Weyl dimension formula (`dim_shape`).
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset YoungDiagram QOU.Mathlib.SYTBeta

section Monoid

theorem length_filter_range {c : ℕ} (k : ℕ) (h : c ≤ k) :
    ((List.range k).filter fun i => i < c).length = c := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [List.range_add, List.filter_append, List.filter_eq_self.2 fun i hi => by
    simpa using List.mem_range.1 hi, List.filter_eq_nil_iff.2 fun i hi => by
    obtain ⟨j, _, rfl⟩ := List.mem_map.1 hi; simp, List.append_nil, List.length_range]

variable {M : Type*} [CommMonoid M] (f : ℕ → M)

theorem descFactF_eq (n : ℕ) : descFactF f n = ∏ l ∈ range n, f (l + 1) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [descFactF_succ, ih, prod_range_succ, mul_comm]

theorem prod_row (a b : ℕ) :
    (∏ j ∈ range a, f (b + 1 + j)) * descFactF f b = descFactF f (a + b) := by
  induction a with
  | zero => rw [prod_range_zero, one_mul, Nat.zero_add]
  | succ a ih =>
    rw [prod_range_succ, mul_right_comm, ih, show a + 1 + b = (a + b) + 1 by omega, descFactF_succ,
      mul_comm, show b + 1 + a = a + b + 1 by omega]

/-- A product over the boxes, row by row. -/
theorem prod_cells_rows {μ : YoungDiagram} {k : ℕ} (hk : μ.colLen 0 ≤ k) (g : ℕ × ℕ → M) :
    ∏ c ∈ μ.cells, g c = ∏ i ∈ range k, ∏ j ∈ range (μ.rowLen i), g (i, j) := by
  rw [cells_biUnion' μ, prod_biUnion (rows_disjoint μ (μ.colLen 0)),
    prod_congr rfl fun i _ => row_prodF μ g i]
  refine prod_subset (range_subset_range.2 hk) fun i _ hi => ?_
  have h0 : μ.rowLen i = 0 := by
    by_contra h
    exact hi (mem_range.2 (mem_iff_lt_colLen.1 (mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h))))
  rw [h0, prod_range_zero]

/-- **Contents, hook lengths and differences of rows.** -/
theorem prod_content_mul {μ : YoungDiagram} {k : ℕ} (hk : μ.colLen 0 ≤ k) :
    (∏ c ∈ μ.cells, f (k + c.2 - c.1)) * ∏ i ∈ range k, ∏ l ∈ range (k - (i + 1)), f (l + 1)
      = (∏ c ∈ μ.cells, f (μ.hookLength c.1 c.2))
        * ∏ i ∈ range k, ∏ l ∈ range (k - (i + 1)),
            f (μ.rowLen i + (l + 1) - μ.rowLen (i + 1 + l)) := by
  set t := (List.range k).map μ.rowLen with ht
  have hlen : t.length = k := by simp [ht]
  have hget : ∀ i < k, t.getD i 0 = μ.rowLen i := fun i hi => by
    rw [List.getD_eq_getElem _ _ (by omega)]; simp [ht]
  have hs : List.Pairwise (· ≥ ·) t := by
    rw [ht, List.Pairwise, List.pairwise_map]
    exact List.pairwise_lt_range.imp fun h => μ.rowLen_anti _ _ h.le
  have hcol : ∀ i < k, ∀ j < μ.rowLen i, QOU.BraidKnot.IdentityI.colLen t j = μ.colLen j := by
    intro i hi j hj
    have h1 : ∀ i, (j < μ.rowLen i ↔ i < μ.colLen j) := fun i => by
      rw [← mem_iff_lt_rowLen, mem_iff_lt_colLen]
    have h2 : μ.colLen j ≤ k := (μ.colLen_anti _ _ (Nat.zero_le j)).trans hk
    rw [QOU.BraidKnot.IdentityI.colLen, ht]
    simp only [List.filter_map, List.length_map, Function.comp_def, h1]
    exact length_filter_range _ h2
  have key := prodHooksF_mul_betaGapProdF f t hs
  rw [prodHooksF, list_range_map_prod', list_range_map_prod', list_range_map_prod', hlen] at key
  have e1 : ∀ i ∈ range k, ((List.range (t.getD i 0)).map
      (fun j => f ((t.getD i 0 - j) + (QOU.BraidKnot.IdentityI.colLen t j - i) - 1))).prod
      = ∏ j ∈ range (μ.rowLen i), f (μ.hookLength i j) := fun i hi => by
    have hi' := mem_range.1 hi
    rw [list_range_map_prod', hget i hi']
    refine prod_congr rfl fun j hj => ?_
    have hj' := mem_range.1 hj
    rw [hcol i hi' j hj', hookLength_eq_of_mem μ (mem_iff_lt_rowLen.mpr hj')]
  have e2 : ∀ i ∈ range k, betaGapProdF f (t.getD i 0) (t.drop (i + 1))
      = ∏ l ∈ range (k - (i + 1)), f (μ.rowLen i + (l + 1) - μ.rowLen (i + 1 + l)) := fun i hi => by
    have hi' := mem_range.1 hi
    rw [betaGapProdF_eq_prod_range, List.length_drop, hlen, hget i hi']
    refine prod_congr rfl fun l hl => ?_
    have hl' := mem_range.1 hl
    rw [show (t.drop (i + 1)).getD l 0 = t.getD (i + 1 + l) 0 by
      simp [List.getD_eq_getElem?_getD], hget _ (by omega)]
  have e3 : ∀ i ∈ range k, descFactF f (t.getD i 0 + (t.drop (i + 1)).length)
      = (∏ j ∈ range (μ.rowLen i), f (k + j - i)) * ∏ l ∈ range (k - (i + 1)), f (l + 1) :=
      fun i hi => by
    have hi' := mem_range.1 hi
    rw [List.length_drop, hlen, hget i hi', ← prod_row, descFactF_eq]
    congr 1
    exact prod_congr rfl fun j _ => by congr 1; omega
  rw [prod_congr rfl e1, prod_congr rfl e2, prod_congr rfl e3, prod_mul_distrib] at key
  rw [prod_cells_rows hk, prod_cells_rows hk, key]

end Monoid

/-! ## The quantum Weyl dimension formula -/

section Weyl

variable {R : Type*} [CommRing R] (u : Rˣ)

/-- `dim` as a product over `r < k`, `l < k - r - 1`. -/
theorem dim_eq_range {k : ℕ} (x : ℕ → ℤ) : dim u (fun r : Fin k => x r)
    = ∏ i ∈ range k, ∏ l ∈ range (k - (i + 1)), br u (x i - x (i + 1 + l)) := by
  rw [dim, ← Fin.prod_univ_eq_prod_range (fun i => ∏ l ∈ range (k - (i + 1)), br u (x i - x (i + 1 + l)))]
  refine prod_congr rfl fun r _ => ?_
  have h1 := Fin.prod_univ_eq_prod_range (fun s : ℕ => if (r : ℕ) < s then br u (x r - x s) else 1) k
  rw [show (∏ s : Fin k, if r < s then br u (x r - x s) else 1)
    = ∏ s : Fin k, if (r : ℕ) < s then br u (x r - x s) else 1 from rfl, h1]
  have h2 : (r + 1) + (k - (r + 1)) = k := by have := r.isLt; omega
  have h3 := prod_range_add (fun s => if (r : ℕ) < s then br u (x r - x s) else 1) (r + 1) (k - (r + 1))
  rw [h2] at h3
  rw [h3]
  rw [prod_eq_one fun s hs => if_neg (by have := mem_range.1 hs; omega), one_mul]
  exact prod_congr rfl fun l _ => if_pos (by omega)

/-- The point `(μ_r - r)_r` of a diagram with at most `k` rows. -/
def shapePt (k : ℕ) (μ : YoungDiagram) (r : Fin k) : ℤ := μ.rowLen r - (r : ℕ)

/-- **The hook-content product is the quantum Weyl dimension formula**, without division:
`∏_c [k + j - i] · dim(0) = ∏_c [h(c)] · dim(μ)`. -/
theorem dim_shape {k : ℕ} {μ : YoungDiagram} (hk : μ.colLen 0 ≤ k) :
    (∏ c ∈ μ.cells, br u (k + c.2 - c.1)) * dim u (fun r : Fin k => -((r : ℕ) : ℤ))
      = (∏ c ∈ μ.cells, br u (μ.hookLength c.1 c.2)) * dim u (shapePt k μ) := by
  have h := prod_content_mul (fun d => br u (d : ℤ)) hk
  rw [show shapePt k μ = fun r : Fin k => (fun i : ℕ => (μ.rowLen i : ℤ) - i) r from rfl,
    dim_eq_range u (fun i : ℕ => -(i : ℤ)), dim_eq_range u (fun i : ℕ => (μ.rowLen i : ℤ) - i)]
  convert h using 2
  · refine prod_congr rfl fun c hc => ?_
    have h1 : c.1 < μ.colLen c.2 := mem_iff_lt_colLen.1 ((mem_cells c).1 hc)
    have h2 := μ.colLen_anti _ _ (Nat.zero_le c.2)
    congr 1
    omega
  · refine prod_congr rfl fun i _ => prod_congr rfl fun l _ => ?_
    congr 1; push_cast; ring
  · refine prod_congr rfl fun i _ => prod_congr rfl fun l _ => ?_
    have h2 := μ.rowLen_anti i (i + 1 + l) (by omega)
    congr 1; omega

end Weyl

end QOU.WenzlPath.Alcove
