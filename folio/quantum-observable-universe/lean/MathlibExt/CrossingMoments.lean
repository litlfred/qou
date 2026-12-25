import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.SuccPred
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Matchings, crossings and the `q`-Hermite polynomials

An involution `f` of `{0, …, N-1}` is a partial matching: its two-element
orbits are arcs, and its fixed points are arcs still open to the right.  Two
arcs `i < j < f i < f j` cross, and an open arc `j` under the arc from `i` to
`f i` crosses it.  Over any commutative ring

  `x ^ N = ∑ f, q ^ (crossings of f) * H (open arcs of f) x`,

where `H` are the monic `q`-Hermite polynomials,
`x H k = H (k+1) + (1 + q + ⋯ + q^(k-1)) H (k-1)`.  So every functional which
kills `H k` for `k ≥ 1` and sends `1` to `1` has the crossing generating
functions of perfect matchings as its moments (Touchard, Riordan;
Bożejko and Speicher).

The induction adds the last point.  Either it opens a new arc, or it closes one
of the open arcs `i`, and then the new arc crosses exactly the open arcs to the
right of `i`.
-/

namespace MathlibExt.CrossingMoments

open Finset

/-- The involutions of `{0, …, N-1}`: partial matchings. -/
def involutions (N : ℕ) : Finset (Fin N → Fin N) := univ.filter fun f => ∀ i, f (f i) = i

/-- The open arcs. -/
def opens {N : ℕ} (f : Fin N → Fin N) : Finset (Fin N) := univ.filter fun i => f i = i

/-- The crossings: pairs `i < j < f i` where `j` is open or `f i < f j`. -/
def crossings {N : ℕ} (f : Fin N → Fin N) : Finset (Fin N × Fin N) :=
  univ.filter fun p => p.1 < p.2 ∧ p.2 < f p.1 ∧ (f p.1 < f p.2 ∨ f p.2 = p.2)

/-- The perfect matchings: involutions without fixed points. -/
def matchings (N : ℕ) : Finset (Fin N → Fin N) :=
  univ.filter fun f => (∀ i, f (f i) = i) ∧ ∀ i, f i ≠ i

/-- The new point opens an arc. -/
def openLast {N : ℕ} (f : Fin N → Fin N) : Fin (N + 1) → Fin (N + 1) :=
  Fin.snoc (fun j => (f j).castSucc) (Fin.last N)

/-- The new point closes the open arc `i`. -/
def closeLast {N : ℕ} (f : Fin N → Fin N) (i : Fin N) : Fin (N + 1) → Fin (N + 1) :=
  Fin.snoc (fun j => if j = i then Fin.last N else (f j).castSucc) i.castSucc

/-- Forget the last point; the arc ending there, if any, is open again. -/
def forget {N : ℕ} (g : Fin (N + 1) → Fin (N + 1)) (j : Fin N) : Fin N :=
  if h : g j.castSucc = Fin.last N then j else (g j.castSucc).castPred h

@[simp] theorem openLast_last {N : ℕ} (f : Fin N → Fin N) :
    openLast f (Fin.last N) = Fin.last N := by simp [openLast]

@[simp] theorem openLast_castSucc {N : ℕ} (f : Fin N → Fin N) (j : Fin N) :
    openLast f j.castSucc = (f j).castSucc := by simp [openLast]

@[simp] theorem closeLast_last {N : ℕ} (f : Fin N → Fin N) (i : Fin N) :
    closeLast f i (Fin.last N) = i.castSucc := by simp [closeLast]

@[simp] theorem closeLast_castSucc {N : ℕ} (f : Fin N → Fin N) (i j : Fin N) :
    closeLast f i j.castSucc = if j = i then Fin.last N else (f j).castSucc := by
  simp [closeLast]

theorem mem_opens {N : ℕ} {f : Fin N → Fin N} {i : Fin N} : i ∈ opens f ↔ f i = i := by
  simp [opens]

theorem mem_involutions {N : ℕ} {f : Fin N → Fin N} : f ∈ involutions N ↔ ∀ i, f (f i) = i := by
  simp [involutions]

