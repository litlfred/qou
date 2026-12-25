import Mathlib.Data.Set.Card
import MathlibExt.GradedCommutativeSeries
import MathlibExt.SignedMonomialBasis

/-!
# The number of good monomials in each degree

Let `i` run over generators of positive degrees `ω i`, finitely many in each degree up to `N`. The
ordered monomials in which every generator of odd degree occurs at most once are the good multisets
of `SignedMonomial.Good`. Their number in degree `n ≤ N` is the coefficient of the Hilbert series of
the free graded-commutative algebra, in the form `PowerSeries.IsFreeSeries`
(`SignedMonomial.isFreeSeries_ncard`).
-/

set_option autoImplicit false

namespace SignedMonomial

open Finset PowerSeries

variable {σ : Type*} [DecidableEq σ] (ω : σ → ℕ)

/-- The good multisets of degree `n` with elements in `T`. -/
def goodSet (T : Finset σ) (n : ℕ) : Set (Multiset σ) :=
  {b | (∀ i, Odd (ω i) → b.count i ≤ 1) ∧ (∀ i ∈ b, i ∈ T) ∧ (b.map ω).sum = n}

/-- The number of good multisets of degree `n` with elements in `T`, as a power series. -/
noncomputable def goodSeries (T : Finset σ) : PowerSeries ℤ := mk fun n => ((goodSet ω T n).ncard : ℤ)

variable {ω}

theorem goodSet_empty (n : ℕ) : goodSet ω ∅ n = if n = 0 then {0} else ∅ := by
  ext b
  constructor
  · rintro ⟨-, h, hn⟩
    obtain rfl : b = 0 := Multiset.eq_zero_of_forall_notMem fun i hi => absurd (h i hi) (by simp)
    obtain rfl : 0 = n := hn
    rw [if_pos rfl]; rfl
  · split_ifs with hn
    · rintro rfl
      exact ⟨fun i _ => by simp, fun i hi => absurd hi (by simp), hn.symm⟩
    · exact fun h => h.elim

