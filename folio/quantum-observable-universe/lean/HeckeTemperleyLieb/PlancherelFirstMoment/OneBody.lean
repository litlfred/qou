import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# One-body operators on alternating functions

A partition with at most `N` rows is recorded by `N` distinct nonnegative integers (its
beta-numbers), and a function on partitions by an *alternating* function of `N` integer
coordinates. On such functions we study the operators that act on one coordinate at a time:

* `raise w k` moves one coordinate up by `k`, with a weight `w` of the position reached;
* `lower` moves one coordinate down by one.

Two operators of this kind commute up to a third (`raise_raise`, `lower_raise`), because terms
that touch two different coordinates cancel. The only correction is at the bottom position `0`,
and it is a scalar on functions of small degree: there the low positions are all occupied
(`Homog.exists_eq`).

Everything is over an arbitrary commutative ring.
-/

namespace QOU.PlancherelFirstMoment

open Finset Function

variable {R : Type*} [CommRing R] {N : ℕ}

/-- The one-body operator with weight `w` and move `φ`:
`(op w φ f)(l) = Σ_i w(l_i) f(l with l_i replaced by φ(l_i))`. -/
def op (w : ℕ → R) (φ : ℕ → ℕ) (f : (Fin N → ℕ) → R) (l : Fin N → ℕ) : R :=
  ∑ i, w (l i) * f (update l i (φ (l i)))

/-- An alternating function: it changes sign under a transposition of two coordinates and
vanishes when two coordinates agree. -/
structure Alt (f : (Fin N → ℕ) → R) : Prop where
  swap : ∀ (l : Fin N → ℕ) (a b : Fin N), a ≠ b → f (l ∘ Equiv.swap a b) = -f l
  tie : ∀ (l : Fin N → ℕ) (a b : Fin N), a ≠ b → l a = l b → f l = 0

theorem update_comp_swap (l : Fin N → ℕ) (a b i : Fin N) (v : ℕ) :
    update (l ∘ Equiv.swap a b) i v = update l (Equiv.swap a b i) v ∘ Equiv.swap a b := by
  funext j
  by_cases h : j = i
  · subst h; simp
  · have : Equiv.swap a b j ≠ Equiv.swap a b i := fun e => h ((Equiv.swap a b).injective e)
    simp [update_of_ne h, update_of_ne this]

namespace Alt

variable {f g : (Fin N → ℕ) → R}

theorem op (hf : Alt f) (w : ℕ → R) (φ : ℕ → ℕ) : Alt (op w φ f) where
  swap l a b hab := by
    unfold PlancherelFirstMoment.op
    rw [← sum_neg_distrib]
    refine Fintype.sum_equiv (Equiv.swap a b) _ _ fun i => ?_
    rw [update_comp_swap, hf.swap _ a b hab]
    simp
  tie l a b hab h := by
    unfold PlancherelFirstMoment.op
    have hl : l ∘ Equiv.swap a b = l := by
      funext j
      by_cases ha : j = a
      · subst ha; simp [h]
      by_cases hb : j = b
      · subst hb; simp [h]
      simp [Equiv.swap_apply_of_ne_of_ne ha hb]
    have key : ∀ i, w (l i) * f (update l i (φ (l i))) + w (l (Equiv.swap a b i)) *
        f (update l (Equiv.swap a b i) (φ (l (Equiv.swap a b i)))) = 0 := by
      intro i
      have e : l (Equiv.swap a b i) = l i := congrFun hl i
      have h1 := update_comp_swap l a b i (φ (l i))
      rw [hl] at h1
      rw [e, h1, hf.swap _ a b hab]
      ring
    refine sum_involution (fun i _ => Equiv.swap a b i) (fun i _ => key i) (fun i _ hi e => hi ?_)
      (fun _ _ => mem_univ _) (fun i _ => Equiv.swap_apply_self a b i |> fun h => by simp)
    have hia : i ≠ a := by rintro rfl; exact hab (by simpa using e.symm)
    have hib : i ≠ b := by rintro rfl; exact hab (by simpa using e)
    rw [hf.tie _ a b hab (by rw [update_of_ne hia.symm, update_of_ne hib.symm, h]), mul_zero]

theorem add (hf : Alt f) (hg : Alt g) : Alt (f + g) where
  swap l a b h := by simp [hf.swap l a b h, hg.swap l a b h]; ring
  tie l a b h e := by simp [hf.tie l a b h e, hg.tie l a b h e]

