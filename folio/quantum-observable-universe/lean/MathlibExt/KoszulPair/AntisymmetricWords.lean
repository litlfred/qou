import MathlibExt.KoszulPair.QuantumCrossing

/-!
# Antisymmetric functions of words

`R` is a commutative ring, `q` and `r` are units, and `f` is a function of words in `k` letters with values in a module.
`f` is antisymmetric if every quantum crossing of two neighbours multiplies it by `-(r q⁻¹)` (`CrossingRule`).

* `CrossingRule.exchange`: if `1 + q²` is a unit, this says that `f` vanishes on a word with two equal neighbours, and that
  `f(… j i …) = -q f(… i j …)` for `i < j` (`ExchangeRule`).
* `ExchangeRule.ext`: a function with this rule is determined by its values on increasing words.
* `ExchangeRule.expand`: it is the sum of its values on the increasing words, times the forms `partialForm I` of the sets
  `I` of letters.

No other number is inverted.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open Finset RegularRank

variable {R : Type*} [CommRing R] {k : ℕ} (q r : Rˣ) {Z : Type*} [AddCommGroup Z] [Module R Z]

/-- Every quantum crossing of neighbours multiplies `f` by `-(r q⁻¹)`. -/
def CrossingRule (f : List (Fin k) → Z) : Prop := ∀ (u v : List (Fin k)) (i j : Fin k),
  ∑ a, ∑ b, crossing q r i j a b • f (u ++ a :: b :: v) = (-(r * (q⁻¹ : Rˣ)) : R) • f (u ++ i :: j :: v)

/-- `f` vanishes on equal neighbours, and an exchange of neighbours costs `-q`. -/
structure ExchangeRule (f : List (Fin k) → Z) : Prop where
  equal : ∀ (u v : List (Fin k)) (i : Fin k), f (u ++ i :: i :: v) = 0
  swap : ∀ (u v : List (Fin k)) {i j : Fin k}, i < j → f (u ++ j :: i :: v) = (-(q : R)) • f (u ++ i :: j :: v)

