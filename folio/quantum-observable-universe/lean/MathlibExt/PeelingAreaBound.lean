import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Data.Finsupp.SMul
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Peeling bound for sums over chains with a prescribed boundary

Cells `p : P` (finitely many) have boundaries `bd p : E →₀ A` with coefficients in a finite
commutative ring `A`, each coefficient being `0` or a unit. Every `e : E` lies on at most `M + 1`
cells. We bound, over an ordered commutative ring `K`,

* `chain_sum_le`: the sum of `x ^ #supp n` over chains `n` with `∂ n = b`, by
  `κ ^ #L * ρ ^ A₀` times the same sum over cycles. Here `x = ρ * x₀`, `A₀` is the least number of
  cells in a chain with boundary `b`, and `L` is the support of `b`.
* `family_sum_le`: the `ν`-mass of the sets of cells that carry a chain with boundary `b`, by
  `κ ^ #L * ρ ^ A₀` times the total mass, for any nonnegative `ν` on sets of cells for which
  adding a cell costs at most a factor `x`.

The numbers of cells and of edges do not enter the constants. The condition on `x₀` is local: with
`N = #A`, `(1 + (N-1) x₀)^M ≤ N + (1 - x₀)^M`, and `κ` pays for the edges of `b`.

## Proof

Take an edge `e` where the boundary still to be made is nonzero. Some cell at `e` must be used. Fix
the values of the chain on all cells at `e` and remove those cells. By induction the rest of the
sum is bounded by the sum over cycles on the remaining cells, which is at most the sum over all
cycles because every weight is nonnegative. The values at `e` that make the right boundary there
have total weight `slice`, computed exactly in `card_mul_slice`, and the local condition says that
this weight is at most `1`. An edge of `b` that no removed cell has touched has one more cell
available, and costs `κ` instead.
-/

namespace PeelingAreaBound

open Finset

variable {P E A K : Type*} [DecidableEq P] [Fintype P] [CommRing A] [Fintype A] [DecidableEq A]

/-- The cells a chain uses. -/
def supp (n : P → A) : Finset P := univ.filter fun p => n p ≠ 0

/-- Chains that vanish outside `s`. -/
def chains (s : Finset P) : Finset (P → A) :=
  Fintype.piFinset fun p => if p ∈ s then univ else {0}

/-- Restriction of a chain to `s`. -/
def res (s : Finset P) (n : P → A) : P → A := fun p => if p ∈ s then n p else 0

omit [Fintype A] [DecidableEq P] in
@[simp] theorem mem_supp {n : P → A} {p : P} : p ∈ supp n ↔ n p ≠ 0 := by simp [supp]

@[simp] theorem mem_chains {s : Finset P} {n : P → A} : n ∈ chains s ↔ ∀ p ∉ s, n p = 0 := by
  simp only [chains, Fintype.mem_piFinset]
  refine forall_congr' fun p => ?_
  by_cases h : p ∈ s <;> simp [h]

theorem supp_subset {s : Finset P} {n : P → A} (h : n ∈ chains s) : supp n ⊆ s := by
  intro p hp
  by_contra hs
  exact mem_supp.1 hp (mem_chains.1 h p hs)

theorem res_mem (s : Finset P) (n : P → A) : res s n ∈ chains s := by
  simp +contextual [res]

theorem res_add_res {s t : Finset P} (hst : Disjoint s t) {n : P → A} (hn : n ∈ chains (s ∪ t)) :
    res s n + res t n = n := by
  funext p
  have := mem_chains.1 hn p
  have hd : p ∈ s → p ∉ t := fun h => Finset.disjoint_left.1 hst h
  by_cases hs : p ∈ s <;> by_cases ht : p ∈ t <;> simp_all [res]