theorem smul (hf : Alt f) (c : R) : Alt (c • f) where
  swap l a b h := by simp [hf.swap l a b h]
  tie l a b h e := by simp [hf.tie l a b h e]

theorem injective (hf : Alt f) {l : Fin N → ℕ} (h : f l ≠ 0) : Injective l := by
  intro a b e
  by_contra hab
  exact h (hf.tie l a b hab e)

/-- Two alternating functions agree if they agree on tuples of distinct integers. -/
theorem ext_injective (hf : Alt f) (hg : Alt g) (h : ∀ l, Injective l → f l = g l) : f = g := by
  funext l
  by_cases hl : Injective l
  · exact h l hl
  · simp only [Injective, not_forall] at hl
    obtain ⟨a, b, e, hab⟩ := hl
    rw [hf.tie l a b hab e, hg.tie l a b hab e]

end Alt

/-- Linearity of a one-body operator. -/
theorem op_add (w : ℕ → R) (φ : ℕ → ℕ) (f g : (Fin N → ℕ) → R) :
    op w φ (f + g) = op w φ f + op w φ g := by
  funext l; simp [op, mul_add, sum_add_distrib]

theorem op_smul (w : ℕ → R) (φ : ℕ → ℕ) (c : R) (f : (Fin N → ℕ) → R) :
    op w φ (c • f) = c • op w φ f := by
  funext l; simp [op, mul_sum, mul_left_comm]

theorem op_smul_weight (w : ℕ → R) (φ : ℕ → ℕ) (c : R) (f : (Fin N → ℕ) → R) :
    op (c • w) φ f = c • op w φ f := by
  funext l; simp [op, mul_sum, mul_assoc]

/-- The commutator of two one-body operators is computed on a single coordinate. -/
theorem op_op_sub (w w' : ℕ → R) (φ φ' : ℕ → ℕ) (f : (Fin N → ℕ) → R) (l : Fin N → ℕ) :
    op w φ (op w' φ' f) l - op w' φ' (op w φ f) l =
      ∑ i, (w (l i) * w' (φ (l i)) * f (update l i (φ' (φ (l i)))) -
        w' (l i) * w (φ' (l i)) * f (update l i (φ (φ' (l i))))) := by
  have expand : ∀ (w w' : ℕ → R) (φ φ' : ℕ → ℕ), op w φ (op w' φ' f) l =
      ∑ i, w (l i) * w' (φ (l i)) * f (update l i (φ' (φ (l i)))) +
        ∑ i, ∑ j ∈ univ.erase i,
          w (l i) * w' (l j) * f (update (update l i (φ (l i))) j (φ' (l j))) := by
    intro w w' φ φ'
    unfold op
    rw [← sum_add_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [← add_sum_erase _ _ (mem_univ i), mul_add, mul_sum]
    congr 1
    · simp [mul_assoc]
    · refine sum_congr rfl fun j hj => ?_
      rw [update_of_ne (ne_of_mem_erase hj), mul_assoc]
  rw [expand, expand, sum_sub_distrib]
  have : ∑ i, ∑ j ∈ univ.erase i,
        w (l i) * w' (l j) * f (update (update l i (φ (l i))) j (φ' (l j))) =
      ∑ i, ∑ j ∈ univ.erase i,
        w' (l i) * w (l j) * f (update (update l i (φ' (l i))) j (φ (l j))) := by
    rw [sum_comm' (t' := univ) (s' := fun j => univ.erase j)
      (by intro i j; simp [ne_comm])]
    refine sum_congr rfl fun j _ => sum_congr rfl fun i hi => ?_
    rw [update_comm (ne_of_mem_erase hi), mul_comm (w (l i))]
  rw [this]
  ring

/-- `raise w k` moves one coordinate up by `k`, with weight `w` of the position reached. -/
def raise (w : ℕ → R) (k : ℕ) : ((Fin N → ℕ) → R) → (Fin N → ℕ) → R :=
  op (fun x => if k ≤ x then w x else 0) (· - k)

/-- `lower` moves one coordinate down by one. -/
def lower : ((Fin N → ℕ) → R) → (Fin N → ℕ) → R := op 1 (· + 1)

theorem raise_apply (w : ℕ → R) (k : ℕ) (f : (Fin N → ℕ) → R) (l : Fin N → ℕ) :
    raise w k f l = ∑ i, if k ≤ l i then w (l i) * f (update l i (l i - k)) else 0 := by
  simp [raise, op, ite_mul]