theorem openLast_mem {N : ℕ} {f : Fin N → Fin N} (hf : f ∈ involutions N) :
    openLast f ∈ involutions (N + 1) := by
  rw [mem_involutions] at hf ⊢
  intro i
  induction i using Fin.lastCases with
  | last => simp
  | cast j => simp [hf j]

theorem closeLast_mem {N : ℕ} {f : Fin N → Fin N} (hf : f ∈ involutions N) {i : Fin N}
    (hi : i ∈ opens f) : closeLast f i ∈ involutions (N + 1) := by
  rw [mem_involutions] at hf ⊢
  rw [mem_opens] at hi
  intro k
  induction k using Fin.lastCases with
  | last => simp
  | cast j =>
    by_cases hj : j = i
    · simp [hj]
    · have : f j ≠ i := fun h => hj (by rw [← hf j, h, hi])
      simp [hj, this, hf j]

theorem forget_openLast {N : ℕ} (f : Fin N → Fin N) : forget (openLast f) = f := by
  funext j
  have h : (f j).castSucc ≠ Fin.last N := (Fin.castSucc_lt_last _).ne
  simp [forget, h]

theorem forget_closeLast {N : ℕ} {f : Fin N → Fin N} {i : Fin N} (hi : i ∈ opens f) :
    forget (closeLast f i) = f := by
  rw [mem_opens] at hi
  funext j
  by_cases hj : j = i
  · subst hj; simp [forget, hi]
  · have h : (f j).castSucc ≠ Fin.last N := (Fin.castSucc_lt_last _).ne
    simp [forget, hj, h]

theorem castSucc_forget {N : ℕ} {g : Fin (N + 1) → Fin (N + 1)} {j : Fin N}
    (h : g j.castSucc ≠ Fin.last N) : (forget g j).castSucc = g j.castSucc := by
  simp [forget, h]

theorem forget_mem {N : ℕ} {g : Fin (N + 1) → Fin (N + 1)} (hg : g ∈ involutions (N + 1)) :
    forget g ∈ involutions N := by
  rw [mem_involutions] at hg ⊢
  intro j
  by_cases h : g j.castSucc = Fin.last N
  · have : forget g j = j := by simp [forget, h]
    rw [this, this]
  · apply Fin.castSucc_injective
    have h2 : g (forget g j).castSucc = j.castSucc := by rw [castSucc_forget h, hg]
    rw [castSucc_forget (by rw [h2]; exact (Fin.castSucc_lt_last _).ne), h2]

theorem openLast_forget {N : ℕ} {g : Fin (N + 1) → Fin (N + 1)} (hg : g ∈ involutions (N + 1))
    (hl : g (Fin.last N) = Fin.last N) : openLast (forget g) = g := by
  rw [mem_involutions] at hg
  funext k
  induction k using Fin.lastCases with
  | last => simp [hl]
  | cast j =>
    have h : g j.castSucc ≠ Fin.last N := fun h =>
      (Fin.castSucc_lt_last j).ne (by rw [← hg j.castSucc, h, hl])
    rw [openLast_castSucc, castSucc_forget h]

theorem closeLast_forget {N : ℕ} {g : Fin (N + 1) → Fin (N + 1)} (hg : g ∈ involutions (N + 1))
    {i : Fin N} (hl : g (Fin.last N) = i.castSucc) :
    closeLast (forget g) i = g ∧ i ∈ opens (forget g) := by
  rw [mem_involutions] at hg
  have hi : g i.castSucc = Fin.last N := by rw [← hl, hg]
  refine ⟨?_, by simp [mem_opens, forget, hi]⟩
  funext k
  induction k using Fin.lastCases with
  | last => simp [hl]
  | cast j =>
    by_cases hj : j = i
    · simp [hj, hi]
    · have h : g j.castSucc ≠ Fin.last N := fun h =>
        hj (Fin.castSucc_injective _ (by rw [← hg j.castSucc, h, hl]))
      rw [closeLast_castSucc, if_neg hj, castSucc_forget h]

