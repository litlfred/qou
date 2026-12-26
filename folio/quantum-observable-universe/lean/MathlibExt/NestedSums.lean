import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Fin.Tuple
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Nested sums and their quasi-shuffle product

For functions `f₁, …, f_m` from `ℕ` to a commutative ring, `trunc [f₁, …, f_m] N` is the sum of
`f₁(k₁) ⋯ f_m(k_m)` over `N > k₁ > ⋯ > k_m`. The product of two such sums is a sum of such sums:
sort the indices of the two factors into one decreasing sequence, and where two indices agree
multiply the two functions. The list of the sums that occur is `stuffle`.
-/

set_option autoImplicit false

namespace MathlibExt.NestedSum

open Finset

variable {A : Type*} [CommRing A]

/-- The nested sum of `f₁(k₁) ⋯ f_m(k_m)` over `N > k₁ > ⋯ > k_m`. -/
def trunc : List (ℕ → A) → ℕ → A
  | [], _ => 1
  | f :: fs, N => ∑ k ∈ range N, f k * trunc fs k

/-- The terms of the product of two nested sums. -/
def stuffle : List (ℕ → A) → List (ℕ → A) → List (List (ℕ → A))
  | [], gs => [gs]
  | f :: fs, [] => [f :: fs]
  | f :: fs, g :: gs =>
      (stuffle fs (g :: gs)).map (f :: ·) ++ (stuffle (f :: fs) gs).map (g :: ·)
        ++ (stuffle fs gs).map ((f * g) :: ·)
termination_by fs gs => fs.length + gs.length

/-- The product of two sums over `k < N`, split by the larger index. -/
theorem sum_range_mul_sum_range (a b : ℕ → A) (N : ℕ) :
    (∑ k ∈ range N, a k) * ∑ k ∈ range N, b k
      = ∑ k ∈ range N, (a k * ∑ j ∈ range k, b j) + ∑ k ∈ range N, (b k * ∑ j ∈ range k, a j)
        + ∑ k ∈ range N, a k * b k := by
  induction N with
  | zero => simp
  | succ N ih => simp only [sum_range_succ]; linear_combination ih

/-- Prefixing one function to every list of a family of nested sums. -/
theorem sum_map_trunc_cons (f : ℕ → A) (L : List (List (ℕ → A))) (N : ℕ) :
    ((L.map (f :: ·)).map fun l => trunc l N).sum
      = ∑ k ∈ range N, f k * (L.map fun l => trunc l k).sum := by
  induction L with
  | nil => simp
  | cons l L ih =>
    simp only [List.map_cons, List.sum_cons, mul_add, sum_add_distrib, ih, trunc]

/-- **The quasi-shuffle product** of truncated nested sums. -/
theorem trunc_mul_trunc (fs gs : List (ℕ → A)) (N : ℕ) :
    trunc fs N * trunc gs N = ((stuffle fs gs).map fun l => trunc l N).sum := by
  induction fs, gs using stuffle.induct generalizing N with
  | case1 gs => simp [stuffle, trunc]
  | case2 f fs => simp [stuffle, trunc]
  | case3 f fs g gs h1 h2 h3 =>
    rw [stuffle, List.map_append, List.map_append, List.sum_append, List.sum_append,
      sum_map_trunc_cons, sum_map_trunc_cons, sum_map_trunc_cons]
    simp only [← h1, ← h2, ← h3]
    rw [trunc, trunc, sum_range_mul_sum_range]
    congr 1
    · congr 1 <;> refine sum_congr rfl fun k _ => ?_ <;> rw [trunc] <;> ring
    · exact sum_congr rfl fun k _ => by rw [Pi.mul_apply]; ring