theorem lower_apply (f : (Fin N → ℕ) → R) (l : Fin N → ℕ) :
    lower f l = ∑ i, f (update l i (l i + 1)) := by
  simp [lower, op]

theorem raise_add (w : ℕ → R) (k : ℕ) (f g : (Fin N → ℕ) → R) :
    raise w k (f + g) = raise w k f + raise w k g := op_add _ _ _ _

theorem raise_smul (w : ℕ → R) (k : ℕ) (c : R) (f : (Fin N → ℕ) → R) :
    raise w k (c • f) = c • raise w k f := op_smul _ _ _ _

theorem lower_add (f g : (Fin N → ℕ) → R) : lower (f + g) = lower f + lower g := op_add _ _ _ _

theorem lower_smul (c : R) (f : (Fin N → ℕ) → R) : lower (c • f) = c • lower f := op_smul _ _ _ _

/-- Only the values of the weight at positions `≥ k` matter. -/
theorem raise_congr {w w' : ℕ → R} {k : ℕ} (h : ∀ x, k ≤ x → w x = w' x)
    (f : (Fin N → ℕ) → R) : raise w k f = raise w' k f := by
  funext l
  simp only [raise_apply]
  refine sum_congr rfl fun i _ => ?_
  split_ifs with hi
  · rw [h _ hi]
  · rfl

