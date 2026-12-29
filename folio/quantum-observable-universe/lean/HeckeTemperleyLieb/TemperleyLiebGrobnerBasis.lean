import HeckeTemperleyLieb.TLRectBridge
import HeckeTemperleyLieb.TemperleyLiebClosure
import Mathlib.RingTheory.TwoSidedIdeal.Operations

/-!
# The Gröbner–Shirshov basis of the Temperley–Lieb algebra

`TL_{m+1}(δ)` has the generators `E_i`, `i < m`, and `E_{i,j} = E_i E_{i-1} ⋯ E_j` for `i ≥ j`. Words are ordered by length,
then lexicographically. The set

* `E_i² - δ E_i`,
* `E_i E_j - E_j E_i` for `i > j + 1`,
* `E_{i,j} E_i - E_{i-2,j} E_i` for `i > j`,
* `E_j E_{i,j} - E_j E_{i,j+2}` for `i > j`

is a Gröbner–Shirshov basis: the words that contain no leading word of the set (the standard words) are a basis of the algebra
that the set defines, and this algebra is `TL_{m+1}(δ)`. The standard words are `E_{i₁,j₁} ⋯ E_{i_p,j_p}` with `i₁ < ⋯ < i_p`,
`j₁ < ⋯ < j_p` and `i_k ≥ j_k`, and their number is the Catalan number `C_{m+1}` (`kim_lee_proposition_3_1`).

*Proof.* A word that is not standard is, modulo the relations, `1` or `δ` times a smaller word (`exists_standard`). A standard
word is a product of blocks: read it from the left, and look at how the next letter meets the last two blocks
(`isBlock_of_standard`). The products of blocks are linearly independent in `TL_{m+1}(δ)` (`linearIndependent_elt`). So they are
standard: otherwise such a word would be a multiple of a different one. ∎

Base ring: any commutative ring, any `δ`.

-- Ref: [kimlee2018] Palestine J. Math. 7 (2018), Special Issue I, 11-17, Prop. 3.1
-/

set_option autoImplicit false

namespace QOU.MathlibExt.TemperleyLiebGrobner

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebNormalForm
open QOU.MathlibExt.TemperleyLiebClosure (e_comm_prod)

variable {m : ℕ}

/-! ## The relations -/

/-- The relations `l - δ^d r`: `Rule l d r`. For `i = j + 1` the words `E_{i-2,j}` and `E_{i,j+2}` are empty, for `i > j + 1`
they are `E_{i,j}` without its first two, respectively last two, letters. -/
inductive Rule : List (Fin m) → ℕ → List (Fin m) → Prop
  | sq (i : Fin m) : Rule [i, i] 1 [i]
  | far (i j : Fin m) (h : j.val + 1 < i.val) : Rule [i, j] 0 [j, i]
  | top (i j : Fin m) (h : j < i) : Rule (descRun i j ++ [i]) 0 ((descRun i j).drop 2 ++ [i])
  | bot (i j : Fin m) (h : j < i) : Rule (j :: descRun i j) 0 (j :: (descRun i j).dropLast.dropLast)

/-- A word is standard if it contains no leading word of the relations. -/
def Standard (w : List (Fin m)) : Prop := ∀ a l b d r, Rule l d r → w ≠ a ++ l ++ b

/-- `E_{i₁,j₁} ⋯ E_{i_p,j_p}` with `i₁ < ⋯ < i_p`, `j₁ < ⋯ < j_p`, `i_k ≥ j_k`. -/
def IsBlock (w : List (Fin m)) : Prop :=
  ∃ x : List (Fin m × Fin m), (∀ p ∈ x, p.2 ≤ p.1) ∧ x.Pairwise (fun p q => p.1 < q.1 ∧ p.2 < q.2) ∧
    w = (x.map fun p => descRun p.1 p.2).flatten

/-! ## Descending runs -/

theorem descRun_self (i : Fin m) : descRun i i = [i] := by
  simp only [descRun, show i.val + 1 - i.val = 1 by omega]; simp

theorem descRun_snoc {i j k : Fin m} (hk : k.val + 1 = j.val) (h : j ≤ i) : descRun i k = descRun i j ++ [k] := by
  have h' : j.val ≤ i.val := h
  simp only [descRun]
  rw [show i.val + 1 - k.val = (i.val + 1 - j.val) + 1 by omega, List.range_succ, List.map_append]
  congr 1
  simp only [List.map_cons, List.map_nil, List.cons.injEq, and_true]
  exact Fin.ext (by simp only []; omega)