/-- The good multisets on `insert a T`: those without `a`, and those with one `a` removed. -/
theorem goodSet_insert {T : Finset σ} {a : σ} (ha : a ∉ T) (T' : Finset σ)
    (hT' : T' = if Odd (ω a) then T else insert a T) (n : ℕ) :
    goodSet ω (insert a T) n = goodSet ω T n ∪
      if ω a ≤ n then (a ::ₘ ·) '' goodSet ω T' (n - ω a) else ∅ := by
  ext b
  constructor
  · rintro ⟨h₁, h₂, h₃⟩
    by_cases hb : a ∈ b
    · obtain ⟨c, rfl⟩ := Multiset.exists_cons_of_mem hb
      rw [Multiset.map_cons, Multiset.sum_cons] at h₃
      rw [if_pos (by omega)]
      refine Or.inr ⟨c, ⟨fun i hi => (Multiset.count_le_count_cons i a c).trans (h₁ i hi),
        fun i hi => ?_, by omega⟩, rfl⟩
      have hi' := h₂ i (Multiset.mem_cons_of_mem hi)
      rw [hT']
      split_ifs with ho
      · refine mem_of_mem_insert_of_ne hi' ?_
        rintro rfl
        have := h₁ i ho
        rw [Multiset.count_cons_self] at this
        have := Multiset.count_pos.mpr hi
        omega
      · exact hi'
    · exact Or.inl ⟨h₁, fun i hi => mem_of_mem_insert_of_ne (h₂ i hi) fun h => hb (h ▸ hi), h₃⟩
  · rintro (⟨h₁, h₂, h₃⟩ | h)
    · exact ⟨h₁, fun i hi => mem_insert_of_mem (h₂ i hi), h₃⟩
    · split_ifs at h with hn
      · obtain ⟨c, ⟨h₁, h₂, h₃⟩, rfl⟩ := h
        refine ⟨fun i hi => ?_, fun i hi => ?_, ?_⟩
        · rcases eq_or_ne i a with rfl | hia
          · rw [if_pos hi] at hT'
            have : i ∉ c := fun hc => ha (hT' ▸ h₂ i hc)
            dsimp only
            rw [Multiset.count_cons_self, Multiset.count_eq_zero.mpr this]
          · dsimp only
            rw [Multiset.count_cons_of_ne hia]
            exact h₁ i hi
        · rcases Multiset.mem_cons.mp hi with rfl | hi
          · exact mem_insert_self _ _
          · have := h₂ i hi
            rw [hT'] at this
            split_ifs at this
            · exact mem_insert_of_mem this
            · exact this
        · dsimp only
          rw [Multiset.map_cons, Multiset.sum_cons, h₃]; omega
      · exact h.elim

theorem goodSet_finite (hω : ∀ i, 0 < ω i) (T : Finset σ) : ∀ n, (goodSet ω T n).Finite := by
  induction T using Finset.induction_on with
  | empty =>
    intro n
    rw [goodSet_empty]
    split_ifs
    · exact Set.finite_singleton _
    · exact Set.finite_empty
  | insert a T ha ih =>
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ihn =>
      rw [goodSet_insert ha _ rfl]
      refine (ih n).union ?_
      split_ifs with hn ho
      · exact (ih _).image _
      · exact (ihn _ (by have := hω a; omega)).image _
      · exact Set.finite_empty

theorem goodSeries_insert (hω : ∀ i, 0 < ω i) {T : Finset σ} {a : σ} (ha : a ∉ T) (T' : Finset σ)
    (hT' : T' = if Odd (ω a) then T else insert a T) :
    goodSeries ω (insert a T) = goodSeries ω T + X ^ ω a * goodSeries ω T' := by
  ext n
  have hfi : (if ω a ≤ n then (a ::ₘ ·) '' goodSet ω T' (n - ω a) else ∅).Finite := by
    split_ifs
    · exact (goodSet_finite hω T' _).image _
    · exact Set.finite_empty
  have hd : Disjoint (goodSet ω T n)
      (if ω a ≤ n then (a ::ₘ ·) '' goodSet ω T' (n - ω a) else ∅) := by
    split_ifs
    · refine Set.disjoint_left.mpr ?_
      rintro _ ⟨-, h, -⟩ ⟨c, -, rfl⟩
      exact ha (h a (Multiset.mem_cons_self a c))
    · exact Set.disjoint_empty _
  rw [map_add, coeff_X_pow_mul', goodSeries, goodSeries, goodSeries, coeff_mk, coeff_mk,
    goodSet_insert ha T' hT', Set.ncard_union_eq hd (goodSet_finite hω T n) hfi]
  split_ifs with hn
  · rw [coeff_mk, Set.ncard_image_of_injective _ fun c d h => (Multiset.cons_inj_right a).mp h,
      Nat.cast_add]
  · rw [Set.ncard_empty, Nat.cast_add, Nat.cast_zero]

/-- The number of good monomials in finitely many generators. -/
theorem goodSeries_mul (hω : ∀ i, 0 < ω i) (T : Finset σ) :
    goodSeries ω T * ∏ i ∈ T with Even (ω i), (1 - X ^ ω i) =
      ∏ i ∈ T with ¬Even (ω i), (1 + X ^ ω i) := by
  induction T using Finset.induction_on with
  | empty =>
    rw [filter_empty, filter_empty, prod_empty, prod_empty, mul_one]
    ext n
    rw [goodSeries, coeff_mk, goodSet_empty, coeff_one]
    split_ifs <;> simp
  | insert a T ha ih =>
    rw [filter_insert, filter_insert]
    have h := goodSeries_insert hω ha _ rfl
    by_cases he : Even (ω a)
    · rw [if_neg (Nat.not_odd_iff_even.mpr he)] at h
      rw [if_pos he, if_neg (not_not.mpr he), prod_insert (by simp [ha])]
      linear_combination ih + (∏ i ∈ T with Even (ω i), (1 - X ^ ω i)) * h
    · rw [if_pos (Nat.not_even_iff_odd.mp he)] at h
      rw [if_neg he, if_pos he, prod_insert (by simp [ha])]
      linear_combination (1 + X ^ ω a) * ih + (∏ i ∈ T with Even (ω i), (1 - X ^ ω i)) * h

/-- In degrees `n ≤ N` only finitely many generators matter. -/
theorem goodSet_eq {T : Finset σ} {N : ℕ} (hT : ∀ i, i ∈ T ↔ ω i ≤ N) {n : ℕ} (hn : n ≤ N) :
    {b : Multiset σ | (∀ i, Odd (ω i) → b.count i ≤ 1) ∧ (b.map ω).sum = n} = goodSet ω T n := by
  ext b
  refine ⟨fun h => ⟨h.1, fun i hi => (hT i).mpr ?_, h.2⟩, fun h => ⟨h.1, h.2.2⟩⟩
  exact (Multiset.le_sum_of_mem (Multiset.mem_map_of_mem ω hi)).trans (h.2.trans_le hn)

omit [DecidableEq σ] in
theorem finite_le {N : ℕ} (hf : ∀ n ≤ N, {i | ω i = n}.Finite) : {i | ω i ≤ N}.Finite := by
  have : {i | ω i ≤ N} = ⋃ n ∈ Set.Iic N, {i | ω i = n} := by ext i; simp
  rw [this]
  exact (Set.finite_Iic N).biUnion fun n hn => hf n hn

theorem finite_good (hω : ∀ i, 0 < ω i) {N : ℕ} (hf : ∀ n ≤ N, {i | ω i = n}.Finite) {n : ℕ}
    (hn : n ≤ N) :
    {b : Multiset σ | (∀ i, Odd (ω i) → b.count i ≤ 1) ∧ (b.map ω).sum = n}.Finite := by
  rw [goodSet_eq (T := (finite_le hf).toFinset) (fun i => (finite_le hf).mem_toFinset) hn]
  exact goodSet_finite hω _ n

/-- **The number of good monomials in each degree** `n ≤ N`. -/
theorem isFreeSeries_ncard (hω : ∀ i, 0 < ω i) {N : ℕ} (hf : ∀ n ≤ N, {i | ω i = n}.Finite)
    {φ : PowerSeries ℤ} (hφ : ∀ n ≤ N, coeff n φ =
      {b : Multiset σ | (∀ i, Odd (ω i) → b.count i ≤ 1) ∧ (b.map ω).sum = n}.ncard) :
    IsFreeSeries (fun n => {i | ω i = n}.ncard) φ N := by
  have hfin := finite_le hf
  let T := hfin.toFinset
  have hT : ∀ i, i ∈ T ↔ ω i ≤ N := fun i => hfin.mem_toFinset
  -- products over the generators, by degree
  have hprod : ∀ (Q : ℕ → Prop) [DecidablePred Q] (g : ℕ → PowerSeries ℤ),
      ∏ i ∈ T with Q (ω i), g (ω i) = ∏ n ∈ Icc 1 N with Q n, g n ^ {i | ω i = n}.ncard := by
    intro Q _ g
    rw [← prod_fiberwise_of_maps_to (t := (Icc 1 N).filter Q) (g := ω) fun i hi => ?_]
    · refine prod_congr rfl fun n hn => ?_
      obtain ⟨hn, hQ⟩ := mem_filter.mp hn
      rw [prod_congr rfl fun i hi => by rw [(mem_filter.mp hi).2], prod_const]
      congr 1
      rw [← Set.ncard_coe_finset]
      congr 1
      ext i
      simp only [coe_filter, mem_filter, hT, Set.mem_setOf_eq]
      have := (mem_Icc.mp hn).2
      exact ⟨fun h => h.2, fun h => ⟨⟨h ▸ this, h ▸ hQ⟩, h⟩⟩
    · obtain ⟨hi, hQ⟩ := mem_filter.mp hi
      exact mem_filter.mpr ⟨mem_Icc.mpr ⟨hω i, (hT i).mp hi⟩, hQ⟩
  have hφ' : ∀ n ≤ N, coeff n φ = coeff n (goodSeries ω T) := fun n hn => by
    rw [hφ n hn, goodSeries, coeff_mk, goodSet_eq hT hn]
  have key := goodSeries_mul hω T
  rw [hprod Even fun n => 1 - X ^ n, hprod (fun n => ¬Even n) fun n => 1 + X ^ n] at key
  refine forall_coeff_eq_iff.mpr ?_
  rw [← key, ← sub_mul]
  exact Dvd.dvd.mul_right (forall_coeff_eq_iff.mp hφ') _

end SignedMonomial
