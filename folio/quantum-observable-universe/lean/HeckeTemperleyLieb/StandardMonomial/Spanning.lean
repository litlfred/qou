import HeckeTemperleyLieb.StandardMonomial.Count

/-!
# The standard products of minors span on every Schubert variety

`Good ks Z` says that on the cells of `Z` every product of minors with sizes `ks` has a nonzero
multiple that is a combination of the products standard below a permutation of `Z`.

* It holds for the set of all permutations, by straightening and counting (`good_univ`).
* If it holds for `k :: ks` on a set `Y` that is closed downwards, then it holds for `ks` on
  `{v ∈ Y | col v k = C}` for every set `C` of size `k` (`Good.slice`): multiply by the minor `C`, which
  is zero on the cells of `Y` with `col v k` strictly below `C`, and use the independence there.
* With `C = col w k` for `k = 1, …, n + 1` in turn, what remains is the set of the permutations below `w`
  (`good_cell`), because the Bruhat order is the componentwise order of all the sets `col v k`.
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function Demazure QOU.Hecke.SymmetricCoxeter

variable {K : Type*} [CommRing K] {n : ℕ}

/-- On the cells of `Z` every product of minors has a nonzero multiple that is a combination of the
standard ones. -/
def Good (K : Type*) [CommRing K] (ks : List ℕ) (Z : Set (Perm (Fin (n + 1)))) : Prop :=
  ∀ T : List (Finset (Fin (n + 1))), HasShape ks T → ∃ m : K, m ≠ 0 ∧
    ∃ S : Finset (List (Finset (Fin (n + 1)))), (∀ U ∈ S, ∃ τ ∈ Z, IsStd τ ks U) ∧
      ∃ c : List (Finset (Fin (n + 1))) → K, ∀ τ ∈ Z,
        Vanish (fun g => m * seqMinor T g - ∑ U ∈ S, c U * seqMinor U g) τ

theorem exists_perm_shape {ks ks' : List ℕ} (h : ks.Perm ks') :
    ∀ T : List (Finset (Fin (n + 1))), HasShape ks T → ∃ T', HasShape ks' T' ∧ T.Perm T' := by
  induction h with
  | nil => exact fun T h => ⟨T, h, .refl _⟩
  | cons k _ ih =>
    rintro (_ | ⟨C, T⟩) h
    · exact absurd h (by simp [HasShape])
    · obtain ⟨h1, h2⟩ := List.cons.inj h
      obtain ⟨T', h3, h4⟩ := ih T h2
      exact ⟨C :: T', by rw [HasShape, List.map_cons, h1, (h3 : _ = _)], h4.cons C⟩
  | swap k j ks =>
    rintro (_ | ⟨C, _ | ⟨D, T⟩⟩) h
    · exact absurd h (by simp [HasShape])
    · exact absurd h (by simp [HasShape])
    · obtain ⟨h1, h2⟩ := List.cons.inj h
      obtain ⟨h3, h4⟩ := List.cons.inj h2
      exact ⟨D :: C :: T, by rw [HasShape, List.map_cons, List.map_cons, h1, h3, h4], .swap _ _ _⟩
  | trans _ _ ih ih' =>
    intro T h
    obtain ⟨T', h1, h2⟩ := ih T h
    obtain ⟨T'', h3, h4⟩ := ih' T' h1
    exact ⟨T'', h3, h2.trans h4⟩

variable [IsDomain K]