theorem sum_crossing_smul (i j : Fin k) (f : Fin k → Fin k → Z) : ∑ a, ∑ b, crossing q r i j a b • f a b =
    (if i = j then (r * q : R) else r) • f j i + if i < j then (r * (q - (q⁻¹ : Rˣ)) : R) • f i j else 0 := by
  simp only [crossing, add_smul, sum_add_distrib, ite_smul, zero_smul, ite_and, sum_ite_irrel, sum_const_zero,
    sum_ite_eq', mem_univ, ite_true]

variable {q r}

/-- **The rule for crossings is the rule for exchanges**, if `1 + q²` is a unit. -/
theorem CrossingRule.exchange {f : List (Fin k) → Z} (hf : CrossingRule q r f) (hq : IsUnit (1 + (q : R) ^ 2)) :
    ExchangeRule q f where
  equal u v i := by
    have h := hf u v i i
    rw [sum_crossing_smul q r i i fun a b => f (u ++ a :: b :: v), ite_eq_left rfl, ite_eq_right (lt_irrefl _), add_zero,
      ← sub_eq_zero, ← sub_smul] at h
    have h1 : (r * q - -(r * (q⁻¹ : Rˣ)) : R) = ((r * q⁻¹ : Rˣ) : R) * (1 + (q : R) ^ 2) := by
      rw [Units.val_mul]; linear_combination (-(r : R) * q) * Units.mul_inv q
    rw [h1] at h
    exact ((r * q⁻¹).isUnit.mul hq).smul_eq_zero.1 h
  swap u v i j hij := by
    have h := hf u v i j
    rw [sum_crossing_smul q r i j fun a b => f (u ++ a :: b :: v), ite_eq_right hij.ne, ite_eq_left hij] at h
    have h1 : (r : R) • f (u ++ j :: i :: v) = (r : R) • ((-(q : R)) • f (u ++ i :: j :: v)) := by
      rw [eq_sub_of_add_eq h, ← sub_smul, smul_smul]; congr 1; ring
    exact r.isUnit.smul_left_cancel.1 h1

/-- The rule for exchanges gives the rule for crossings, for every `q` and `r`. -/
theorem ExchangeRule.crossing {f : List (Fin k) → Z} (hf : ExchangeRule q f) : CrossingRule q r f := by
  intro u v i j
  rw [sum_crossing_smul q r i j fun a b => f (u ++ a :: b :: v)]
  rcases lt_trichotomy i j with h | rfl | h
  · rw [ite_eq_right h.ne, ite_eq_left h, hf.swap u v h, smul_smul, ← add_smul]; congr 1; ring
  · simp [hf.equal]
  · rw [ite_eq_right h.ne', ite_eq_right h.not_gt, hf.swap u v h, add_zero, smul_smul]; congr 1
    linear_combination (-(r : R)) * Units.mul_inv q

theorem ExchangeRule.sub {f g : List (Fin k) → Z} (hf : ExchangeRule q f) (hg : ExchangeRule q g) :
    ExchangeRule q fun w => f w - g w where
  equal u v i := by rw [hf.equal, hg.equal, sub_zero]
  swap u v i j h := by rw [hf.swap u v h, hg.swap u v h, smul_sub]

/-- The number of inversions. -/
def inversions : List (Fin k) → ℕ
  | [] => 0
  | a :: l => l.countP (· < a) + inversions l

theorem inversions_swap (u v : List (Fin k)) {i j : Fin k} (h : i < j) :
    inversions (u ++ i :: j :: v) < inversions (u ++ j :: i :: v) := by
  induction u with
  | nil => simp [inversions, h, h.not_gt]; omega
  | cons a u ih =>
    have e : (u ++ i :: j :: v).countP (· < a) = (u ++ j :: i :: v).countP (· < a) :=
      ((List.Perm.swap j i v).append_left u).countP_eq _
    simp only [List.cons_append, inversions, e]
    omega

/-- A word is increasing, or has two neighbours in the wrong order, or two equal neighbours. -/
theorem increasing_or (l : List (Fin k)) : l.IsChain (· < ·) ∨ ∃ u v i j, l = u ++ i :: j :: v ∧ j ≤ i := by
  induction l with
  | nil => exact .inl .nil
  | cons a l ih =>
    rcases ih with h | ⟨u, v, i, j, rfl, h⟩
    · cases l with
      | nil => exact .inl (.singleton a)
      | cons b l =>
        rcases lt_or_ge a b with hab | hab
        · exact .inl (.cons_cons hab h)
        · exact .inr ⟨[], l, a, b, rfl, hab⟩
    · exact .inr ⟨a :: u, v, i, j, rfl, h⟩

/-- An antisymmetric function that vanishes on increasing words is zero. -/
theorem ExchangeRule.eq_zero {f : List (Fin k) → Z} (hf : ExchangeRule q f)
    (h : ∀ l : List (Fin k), l.IsChain (· < ·) → f l = 0) (l : List (Fin k)) : f l = 0 := by
  induction hn : inversions l using Nat.strong_induction_on generalizing l with
  | _ n ih =>
    rcases increasing_or l with hl | ⟨u, v, i, j, rfl, hij⟩
    · exact h l hl
    · rcases hij.eq_or_lt with rfl | hij
      · exact hf.equal u v j
      · rw [hf.swap u v hij, ih _ (hn ▸ inversions_swap u v hij) _ rfl, smul_zero]

/-- **An antisymmetric function is determined by its values on increasing words.** -/
theorem ExchangeRule.ext {f g : List (Fin k) → Z} (hf : ExchangeRule q f) (hg : ExchangeRule q g)
    (h : ∀ l : List (Fin k), l.IsChain (· < ·) → f l = g l) (l : List (Fin k)) : f l = g l :=
  sub_eq_zero.1 ((hf.sub hg).eq_zero (fun l hl => sub_eq_zero.2 (h l hl)) l)

/-! ### The forms of sets of letters -/

theorem partialForm_exchange (I : Finset (Fin k)) : ExchangeRule q (partialForm (fun _ _ => q) I) where
  equal u v i := by
    rcases partial_eq (fun _ _ => q) u I with h | ⟨J, s, -, h⟩
    · exact congrFun h (i :: i :: v)
    · refine (congrFun h (i :: i :: v)).trans ?_
      simp [partialForm]
  swap u v i j hij := by
    rcases partial_eq (fun _ _ => q) u I with h | ⟨J, s, -, h⟩
    · have e := fun w => congrFun h w
      simp only [Pi.zero_apply] at e
      rw [e, e, smul_zero]
    · have e := fun w => congrFun h w
      simp only [Pi.smul_apply, smul_eq_mul] at e
      rw [e, e, partialForm_swap q J hij, smul_eq_mul]; ring

/-- The form of `I` on an increasing word is `1` if the word has the letters `I`, and zero otherwise. -/
theorem partialForm_increasing {l : List (Fin k)} (hl : l.IsChain (· < ·)) (I : Finset (Fin k)) :
    partialForm (fun _ _ => q) I l = if l.toFinset = I then 1 else 0 := by
  induction l generalizing I with
  | nil => simp [partialForm, eq_comm]
  | cons a l ih =>
    have hp := List.isChain_iff_pairwise.1 hl
    have ha : ∀ b ∈ l, a < b := (List.pairwise_cons.1 hp).1
    have ha' : a ∉ l.toFinset := fun h => lt_irrefl a (ha a (List.mem_toFinset.1 h))
    rw [partialForm, ih (List.isChain_iff_pairwise.2 (List.pairwise_cons.1 hp).2), List.toFinset_cons]
    by_cases h : insert a l.toFinset = I
    · subst h
      rw [ite_eq_left (mem_insert_self a _), ite_eq_left rfl, ite_eq_left (erase_insert ha').symm, frontUnit,
        filter_false_of_mem, prod_empty, Units.val_one, mul_one]
      intro b hb
      rcases mem_insert.1 hb with rfl | hb
      · exact lt_irrefl _
      · exact (ha b (List.mem_toFinset.1 hb)).not_gt
    · rw [ite_eq_right h]
      by_cases hI : a ∈ I
      · rw [ite_eq_left hI, ite_eq_right fun e => h (by rw [e, insert_erase hI]), mul_zero]
      · rw [ite_eq_right hI]

/-- The form of a set of letters is zero on words of another length. -/
theorem partialForm_length {l : List (Fin k)} {I : Finset (Fin k)} (h : l.length ≠ I.card) :
    partialForm (fun _ _ => q) I l = 0 := by
  rcases partial_eq (fun _ _ => q) l I with e | ⟨J, s, hJ, e⟩
  · simpa using congrFun e []
  · have := congrFun e []
    rw [List.append_nil] at this
    rw [this, Pi.smul_apply, partialForm, ite_eq_right, smul_zero]
    rintro rfl
    exact h (by simpa using hJ)

/-- The increasing word of a set of letters. -/
def increasing (I : Finset (Fin k)) : List (Fin k) := I.sort (· ≤ ·)

theorem increasing_chain (I : Finset (Fin k)) : (increasing I).IsChain (· < ·) :=
  List.isChain_iff_pairwise.2 (I.sortedLT_sort).pairwise

theorem increasing_toFinset (I : Finset (Fin k)) : (increasing I).toFinset = I := sort_toFinset I _

theorem increasing_length (I : Finset (Fin k)) : (increasing I).length = I.card := length_sort _

theorem increasing_eq {l : List (Fin k)} (hl : l.IsChain (· < ·)) : increasing l.toFinset = l := by
  have hp := List.isChain_iff_pairwise.1 hl
  refine List.Perm.eq_of_pairwise (le := (· < ·)) (fun a b _ _ h h' => absurd h h'.not_gt)
    (List.isChain_iff_pairwise.1 (increasing_chain _)) hp ?_
  exact (List.perm_ext_iff_of_nodup (sort_nodup _ _) (hp.imp fun h => h.ne)).2 fun a => by simp

/-- **An antisymmetric function in terms of its values on increasing words.** -/
theorem ExchangeRule.expand {f : List (Fin k) → Z} (hf : ExchangeRule q f) {j : ℕ} (l : List (Fin k))
    (hj : l.length = j) :
    f l = ∑ I : Letters k j, partialForm (fun _ _ => q) I.1 l • f (increasing I.1) := by
  have h1 : f l = ∑ I : Finset (Fin k), partialForm (fun _ _ => q) I l • f (increasing I) := by
    refine hf.ext (g := fun l => ∑ I : Finset (Fin k), partialForm (fun _ _ => q) I l • f (increasing I))
      ⟨fun u v i => ?_, fun u v i j hij => ?_⟩ (fun l hl => ?_) l
    · simp only [(partialForm_exchange (q := q) _).equal, zero_smul, sum_const_zero]
    · simp only [(partialForm_exchange (q := q) _).swap u v hij, smul_sum, smul_smul, smul_eq_mul]
    · simp only [partialForm_increasing hl, ite_smul, one_smul, zero_smul, sum_ite_eq, mem_univ, ite_true, increasing_eq hl]
  rw [h1, ← sum_subset (subset_univ (univ.filter fun I : Finset (Fin k) => I.card = j))]
  · exact sum_subtype _ (by simp) _
  · intro I _ hI
    rw [partialForm_length (fun h => hI (mem_filter.2 ⟨mem_univ _, h.symm.trans hj⟩)), zero_smul]

end MathlibExt.KoszulPair