/-- If two lists take their functions from a set closed under products, so does each term of
their product. -/
theorem mem_of_mem_stuffle {F : Set (ℕ → A)} (hF : ∀ f ∈ F, ∀ g ∈ F, f * g ∈ F)
    (fs gs : List (ℕ → A)) (hf : ∀ f ∈ fs, f ∈ F) (hg : ∀ g ∈ gs, g ∈ F) :
    ∀ l ∈ stuffle fs gs, ∀ f ∈ l, f ∈ F := by
  induction fs, gs using stuffle.induct with
  | case1 gs => simpa [stuffle] using hg
  | case2 f fs => simpa [stuffle] using hf
  | case3 f fs g gs h1 h2 h3 =>
    have hf0 := hf f (by simp)
    have hg0 := hg g (by simp)
    have hf' : ∀ x ∈ fs, x ∈ F := fun x hx => hf x (by simp [hx])
    have hg' : ∀ x ∈ gs, x ∈ F := fun x hx => hg x (by simp [hx])
    intro l hl
    simp only [stuffle, List.mem_append, List.mem_map] at hl
    rcases hl with (⟨l, hl, rfl⟩ | ⟨l, hl, rfl⟩) | ⟨l, hl, rfl⟩ <;>
      refine List.forall_mem_cons.mpr ⟨?_, ?_⟩
    exacts [hf0, h1 hf' hg l hl, hg0, h2 hf hg' l hl, hF _ hf0 _ hg0, h3 hf' hg' l hl]

/-- The decreasing `m`-tuples below `N`. -/
def box (m N : ℕ) : Finset (Fin m → ℕ) :=
  (Fintype.piFinset fun _ => range N).filter fun k => StrictAnti k

/-- Membership in `box`. -/
theorem mem_box {m N : ℕ} {k : Fin m → ℕ} : k ∈ box m N ↔ (∀ i, k i < N) ∧ StrictAnti k := by
  simp [box]

/-- A tuple is decreasing when its first entry exceeds the others and its tail is decreasing. -/
theorem strictAnti_cons {m : ℕ} (a : ℕ) (k : Fin m → ℕ) :
    StrictAnti (Fin.cons a k : Fin (m + 1) → ℕ) ↔ (∀ i, k i < a) ∧ StrictAnti k := by
  constructor
  · intro h
    exact ⟨fun i => by simpa using h (Fin.succ_pos i), fun i j hij => by
      simpa using h (Fin.succ_lt_succ_iff.mpr hij)⟩
  · rintro ⟨h1, h2⟩ i j hij
    refine Fin.cases (fun hij => ?_) (fun i hij => ?_) i hij
    · obtain ⟨j, rfl⟩ := Fin.exists_succ_eq.mpr hij.ne'
      simpa using h1 j
    · obtain ⟨j, rfl⟩ := Fin.exists_succ_eq.mpr ((Fin.zero_le _).trans_lt hij).ne'
      simpa using h2 (Fin.succ_lt_succ_iff.mp hij)

/-- The recursive nested sum is the sum over decreasing tuples. -/
theorem trunc_ofFn (m : ℕ) (f : Fin m → ℕ → A) (N : ℕ) :
    trunc (List.ofFn f) N = ∑ k ∈ box m N, ∏ i, f i (k i) := by
  induction m generalizing N with
  | zero =>
    have : box 0 N = {fun i => i.elim0} := by
      ext k; simp [mem_box, Subsingleton.strictAnti, eq_iff_true_of_subsingleton]
    simp [trunc, this]
  | succ m ih =>
    rw [List.ofFn_succ, trunc]
    simp only [ih, mul_sum]
    rw [sum_sigma']
    refine sum_nbij' (fun p => Fin.cons p.1 p.2) (fun k => ⟨k 0, Fin.tail k⟩) ?_ ?_ ?_ ?_ ?_
    · rintro ⟨a, k⟩ h
      simp only [mem_sigma, mem_range, mem_box] at h
      rw [mem_box, strictAnti_cons]
      refine ⟨fun i => Fin.cases (by simpa using h.1) (fun i => ?_) i, h.2⟩
      simpa using (h.2.1 i).trans h.1
    · intro k h
      rw [mem_box] at h
      have h2 := (strictAnti_cons (k 0) (Fin.tail k)).mp (by rw [Fin.cons_self_tail]; exact h.2)
      simp only [mem_sigma, mem_range, mem_box]
      exact ⟨h.1 0, h2⟩
    · rintro ⟨a, k⟩ _; simp
    · intro k _; simp
    · rintro ⟨a, k⟩ _; simp [Fin.prod_univ_succ]

end MathlibExt.NestedSum