/-- **The standard products span on the whole group.** -/
theorem good_univ [CharZero K] {ks : List ℕ} (hk : ∀ k ∈ ks, 0 < k ∧ k ≤ n + 1) :
    Good K ks (Set.univ : Set (Perm (Fin (n + 1)))) := by
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  intro T hT
  have hk' : ∀ k ∈ ks, k ≤ n + 1 := fun k h => (hk k h).2
  -- the shape with sorted column lengths
  let ls := ks.insertionSort (· ≥ ·)
  have hperm : ks.Perm ls := (List.perm_insertionSort _ _).symm
  have hsort : ls.Pairwise (· ≥ ·) := List.pairwise_insertionSort _ _
  obtain ⟨μ, hμ⟩ := exists_cols hsort fun k h => (hk k (hperm.mem_iff.2 h)).1
  have hμn : μ.colLen 0 ≤ n + 1 := by
    rcases Nat.eq_zero_or_pos (μ.rowLen 0) with h0 | h0
    · have : μ.colLen 0 = 0 := by
        by_contra h
        have h1 := YoungDiagram.mem_iff_lt_colLen.2 (Nat.pos_of_ne_zero h)
        have h2 := YoungDiagram.mem_iff_lt_rowLen.1 h1
        omega
      omega
    · exact hk' _ (hperm.mem_iff.2 (hμ ▸ List.mem_map.2 ⟨0, List.mem_range.2 h0, rfl⟩))
  have hreach : ∀ U, HasShape ks U → seqMinor U ∈ reach K n ls := fun U hU => by
    obtain ⟨U', h1, h2⟩ := exists_perm_shape hperm U hU
    rw [show seqMinor (K := K) U = seqMinor U' from funext (seqMinor_perm h2)]
    exact straighten hsort _ U' (Nat.lt_succ_self _) h1
  let S := std (longest n) ks
  have hS : ∀ U ∈ S, HasShape ks U := fun U hU => IsStd.hasShape hk' (mem_std.1 hU)
  let F : Option S → (ℕ → Fin (n + 1) → K) → K := fun j => j.elim (seqMinor T) fun U => seqMinor U.1
  have hF : ∀ j, F j ∈ reach K n ls := by
    rintro (_ | U)
    · exact hreach T hT
    · exact hreach _ (hS _ U.2)
  choose m hm hspan using hF
  let A : Set ((ℕ → Fin (n + 1) → K) → K) := seqMinor '' {T | Semistd ls T}
  have hAf : A.Finite := (finite_semistd n ls).image _
  letI : Fintype A := hAf.fintype
  have hA : Fintype.card A ≤ S.card := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq, card_std_perm _ hperm, ← hμ,
      card_std_longest μ hμn]
    exact (Set.ncard_image_le (finite_semistd n ls)).trans (hμ ▸ ncard_semistd_le n μ)
  have hdep : ¬ LinearIndependent K fun j => m j • F j := fun hli => by
    have := linearIndependent_le_span_aux' _ hli A (Set.range_subset_iff.2 hspan)
    rw [Fintype.card_option, Fintype.card_coe] at this
    omega
  obtain ⟨a, ha, j, hj⟩ := Fintype.not_linearIndependent_iff.1 hdep
  rw [Fintype.sum_option] at ha
  let c : List (Finset (Fin (n + 1))) → K := fun U => if h : U ∈ S then a (some ⟨U, h⟩) * m (some ⟨U, h⟩) else 0
  have hsum : ∀ g, ∑ U ∈ S, c U * seqMinor U g = ∑ U : S, a (some U) * m (some U) * seqMinor U.1 g :=
    fun g => by
      rw [← Finset.sum_coe_sort S]
      exact Finset.sum_congr rfl fun U _ => by simp only [c, dif_pos U.2]
  have hrel : ∀ g, a none * m none * seqMinor T g + ∑ U ∈ S, c U * seqMinor U g = 0 := fun g => by
    have h := congrFun ha g
    rw [hsum, mul_assoc]
    simpa [F, Finset.sum_apply, mul_assoc] using h
  have hstd : ∀ U ∈ S, ∃ τ ∈ (Set.univ : Set (Perm (Fin (n + 1)))), IsStd τ ks U := fun U hU =>
    ⟨_, trivial, mem_std.1 hU⟩
  have hne : a none ≠ 0 := by
    intro h0
    have hc := std_independent hk' Set.univ S hstd c fun w _ b _ => by
      have := hrel (point b w)
      rwa [h0, zero_mul, zero_mul, zero_add] at this
    rcases j with _ | U
    · exact hj h0
    · have := hc U.1 U.2
      simp only [c, dif_pos U.2] at this
      exact (mul_ne_zero hj (hm _)) this
  refine ⟨a none * m none, mul_ne_zero hne (hm _), S, hstd, fun U => -c U, fun τ _ b _ => ?_⟩
  simp only [neg_mul, Finset.sum_neg_distrib, sub_neg_eq_add]
  exact hrel _