/-- An involution of `N + 1` points comes from one of `N` points in one way:
the last point is open, or it closes an open arc. -/
theorem sum_involutions_succ {M : Type*} [AddCommMonoid M] {N : ℕ}
    (F : (Fin (N + 1) → Fin (N + 1)) → M) :
    ∑ g ∈ involutions (N + 1), F g =
      ∑ f ∈ involutions N, (F (openLast f) + ∑ i ∈ opens f, F (closeLast f i)) := by
  rw [sum_add_distrib, sum_sigma',
    ← sum_filter_add_sum_filter_not (involutions (N + 1)) (fun g => g (Fin.last N) = Fin.last N)]
  congr 1
  · refine sum_bij' (fun g _ => forget g) (fun f _ => openLast f) ?_ ?_ ?_ ?_ ?_
    · intro g hg; exact forget_mem (mem_filter.1 hg).1
    · intro f hf; exact mem_filter.2 ⟨openLast_mem hf, openLast_last f⟩
    · intro g hg; exact openLast_forget (mem_filter.1 hg).1 (mem_filter.1 hg).2
    · intro f _; exact forget_openLast f
    · intro g hg; rw [openLast_forget (mem_filter.1 hg).1 (mem_filter.1 hg).2]
  · symm
    refine sum_bij (fun s _ => closeLast s.1 s.2) ?_ ?_ ?_ ?_
    · rintro ⟨f, i⟩ h
      obtain ⟨hf, hi⟩ := mem_sigma.1 h
      refine mem_filter.2 ⟨closeLast_mem hf hi, ?_⟩
      show ¬ closeLast f i (Fin.last N) = Fin.last N
      rw [closeLast_last]
      exact (Fin.castSucc_lt_last _).ne
    · rintro ⟨f, i⟩ h ⟨f', i'⟩ h' he
      have h1 := (mem_sigma.1 h).2
      have h2 := (mem_sigma.1 h').2
      simp only at he h1 h2
      have e1 : f = f' := by rw [← forget_closeLast h1, he, forget_closeLast h2]
      have e2 : i = i' := Fin.castSucc_injective _ (by
        rw [← closeLast_last f i, he, closeLast_last])
      subst e1; subst e2; rfl
    · intro g hg
      obtain ⟨hg1, hg2⟩ := mem_filter.1 hg
      obtain ⟨i, hi⟩ := Fin.exists_castSucc_eq.2 hg2
      obtain ⟨h1, h2⟩ := closeLast_forget hg1 hi.symm
      exact ⟨⟨forget g, i⟩, mem_sigma.2 ⟨forget_mem hg1, h2⟩, h1⟩
    · intro _ _; rfl

theorem card_opens_openLast {N : ℕ} (f : Fin N → Fin N) :
    (opens (openLast f)).card = (opens f).card + 1 := by
  simp only [opens, card_filter, Fin.sum_univ_castSucc, openLast_castSucc, openLast_last,
    Fin.castSucc_inj, if_true]