theorem raise_smul_weight (w : ℕ → R) (k : ℕ) (c : R) (f : (Fin N → ℕ) → R) :
    raise (fun x => c * w x) k f = c • raise w k f := by
  funext l
  simp only [raise_apply, Pi.smul_apply, smul_eq_mul, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  split_ifs <;> ring

/-- **Two raising operators commute up to a raising operator.** -/
theorem raise_raise (w w' : ℕ → R) (j k : ℕ) (f : (Fin N → ℕ) → R) :
    raise w j (raise w' k f) = raise w' k (raise w j f) +
      raise (fun x => w x * w' (x - j) - w' x * w (x - k)) (j + k) f := by
  rw [← sub_eq_iff_eq_add']
  funext l
  rw [Pi.sub_apply, raise, raise, op_op_sub, raise_apply]
  refine sum_congr rfl fun i _ => ?_
  have e : l i - j - k = l i - k - j := by omega
  have e' : l i - (j + k) = l i - k - j := by omega
  by_cases h : j + k ≤ l i
  · rw [if_pos (by omega), if_pos (by omega), if_pos (by omega), if_pos (by omega), if_pos h, e, e']
    ring
  · rw [if_neg h]
    by_cases h1 : j ≤ l i
    · by_cases h2 : k ≤ l i
      · rw [if_neg (show ¬k ≤ l i - j by omega), if_neg (show ¬j ≤ l i - k by omega)]; ring
      · rw [if_neg (show ¬k ≤ l i - j by omega), if_neg h2]; ring
    · by_cases h2 : k ≤ l i
      · rw [if_neg h1, if_neg (show ¬j ≤ l i - k by omega)]; ring
      · rw [if_neg h1, if_neg h2]; ring

/-- Homogeneous alternating functions of degree `n`: the coordinates of a point where the
function does not vanish are distinct and add up to `0 + 1 + ⋯ + (N-1) + n`. -/
structure Homog (n : ℕ) (f : (Fin N → ℕ) → R) : Prop extends Alt f where
  deg : ∀ l, f l ≠ 0 → ∑ i, l i = ∑ i ∈ range N, i + n

/-- A finite set of `m` naturals has sum at least `0 + 1 + ⋯ + (m-1)`. -/
theorem sum_range_card_le (S : Finset ℕ) : ∑ i ∈ range S.card, i ≤ ∑ x ∈ S, x := by
  induction S using Finset.induction_on_max with
  | h0 => simp
  | step a S ha ih =>
    have h : a ∉ S := fun h => lt_irrefl _ (ha a h)
    rw [card_insert_of_notMem h, sum_range_succ, sum_insert h]
    have h1 : S.card ≤ a := by
      simpa using card_le_card (show S ⊆ range a from fun x hx => mem_range.2 (ha x hx))
    omega

/-- A finite set of naturals that misses `r` has a large sum. -/
theorem sum_ge_of_notMem (S : Finset ℕ) (r : ℕ) (hr : r ∉ S) (hrS : r ≤ S.card) :
    ∑ i ∈ range S.card, i + (S.card - r) ≤ ∑ x ∈ S, x := by
  let c : ℕ → ℕ := fun x => if x < r then x else x - 1
  have hinj : Set.InjOn c S := by
    intro x hx y hy h
    have hx' : x ≠ r := fun e => hr (e ▸ hx)
    have hy' : y ≠ r := fun e => hr (e ▸ hy)
    simp only [c] at h
    split_ifs at h <;> omega
  have h1 : ∑ i ∈ range S.card, i ≤ ∑ x ∈ S.image c, x := by
    rw [← card_image_of_injOn hinj]
    exact sum_range_card_le _
  rw [sum_image hinj] at h1
  have h2 : ∑ x ∈ S, x = ∑ x ∈ S, c x + (S.filter fun x => r < x).card := by
    rw [card_filter, ← sum_add_distrib]
    refine sum_congr rfl fun x hx => ?_
    have hx' : x ≠ r := fun e => hr (e ▸ hx)
    simp only [c]
    split_ifs <;> omega
  have h3 : S.card ≤ r + (S.filter fun x => r < x).card := by
    rw [← filter_card_add_filter_neg_card_eq_card (s := S) (fun x => r < x), add_comm]
    refine Nat.add_le_add_right ?_ _
    calc _ ≤ (range r).card := card_le_card fun x hx => ?_
      _ = r := card_range r
    simp only [mem_filter, not_lt] at hx
    exact mem_range.2 (lt_of_le_of_ne hx.2 fun e => hr (e ▸ hx.1))
  omega

namespace Homog

variable {f g : (Fin N → ℕ) → R} {n : ℕ}

theorem alt (hf : Homog n f) : Alt f := hf.toAlt

theorem add (hf : Homog n f) (hg : Homog n g) : Homog n (f + g) where
  toAlt := hf.alt.add hg.alt
  deg l h := by
    by_cases h1 : f l = 0
    · exact hg.deg l fun h2 => h (by simp [h1, h2])
    · exact hf.deg l h1

theorem smul (hf : Homog n f) (c : R) : Homog n (c • f) where
  toAlt := hf.alt.smul c
  deg l h := hf.deg l fun h1 => h (by simp [h1])

theorem zero : Homog n (0 : (Fin N → ℕ) → R) where
  swap := by simp
  tie := by simp
  deg l h := absurd rfl h

theorem raise (hf : Homog n f) (w : ℕ → R) (k : ℕ) : Homog (n + k) (raise w k f) where
  toAlt := hf.alt.op _ _
  deg l h := by
    rw [raise_apply] at h
    obtain ⟨i, -, hi⟩ := exists_ne_zero_of_sum_ne_zero h
    split_ifs at hi with hk
    · have := hf.deg _ (right_ne_zero_of_mul hi)
      rw [sum_update_of_mem (mem_univ i)] at this
      rw [← add_sum_erase _ _ (mem_univ i), ← sdiff_singleton_eq_erase]
      omega
    · exact absurd rfl hi

theorem lower (hf : Homog (n + 1) f) : Homog n (lower f) where
  toAlt := hf.alt.op _ _
  deg l h := by
    rw [lower_apply] at h
    obtain ⟨i, -, hi⟩ := exists_ne_zero_of_sum_ne_zero h
    have := hf.deg _ hi
    rw [sum_update_of_mem (mem_univ i)] at this
    rw [← add_sum_erase _ _ (mem_univ i), ← sdiff_singleton_eq_erase]
    omega

theorem sum_image (l : Fin N → ℕ) (hl : Injective l) :
    ∑ x ∈ univ.image l, x = ∑ i, l i ∧ (univ.image l).card = N := by
  refine ⟨Finset.sum_image fun a _ b _ h => hl h, ?_⟩
  rw [card_image_of_injective _ hl, card_univ, Fintype.card_fin]

/-- **Low positions are occupied.** -/
theorem exists_eq (hf : Homog n f) {l : Fin N → ℕ} (h : f l ≠ 0) {r : ℕ} (hr : r + n < N) :
    ∃ i, l i = r := by
  by_contra hne
  push_neg at hne
  obtain ⟨h1, h2⟩ := sum_image l (hf.alt.injective h)
  have h3 := sum_ge_of_notMem (univ.image l) r (by simpa using hne) (by omega)
  have h4 := hf.deg l h
  rw [h1, h2] at h3
  omega

/-- Nothing is below degree zero. -/
theorem lower_zero (hf : Homog 0 f) : PlancherelFirstMoment.lower f = 0 := by
  refine (hf.alt.op _ _).ext_injective (zero (n := 0)).alt fun l hl => ?_
  show PlancherelFirstMoment.lower f l = 0
  rw [lower_apply]
  refine sum_eq_zero fun i _ => ?_
  by_contra h
  have := hf.deg _ h
  rw [sum_update_of_mem (mem_univ i)] at this
  have h1 := add_sum_erase univ l (mem_univ i)
  rw [← sdiff_singleton_eq_erase] at h1
  obtain ⟨h2, h3⟩ := sum_image l hl
  have h4 := sum_range_card_le (univ.image l)
  rw [h2, h3] at h4
  omega

end Homog

/-- **Lowering past raising.** On alternating functions of small degree,
`lower ∘ raise w k = raise w k ∘ lower + raise (Δw) (k-1)`, and for `k = 1` there is the extra
scalar `w 0` from the occupied bottom position. -/
theorem lower_raise {n : ℕ} {f : (Fin N → ℕ) → R} (hf : Homog n f) (w : ℕ → R) (k : ℕ)
    (hN : k + n < N) :
    lower (raise w (k + 1) f) = raise w (k + 1) (lower f) +
      raise (fun x => w (x + 1) - w x) k f + (if k = 0 then w 0 else 0) • f := by
  have h1 := hf.alt
  refine ((h1.op _ _).op _ _).ext_injective
    ((((h1.op _ _).op _ _).add (h1.op _ _)).add (h1.smul _)) fun l hl => ?_
  have key := op_op_sub (1 : ℕ → R) (fun x => if k + 1 ≤ x then w x else 0) (· + 1)
    (· - (k + 1)) f l
  rw [sub_eq_iff_eq_add'] at key
  have e : lower (raise w (k + 1) f) l = op 1 (· + 1) (op (fun x => if k + 1 ≤ x then w x else 0)
    (· - (k + 1)) f) l := rfl
  refine e.trans ?_
  rw [key]
  have e2 : (raise w (k + 1) (lower f) + raise (fun x => w (x + 1) - w x) k f +
    (if k = 0 then w 0 else 0) • f) l = op (fun x => if k + 1 ≤ x then w x else 0) (· - (k + 1))
      (op 1 (· + 1) f) l + (raise (fun x => w (x + 1) - w x) k f l +
        (if k = 0 then w 0 else 0) * f l) := by
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, add_assoc]; rfl
  rw [e2, raise_apply]
  congr 1
  -- the bottom position
  have bottom : ∑ i, (if l i = k then w k * f (update l i 0) else 0) =
      (if k = 0 then w 0 else 0) * f l := by
    by_cases hk : k = 0
    · subst hk
      by_cases h0 : ∃ i, l i = 0
      · obtain ⟨i, hi⟩ := h0
        rw [sum_eq_single i (fun j _ hj => if_neg fun e => hj (hl (e.trans hi.symm)))
          (fun h => absurd (mem_univ i) h), if_pos hi, if_pos rfl, ← hi, update_eq_self]
      · have : f l = 0 := by
          by_contra h
          exact h0 (hf.exists_eq h (by omega))
        rw [this, mul_zero]
        exact sum_eq_zero fun i _ => if_neg fun e => h0 ⟨i, e⟩
    · rw [if_neg hk, zero_mul]
      refine sum_eq_zero fun i _ => ?_
      split_ifs with hi
      · have : f (update l i 0) = 0 := by
          by_contra h
          obtain ⟨j, hj⟩ := hf.exists_eq h (show k + n < N from hN)
          by_cases hji : j = i
          · subst hji; simp at hj; exact hk hj.symm
          · rw [update_of_ne hji] at hj
            exact hji (hl (hj.trans hi.symm))
        rw [this, mul_zero]
      · rfl
  rw [← bottom, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  simp only [Pi.one_apply, one_mul, mul_one]
  rcases lt_trichotomy (l i) k with h | h | h
  · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]; ring
  · rw [if_pos (by omega), if_neg (by omega), if_pos (by omega), if_pos h, h,
      show k + 1 - (k + 1) = 0 by omega, show k - k = 0 by omega]; ring
  · rw [if_pos (by omega), if_pos (by omega), if_pos (by omega), if_neg (by omega),
      show l i + 1 - (k + 1) = l i - k by omega, show l i - (k + 1) + 1 = l i - k by omega]; ring

end QOU.PlancherelFirstMoment