theorem Good.down [Infinite K] {ks : List ℕ} (hk : ∀ k ∈ ks, k ≤ n + 1) {Z : Set (Perm (Fin (n + 1)))}
    (h : Good K ks Z) : Good K ks {u | ∃ v ∈ Z, Le u v} := by
  intro T hT
  obtain ⟨m, hm, S, hS, c, hc⟩ := h T hT
  refine ⟨m, hm, S, fun U hU => ?_, c, ?_⟩
  · obtain ⟨τ, h1, h2⟩ := hS U hU
    exact ⟨τ, ⟨τ, h1, Le.refl τ⟩, h2⟩
  · rintro u ⟨v, hv, huv⟩
    refine (hc v hv).of_le huv (m := expo ks) (Semi.sub (Semi.const_mul ?_ m) (semi_comb ?_ c))
    · exact (hT : _ = _) ▸ semi_seqMinor T
    · intro U hU
      obtain ⟨τ, _, h2⟩ := hS U hU
      exact IsStd.hasShape hk h2

theorem Good.slice [Infinite K] {k : ℕ} {ks : List ℕ} (hk : ∀ j ∈ k :: ks, j ≤ n + 1)
    {Y : Set (Perm (Fin (n + 1)))} (hY : ∀ v ∈ Y, ∀ u, Le u v → u ∈ Y) (h : Good K (k :: ks) Y)
    {C : Finset (Fin (n + 1))} (hC : C.card = k) : Good K ks {v | v ∈ Y ∧ col v k = C} := by
  intro T hT
  have hk0 := hk k List.mem_cons_self
  obtain ⟨m, hm, S, hS, c, hc⟩ := h (C :: T) (by rw [HasShape, List.map_cons, hC, (hT : _ = _)])
  have hsh : ∀ U ∈ S, HasShape (k :: ks) U := fun U hU => by
    obtain ⟨τ, _, h⟩ := hS U hU; exact IsStd.hasShape hk h
  have hcons : ∀ U ∈ S, ∃ D U', U = D :: U' ∧ D.card = k := fun U hU => by
    cases U with
    | nil => exact absurd (hsh _ hU) (by simp [HasShape])
    | cons D U' => exact ⟨D, U', rfl, (List.cons.inj (hsh _ hU)).1⟩
  -- the terms whose first set lies strictly below `C`
  let S0 := S.filter fun U => Below (U.headD ∅) C ∧ U.headD ∅ ≠ C
  have hzero : ∀ U ∈ S0, c U = 0 := by
    refine std_independent hk {v | v ∈ Y ∧ Below (col v k) C ∧ col v k ≠ C} S0 (fun U hU => ?_) c ?_
    · obtain ⟨hU, h1, h2⟩ := Finset.mem_filter.1 hU
      obtain ⟨D, U', rfl, -⟩ := hcons U hU
      obtain ⟨τ, hτ, τ', h3, h4, h5⟩ := hS _ hU
      exact ⟨τ', ⟨hY τ hτ τ' h3, h4 ▸ h1, h4 ▸ h2⟩, τ', Le.refl _, h4, h5⟩
    · rintro τ ⟨hτ, h1, h2⟩ b hb
      have h3 := hc τ hτ b hb
      have hz : ∀ D : Finset (Fin (n + 1)), D.card = k → ¬ (Below D C ∧ D ≠ C) →
          setMinor D (point b τ) = 0 := fun D hD hn => by
        by_contra h0
        have h4 := below_of_ne_zero hk0 hD hb h0
        refine hn ⟨h4.trans h1, fun e => h2 (h1.antisymm (e ▸ h4))⟩
      simp only at h3 ⊢
      rw [seqMinor_cons, hz C hC (fun h => h.2 rfl), zero_mul, mul_zero, zero_sub, neg_eq_zero] at h3
      rw [← h3]
      refine Finset.sum_subset (Finset.filter_subset _ _) fun U hU hU' => ?_
      obtain ⟨D, U', rfl, hD⟩ := hcons U hU
      rw [seqMinor_cons, hz D hD fun h => hU' (Finset.mem_filter.2 ⟨hU, h⟩), zero_mul, mul_zero]
  let S' := (S.filter fun U => U.headD ∅ = C ∧ U ≠ []).image List.tail
  have hS' : ∀ U', U' ∈ S' ↔ C :: U' ∈ S := by
    intro U'
    simp only [S', Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨U, ⟨h1, h2, h3⟩, rfl⟩
      cases U with
      | nil => exact absurd rfl h3
      | cons D U => obtain rfl : D = C := h2; exact h1
    · exact fun h => ⟨C :: U', ⟨h, rfl, List.cons_ne_nil _ _⟩, rfl⟩
  refine ⟨m, hm, S', fun U' hU' => ?_, fun U' => c (C :: U'), ?_⟩
  · obtain ⟨τ, hτ, τ', h1, h2, h3⟩ := hS _ ((hS' _).1 hU')
    exact ⟨τ', ⟨hY τ hτ τ' h1, h2⟩, h3⟩
  · rintro τ ⟨hτ, hτC⟩ b hb
    have h1 := hc τ hτ b hb
    have h2 : ∑ U ∈ S, c U * seqMinor U (point b τ) =
        setMinor C (point b τ) * ∑ U' ∈ S', c (C :: U') * seqMinor U' (point b τ) := by
      rw [Finset.mul_sum]
      symm
      refine Finset.sum_of_injOn (fun U' => C :: U') (fun _ _ _ _ h => (List.cons.inj h).2)
        (fun U' hU' => (hS' _).1 hU') (fun U hU hU' => ?_) (fun U' _ => ?_)
      · obtain ⟨D, U', rfl, hD⟩ := hcons U hU
        by_cases hDC : D = C
        · subst hDC; exact absurd ⟨U', (hS' _).2 hU, rfl⟩ hU'
        · by_cases h0 : setMinor D (point b τ) = 0
          · rw [seqMinor_cons, h0, zero_mul, mul_zero]
          · have h4 := below_of_ne_zero hk0 hD hb h0
            rw [hzero _ (Finset.mem_filter.2 ⟨hU, hτC ▸ h4, hDC⟩), zero_mul]
      · rw [seqMinor_cons]; ring
    simp only at h1 ⊢
    rw [h2, seqMinor_cons, mul_left_comm, ← mul_sub] at h1
    exact (mul_eq_zero.1 h1).resolve_left (hτC ▸ setMinor_col_ne_zero hk0 hb τ)

theorem Good.chain [Infinite K] {ks : List ℕ} (hk : ∀ j ∈ ks, j ≤ n + 1) (w : Perm (Fin (n + 1))) :
    ∀ (hs : List ℕ), (∀ h ∈ hs, h ≤ n + 1) → ∀ Z : Set (Perm (Fin (n + 1))), w ∈ Z →
      Good K (hs ++ ks) Z → ∃ Z' : Set (Perm (Fin (n + 1))), w ∈ Z' ∧ Good K ks Z' ∧
        ∀ v ∈ Z', (∃ v0 ∈ Z, Le v v0) ∧ ∀ h ∈ hs, Below (col v h) (col w h)
  | [], _, Z, hw, hG => ⟨Z, hw, hG, fun v hv => ⟨⟨v, hv, Le.refl v⟩, fun _ h => absurd h (by simp)⟩⟩
  | h :: hs, hh, Z, hw, hG => by
    have hh0 := hh h List.mem_cons_self
    have hall : ∀ j ∈ h :: (hs ++ ks), j ≤ n + 1 := fun j hj => by
      rcases List.mem_append.1 (show j ∈ (h :: hs) ++ ks from hj) with h' | h'
      · exact hh j h'
      · exact hk j h'
    have h1 := (hG.down hall).slice hall (fun v hv u huv => by
      obtain ⟨v0, h2, h3⟩ := hv; exact ⟨v0, h2, huv.trans h3⟩) (col_card w hh0)
    obtain ⟨Z', hw', hG', hZ'⟩ := Good.chain hk w hs (fun j hj => hh j (List.mem_cons_of_mem _ hj))
      {v | v ∈ {u | ∃ v ∈ Z, Le u v} ∧ col v h = col w h} ⟨⟨w, hw, Le.refl w⟩, rfl⟩ h1
    refine ⟨Z', hw', hG', fun v hv => ?_⟩
    obtain ⟨⟨v1, ⟨⟨v0, h2, h3⟩, h4⟩, h5⟩, h6⟩ := hZ' v hv
    refine ⟨⟨v0, h2, h5.trans h3⟩, fun j hj => ?_⟩
    rcases List.mem_cons.1 hj with rfl | hj
    · exact h4 ▸ le_iff_below.1 h5 j
    · exact h6 j hj

/-- **The standard products span on the cell of `w`,** up to nonzero multiples. -/
theorem good_cell [CharZero K] {ks : List ℕ} (hk : ∀ k ∈ ks, 0 < k ∧ k ≤ n + 1)
    (w : Perm (Fin (n + 1))) {T : List (Finset (Fin (n + 1)))} (hT : HasShape ks T) :
    ∃ m : K, m ≠ 0 ∧ ∃ c : List (Finset (Fin (n + 1))) → K,
      Vanish (fun g => m * seqMinor T g - ∑ U ∈ std w ks, c U * seqMinor U g) w := by
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  let hs := (List.range (n + 1)).map Nat.succ
  have hhs : ∀ h ∈ hs, 0 < h ∧ h ≤ n + 1 := fun h hh => by
    obtain ⟨j, hj, rfl⟩ := List.mem_map.1 hh
    exact ⟨Nat.succ_pos j, List.mem_range.1 hj⟩
  obtain ⟨Z', hw, hG, hZ⟩ := Good.chain (K := K) (fun k h => (hk k h).2) w hs (fun h hh => (hhs h hh).2)
    Set.univ trivial (good_univ fun k h => (List.mem_append.1 h).elim (hhs k) (hk k))
  have hle : ∀ v ∈ Z', Le v w := fun v hv => le_iff_below.2 fun p => by
    rcases Nat.eq_zero_or_pos p with rfl | hp
    · intro m; simp [cnt, col]
    · rcases le_or_gt p (n + 1) with h | h
      · exact (hZ v hv).2 p (List.mem_map.2 ⟨p - 1, List.mem_range.2 (by omega), by omega⟩)
      · have h1 := (hZ v hv).2 (n + 1) (List.mem_map.2 ⟨n, List.mem_range.2 (by omega), rfl⟩)
        have h2 : ∀ u : Perm (Fin (n + 1)), col u p = col u (n + 1) := fun u => by
          ext y
          rw [mem_col, mem_col]
          exact iff_of_true ((Fin.isLt _).trans h) (Fin.isLt _)
        rwa [h2, h2]
  obtain ⟨m, hm, S, hS, c, hc⟩ := hG T hT
  refine ⟨m, hm, fun U => if U ∈ S then c U else 0, fun b hb => ?_⟩
  refine Eq.trans ?_ (hc w hw b hb)
  simp only
  congr 1
  have hsub : S ⊆ std w ks := fun U hU => by
    obtain ⟨τ, h1, h2⟩ := hS U hU
    exact mem_std.2 (h2.mono (hle τ h1))
  rw [← Finset.sum_subset hsub fun U _ hU => by rw [if_neg hU, zero_mul]]
  exact Finset.sum_congr rfl fun U hU => by rw [if_pos hU]

end StandardMonomial
