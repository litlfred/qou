import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Comparing two means through a matrix of influences

`G f` is the gap between two means of an observable `f`, and `B f d` says that coordinate `k`
changes `f` by at most `d k`. Averaging `f` over the coordinate `l` changes the gap by at most
`b l * d l`, where `b l` measures how much the two means differ at `l`. It replaces `d` by
`k ↦ (d k if k ≠ l, else 0) + C k l * d l`. If the columns of `C` add up to at most `α < 1`, and

  `b l + ∑ k, ψ k * C k l ≤ ψ l`,

then `G f ≤ ∑ k, ψ k * d k` (`gap_le`). The potential `ψ` pays for each average, and the total
`∑ d k` shrinks geometrically when the largest entry is averaged first. This is Dobrushin's
comparison theorem.

`potential`: with a level `h k` that changes by at most `1` between coordinates that influence each
other, and `b l = 0` at levels below `n`, `ψ k = α ^ (n - h k) / (1 - α)` is such a potential.
-/

namespace InfluenceComparison

open Finset

variable {E : Type*} [DecidableEq E] {S : Finset E} {C : E → E → ℝ} {α : ℝ}

theorem gap_le (hα : α < 1) (hα0 : 0 ≤ α)
    (hcol : ∀ l ∈ S, ∑ k ∈ S, C k l ≤ α) {b ψ : E → ℝ}
    (hψ : ∀ l ∈ S, b l + ∑ k ∈ S, ψ k * C k l ≤ ψ l) (hψ0 : ∀ k, 0 ≤ ψ k)
    {F : Type*} (G : F → ℝ) (B : F → (E → ℝ) → Prop) (P : E → F → F)
    (hB0 : ∀ f d, B f d → ∀ k, 0 ≤ d k)
    (hG : ∀ f d, ∀ l ∈ S, B f d → G f ≤ b l * d l + G (P l f))
    (hP : ∀ f d, ∀ l ∈ S, B f d → B (P l f) fun k => (if k = l then 0 else d k) + C k l * d l)
    (hend : ∀ f d, B f d → G f ≤ ∑ k ∈ S, d k) {f : F} {d : E → ℝ} (hf : B f d) :
    G f ≤ ∑ k ∈ S, ψ k * d k := by
  rcases S.eq_empty_or_nonempty with hS | hS
  · subst hS; simpa using hend f d hf
  have hα' : 0 < 1 - α := by linarith
  have hn : (0 : ℝ) < S.card := Nat.cast_pos.2 hS.card_pos
  have hn1 : (1 : ℝ) ≤ S.card := Nat.one_le_cast.2 hS.card_pos
  set q : ℝ := 1 - (1 - α) / S.card with hq
  have hq0 : 0 ≤ q := by
    have : (1 - α) / (S.card : ℝ) ≤ 1 := (div_le_one hn).2 (by linarith)
    rw [hq]; linarith
  have hq1 : q < 1 := by have := div_pos hα' hn; rw [hq]; linarith
  have key : ∀ (m : ℕ) (f : F) (d : E → ℝ), B f d →
      G f ≤ ∑ k ∈ S, ψ k * d k + q ^ m * ∑ k ∈ S, d k := by
    intro m
    induction m with
    | zero =>
      intro f d hf
      have h1 := hend f d hf
      have h2 : 0 ≤ ∑ k ∈ S, ψ k * d k := sum_nonneg fun k _ => mul_nonneg (hψ0 k) (hB0 f d hf k)
      rw [pow_zero, one_mul]; linarith
    | succ m ih =>
      intro f d hf
      obtain ⟨l, hl, hmax⟩ := exists_max_image S d hS
      have hd := hB0 f d hf
      have h1 := hG f d l hl hf
      have h2 := ih _ _ (hP f d l hl hf)
      have e1 : ∀ φ : E → ℝ, ∑ k ∈ S, φ k * ((if k = l then 0 else d k) + C k l * d l) =
          ∑ k ∈ S, φ k * d k - φ l * d l + (∑ k ∈ S, φ k * C k l) * d l := by
        intro φ
        have : ∀ k, φ k * ((if k = l then 0 else d k) + C k l * d l) =
            φ k * d k - (if k = l then φ k * d k else 0) + φ k * C k l * d l := fun k => by
          split_ifs <;> ring
        rw [sum_congr rfl fun k _ => this k, sum_add_distrib, sum_sub_distrib,
          sum_ite_eq' S l, if_pos hl, sum_mul]
      have e2 := e1 ψ
      have e3 := e1 fun _ => 1
      simp only [one_mul] at e3
      rw [e2, e3] at h2
      have h3 := mul_le_mul_of_nonneg_right (hψ l hl) (hd l)
      have h4 := mul_le_mul_of_nonneg_right (hcol l hl) (hd l)
      have h5 : ∑ k ∈ S, d k ≤ S.card * d l := by
        have := sum_le_card_nsmul S d (d l) hmax
        rwa [nsmul_eq_mul] at this
      have h6 : ∑ k ∈ S, d k - d l + (∑ k ∈ S, C k l) * d l ≤ q * ∑ k ∈ S, d k := by
        have h7 : (1 - α) / S.card * ∑ k ∈ S, d k ≤ (1 - α) * d l := by
          have := mul_le_mul_of_nonneg_left h5 (div_nonneg hα'.le hn.le)
          rwa [← mul_assoc, div_mul_cancel₀ _ hn.ne'] at this
        rw [hq, sub_mul, one_mul]; linarith
      have h8 := mul_le_mul_of_nonneg_left h6 (pow_nonneg hq0 m)
      rw [pow_succ, mul_assoc]
      linarith
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hs : 0 ≤ ∑ k ∈ S, d k := sum_nonneg fun k _ => hB0 f d hf k
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (div_pos hε (by positivity : 0 < ∑ k ∈ S, d k + 1)) hq1
  have h1 : q ^ m * (∑ k ∈ S, d k + 1) < ε := (lt_div_iff₀ (by positivity)).1 hm
  have h2 := pow_nonneg hq0 m
  have h3 := key m f d hf
  nlinarith

theorem potential (hC : ∀ k l, 0 ≤ C k l) (hα : α < 1) (hα0 : 0 ≤ α)
    (hcol : ∀ l ∈ S, ∑ k ∈ S, C k l ≤ α) (h : E → ℕ) (n : ℕ)
    (hlip : ∀ k l, C k l ≠ 0 → h k ≤ h l + 1) (l : E) (hl : l ∈ S) :
    (if h l < n then 0 else 1) + ∑ k ∈ S, 1 / (1 - α) * α ^ (n - h k) * C k l ≤
      1 / (1 - α) * α ^ (n - h l) := by
  have hα' : 0 < 1 - α := by linarith
  have hM : 0 ≤ 1 / (1 - α) := by positivity
  split_ifs with hn
  · obtain ⟨j, hj⟩ : ∃ j, n - h l = j + 1 := ⟨n - h l - 1, by omega⟩
    rw [zero_add, hj, pow_succ]
    calc ∑ k ∈ S, 1 / (1 - α) * α ^ (n - h k) * C k l
        ≤ ∑ k ∈ S, 1 / (1 - α) * α ^ j * C k l := by
          refine sum_le_sum fun k _ => ?_
          by_cases h0 : C k l = 0
          · rw [h0, mul_zero, mul_zero]
          · have := hlip k l h0
            exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
              (pow_le_pow_of_le_one hα0 hα.le (by omega)) hM) (hC k l)
      _ = 1 / (1 - α) * α ^ j * ∑ k ∈ S, C k l := by rw [mul_sum]
      _ ≤ 1 / (1 - α) * α ^ j * α :=
          mul_le_mul_of_nonneg_left (hcol l hl) (mul_nonneg hM (pow_nonneg hα0 j))
      _ = _ := by ring
  · rw [show n - h l = 0 by omega, pow_zero, mul_one]
    have h1 : ∑ k ∈ S, 1 / (1 - α) * α ^ (n - h k) * C k l ≤ 1 / (1 - α) * α := by
      calc _ ≤ ∑ k ∈ S, 1 / (1 - α) * C k l := sum_le_sum fun k _ =>
            mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hM (pow_le_one₀ hα0 hα.le)) (hC k l)
        _ = 1 / (1 - α) * ∑ k ∈ S, C k l := by rw [mul_sum]
        _ ≤ _ := mul_le_mul_of_nonneg_left (hcol l hl) hM
    have h2 : 1 / (1 - α) * (1 - α) = 1 := div_mul_cancel₀ _ hα'.ne'
    linarith

/-- A function that depends only on the coordinates in `S` varies by at most the sum over `S`. -/
theorem abs_sub_le_sum_finset {G : Type*} (F : (E → G) → ℝ) (d : E → ℝ)
    (hS : ∀ U U', (∀ j ∈ S, U j = U' j) → F U = F U')
    (h : ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ d k) (U U' : E → G) :
    |F U - F U'| ≤ ∑ k ∈ S, d k := by
  have key : ∀ s : Finset E, |F U - F fun j => if j ∈ s then U' j else U j| ≤ ∑ k ∈ s, d k := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert k s hk ih =>
      rw [sum_insert hk, add_comm]
      refine (abs_sub_le _ (F fun j => if j ∈ s then U' j else U j) _).trans (add_le_add ih ?_)
      exact h k _ _ fun j hj => by simp [hj]
  have e : (F fun j => if j ∈ S then U' j else U j) = F U' := hS _ _ fun j hj => if_pos hj
  rw [← e]; exact key S

/-! ### Levels from growing neighbourhoods -/

variable {P : Type*} [DecidableEq P] (star : E → Finset P) (edges : P → Finset E)

/-- Add every coordinate that shares some `p` with the set, `n` times. -/
def grow (S₀ : Finset E) : ℕ → Finset E
  | 0 => S₀
  | n + 1 => grow S₀ n ∪ ((grow S₀ n).biUnion star).biUnion edges

theorem grow_mono (S₀ : Finset E) {i j : ℕ} (hij : i ≤ j) :
    grow star edges S₀ i ⊆ grow star edges S₀ j := by
  induction hij with
  | refl => exact subset_rfl
  | step _ ih => exact ih.trans subset_union_left

/-- The level of a coordinate: the number of steps before it is reached, at most `n`. -/
def level (S₀ : Finset E) (n : ℕ) (k : E) : ℕ :=
  ((range n).filter fun j => k ∉ grow star edges S₀ j).card

theorem level_zero {S₀ : Finset E} (n : ℕ) {k : E} (hk : k ∈ S₀) : level star edges S₀ n k = 0 := by
  rw [level, card_eq_zero, filter_eq_empty_iff]
  exact fun j _ h => h (grow_mono star edges S₀ (Nat.zero_le j) hk)

theorem mem_of_level_lt {S₀ : Finset E} {n : ℕ} {k : E} (h : level star edges S₀ n k < n) :
    k ∈ grow star edges S₀ n := by
  by_contra hk
  have : (range n).filter (fun j => k ∉ grow star edges S₀ j) = range n :=
    filter_true_of_mem fun j hj h' =>
      hk (grow_mono star edges S₀ (mem_range.1 hj).le h')
  rw [level, this, card_range] at h
  exact lt_irrefl n h

theorem level_le_succ (hstar : ∀ k p, k ∈ edges p → p ∈ star k) (S₀ : Finset E) (n : ℕ) {k l : E}
    {p : P} (hk : k ∈ edges p) (hl : l ∈ edges p) :
    level star edges S₀ n k ≤ level star edges S₀ n l + 1 := by
  have h : ((range n).filter fun j => k ∉ grow star edges S₀ j) ⊆
      insert 0 (((range n).filter fun j => l ∉ grow star edges S₀ j).image Nat.succ) := by
    intro j hj
    obtain ⟨hj1, hj2⟩ := mem_filter.1 hj
    cases j with
    | zero => exact mem_insert_self _ _
    | succ j =>
      refine mem_insert_of_mem (mem_image.2 ⟨j, mem_filter.2 ⟨mem_range.2 ?_, fun h => hj2 ?_⟩, rfl⟩)
      · have := mem_range.1 hj1; omega
      · exact mem_union_right _ (mem_biUnion.2 ⟨p, mem_biUnion.2 ⟨l, h, hstar l p hl⟩, hk⟩)
  exact (card_le_card h).trans ((card_insert_le _ _).trans (Nat.succ_le_succ card_image_le))

end InfluenceComparison