/-- A sum over chains on a disjoint union is a double sum. -/
theorem sum_chains_union {β : Type*} [AddCommMonoid β] {s t : Finset P} (hst : Disjoint s t)
    (f : (P → A) → β) :
    ∑ n ∈ chains (s ∪ t), f n = ∑ a ∈ chains s, ∑ b ∈ chains t, f (a + b) := by
  rw [← Finset.sum_product']
  refine Finset.sum_nbij' (fun n => (res s n, res t n)) (fun ab => ab.1 + ab.2) ?_ ?_ ?_ ?_ ?_
  · intro n _; simp only [mem_product]; exact ⟨res_mem _ _, res_mem _ _⟩
  · intro ab h
    rw [mem_product] at h
    rw [mem_chains]
    intro p hp
    rw [mem_union, not_or] at hp
    simp [mem_chains.1 h.1 p hp.1, mem_chains.1 h.2 p hp.2]
  · intro n hn; exact res_add_res hst hn
  · rintro ⟨a, b⟩ h
    rw [mem_product] at h
    have h1 := mem_chains.1 h.1
    have h2 := mem_chains.1 h.2
    refine Prod.ext (funext fun p => ?_) (funext fun p => ?_)
    · have hd : p ∈ s → p ∉ t := fun h => Finset.disjoint_left.1 hst h
      by_cases hs : p ∈ s <;> simp_all [res]
    · have hd : p ∈ t → p ∉ s := fun h => Finset.disjoint_right.1 hst h
      by_cases ht : p ∈ t <;> simp_all [res]
  · intro n hn; simp only; rw [res_add_res hst hn]

theorem supp_add {s t : Finset P} (hst : Disjoint s t) {a b : P → A} (ha : a ∈ chains s)
    (hb : b ∈ chains t) : (supp (a + b)).card = (supp a).card + (supp b).card := by
  rw [← card_union_of_disjoint (hst.mono (supp_subset ha) (supp_subset hb))]
  congr 1
  ext p
  have h1 := mem_chains.1 ha p
  have h2 := mem_chains.1 hb p
  have hd : p ∈ s → p ∉ t := fun h => Finset.disjoint_left.1 hst h
  by_cases hs : p ∈ s <;> by_cases ht : p ∈ t <;> simp_all

/-! ### The weight at one edge -/

section Slice

variable [CommRing K]

/-- Total weight of the values on the cells `s` whose combination with coefficients `w` is `c`. -/
def slice (x : K) (w : P → A) (s : Finset P) (c : A) : K :=
  ∑ n ∈ chains s, if ∑ p, n p * w p = c then x ^ (supp n).card else 0

theorem sum_chains_singleton {β : Type*} [AddCommMonoid β] (p : P) (f : (P → A) → β) :
    ∑ n ∈ chains {p}, f n = ∑ v : A, f (Pi.single p v) := by
  refine Finset.sum_nbij' (fun n => n p) (fun v => Pi.single p v) ?_ ?_ ?_ ?_ ?_
  · intro n _; exact mem_univ _
  · intro v _; rw [mem_chains]; intro q hq
    exact Pi.single_eq_of_ne (M := fun _ => A) (by simpa using hq) v
  · intro n hn
    funext q
    by_cases h : q = p
    · subst h; simp
    · simp only [Pi.single_eq_of_ne h]; exact (mem_chains.1 hn q (by simpa using h)).symm
  · intro v _; simp
  · intro n hn
    congr 1
    funext q
    by_cases h : q = p
    · subst h; simp
    · rw [Pi.single_eq_of_ne h]; exact mem_chains.1 hn q (by simpa using h)

theorem slice_insert (x : K) (w : P → A) {s : Finset P} {p : P} (hp : p ∉ s) (c : A) :
    slice x w (insert p s) c =
      ∑ v : A, (if v = 0 then 1 else x) * slice x w s (c - v * w p) := by
  have hd : Disjoint ({p} : Finset P) s := by simpa using hp
  rw [slice, insert_eq, sum_chains_union hd, sum_chains_singleton]
  refine sum_congr rfl fun v _ => ?_
  rw [slice, mul_sum]
  refine sum_congr rfl fun b hb => ?_
  have hv : (Pi.single p v : P → A) ∈ chains {p} := by
    rw [mem_chains]; intro q hq
    exact Pi.single_eq_of_ne (M := fun _ => A) (by simpa using hq) v
  have hsum : ∑ q, ((Pi.single p v : P → A) + b) q * w q = v * w p + ∑ q, b q * w q := by
    simp only [Pi.add_apply, add_mul, sum_add_distrib]
    congr 1
    rw [sum_eq_single p (fun q _ h => by rw [Pi.single_eq_of_ne h, zero_mul]) (by simp)]
    simp
  have hcard : (supp (Pi.single p v : P → A)).card = if v = 0 then 0 else 1 := by
    by_cases h : v = 0
    · subst h; simp [supp]
    · rw [if_neg h, card_eq_one]
      refine ⟨p, ?_⟩
      ext q
      by_cases hq : q = p
      · subst hq; simp [h]
      · simp [hq]
  rw [hsum, supp_add hd hv hb, hcard]
  have hiff : (v * w p + ∑ q, b q * w q = c) ↔ (∑ q, b q * w q = c - v * w p) :=
    ⟨fun h => by rw [← h]; ring, fun h => by rw [h]; ring⟩
  simp only [hiff]
  by_cases h : v = 0 <;> split_ifs <;> simp_all [pow_add]

theorem sum_slice_shift (x : K) (w : P → A) (s : Finset P) (c : A) {u : A} (hu : IsUnit u) :
    ∑ v : A, slice x w s (c - v * u) = ∑ v : A, slice x w s v := by
  obtain ⟨u, rfl⟩ := hu
  refine Fintype.sum_equiv ((Units.mulRight u).trans (Equiv.subLeft c)) _ _ fun v => ?_
  simp

/-- `∑_v (if v = 0 then 1 else x) g(c - v u) = (1 - x) g(c) + x ∑ g`. -/
theorem slice_insert' (x : K) (w : P → A) {s : Finset P} {p : P} (hp : p ∉ s)
    (hw : IsUnit (w p)) (c : A) :
    slice x w (insert p s) c = (1 - x) * slice x w s c + x * ∑ v : A, slice x w s v := by
  rw [slice_insert x w hp, ← sum_slice_shift x w s c hw, mul_sum]
  have : ∀ v : A, (if v = 0 then (1 : K) else x) * slice x w s (c - v * w p) =
      (if v = 0 then (1 - x) * slice x w s c else 0) + x * slice x w s (c - v * w p) := by
    intro v
    by_cases h : v = 0
    · subst h; simp only [if_true, zero_mul, sub_zero]; ring
    · simp [h]
  rw [sum_congr rfl fun v _ => this v, sum_add_distrib]
  simp

theorem sum_slice (x : K) (w : P → A) (s : Finset P) (hw : ∀ p ∈ s, IsUnit (w p)) :
    ∑ v : A, slice x w s v = (1 + ((Fintype.card A : K) - 1) * x) ^ s.card := by
  induction s using Finset.induction_on with
  | empty =>
    have : (chains (∅ : Finset P) : Finset (P → A)) = {0} := by
      ext n; rw [mem_chains, mem_singleton]
      exact ⟨fun h => funext fun p => h p (by simp), fun h => by simp [h]⟩
    simp [slice, this, supp]
  | insert p s hp ih =>
    have ih := ih fun q hq => hw q (mem_insert_of_mem hq)
    rw [sum_congr rfl fun v _ => slice_insert' x w hp (hw p (mem_insert_self _ _)) v,
      sum_add_distrib, ← mul_sum, sum_const, card_univ, ih, card_insert_of_notMem hp, nsmul_eq_mul]
    ring

/-- **The weight at one edge, exactly.** -/
theorem card_mul_slice (x : K) (w : P → A) (s : Finset P) (hw : ∀ p ∈ s, IsUnit (w p)) {c : A}
    (hc : c ≠ 0) :
    (Fintype.card A : K) * slice x w s c =
      (1 + ((Fintype.card A : K) - 1) * x) ^ s.card - (1 - x) ^ s.card := by
  induction s using Finset.induction_on with
  | empty =>
    have : (chains (∅ : Finset P) : Finset (P → A)) = {0} := by
      ext n; rw [mem_chains, mem_singleton]
      exact ⟨fun h => funext fun p => h p (by simp), fun h => by simp [h]⟩
    simp [slice, this, hc.symm]
  | insert p s hp ih =>
    have hw' : ∀ q ∈ s, IsUnit (w q) := fun q hq => hw q (mem_insert_of_mem hq)
    rw [slice_insert' x w hp (hw p (mem_insert_self _ _)), sum_slice x w s hw',
      card_insert_of_notMem hp]
    linear_combination (1 - x) * ih hw'

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- The local condition on `x`: the weight at an edge with at most `m` cells is at most `κ`. -/
theorem slice_le {x κ : K} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (w : P → A) (s : Finset P)
    (hw : ∀ p ∈ s, IsUnit (w p)) {c : A} (hc : c ≠ 0) {m : ℕ} (hm : s.card ≤ m)
    (hloc : (1 + ((Fintype.card A : K) - 1) * x) ^ m ≤ Fintype.card A * κ + (1 - x) ^ m) :
    slice x w s c ≤ κ := by
  have : Nonempty A := ⟨0⟩
  have hN : (0 : K) < Fintype.card A := by exact_mod_cast Fintype.card_pos
  have hN1 : (1 : K) ≤ Fintype.card A := by exact_mod_cast Fintype.card_pos (α := A)
  refine le_of_mul_le_mul_left ?_ hN
  rw [card_mul_slice x w s hw hc]
  have h1 : (1 + ((Fintype.card A : K) - 1) * x) ^ s.card ≤
      (1 + ((Fintype.card A : K) - 1) * x) ^ m :=
    pow_le_pow_right₀ (by nlinarith [mul_nonneg (sub_nonneg.2 hN1) hx0]) hm
  have h2 : (1 - x) ^ m ≤ (1 - x) ^ s.card :=
    pow_le_pow_of_le_one (sub_nonneg.2 hx1) (by linarith) hm
  linarith

end Slice

/-! ### Boundaries -/

variable [DecidableEq E]

/-- The boundary of a chain. -/
noncomputable def bdy (bd : P → E →₀ A) (n : P → A) : E →₀ A := ∑ p, n p • bd p

omit [DecidableEq P] [Fintype A] [DecidableEq A] [DecidableEq E] in
theorem bdy_apply (bd : P → E →₀ A) (n : P → A) (e : E) : bdy bd n e = ∑ p, n p * bd p e := by
  simp [bdy, Finsupp.finset_sum_apply]

omit [DecidableEq P] [Fintype A] [DecidableEq A] [DecidableEq E] in
theorem bdy_add (bd : P → E →₀ A) (n m : P → A) : bdy bd (n + m) = bdy bd n + bdy bd m := by
  simp [bdy, add_smul, sum_add_distrib]

omit [DecidableEq P] [Fintype A] [DecidableEq A] [DecidableEq E] in
@[simp] theorem bdy_zero (bd : P → E →₀ A) : bdy bd 0 = 0 := by simp [bdy]

/-- The cells of `U` at the edge `e`. -/
def star (bd : P → E →₀ A) (U : Finset P) (e : E) : Finset P := U.filter fun p => bd p e ≠ 0

/-- On chains supported on `U`, the boundary at `e` only sees the cells at `e`. -/
theorem bdy_res_star (bd : P → E →₀ A) {U : Finset P} {n : P → A} (hn : n ∈ chains U) (e : E) :
    bdy bd (res (star bd U e) n) e = bdy bd n e := by
  rw [bdy_apply, bdy_apply]
  refine sum_congr rfl fun p _ => ?_
  by_cases h : p ∈ star bd U e
  · simp [res, h]
  · simp only [res, h, if_false, zero_mul]
    by_cases hU : p ∈ U
    · have : bd p e = 0 := by simpa [star, hU] using h
      simp [this]
    · simp [mem_chains.1 hn p hU]

theorem star_union (bd : P → E →₀ A) (U : Finset P) (e : E) : star bd U e ∪ (U \ star bd U e) = U :=
  union_sdiff_of_subset (filter_subset _ _)

/-- After the cells at `e` are fixed to `a`, the edges still to be made are old ones other than
`e`, or are touched by a removed cell. -/
theorem fresh_step (bd : P → E →₀ A) {U : Finset P} {L : Finset E} {b : E →₀ A} {e : E}
    (hfresh : ∀ e, b e ≠ 0 → e ∈ L ∨ ∃ p ∉ U, bd p e ≠ 0) {a : P → A}
    (ha : a ∈ chains (star bd U e)) (hae : bdy bd a e = b e) :
    ∀ e', (b - bdy bd a) e' ≠ 0 → e' ∈ L.erase e ∨ ∃ p ∉ U \ star bd U e, bd p e' ≠ 0 := by
  intro e' he'
  by_cases h0 : bdy bd a e' = 0
  · have hb : b e' ≠ 0 := by simpa [h0] using he'
    rcases hfresh e' hb with h | ⟨p, hp, hpe⟩
    · refine Or.inl (mem_erase.2 ⟨?_, h⟩)
      rintro rfl
      simp [hae] at he'
    · exact Or.inr ⟨p, fun h => hp (mem_sdiff.1 h).1, hpe⟩
  · rw [bdy_apply] at h0
    obtain ⟨p, -, hp⟩ := exists_ne_zero_of_sum_ne_zero h0
    have hpa : p ∈ star bd U e := supp_subset ha (mem_supp.2 (left_ne_zero_of_mul hp))
    exact Or.inr ⟨p, fun h => (mem_sdiff.1 h).2 hpa, right_ne_zero_of_mul hp⟩

/-- The least number of cells still needed drops by at most the number used. -/
theorem area_step (bd : P → E →₀ A) {U : Finset P} {b : E →₀ A} {e : E} {A₀ : ℕ}
    (harea : ∀ m ∈ chains U, bdy bd m = b → A₀ ≤ (supp m).card) {a : P → A}
    (ha : a ∈ chains (star bd U e)) :
    ∀ m ∈ chains (U \ star bd U e), bdy bd m = b - bdy bd a →
      A₀ - (supp a).card ≤ (supp m).card := by
  intro m hm hmb
  have h := harea (a + m) ?_ (by rw [bdy_add, hmb, add_sub_cancel])
  · rw [supp_add disjoint_sdiff ha hm] at h; omega
  · rw [mem_chains]
    intro p hp
    have h1 := mem_chains.1 ha p (fun h => hp ((star_union bd U e) ▸ mem_union_left _ h))
    have h2 := mem_chains.1 hm p (fun h => hp (mem_sdiff.1 h).1)
    simp [h1, h2]

section Bounds

variable [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The numerical data of the bound: `x = ρ x₀`, at most `M + 1` cells at an edge, weight at most
`1` at an edge with `M` free cells and at most `κ` at an edge with `M + 1`. -/
structure Local (A : Type*) [Fintype A] (K : Type*) [CommRing K] [LinearOrder K]
    (M : ℕ) (x₀ ρ κ : K) : Prop where
  x₀_nonneg : 0 ≤ x₀
  x₀_le_one : x₀ ≤ 1
  ρ_nonneg : 0 ≤ ρ
  ρ_le_one : ρ ≤ 1
  one_le_κ : 1 ≤ κ
  inner : (1 + ((Fintype.card A : K) - 1) * x₀) ^ M ≤ Fintype.card A * 1 + (1 - x₀) ^ M
  outer : (1 + ((Fintype.card A : K) - 1) * x₀) ^ (M + 1) ≤
    Fintype.card A * κ + (1 - x₀) ^ (M + 1)

omit [IsStrictOrderedRing K] in
theorem pow_split [IsStrictOrderedRing K] {M : ℕ} {x₀ ρ κ : K} (h : Local A K M x₀ ρ κ)
    (k A₀ : ℕ) : (ρ * x₀) ^ k * ρ ^ (A₀ - k) ≤ x₀ ^ k * ρ ^ A₀ := by
  have : (ρ * x₀) ^ k * ρ ^ (A₀ - k) = x₀ ^ k * ρ ^ (k + (A₀ - k)) := by rw [mul_pow, pow_add]; ring
  rw [this]
  exact mul_le_mul_of_nonneg_left
    (pow_le_pow_of_le_one h.ρ_nonneg h.ρ_le_one (by omega)) (pow_nonneg h.x₀_nonneg _)

/-- The factor paid at the edge `e`. -/
theorem pay {M : ℕ} {x₀ ρ κ : K} (h : Local A K M x₀ ρ κ) (bd : P → E →₀ A)
    (hunit : ∀ p e, bd p e = 0 ∨ IsUnit (bd p e))
    (hdeg : ∀ e, (star bd univ e).card ≤ M + 1) {U : Finset P} {L : Finset E} {b : E →₀ A} {e : E}
    (hfresh : ∀ e, b e ≠ 0 → e ∈ L ∨ ∃ p ∉ U, bd p e ≠ 0) (hbe : b e ≠ 0) :
    slice x₀ (fun p => bd p e) (star bd U e) (b e) * κ ^ (L.erase e).card ≤ κ ^ L.card := by
  have hw : ∀ p ∈ star bd U e, IsUnit (bd p e) := fun p hp =>
    (hunit p e).resolve_left (mem_filter.1 hp).2
  have hκ : (0 : K) ≤ κ := zero_le_one.trans h.one_le_κ
  have hsub : star bd U e ⊆ star bd univ e := filter_subset_filter _ (subset_univ _)
  by_cases heL : e ∈ L
  · have := slice_le h.x₀_nonneg h.x₀_le_one (fun p => bd p e) (star bd U e) hw hbe
      ((card_le_card hsub).trans (hdeg e)) h.outer
    calc _ ≤ κ * κ ^ (L.erase e).card := mul_le_mul_of_nonneg_right this (pow_nonneg hκ _)
      _ = κ ^ L.card := by rw [← card_erase_add_one heL, pow_succ']
  · obtain ⟨p, hpU, hpe⟩ := (hfresh e hbe).resolve_left heL
    have hlt : (star bd U e).card < (star bd univ e).card :=
      card_lt_card ((ssubset_iff_of_subset hsub).2 ⟨p, by simp [star, hpe], by simp [star, hpU]⟩)
    have := slice_le h.x₀_nonneg h.x₀_le_one (fun p => bd p e) (star bd U e) hw hbe
      (Nat.lt_succ_iff.1 (hlt.trans_le (hdeg e))) h.inner
    rw [erase_eq_of_notMem heL]
    calc _ ≤ 1 * κ ^ L.card := mul_le_mul_of_nonneg_right this (pow_nonneg hκ _)
      _ = _ := one_mul _

/-- The state sum over chains on `U` with boundary `b`. -/
noncomputable def chainSum (bd : P → E →₀ A) (x : K) (U : Finset P) (b : E →₀ A) : K :=
  ∑ n ∈ chains U, if bdy bd n = b then x ^ (supp n).card else 0

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Fixing the cells at `e` first. -/
theorem chainSum_peel (bd : P → E →₀ A) (x : K) (U : Finset P) (b : E →₀ A) (e : E) :
    chainSum bd x U b = ∑ a ∈ chains (star bd U e),
      if ∑ p, a p * bd p e = b e then
        x ^ (supp a).card * chainSum bd x (U \ star bd U e) (b - bdy bd a) else 0 := by
  conv_lhs => rw [chainSum, ← star_union bd U e, sum_chains_union disjoint_sdiff]
  refine sum_congr rfl fun a ha => ?_
  have key : ∀ m ∈ chains (U \ star bd U e), bdy bd m e = 0 := by
    intro m hm
    rw [bdy_apply]
    refine sum_eq_zero fun p _ => ?_
    by_cases hp : p ∈ U \ star bd U e
    · have : bd p e = 0 := by
        have := mem_sdiff.1 hp
        by_contra h
        exact this.2 (mem_filter.2 ⟨this.1, h⟩)
      simp [this]
    · simp [mem_chains.1 hm p hp]
  split_ifs with h
  · rw [chainSum, mul_sum]
    refine sum_congr rfl fun m hm => ?_
    rw [bdy_add, supp_add disjoint_sdiff ha hm, pow_add]
    have : (bdy bd a + bdy bd m = b) ↔ (bdy bd m = b - bdy bd a) := by
      rw [eq_sub_iff_add_eq, add_comm]
    simp only [this]
    split_ifs <;> simp
  · refine sum_eq_zero fun m hm => ?_
    rw [if_neg]
    intro hb
    apply h
    rw [← hb, bdy_add, Finsupp.add_apply, key m hm, add_zero, bdy_apply]

theorem chainSum_mono (bd : P → E →₀ A) {x : K} (hx : 0 ≤ x) {U V : Finset P} (h : U ⊆ V)
    (b : E →₀ A) : chainSum bd x U b ≤ chainSum bd x V b := by
  refine sum_le_sum_of_subset_of_nonneg (fun n hn => ?_) fun n _ _ => ?_
  · rw [mem_chains] at hn ⊢; exact fun p hp => hn p fun hU => hp (h hU)
  · split_ifs
    · exact pow_nonneg hx _
    · exact le_rfl

theorem chainSum_nonneg (bd : P → E →₀ A) {x : K} (hx : 0 ≤ x) (U : Finset P) (b : E →₀ A) :
    0 ≤ chainSum bd x U b :=
  sum_nonneg fun n _ => by split_ifs; exacts [pow_nonneg hx _, le_rfl]

/-- **Peeling bound for chains.** -/
theorem chain_sum_le {M : ℕ} {x₀ ρ κ : K} (h : Local A K M x₀ ρ κ) (bd : P → E →₀ A)
    (hunit : ∀ p e, bd p e = 0 ∨ IsUnit (bd p e))
    (hdeg : ∀ e, (star bd univ e).card ≤ M + 1) (U : Finset P) :
    ∀ (L : Finset E) (b : E →₀ A) (A₀ : ℕ),
      (∀ e, b e ≠ 0 → e ∈ L ∨ ∃ p ∉ U, bd p e ≠ 0) →
      (∀ m ∈ chains U, bdy bd m = b → A₀ ≤ (supp m).card) →
      chainSum bd (ρ * x₀) U b ≤ κ ^ L.card * ρ ^ A₀ * chainSum bd (ρ * x₀) U 0 := by
  have hx : 0 ≤ ρ * x₀ := mul_nonneg h.ρ_nonneg h.x₀_nonneg
  have hκ : (0 : K) ≤ κ := zero_le_one.trans h.one_le_κ
  induction U using Finset.strongInduction with
  | H U ih =>
  intro L b A₀ hfresh harea
  have hZ := chainSum_nonneg bd hx U 0
  by_cases hb : b = 0
  · subst hb
    have hA : A₀ = 0 := by
      have := harea 0 (by simp) (by simp)
      simpa [supp] using this
    subst hA
    rw [pow_zero, mul_one]
    exact le_mul_of_one_le_left hZ (one_le_pow₀ h.one_le_κ)
  obtain ⟨e, hbe⟩ : ∃ e, b e ≠ 0 := by
    by_contra hn; push_neg at hn; exact hb (Finsupp.ext hn)
  rw [chainSum_peel bd _ U b e]
  have step : ∀ a ∈ chains (star bd U e),
      (if ∑ p, a p * bd p e = b e then
        (ρ * x₀) ^ (supp a).card * chainSum bd (ρ * x₀) (U \ star bd U e) (b - bdy bd a) else 0) ≤
      (if ∑ p, a p * bd p e = b e then x₀ ^ (supp a).card else 0) *
        (κ ^ (L.erase e).card * ρ ^ A₀ * chainSum bd (ρ * x₀) U 0) := by
    intro a ha
    split_ifs with hae
    · have hne : (star bd U e).Nonempty := by
        rw [nonempty_iff_ne_empty]
        intro h0
        rw [h0] at ha
        exact hbe (by rw [← hae]; exact sum_eq_zero fun p _ => by simp [mem_chains.1 ha p])
      have hlt : U \ star bd U e ⊂ U := sdiff_ssubset (filter_subset _ _) hne
      have h1 := ih _ hlt (L.erase e) (b - bdy bd a) (A₀ - (supp a).card)
        (fresh_step bd hfresh ha (by rw [bdy_apply, hae])) (area_step bd harea ha)
      have h2 := chainSum_mono bd hx hlt.subset 0
      have hk := pow_nonneg hκ (L.erase e).card
      calc (ρ * x₀) ^ (supp a).card * chainSum bd (ρ * x₀) (U \ star bd U e) (b - bdy bd a)
          ≤ (ρ * x₀) ^ (supp a).card * (κ ^ (L.erase e).card * ρ ^ (A₀ - (supp a).card) *
              chainSum bd (ρ * x₀) U 0) :=
            mul_le_mul_of_nonneg_left (h1.trans (mul_le_mul_of_nonneg_left h2
              (mul_nonneg hk (pow_nonneg h.ρ_nonneg _)))) (pow_nonneg hx _)
        _ = (ρ * x₀) ^ (supp a).card * ρ ^ (A₀ - (supp a).card) *
              (κ ^ (L.erase e).card * chainSum bd (ρ * x₀) U 0) := by ring
        _ ≤ x₀ ^ (supp a).card * ρ ^ A₀ * (κ ^ (L.erase e).card * chainSum bd (ρ * x₀) U 0) :=
            mul_le_mul_of_nonneg_right (pow_split h _ _) (mul_nonneg hk hZ)
        _ = _ := by ring
    · simp
  refine (sum_le_sum step).trans ?_
  rw [← sum_mul]
  have hp := pay h bd hunit hdeg hfresh hbe
  rw [slice] at hp
  calc _ = _ * κ ^ (L.erase e).card * (ρ ^ A₀ * chainSum bd (ρ * x₀) U 0) := by ring
    _ ≤ κ ^ L.card * (ρ ^ A₀ * chainSum bd (ρ * x₀) U 0) :=
        mul_le_mul_of_nonneg_right hp (mul_nonneg (pow_nonneg h.ρ_nonneg _) hZ)
    _ = _ := by ring

/-! ### Sets of cells that carry a chain -/

omit [LinearOrder K] [IsStrictOrderedRing K] [DecidableEq E] in
/-- Removing the cells `T` one at a time. -/
theorem mass_remove [LinearOrder K] [IsStrictOrderedRing K] {ν : Finset P → K} {x : K} (hx : 0 ≤ x)
    (hν : ∀ p S, p ∉ S → ν (insert p S) ≤ x * ν S) (T : Finset P) :
    ∀ S, Disjoint T S → ν (T ∪ S) ≤ x ^ T.card * ν S := by
  induction T using Finset.induction_on with
  | empty => intro S _; simp
  | insert p T hp ih =>
    intro S hd
    rw [disjoint_insert_left] at hd
    rw [insert_union, card_insert_of_notMem hp, pow_succ', mul_assoc]
    refine (hν p _ (by simp [hp, hd.1])).trans (mul_le_mul_of_nonneg_left (ih S hd.2) hx)

/-- **Peeling bound for sets of cells.** `𝓕` is a family of sets of cells of `Q`, and each
`S ∈ 𝓕` comes with a chain `n S` on `S ∩ U` with boundary `b`. -/
theorem family_sum_le {M : ℕ} {x₀ ρ κ : K} (h : Local A K M x₀ ρ κ) (bd : P → E →₀ A)
    (hunit : ∀ p e, bd p e = 0 ∨ IsUnit (bd p e))
    (hdeg : ∀ e, (star bd univ e).card ≤ M + 1) {ν : Finset P → K} (hν0 : ∀ S, 0 ≤ ν S)
    (hν : ∀ p S, p ∉ S → ν (insert p S) ≤ ρ * x₀ * ν S) (U : Finset P) :
    ∀ (Q : Finset P) (L : Finset E) (b : E →₀ A) (A₀ : ℕ) (𝓕 : Finset (Finset P))
      (n : Finset P → P → A),
      (∀ e, b e ≠ 0 → e ∈ L ∨ ∃ p ∉ U, bd p e ≠ 0) →
      (∀ m ∈ chains U, bdy bd m = b → A₀ ≤ (supp m).card) →
      (∀ S ∈ 𝓕, S ⊆ Q ∧ n S ∈ chains (S ∩ U) ∧ bdy bd (n S) = b) →
      ∑ S ∈ 𝓕, ν S ≤ κ ^ L.card * ρ ^ A₀ * ∑ S ∈ Q.powerset, ν S := by
  have hx : 0 ≤ ρ * x₀ := mul_nonneg h.ρ_nonneg h.x₀_nonneg
  have hκ : (0 : K) ≤ κ := zero_le_one.trans h.one_le_κ
  induction U using Finset.strongInduction with
  | H U ih =>
  intro Q L b A₀ 𝓕 n hfresh harea h𝓕
  have hZ : 0 ≤ ∑ S ∈ Q.powerset, ν S := sum_nonneg fun S _ => hν0 S
  by_cases hb : b = 0
  · subst hb
    have hA : A₀ = 0 := by
      have := harea 0 (by simp) (by simp)
      simpa [supp] using this
    subst hA
    rw [pow_zero, mul_one]
    refine le_trans ?_ (le_mul_of_one_le_left hZ (one_le_pow₀ h.one_le_κ))
    exact sum_le_sum_of_subset_of_nonneg (fun S hS => mem_powerset.2 (h𝓕 S hS).1) fun S _ _ => hν0 S
  obtain ⟨e, hbe⟩ : ∃ e, b e ≠ 0 := by
    by_contra hn; push_neg at hn; exact hb (Finsupp.ext hn)
  have hnU : ∀ S ∈ 𝓕, n S ∈ chains U := fun S hS => mem_chains.2 fun p hp =>
    mem_chains.1 (h𝓕 S hS).2.1 p fun hh => hp (mem_inter.1 hh).2
  rw [← sum_fiberwise_of_maps_to (s := 𝓕) (t := chains (star bd U e))
    (g := fun S => res (star bd U e) (n S)) fun S _ => res_mem _ _]
  have step : ∀ a ∈ chains (star bd U e),
      (∑ S ∈ 𝓕 with res (star bd U e) (n S) = a, ν S) ≤
      (if ∑ p, a p * bd p e = b e then x₀ ^ (supp a).card else 0) *
        (κ ^ (L.erase e).card * ρ ^ A₀ * ∑ S ∈ Q.powerset, ν S) := by
    intro a ha
    split_ifs with hae
    swap
    · rw [zero_mul]
      refine (sum_eq_zero fun S hS => ?_).le
      obtain ⟨hS, hSa⟩ := mem_filter.1 hS
      exact absurd (by rw [← bdy_apply, ← hSa, bdy_res_star bd (hnU S hS), (h𝓕 S hS).2.2]) hae
    have hne : (star bd U e).Nonempty := by
      rw [nonempty_iff_ne_empty]
      intro h0
      rw [h0] at ha
      exact hbe (by rw [← hae]; exact sum_eq_zero fun p _ => by simp [mem_chains.1 ha p])
    have hlt : U \ star bd U e ⊂ U := sdiff_ssubset (filter_subset _ _) hne
    have hsub : ∀ S ∈ 𝓕.filter (fun S => res (star bd U e) (n S) = a), supp a ⊆ S := by
      intro S hS p hp
      obtain ⟨hS, hSa⟩ := mem_filter.1 hS
      by_contra hpS
      have h0 := mem_chains.1 (h𝓕 S hS).2.1 p fun hh => hpS (mem_inter.1 hh).1
      refine mem_supp.1 hp ?_
      rw [← hSa]; simp [res, h0]
    have hinj : Set.InjOn (fun S => S \ supp a)
        (𝓕.filter (fun S => res (star bd U e) (n S) = a)) := by
      intro S hS S' hS' hEq
      simp only at hEq
      rw [← union_sdiff_of_subset (hsub S hS), hEq, union_sdiff_of_subset (hsub S' hS')]
    have h1 := ih _ hlt (Q \ supp a) (L.erase e) (b - bdy bd a) (A₀ - (supp a).card)
      ((𝓕.filter (fun S => res (star bd U e) (n S) = a)).image fun S => S \ supp a)
      (fun S' => res (U \ star bd U e) (n (supp a ∪ S')))
      (fresh_step bd hfresh ha (by rw [bdy_apply, hae])) (area_step bd harea ha) ?_
    swap
    · intro S' hS'
      obtain ⟨S, hS, rfl⟩ := mem_image.1 hS'
      have hSa := hsub S hS
      obtain ⟨hS, hSr⟩ := mem_filter.1 hS
      beta_reduce
      rw [union_sdiff_of_subset hSa]
      refine ⟨sdiff_subset_sdiff (h𝓕 S hS).1 subset_rfl, ?_, ?_⟩
      · rw [mem_chains]
        intro p hp
        by_cases hpU : p ∈ U \ star bd U e
        · have hpa : p ∉ supp a := fun hh => (mem_sdiff.1 hpU).2 (supp_subset ha hh)
          have hpS : p ∉ S := fun hh => hp (mem_inter.2 ⟨mem_sdiff.2 ⟨hh, hpa⟩, hpU⟩)
          simp [res, mem_chains.1 (h𝓕 S hS).2.1 p fun hh => hpS (mem_inter.1 hh).1]
        · simp only [res, hpU, if_false]
      · have hd := res_add_res (disjoint_sdiff (s := star bd U e) (t := U))
          (n := n S) (by rw [star_union]; exact hnU S hS)
        rw [hSr] at hd
        rw [eq_sub_iff_add_eq, add_comm, ← bdy_add, hd, (h𝓕 S hS).2.2]
    rw [sum_image hinj] at h1
    have h2 : ∑ S ∈ (Q \ supp a).powerset, ν S ≤ ∑ S ∈ Q.powerset, ν S :=
      sum_le_sum_of_subset_of_nonneg (powerset_mono.2 sdiff_subset) fun S _ _ => hν0 S
    have hk := pow_nonneg hκ (L.erase e).card
    calc _ ≤ ∑ S ∈ 𝓕 with res (star bd U e) (n S) = a, (ρ * x₀) ^ (supp a).card * ν (S \ supp a) :=
          sum_le_sum fun S hS => by
            have := mass_remove hx hν (supp a) (S \ supp a) disjoint_sdiff
            rwa [union_sdiff_of_subset (hsub S hS)] at this
      _ = (ρ * x₀) ^ (supp a).card *
            ∑ S ∈ 𝓕 with res (star bd U e) (n S) = a, ν (S \ supp a) := by rw [mul_sum]
      _ ≤ (ρ * x₀) ^ (supp a).card * (κ ^ (L.erase e).card * ρ ^ (A₀ - (supp a).card) *
            ∑ S ∈ Q.powerset, ν S) :=
          mul_le_mul_of_nonneg_left (h1.trans (mul_le_mul_of_nonneg_left h2
            (mul_nonneg hk (pow_nonneg h.ρ_nonneg _)))) (pow_nonneg hx _)
      _ = (ρ * x₀) ^ (supp a).card * ρ ^ (A₀ - (supp a).card) *
            (κ ^ (L.erase e).card * ∑ S ∈ Q.powerset, ν S) := by ring
      _ ≤ x₀ ^ (supp a).card * ρ ^ A₀ * (κ ^ (L.erase e).card * ∑ S ∈ Q.powerset, ν S) :=
          mul_le_mul_of_nonneg_right (pow_split h _ _) (mul_nonneg hk hZ)
      _ = _ := by ring
  refine (sum_le_sum step).trans ?_
  rw [← sum_mul]
  have hp := pay h bd hunit hdeg hfresh hbe
  rw [slice] at hp
  calc _ = _ * κ ^ (L.erase e).card * (ρ ^ A₀ * ∑ S ∈ Q.powerset, ν S) := by ring
    _ ≤ κ ^ L.card * (ρ ^ A₀ * ∑ S ∈ Q.powerset, ν S) :=
        mul_le_mul_of_nonneg_right hp (mul_nonneg (pow_nonneg h.ρ_nonneg _) hZ)
    _ = _ := by ring

/-! ### The top of the range -/

/-- **Near `x = 1` there is no decay.** If `b` is a boundary, the sum over chains with boundary `b`
is at least `1 - #P (1 - x)` times the sum over cycles, whatever the size of `b`. -/
theorem chainSum_top (bd : P → E →₀ A) {x : K} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (m : P → A) :
    (1 - Fintype.card P * (1 - x)) * chainSum bd x univ 0 ≤ chainSum bd x univ (bdy bd m) := by
  by_cases hneg : 1 - (Fintype.card P : K) * (1 - x) ≤ 0
  · exact (mul_nonpos_of_nonpos_of_nonneg hneg (chainSum_nonneg bd hx0 _ _)).trans
      (chainSum_nonneg bd hx0 _ _)
  push_neg at hneg
  have hall : ∀ n : P → A, n ∈ chains (univ : Finset P) := fun n => by simp
  have hshift : chainSum bd x univ (bdy bd m) =
      ∑ n ∈ chains univ, if bdy bd n = 0 then x ^ (supp (n + m)).card else 0 := by
    refine sum_nbij' (fun n => n - m) (fun n => n + m) (fun _ _ => hall _) (fun _ _ => hall _)
      (fun _ _ => sub_add_cancel _ _) (fun _ _ => add_sub_cancel_right _ _) fun n _ => ?_
    have : bdy bd n = bdy bd (n - m) + bdy bd m := by rw [← bdy_add, sub_add_cancel]
    simp only [this, add_eq_right, sub_add_cancel]
  rw [hshift, chainSum, mul_sum]
  refine sum_le_sum fun n _ => ?_
  split_ifs
  · have h1 : x ^ (supp n).card ≤ 1 := pow_le_one₀ hx0 hx1
    have h2 : x ^ Fintype.card P ≤ x ^ (supp (n + m)).card :=
      pow_le_pow_of_le_one hx0 hx1 (card_le_univ _)
    have h3 := one_add_mul_le_pow (a := x - 1) (by linarith) (Fintype.card P)
    rw [add_sub_cancel] at h3
    calc _ ≤ (1 - (Fintype.card P : K) * (1 - x)) * 1 := mul_le_mul_of_nonneg_left h1 hneg.le
      _ ≤ x ^ Fintype.card P := by linarith
      _ ≤ _ := h2
  · simp

end Bounds

end PeelingAreaBound