theorem card_opens_closeLast {N : ℕ} {f : Fin N → Fin N} {i : Fin N} (hi : i ∈ opens f) :
    (opens (closeLast f i)).card = (opens f).card - 1 := by
  rw [← card_erase_of_mem hi, ← card_map (s := (opens f).erase i) Fin.castSuccEmb]
  congr 1
  ext k
  induction k using Fin.lastCases with
  | last =>
    simp [mem_opens, (Fin.castSucc_lt_last _).ne]
  | cast j =>
    by_cases hj : j = i
    · simp [mem_opens, hj, (Fin.castSucc_lt_last _).ne']
    · simp [mem_opens, hj]

theorem card_crossings {N : ℕ} (f : Fin N → Fin N) :
    (crossings f).card = ∑ i, ∑ j, if i < j ∧ j < f i ∧ (f i < f j ∨ f j = j) then 1 else 0 := by
  rw [crossings, card_filter, ← univ_product_univ, sum_product]

theorem card_crossings_openLast {N : ℕ} (f : Fin N → Fin N) :
    (crossings (openLast f)).card = (crossings f).card := by
  have hlast : ∀ k : Fin (N + 1), ¬ Fin.last N < k := fun k => not_lt.2 (Fin.le_last k)
  simp only [card_crossings, Fin.sum_univ_castSucc, hlast, false_and, and_false, if_false,
    sum_const_zero, add_zero, openLast_castSucc, Fin.castSucc_lt_castSucc_iff, Fin.castSucc_inj]

theorem card_crossings_closeLast {N : ℕ} {f : Fin N → Fin N}
    {i : Fin N} (hi : i ∈ opens f) :
    (crossings (closeLast f i)).card =
      (crossings f).card + ((opens f).filter (i < ·)).card := by
  rw [mem_opens] at hi
  have h2 : ((opens f).filter (i < ·)).card =
      ∑ a, ∑ b, if a = i ∧ f b = b ∧ i < b then 1 else 0 := by
    rw [Finset.sum_eq_single i (fun a _ ha => by simp [ha]) (by simp), opens, filter_filter,
      card_filter]
    simp
  rw [h2, card_crossings, card_crossings, ← sum_add_distrib, Fin.sum_univ_castSucc]
  have hlast : ∀ k : Fin (N + 1), ¬ Fin.last N < k := fun k => not_lt.2 (Fin.le_last k)
  simp only [hlast, false_and, if_false, sum_const_zero, add_zero]
  refine sum_congr rfl fun a _ => ?_
  rw [← sum_add_distrib, Fin.sum_univ_castSucc]
  simp only [hlast, false_and, and_false, if_false, add_zero, closeLast_castSucc,
    Fin.castSucc_lt_castSucc_iff]
  refine sum_congr rfl fun b _ => ?_
  by_cases ha : a = i
  · subst ha
    by_cases hb : b = a
    · subst hb; simp
    · have h3 : ¬ (a < b ∧ b < a) := fun h => lt_asymm h.1 h.2
      simp [hb, hi, hlast, Fin.castSucc_lt_last, and_comm]
      exact fun h _ => h.le
  · by_cases hb : b = i
    · subst hb; simp [ha, hi, Fin.castSucc_lt_last]
    · simp [ha, hb]

section Ring

variable {R : Type*} [CommRing R] (q x : R)

/-- The monic `q`-Hermite polynomials, by their recurrence. -/
def hermite : ℕ → R
  | 0 => 1
  | 1 => x
  | k + 2 => x * hermite (k + 1) - (∑ i ∈ range (k + 1), q ^ i) * hermite k

theorem x_mul_hermite (k : ℕ) :
    x * hermite q x k = hermite q x (k + 1) + (∑ i ∈ range k, q ^ i) * hermite q x (k - 1) := by
  cases k with
  | zero => simp [hermite]
  | succ k => simp only [hermite, Nat.add_sub_cancel]; ring

/-- Closing one of the open arcs costs `1, q, …, q^(k-1)` in turn. -/
theorem sum_close {N : ℕ} (s : Finset (Fin N)) :
    ∑ i ∈ s, q ^ (s.filter (i < ·)).card = ∑ i ∈ range s.card, q ^ i := by
  induction s using Finset.induction_on_min with
  | empty => simp
  | insert a s ha ih =>
    have has : a ∉ s := fun h => lt_irrefl _ (ha a h)
    rw [sum_insert has, card_insert_of_notMem has, sum_range_succ, add_comm]
    congr 1
    · rw [← ih]
      refine sum_congr rfl fun i hi => ?_
      rw [filter_insert, if_neg (not_lt.2 (ha i hi).le)]
    · rw [filter_insert, if_neg (lt_irrefl _), filter_true_of_mem ha]

/-- **Expansion of powers.** -/
theorem pow_eq_sum_involutions (N : ℕ) :
    x ^ N = ∑ f ∈ involutions N, q ^ (crossings f).card * hermite q x (opens f).card := by
  induction N with
  | zero => simp [involutions, crossings, opens, hermite]
  | succ N ih =>
    rw [sum_involutions_succ, pow_succ', ih, mul_sum]
    refine sum_congr rfl fun f hf => ?_
    rw [card_opens_openLast, card_crossings_openLast,
      sum_congr rfl fun i hi => by
        rw [card_opens_closeLast hi, card_crossings_closeLast hi, pow_add, mul_assoc,
          mul_comm (q ^ _) (hermite _ _ _), ← mul_assoc],
      ← mul_sum, sum_close]
    linear_combination q ^ (crossings f).card * x_mul_hermite q x (opens f).card

/-- The generating function of perfect matchings of `{0, …, N-1}` by crossings. -/
def crossingMoment (N : ℕ) : R := ∑ f ∈ matchings N, q ^ (crossings f).card

/-- A linear functional which sends `1` to `1` and kills the `q`-Hermite
polynomials of positive degree has the crossing generating functions as its
moments.  The functional is only used through its value on the expansion. -/
theorem sum_involutions_eq_crossingMoment (N : ℕ) (e : ℕ → R) (h0 : e 0 = 1)
    (h : ∀ k, k ≠ 0 → e k = 0) :
    ∑ f ∈ involutions N, q ^ (crossings f).card * e (opens f).card = crossingMoment q N := by
  have hsub : matchings N = (involutions N).filter fun f => (opens f).card = 0 := by
    ext f
    simp [matchings, involutions, opens, filter_eq_empty_iff]
  rw [crossingMoment, hsub, sum_filter]
  refine sum_congr rfl fun f _ => ?_
  split_ifs with hf
  · rw [hf, h0, mul_one]
  · rw [h _ hf, mul_zero]

end Ring

section Bound

/-- The matching `i ↔ n + i` of `{0, …, 2n-1}`, in which all arcs cross. -/
def allCross (n : ℕ) (i : Fin (n + n)) : Fin (n + n) :=
  if h : i.1 < n then ⟨i + n, by omega⟩ else ⟨i - n, by omega⟩

theorem allCross_mem (n : ℕ) : allCross n ∈ matchings (n + n) := by
  simp only [matchings, mem_filter, mem_univ, true_and]
  constructor
  · intro i
    ext
    by_cases h : i.1 < n
    · simp [allCross, h]
    · have := i.2
      have h' : i.1 - n < n := by omega
      simp [allCross, h, h']; omega
  · intro i hi
    have h1 := congrArg Fin.val hi
    by_cases h : i.1 < n
    · simp [allCross, h] at h1; omega
    · simp [allCross, h] at h1; omega

theorem choose_two_le_card_crossings (n : ℕ) :
    n.choose 2 ≤ (crossings (allCross n)).card := by
  have h1 : ((univ : Finset (Fin n × Fin n)).filter fun p => p.1 < p.2).card = n.choose 2 := by
    rw [card_filter, ← univ_product_univ, sum_product_right]
    simp only [← card_filter]
    have h2 : ∀ b : Fin n, ((univ : Finset (Fin n)).filter (· < b)).card = b := by
      intro b
      rw [show (univ : Finset (Fin n)).filter (· < b) = Iio b by ext; simp, Fin.card_Iio]
    simp only [h2]
    rw [Fin.sum_univ_eq_sum_range (fun i => i), Finset.sum_range_id, Nat.choose_two_right]
  rw [← h1]
  refine card_le_card_of_injOn (fun p => (Fin.castAdd n p.1, Fin.castAdd n p.2)) ?_ ?_
  · rintro ⟨i, j⟩ h
    have hij : i < j := by simpa using h
    have h3 := i.2
    have h4 := j.2
    simp only [crossings, coe_filter, mem_univ, true_and, Set.mem_setOf_eq, allCross,
      Fin.coe_castAdd, i.2, j.2, dif_pos, Fin.lt_def, Fin.ext_iff]
    rw [Fin.lt_def] at hij
    omega
  · rintro ⟨i, j⟩ _ ⟨i', j'⟩ _ h
    simpa using h

/-- One term of the sum: all arcs crossing. -/
theorem pow_le_crossingMoment {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 1 ≤ q) (n : ℕ) : q ^ n.choose 2 ≤ crossingMoment q (n + n) := by
  have h0 : 0 ≤ q := zero_le_one.trans hq
  exact (pow_le_pow_right₀ hq (choose_two_le_card_crossings n)).trans
    (Finset.single_le_sum (f := fun f => q ^ (crossings f).card) (fun _ _ => pow_nonneg h0 _)
      (allCross_mem n))

end Bound

end MathlibExt.CrossingMoments