theorem descRun_cons {i i' j : Fin m} (hi : i'.val + 1 = i.val) (h : j < i) : descRun i j = i :: descRun i' j := by
  have h' : j.val < i.val := h
  simp only [descRun]
  rw [show i.val + 1 - j.val = (i'.val + 1 - j.val) + 1 by omega, List.range_succ_eq_map, List.map_cons, List.map_map]
  congr 1
  exact List.map_congr_left fun t _ => Fin.ext (by simp only [Function.comp_apply]; omega)

theorem mem_descRun {i j x : Fin m} (hx : x ∈ descRun i j) : j ≤ x ∧ x ≤ i := by
  simp only [descRun, List.mem_map, List.mem_range] at hx
  obtain ⟨t, ht, rfl⟩ := hx
  exact ⟨Fin.le_def.2 (by simp only []; omega), Fin.le_def.2 (by simp only []; omega)⟩

/-- `E_{i,k} = E_{i,j} E_{j-1,k}`. -/
theorem descRun_append {i j j' : Fin m} (hj : j'.val + 1 = j.val) (h : j ≤ i) :
    ∀ (n : ℕ) (k : Fin m), k.val + n = j'.val → descRun i k = descRun i j ++ descRun j' k
  | 0, k, hk => by
      obtain rfl : k = j' := Fin.ext (by omega)
      rw [descRun_self, descRun_snoc hj h]
  | n + 1, k, hk => by
      have hk1 : k.val + 1 < m := by have := j'.isLt; omega
      have h1 := descRun_append hj h n ⟨k.val + 1, hk1⟩ (by simp only []; omega)
      have hle : (⟨k.val + 1, hk1⟩ : Fin m) ≤ j' := Fin.le_def.2 (by simp only []; omega)
      rw [descRun_snoc (j := ⟨k.val + 1, hk1⟩) rfl (hle.trans (Fin.le_def.2 (by have := Fin.le_def.1 h; omega))), h1,
        descRun_snoc (i := j') (j := ⟨k.val + 1, hk1⟩) rfl hle, List.append_assoc]

/-- `E_{i,j} = E_i E_{i-1} t` with all letters of `t` below `i - 1`. -/
theorem descRun_top {i j : Fin m} (h : j < i) : ∃ (i' : Fin m) (t : List (Fin m)), i'.val + 1 = i.val ∧
    descRun i j = i :: i' :: t ∧ ∀ x ∈ t, x.val + 2 ≤ i.val := by
  have h' : j.val < i.val := h
  let i' : Fin m := ⟨i.val - 1, by omega⟩
  have hi : i'.val + 1 = i.val := by simp only [i']; omega
  have h1 := descRun_cons hi h
  by_cases h2 : j = i'
  · refine ⟨i', [], hi, ?_, by simp⟩
    rw [h1, h2, descRun_self]
  · have h3 : j.val < i'.val := by
      have : j.val ≠ i'.val := fun h => h2 (Fin.ext h)
      omega
    let i'' : Fin m := ⟨i'.val - 1, by omega⟩
    have hi' : i''.val + 1 = i'.val := by simp only [i'']; omega
    refine ⟨i', descRun i'' j, hi, by rw [h1, descRun_cons hi' h3], fun x hx => ?_⟩
    have := Fin.le_def.1 (mem_descRun hx).2
    omega

/-- `E_{i,j} = t E_{j+1} E_j` with all letters of `t` above `j + 1`. -/
theorem descRun_bot {i j : Fin m} (h : j < i) : ∃ (j' : Fin m) (t : List (Fin m)), j.val + 1 = j'.val ∧
    descRun i j = t ++ [j', j] ∧ ∀ x ∈ t, j.val + 2 ≤ x.val := by
  have h' : j.val < i.val := h
  let j' : Fin m := ⟨j.val + 1, by omega⟩
  have hj : j.val + 1 = j'.val := rfl
  have h1 := descRun_snoc hj (Fin.le_def.2 (by omega) : j' ≤ i)
  by_cases h2 : j' = i
  · refine ⟨j', [], hj, ?_, by simp⟩
    rw [h1, ← h2, descRun_self]; rfl
  · have h3 : j'.val < i.val := by
      have : j'.val ≠ i.val := fun h => h2 (Fin.ext h)
      omega
    let j'' : Fin m := ⟨j'.val + 1, by omega⟩
    have hj' : j'.val + 1 = j''.val := rfl
    refine ⟨j', descRun i j'', hj, ?_, fun x hx => ?_⟩
    · rw [h1, descRun_snoc hj' (Fin.le_def.2 (by omega) : j'' ≤ i), List.append_assoc]; rfl
    · have := Fin.le_def.1 (mem_descRun hx).1
      omega

/-! ## The order -/

/-- The number of a word in the order by length, then lexicographically (letters are digits `1, …, m`). -/
def num (w : List (Fin m)) : ℕ := w.foldl (fun n a => n * (m + 1) + (a.val + 1)) 0

theorem foldl_num (w : List (Fin m)) : ∀ s : ℕ,
    w.foldl (fun n a => n * (m + 1) + (a.val + 1)) s = s * (m + 1) ^ w.length + num w := by
  induction w with
  | nil => intro s; simp [num]
  | cons a w ih =>
    intro s
    rw [num, List.foldl_cons, List.foldl_cons, ih, ih, List.length_cons]
    ring

theorem num_append (u v : List (Fin m)) : num (u ++ v) = num u * (m + 1) ^ v.length + num v := by
  rw [num, List.foldl_append, foldl_num]; rfl

theorem num_singleton (i : Fin m) : num [i] = i.val + 1 := by simp [num]

theorem num_cons (i : Fin m) (v : List (Fin m)) : num (i :: v) = (i.val + 1) * (m + 1) ^ v.length + num v := by
  rw [← List.singleton_append, num_append, num_singleton]

theorem num_ctx {l r : List (Fin m)} (h : num r < num l) (hl : r.length ≤ l.length) (a b : List (Fin m)) :
    num (a ++ r ++ b) < num (a ++ l ++ b) := by
  rw [num_append, num_append _ b, num_append, num_append a]
  have h1 : (m + 1) ^ r.length ≤ (m + 1) ^ l.length := Nat.pow_le_pow_right (Nat.succ_pos m) hl
  have h2 := Nat.mul_le_mul_left (num a) h1
  have h3 : num a * (m + 1) ^ r.length + num r < num a * (m + 1) ^ l.length + num l := by omega
  exact Nat.add_lt_add_right (Nat.mul_lt_mul_of_pos_right h3 (pow_pos (Nat.succ_pos m) b.length)) _

theorem Rule.length_le {l r : List (Fin m)} {d : ℕ} (h : Rule l d r) : r.length ≤ l.length := by
  cases h with
  | sq i => simp
  | far i j h => simp
  | top i j h => simp
  | bot i j h => simp; omega

theorem Rule.num_lt {l r : List (Fin m)} {d : ℕ} (h : Rule l d r) : num r < num l := by
  cases h with
  | sq i =>
      rw [num_cons i [i], num_singleton]
      have : 0 < (i.val + 1) * (m + 1) ^ [i].length := by positivity
      omega
  | far i j h =>
      have hm : 0 < m := lt_of_le_of_lt (Nat.zero_le _) i.isLt
      rw [num_cons j [i], num_cons i [j], num_singleton, num_singleton, List.length_singleton, List.length_singleton, pow_one]
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt h
      rw [hk]
      nlinarith
  | top i j h =>
      obtain ⟨i', t, -, h2, -⟩ := descRun_top h
      rw [h2, List.drop_succ_cons, List.drop_succ_cons, List.drop_zero, List.cons_append, List.cons_append, num_cons,
        num_cons i']
      have : 0 < (i.val + 1) * (m + 1) ^ (i' :: (t ++ [i])).length := by positivity
      omega
  | bot i j h =>
      obtain ⟨j', t, -, h2, -⟩ := descRun_bot h
      rw [h2, show (t ++ [j', j]).dropLast.dropLast = t by
        rw [show t ++ [j', j] = (t ++ [j']) ++ [j] by simp, List.dropLast_concat, List.dropLast_concat],
        ← List.cons_append, num_append (j :: t), num_cons j', num_singleton]
      have : num (j :: t) ≤ num (j :: t) * (m + 1) ^ [j', j].length := Nat.le_mul_of_pos_right _ (by positivity)
      omega

/-- **The leading words.** In every relation `l - δ^d r` the word `r` is smaller than `l`: it is shorter, or it has the same
length and comes first in the lexicographic order. -/
theorem Rule.degLex {l r : List (Fin m)} {d : ℕ} (h : Rule l d r) :
    r.length < l.length ∨ r.length = l.length ∧ r < l := by
  cases h with
  | sq i => left; simp
  | far i j h => exact Or.inr ⟨rfl, List.cons_lt_cons_iff.2 (Or.inl (Fin.lt_def.2 (by omega)))⟩
  | top i j h =>
      obtain ⟨i', t, -, h2, -⟩ := descRun_top h
      left; rw [h2]; simp
  | bot i j h =>
      obtain ⟨j', t, -, h2, -⟩ := descRun_bot h
      left; rw [h2]; simp

/-! ## The relations hold in the Temperley–Lieb algebra -/

section Algebra

variable (R : Type*) [CommRing R] (δ : R)

/-- A word as an element of the free algebra. -/
noncomputable def mon (w : List (Fin m)) : FreeAlgebra R (Fin m) := (w.map (FreeAlgebra.ι R)).prod

/-- `E_i ↦ e_i`, from the free algebra to `TL_{m+1}(δ)`. -/
noncomputable def toTL (m : ℕ) : FreeAlgebra R (Fin m) →ₐ[R] TLFin R δ m :=
  FreeAlgebra.lift R (e R δ (adjFin (n := m)))

theorem mon_append (u v : List (Fin m)) : mon R (u ++ v) = mon R u * mon R v := by
  rw [mon, List.map_append, List.prod_append]; rfl

theorem toTL_mon (w : List (Fin m)) : toTL R δ m (mon R w) = (w.map (e R δ (adjFin (n := m)))).prod := by
  rw [mon, map_list_prod, List.map_map]
  congr 1
  exact List.map_congr_left fun i _ => FreeAlgebra.lift_ι_apply _ _

/-- The relations `l - δ^d r` in the free algebra. -/
def relations (m : ℕ) : Set (FreeAlgebra R (Fin m)) :=
  {x | ∃ l d r, Rule l d r ∧ x = mon R l - δ ^ d • mon R r}

variable {R}

theorem toTL_rule {l r : List (Fin m)} {d : ℕ} (h : Rule l d r) :
    toTL R δ m (mon R l) = δ ^ d • toTL R δ m (mon R r) := by
  cases h with
  | sq i =>
      rw [toTL_mon, toTL_mon]
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, pow_one]
      rw [e_sq, Algebra.smul_def]
  | far i j h =>
      rw [toTL_mon, toTL_mon]
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, pow_zero, one_smul]
      exact e_farCommute (by unfold adjFin; omega)
  | top i j h =>
      obtain ⟨i', t, h1, h2, h3⟩ := descRun_top h
      rw [h2, toTL_mon, toTL_mon]
      simp only [List.cons_append, List.drop_succ_cons, List.drop_zero, List.map_cons, List.map_append, List.map_nil,
        List.prod_cons, List.prod_append, List.prod_nil, mul_one, pow_zero, one_smul]
      rw [← e_comm_prod δ i t (fun x hx => ⟨by have := h3 x hx; unfold adjFin; omega,
        fun hh => by have := h3 x hx; rw [hh] at this; omega⟩), ← mul_assoc, ← mul_assoc,
        e_adjacent (Adj := adjFin) (show adjFin i i' from Or.inr h1)]
  | bot i j h =>
      obtain ⟨j', t, h1, h2, h3⟩ := descRun_bot h
      rw [h2, toTL_mon, toTL_mon, show (t ++ [j', j]).dropLast.dropLast = t by
        rw [show t ++ [j', j] = (t ++ [j']) ++ [j] by simp, List.dropLast_concat, List.dropLast_concat]]
      simp only [List.map_cons, List.map_append, List.map_nil,
        List.prod_cons, List.prod_append, List.prod_nil, mul_one, pow_zero, one_smul]
      have h4 := e_comm_prod δ j t (fun x hx => ⟨by have := h3 x hx; unfold adjFin; omega,
        fun hh => by have := h3 x hx; rw [← hh] at this; omega⟩)
      rw [← mul_assoc, h4, mul_assoc, ← mul_assoc (e R δ adjFin j), e_adjacent (Adj := adjFin) (show adjFin j j' from Or.inl h1)]

/-- **Reduction.** Modulo the relations every word is a power of `δ` times a standard word, which is the word itself or a
smaller one. -/
theorem exists_standard (w : List (Fin m)) : ∃ (c : R) (v : List (Fin m)), Standard v ∧
    mon R w - c • mon R v ∈ TwoSidedIdeal.span (relations R δ m) ∧ (v = w ∨ num v < num w) := by
  induction hn : num w using Nat.strong_induction_on generalizing w with
  | _ n ih =>
    by_cases hw : Standard w
    · exact ⟨1, w, hw, by rw [one_smul, sub_self]; exact TwoSidedIdeal.zero_mem _, Or.inl rfl⟩
    · simp only [Standard, not_forall, not_not] at hw
      obtain ⟨a, l, b, d, r, hr, rfl⟩ := hw
      have h1 := num_ctx hr.num_lt hr.length_le a b
      obtain ⟨c, v, hv, h2, h3⟩ := ih _ (hn ▸ h1) _ rfl
      refine ⟨δ ^ d * c, v, hv, ?_, Or.inr ?_⟩
      · have h4 : mon R l - δ ^ d • mon R r ∈ TwoSidedIdeal.span (relations R δ m) :=
          TwoSidedIdeal.subset_span ⟨l, d, r, hr, rfl⟩
        have h5 := TwoSidedIdeal.mul_mem_right _ _ (mon R b) (TwoSidedIdeal.mul_mem_left _ (mon R a) _ h4)
        have h6 := TwoSidedIdeal.mul_mem_left _ (algebraMap R _ (δ ^ d)) _ h2
        have h7 := TwoSidedIdeal.add_mem _ h5 h6
        convert h7 using 1
        rw [mon_append, mon_append, mon_append, mon_append, ← Algebra.smul_def, smul_sub, smul_smul, mul_sub, sub_mul,
          mul_smul_comm, smul_mul_assoc]
        abel
      · rcases h3 with rfl | h3
        · exact hn ▸ h1
        · omega

theorem span_le_ker : TwoSidedIdeal.span (relations R δ m) ≤ TwoSidedIdeal.ker (toTL R δ m) := by
  rw [TwoSidedIdeal.span_le]
  rintro x ⟨l, d, r, hr, rfl⟩
  rw [SetLike.mem_coe, TwoSidedIdeal.mem_ker, map_sub, map_smul, toTL_rule δ hr, sub_self]

theorem toTL_standard (w : List (Fin m)) : ∃ (c : R) (v : List (Fin m)), Standard v ∧
    toTL R δ m (mon R w) = c • toTL R δ m (mon R v) ∧ (v = w ∨ num v < num w) := by
  obtain ⟨c, v, hv, h1, h2⟩ := exists_standard δ w
  refine ⟨c, v, hv, ?_, h2⟩
  have h3 := (TwoSidedIdeal.mem_ker _).1 (span_le_ker δ h1)
  rwa [map_sub, map_smul, sub_eq_zero] at h3

end Algebra

/-! ## Standard words are products of blocks -/

theorem Standard.of_append {w : List (Fin m)} (a b : List (Fin m)) (h : Standard (a ++ w ++ b)) : Standard w :=
  fun a' l b' d r hr he => h (a ++ a') l (b' ++ b) d r hr (by rw [he]; simp only [List.append_assoc])

theorem isBlock_of_standard (w : List (Fin m)) (hw : Standard w) : IsBlock w := by
  induction w using List.reverseRecOn with
  | nil => exact ⟨[], by simp, List.Pairwise.nil, rfl⟩
  | append_singleton w k ih =>
    obtain ⟨x, h1, h2, rfl⟩ := ih (Standard.of_append [] [k] (by simpa using hw))
    rcases List.eq_nil_or_concat x with rfl | ⟨y, ⟨i, j⟩, rfl⟩
    · exact ⟨[(k, k)], by simp, List.pairwise_singleton _ _, by simp [descRun_self]⟩
    rw [List.concat_eq_append] at h1 h2 hw ⊢
    have hij : j ≤ i := h1 (i, j) (by simp)
    have hy1 : ∀ p ∈ y, p.2 ≤ p.1 := fun p hp => h1 p (by simp [hp])
    rw [List.pairwise_append] at h2
    obtain ⟨hy2, -, hy3⟩ := h2
    have hy3' : ∀ p ∈ y, p.1 < i ∧ p.2 < j := fun p hp => hy3 p hp (i, j) (by simp)
    have hsplit : ((y ++ [(i, j)]).map fun p => descRun p.1 p.2).flatten ++ [k]
        = (y.map fun p => descRun p.1 p.2).flatten ++ (descRun i j ++ [k]) := by simp
    rw [hsplit] at hw ⊢
    have hend : Standard (descRun i j ++ [k]) := Standard.of_append _ [] (by simpa using hw)
    rcases lt_trichotomy k.val i.val with hki | hki | hki
    · -- `k < i`
      rcases lt_trichotomy (k.val + 1) j.val with hkj | hkj | hkj
      · -- `k < j - 1`: the letters `j`, `k` commute
        exfalso
        rcases hij.eq_or_lt with rfl | hlt
        · rw [descRun_self] at hend
          exact hend [] _ [] _ _ (Rule.far j k hkj) (by simp)
        · obtain ⟨j', t, -, h4, -⟩ := descRun_bot hlt
          exact hend (t ++ [j']) _ [] _ _ (Rule.far j k hkj) (by rw [h4]; simp)
      · -- `k = j - 1`: the last block becomes longer
        rcases List.eq_nil_or_concat y with rfl | ⟨z, ⟨i₀, j₀⟩, rfl⟩
        · refine ⟨[(i, k)], ?_, List.pairwise_singleton _ _, ?_⟩
          · simp only [List.mem_singleton, forall_eq]; exact Fin.le_def.2 hki.le
          · simp [descRun_snoc hkj hij]
        · rw [List.concat_eq_append] at hy1 hy2 hy3' hw ⊢
          have h5 := hy3' (i₀, j₀) (by simp)
          have h6 : j₀ ≤ i₀ := hy1 (i₀, j₀) (by simp)
          have h7 : j₀.val < j.val := h5.2
          rcases Nat.lt_or_ge j₀.val k.val with h8 | h8
          · rw [List.pairwise_append] at hy2
            refine ⟨z ++ [(i₀, j₀)] ++ [(i, k)], ?_, ?_, ?_⟩
            · intro p hp
              rw [List.mem_append, List.mem_singleton] at hp
              rcases hp with hp | rfl
              · exact hy1 p hp
              · exact Fin.le_def.2 hki.le
            · refine List.pairwise_append.2 ⟨List.pairwise_append.2 hy2, List.pairwise_singleton _ _, ?_⟩
              intro p hp q hq
              rw [List.mem_singleton] at hq
              subst hq
              refine ⟨(hy3' p hp).1, Fin.lt_def.2 ?_⟩
              rw [List.mem_append, List.mem_singleton] at hp
              rcases hp with hp | rfl
              · have := Fin.lt_def.1 (hy2.2.2 p hp (i₀, j₀) (by simp)).2
                simp only [] at this ⊢; omega
              · exact h8
            · simp [descRun_snoc hkj hij]
          · -- the block before ends in `k`
            exfalso
            obtain rfl : j₀ = k := Fin.ext (by omega)
            have hrun : descRun i j ++ [j₀] = descRun i j₀ := (descRun_snoc hkj hij).symm
            have h9 : ∃ t, descRun i₀ j₀ = t ++ [j₀] := by
              rcases h6.eq_or_lt with h | h
              · exact ⟨[], by rw [← h, descRun_self]; rfl⟩
              · obtain ⟨j', t, -, h4, -⟩ := descRun_bot h
                exact ⟨t ++ [j'], by rw [h4]; simp⟩
            obtain ⟨t, h9⟩ := h9
            refine hw ((z.map fun p => descRun p.1 p.2).flatten ++ t) _ [] _ _ (Rule.bot i j₀ (Fin.lt_def.2 hki)) ?_
            rw [hrun]; simp [h9]
      · -- `j ≤ k < i`: `E_{i,j} E_k` contains `E_{k,j} E_k`
        exfalso
        let k' : Fin m := ⟨k.val + 1, by omega⟩
        have h4 := descRun_append (i := i) (j := k') (j' := k) rfl (Fin.le_def.2 hki) (k.val - j.val) j (by omega)
        rw [h4] at hend
        rcases (Fin.le_def.2 (by omega) : j ≤ k).eq_or_lt with rfl | hlt
        · rw [descRun_self] at hend
          exact hend (descRun i k') _ [] _ _ (Rule.sq j) (by simp)
        · exact hend (descRun i k') _ [] _ _ (Rule.top k j hlt) (by simp)
    · -- `k = i`
      exfalso
      obtain rfl : k = i := Fin.ext hki
      rcases hij.eq_or_lt with rfl | hlt
      · rw [descRun_self] at hend
        exact hend [] _ [] _ _ (Rule.sq j) (by simp)
      · exact hend [] _ [] _ _ (Rule.top k j hlt) (by simp)
    · -- `k > i`: a new block
      refine ⟨y ++ [(i, j)] ++ [(k, k)], ?_, ?_, by simp [descRun_self]⟩
      · intro p hp
        rw [List.mem_append, List.mem_singleton] at hp
        rcases hp with hp | rfl
        · exact h1 p hp
        · exact le_rfl
      · refine List.pairwise_append.2 ⟨List.pairwise_append.2 ⟨hy2, List.pairwise_singleton _ _, hy3⟩,
          List.pairwise_singleton _ _, ?_⟩
        intro p hp q hq
        rw [List.mem_singleton] at hq
        subst hq
        rw [List.mem_append, List.mem_singleton] at hp
        have h3 : p.1 ≤ i ∧ p.2 ≤ j := by
          rcases hp with hp | rfl
          · exact ⟨(hy3' p hp).1.le, (hy3' p hp).2.le⟩
          · exact ⟨le_rfl, le_rfl⟩
        have h4 := Fin.le_def.1 h3.1
        have h5 := Fin.le_def.1 h3.2
        have h6 := Fin.le_def.1 hij
        exact ⟨Fin.lt_def.2 (by simp only []; omega), Fin.lt_def.2 (by simp only []; omega)⟩

/-! ## Products of blocks are Jones normal forms -/

theorem elems_toFinset {l : List (Fin m)} (h : l.Pairwise (· < ·)) : elems l.toFinset = l := by
  refine List.Pairwise.eq_of_mem_iff (r := (· < ·)) ((List.pairwise_lt_finRange m).sublist List.filter_sublist) h fun k => ?_
  simp [elems]

theorem zipWith_fst_snd (l : List (Fin m × Fin m)) :
    List.zipWith descRun (l.map Prod.fst) (l.map Prod.snd) = l.map fun p => descRun p.1 p.2 := by
  induction l with
  | nil => rfl
  | cons p l ih => simp [ih]

theorem card_filter_toFinset {l : List (Fin m)} (h : l.Pairwise (· < ·)) (t : Fin m) :
    (l.toFinset.filter (· ≤ t)).card = l.countP (· ≤ t) := by
  have h1 : l.toFinset.filter (· ≤ t) = (l.filter (· ≤ t)).toFinset := by ext; simp
  rw [h1, List.toFinset_card_of_nodup ((h.imp fun h => h.ne).filter _), List.countP_eq_length_filter]

theorem exists_normalIdx {w : List (Fin m)} (h : IsBlock w) : ∃ p : NormalIdx m, p.word = w := by
  obtain ⟨x, h1, h2, rfl⟩ := h
  have ht : (x.map Prod.fst).Pairwise (· < ·) := List.pairwise_map.2 (h2.imp fun h => h.1)
  have hb : (x.map Prod.snd).Pairwise (· < ·) := List.pairwise_map.2 (h2.imp fun h => h.2)
  refine ⟨⟨((x.map Prod.fst).toFinset, (x.map Prod.snd).toFinset), ?_, fun t => ?_⟩, ?_⟩
  · rw [List.toFinset_card_of_nodup (hb.imp fun h => h.ne), List.toFinset_card_of_nodup (ht.imp fun h => h.ne),
      List.length_map, List.length_map]
  · rw [card_filter_toFinset ht, card_filter_toFinset hb, List.countP_map, List.countP_map]
    exact List.countP_mono_left fun p hp h => by
      simp only [Function.comp_apply, decide_eq_true_eq] at h ⊢
      exact (h1 p hp).trans h
  · unfold NormalIdx.word; rw [elems_toFinset ht, elems_toFinset hb, zipWith_fst_snd]

section Main

variable {R : Type*} [CommRing R] (δ : R)

theorem elt_eq (p : NormalIdx m) : p.elt δ = toTL R δ m (mon R p.word) := (toTL_mon R δ _).symm

theorem word_injective : Function.Injective (NormalIdx.word (m := m)) := fun p q h =>
  (QOU.HeckeTemperleyLieb.TLRect.linearIndependent_elt (0 : ℤ) m).injective (by rw [elt_eq, elt_eq, h])

/-- The words of the Jones normal forms are standard. -/
theorem standard_word (p : NormalIdx m) : Standard p.word := by
  obtain ⟨c, v, hv, h1, h2⟩ := toTL_standard (0 : ℤ) p.word
  obtain ⟨q, rfl⟩ := exists_normalIdx (isBlock_of_standard v hv)
  rcases h2 with h2 | h2
  · rwa [← h2]
  · exfalso
    have hne : p ≠ q := fun h => by rw [h] at h2; exact lt_irrefl _ h2
    have hli := QOU.HeckeTemperleyLieb.TLRect.linearIndependent_elt (0 : ℤ) m
    rw [← elt_eq, ← elt_eq] at h1
    refine hli.notMem_span_image (s := {q}) (x := p) (by simpa using hne) ?_
    rw [Set.image_singleton, h1]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)

/-- Standard words correspond to the Jones normal forms. -/
noncomputable def standardEquiv (m : ℕ) : NormalIdx m ≃ {w : List (Fin m) // Standard w} :=
  Equiv.ofBijective (fun p => ⟨p.word, standard_word p⟩)
    ⟨fun _ _ h => word_injective (congrArg Subtype.val h), fun ⟨w, hw⟩ => by
      obtain ⟨p, hp⟩ := exists_normalIdx (isBlock_of_standard w hw)
      exact ⟨p, Subtype.ext hp⟩⟩

theorem standard_iff (w : List (Fin m)) : Standard w ↔ IsBlock w := by
  refine ⟨isBlock_of_standard w, fun h => ?_⟩
  obtain ⟨p, rfl⟩ := exists_normalIdx h
  exact standard_word p

theorem linearIndependent_standard :
    LinearIndependent R (fun w : {w : List (Fin m) // Standard w} => toTL R δ m (mon R w.1)) := by
  have h := (QOU.HeckeTemperleyLieb.TLRect.linearIndependent_elt δ m).comp _ (standardEquiv m).symm.injective
  convert h using 1
  funext w
  obtain ⟨p, rfl⟩ := (standardEquiv m).surjective w
  rw [Function.comp_apply, Equiv.symm_apply_apply, elt_eq]; rfl

/-- Every element of the free algebra is, modulo the relations, a combination of standard words. -/
theorem exists_combination (x : FreeAlgebra R (Fin m)) : ∃ f : {w : List (Fin m) // Standard w} →₀ R,
    x - Finsupp.linearCombination R (fun w : {w : List (Fin m) // Standard w} => mon R w.1) f
      ∈ TwoSidedIdeal.span (relations R δ m) := by
  have hmon : ∀ w : List (Fin m), ∃ f : {w : List (Fin m) // Standard w} →₀ R,
      mon R w - Finsupp.linearCombination R (fun w : {w : List (Fin m) // Standard w} => mon R w.1) f
        ∈ TwoSidedIdeal.span (relations R δ m) := fun w => by
    obtain ⟨c, v, hv, h, -⟩ := exists_standard δ w
    exact ⟨Finsupp.single ⟨v, hv⟩ c, by rwa [Finsupp.linearCombination_single]⟩
  let T : Submodule R (FreeAlgebra R (Fin m)) :=
    { carrier := {x | ∃ f : {w : List (Fin m) // Standard w} →₀ R,
        x - Finsupp.linearCombination R (fun w : {w : List (Fin m) // Standard w} => mon R w.1) f
          ∈ TwoSidedIdeal.span (relations R δ m)}
      zero_mem' := ⟨0, by rw [map_zero, sub_zero]; exact TwoSidedIdeal.zero_mem _⟩
      add_mem' := by
        rintro x y ⟨f, hf⟩ ⟨g, hg⟩
        refine ⟨f + g, ?_⟩
        have := TwoSidedIdeal.add_mem _ hf hg
        rw [map_add]; convert this using 1; abel
      smul_mem' := by
        rintro c x ⟨f, hf⟩
        refine ⟨c • f, ?_⟩
        have := TwoSidedIdeal.mul_mem_left _ (algebraMap R _ c) _ hf
        rwa [← Algebra.smul_def, smul_sub, ← map_smul] at this }
  suffices h : ⊤ ≤ T from h trivial
  have hspan : Submodule.span R (Set.range (mon R : List (Fin m) → FreeAlgebra R (Fin m))) = ⊤ := by
    rw [eq_top_iff]
    intro y _
    induction y using FreeAlgebra.induction with
    | grade0 r =>
        rw [Algebra.algebraMap_eq_smul_one]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨[], by simp [mon]⟩)
    | grade1 i => exact Submodule.subset_span ⟨[i], by simp [mon]⟩
    | mul a b ha hb =>
        have := Submodule.mul_mem_mul (ha trivial) (hb trivial)
        rw [Submodule.span_mul_span] at this
        refine Submodule.span_mono ?_ this
        rintro _ ⟨_, ⟨u, rfl⟩, _, ⟨v, rfl⟩, rfl⟩
        exact ⟨u ++ v, mon_append R u v⟩
    | add a b ha hb => exact Submodule.add_mem _ (ha trivial) (hb trivial)
  rw [← hspan, Submodule.span_le]
  rintro _ ⟨w, rfl⟩
  exact hmon w

/-- **Kim–Lee 2018, Proposition 3.1**, over every commutative ring and for every `δ`. Let `S` be the set of the relations
`E_i² - δ E_i`; `E_i E_j - E_j E_i` for `i > j + 1`; `E_{i,j} E_i - E_{i-2,j} E_i` and `E_j E_{i,j} - E_j E_{i,j+2}` for `i > j`.

1. The first word of each relation is its leading word, in the order by length, then lexicographically.
2. `S` defines `TL_{m+1}(δ)`: the map from the free algebra is onto, and its kernel is the two-sided ideal that `S` spans.
3. `S` is a Gröbner–Shirshov basis: the `S`-standard words are a basis of the algebra.
4. The standard words are the `E_{i₁,j₁} ⋯ E_{i_p,j_p}` with `i₁ < ⋯ < i_p`, `j₁ < ⋯ < j_p`, `i_k ≥ j_k`.
5. Their number is the Catalan number `C_{m+1}`.

Cited result: fd58d8e182edda805fed0946606c5ab82f81#proposition:3.1 -/
theorem kim_lee_proposition_3_1 (m : ℕ) :
    (∀ (l r : List (Fin m)) (d : ℕ), Rule l d r → r.length < l.length ∨ r.length = l.length ∧ r < l) ∧
    (Function.Surjective (toTL R δ m) ∧ TwoSidedIdeal.ker (toTL R δ m) = TwoSidedIdeal.span (relations R δ m)) ∧
    (LinearIndependent R (fun w : {w : List (Fin m) // Standard w} => toTL R δ m (mon R w.1)) ∧
      Submodule.span R (Set.range fun w : {w : List (Fin m) // Standard w} => toTL R δ m (mon R w.1)) = ⊤) ∧
    (∀ w : List (Fin m), Standard w ↔ IsBlock w) ∧
    Nat.card {w : List (Fin m) // Standard w} = catalan (m + 1) := by
  have hrange : Submodule.span R (Set.range fun w : {w : List (Fin m) // Standard w} => toTL R δ m (mon R w.1)) = ⊤ := by
    rw [eq_top_iff, ← QOU.MathlibExt.TemperleyLiebNormalFormSpanning.span_range_elt_eq_top δ m]
    refine Submodule.span_mono ?_
    rintro _ ⟨p, rfl⟩
    exact ⟨⟨p.word, standard_word p⟩, (elt_eq δ p).symm⟩
  refine ⟨fun l r d h => h.degLex, ⟨?_, le_antisymm (fun x hx => ?_) (span_le_ker δ)⟩,
    ⟨linearIndependent_standard δ, hrange⟩, standard_iff, ?_⟩
  · rw [← AlgHom.range_eq_top, ← Algebra.toSubmodule_eq_top, eq_top_iff, ← hrange, Submodule.span_le]
    rintro _ ⟨w, rfl⟩
    exact ⟨_, rfl⟩
  · obtain ⟨f, hf⟩ := exists_combination δ x
    have h1 := (TwoSidedIdeal.mem_ker _).1 (span_le_ker δ hf)
    rw [map_sub, (TwoSidedIdeal.mem_ker _).1 hx, zero_sub, neg_eq_zero] at h1
    have h2 := (linearIndependent_iff.1 (linearIndependent_standard δ)) f
      ((Finsupp.apply_linearCombination R (toTL R δ m).toLinearMap _ f).symm.trans h1)
    rwa [h2, map_zero, sub_zero] at hf
  · rw [← Nat.card_congr (standardEquiv m), Nat.card_eq_fintype_card,
      QOU.MathlibExt.TemperleyLiebNormalIdxCatalan.card_normalIdx]

end Main

end QOU.MathlibExt.TemperleyLiebGrobner
