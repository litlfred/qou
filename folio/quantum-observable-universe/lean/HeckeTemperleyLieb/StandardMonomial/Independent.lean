import HeckeTemperleyLieb.StandardMonomial.Cell

/-!
# Independence of the standard products of minors on Schubert varieties

`Below D C` compares two sets by counting: every initial segment `{0, …, m - 1}` contains at least as
many elements of `D` as of `C`. The Bruhat order is `Below` for all the sets `col u p`
(`le_iff_below`), a minor `D` that is not zero on the cell of `τ` has `Below D (col τ k)`, and the minor
`col τ k` has no zero there. So the products of minors that are standard below a permutation of a set
`Z` are linearly independent on the cells of `Z` (`std_independent`), over every infinite domain.

-- Ref: [lakshmibai-raghavan] Ch. 4 (standard monomials on Schubert varieties)
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function Demazure QOU.Machinery.BruhatRank

variable {K : Type*} [CommRing K] {n : ℕ}

/-- The number of elements of `C` below `m`. -/
def cnt (C : Finset (Fin (n + 1))) (m : ℕ) : ℕ := (C.filter fun y : Fin (n + 1) => (y : ℕ) < m).card

/-- `D` lies componentwise below `C`. -/
def Below (D C : Finset (Fin (n + 1))) : Prop := ∀ m, cnt C m ≤ cnt D m

theorem Below.refl (C : Finset (Fin (n + 1))) : Below C C := fun _ => le_rfl

theorem Below.trans {A B C : Finset (Fin (n + 1))} (h : Below A B) (h' : Below B C) : Below A C :=
  fun m => (h' m).trans (h m)

theorem cnt_succ (C : Finset (Fin (n + 1))) (y : Fin (n + 1)) :
    cnt C (y + 1) = cnt C y + if y ∈ C then 1 else 0 := by
  have h : (C.filter fun z : Fin (n + 1) => (z : ℕ) < y + 1) =
      (C.filter fun z : Fin (n + 1) => (z : ℕ) < y) ∪ C.filter fun z => z = y := by
    ext z
    simp only [Finset.mem_filter, Finset.mem_union, Fin.ext_iff, ← and_or_left]
    exact and_congr_right fun _ => Nat.lt_succ_iff_lt_or_eq
  rw [cnt, h, Finset.card_union_of_disjoint, cnt, Finset.filter_eq']
  · split_ifs <;> simp
  · refine Finset.disjoint_filter.2 fun z _ h1 h2 => ?_
    rw [h2] at h1; exact lt_irrefl _ h1

theorem eq_of_cnt {D C : Finset (Fin (n + 1))} (h : ∀ m, cnt D m = cnt C m) : D = C := by
  ext y
  have h1 := cnt_succ D y
  have h2 := cnt_succ C y
  rw [h, h, h2] at h1
  split_ifs at h1 with a b b <;> first | exact iff_of_true b a | exact iff_of_false b a | omega

theorem Below.antisymm {D C : Finset (Fin (n + 1))} (h : Below D C) (h' : Below C D) : D = C :=
  eq_of_cnt fun m => (h' m).antisymm (h m)

theorem cnt_le (C : Finset (Fin (n + 1))) (m : ℕ) : cnt C m ≤ n + 1 :=
  (Finset.card_le_univ _).trans (Fintype.card_fin _).le

theorem cnt_of_le (C : Finset (Fin (n + 1))) {m : ℕ} (hm : n + 1 ≤ m) : cnt C m = cnt C (n + 1) := by
  unfold cnt
  congr 1
  refine Finset.filter_congr fun y _ => iff_of_true (y.2.trans_le hm) y.2

instance (D C : Finset (Fin (n + 1))) : Decidable (Below D C) :=
  decidable_of_iff (∀ m : Fin (n + 2), cnt C m ≤ cnt D m) ⟨fun h m => by
    rcases lt_or_ge m (n + 2) with hm | hm
    · exact h ⟨m, hm⟩
    · rw [cnt_of_le C (by omega), cnt_of_le D (by omega)]; exact h ⟨n + 1, by omega⟩, fun h m => h m⟩

theorem rk_eq_cnt (u : Perm (Fin (n + 1))) (p m : ℕ) : rk u p m = cnt (col u p) m := by
  rw [rk_eq_inv, cnt, col, Finset.filter_filter, Finset.card_filter]

theorem le_iff_below {u v : Perm (Fin (n + 1))} : Le u v ↔ ∀ p, Below (col u p) (col v p) := by
  simp only [Le, Below, rk_eq_cnt]

theorem col_card (u : Perm (Fin (n + 1))) {k : ℕ} (hk : k ≤ n + 1) : (col u k).card = k := by
  have h : col u k = Finset.univ.image (u ∘ Fin.castLE hk) := by
    ext y
    rw [mem_col, Finset.mem_image]
    refine ⟨fun h => ⟨⟨_, h⟩, Finset.mem_univ _, by simp [Fin.castLE]⟩, ?_⟩
    rintro ⟨a, -, rfl⟩
    rw [comp_apply, Perm.inv_def, Equiv.symm_apply_apply]; exact a.2
  rw [h, Finset.card_image_of_injective _ (u.injective.comp (Fin.castLE_injective hk)),
    Finset.card_univ, Fintype.card_fin]

theorem cnt_image {k : ℕ} {r : Fin k → Fin (n + 1)} (hr : Injective r) (m : ℕ) :
    cnt (Finset.univ.image r) m = (Finset.univ.filter fun a => (r a : ℕ) < m).card := by
  rw [cnt, Finset.filter_image, Finset.card_image_of_injective _ hr]

/-- The value of a minor at a point of a cell. -/
theorem setMinor_point {D : Finset (Fin (n + 1))} {k : ℕ} (hk : k ≤ n + 1) (hD : D.card = k)
    (b : Fin (n + 1) → Fin (n + 1) → K) (τ : Perm (Fin (n + 1))) :
    setMinor D (point b τ) = ∑ σ : Perm (Fin k), (Perm.sign σ : ℤ) •
      ∏ a, b (τ (Fin.castLE hk (σ a))) (D.orderEmbOfFin hD a) := by
  rw [setMinor_eq hD, flagMinor_eq_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  congr 1
  exact Finset.prod_congr rfl fun a _ => by rw [← point_coe b τ]; rfl

theorem image_orderEmb {D : Finset (Fin (n + 1))} {k : ℕ} (hD : D.card = k) :
    Finset.univ.image (D.orderEmbOfFin hD) = D := by
  apply Finset.coe_injective
  rw [Finset.coe_image, Finset.coe_univ, Set.image_univ, Finset.range_orderEmbOfFin]

theorem mem_col_castLE (τ : Perm (Fin (n + 1))) {k : ℕ} (hk : k ≤ n + 1) (a : Fin k) :
    τ (Fin.castLE hk a) ∈ col τ k := by
  rw [mem_col, Perm.inv_def, Equiv.symm_apply_apply]; exact a.2

/-- A minor that is not zero at a point of the cell of `τ` lies below `col τ k`. -/
theorem below_of_ne_zero {D : Finset (Fin (n + 1))} {k : ℕ} (hk : k ≤ n + 1) (hD : D.card = k)
    {b : Fin (n + 1) → Fin (n + 1) → K} (hb : Upper b) {τ : Perm (Fin (n + 1))}
    (h : setMinor D (point b τ) ≠ 0) : Below D (col τ k) := by
  rw [setMinor_point hk hD] at h
  obtain ⟨σ, -, hσ⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  have hle : ∀ a, D.orderEmbOfFin hD a ≤ τ (Fin.castLE hk (σ a)) := fun a => by
    by_contra hlt
    exact hσ (by rw [Finset.prod_eq_zero (Finset.mem_univ a) (hb.zero _ _ (not_le.1 hlt)), smul_zero])
  intro m
  have hr : Injective fun a => τ (Fin.castLE hk (σ a)) :=
    τ.injective.comp ((Fin.castLE_injective hk).comp σ.injective)
  have hC : Finset.univ.image (fun a => τ (Fin.castLE hk (σ a))) = col τ k :=
    Finset.eq_of_subset_of_card_le (Finset.image_subset_iff.2 fun a _ => mem_col_castLE τ hk _) (by
      rw [Finset.card_image_of_injective _ hr, col_card τ hk, Finset.card_univ, Fintype.card_fin])
  rw [← hC, cnt_image hr, ← image_orderEmb hD, cnt_image (D.orderEmbOfFin hD).injective]
  exact Finset.card_le_card (Finset.monotone_filter_right _ fun a _ =>
    (Fin.le_def.1 (hle a)).trans_lt)

theorem setMinor_col_ne_zero [IsDomain K] {k : ℕ} (hk : k ≤ n + 1)
    {b : Fin (n + 1) → Fin (n + 1) → K} (hb : Upper b) (τ : Perm (Fin (n + 1))) :
    setMinor (col τ k) (point b τ) ≠ 0 := by
  have hD := col_card τ hk
  set f := (col τ k).orderEmbOfFin hD with hf
  have hm : ∀ a, ∃ j : Fin k, τ (Fin.castLE hk j) = f a := fun a => by
    have h : f a ∈ col τ k := Finset.orderEmbOfFin_mem _ _ _
    rw [mem_col] at h
    exact ⟨⟨_, h⟩, by simp [Fin.castLE]⟩
  choose s hs using hm
  have hsi : Injective s := fun a a' h => f.injective (by rw [← hs, ← hs, h])
  let σ0 : Perm (Fin k) := Equiv.ofBijective s (Finite.injective_iff_bijective.1 hsi)
  rw [setMinor_point hk hD, Finset.sum_eq_single σ0]
  · rw [← Units.smul_def]
    intro h
    rw [smul_eq_zero_iff_eq] at h
    exact Finset.prod_ne_zero_iff.2 (fun a _ => by
      rw [show τ (Fin.castLE hk (σ0 a)) = f a from hs a]; exact hb.diag _) h
  · intro σ _ hne
    by_contra h
    refine hne ?_
    have hle : ∀ a, f a ≤ τ (Fin.castLE hk (σ a)) := fun a => by
      by_contra hlt
      exact h (by rw [Finset.prod_eq_zero (Finset.mem_univ a) (hb.zero _ _ (not_le.1 hlt)), smul_zero])
    have hsum : ∑ a, (f a : ℕ) = ∑ a, (τ (Fin.castLE hk (σ a)) : ℕ) := by
      rw [Equiv.sum_comp σ fun a => (τ (Fin.castLE hk a) : ℕ),
        ← Equiv.sum_comp σ0 fun a => (τ (Fin.castLE hk a) : ℕ)]
      exact Finset.sum_congr rfl fun a _ => by rw [show τ (Fin.castLE hk (σ0 a)) = f a from hs a]
    have heq := (Finset.sum_eq_sum_iff_of_le fun a _ => Fin.le_def.1 (hle a)).1 hsum
    ext a : 1
    have h1 : τ (Fin.castLE hk (σ0 a)) = τ (Fin.castLE hk (σ a)) :=
      (hs a).trans (Fin.ext (heq a (Finset.mem_univ a)))
    exact (Fin.castLE_injective hk (τ.injective h1)).symm
  · simp

/-! ## Shapes -/

/-- The sequence of sets has the sizes `ks`. -/
def HasShape (ks : List ℕ) (T : List (Finset (Fin (n + 1)))) : Prop := T.map Finset.card = ks

theorem IsStd.hasShape : ∀ {ks : List ℕ} {T : List (Finset (Fin (n + 1)))} {w : Perm (Fin (n + 1))},
    (∀ k ∈ ks, k ≤ n + 1) → IsStd w ks T → HasShape ks T
  | [], [], _, _, _ => rfl
  | k :: ks, C :: T, _, hk, ⟨τ, _, h2, h3⟩ => by
    rw [HasShape, List.map_cons, ← h2, col_card τ (hk k List.mem_cons_self),
      (IsStd.hasShape (fun j hj => hk j (List.mem_cons_of_mem _ hj)) h3 : _ = _)]

theorem semi_comb {ks : List ℕ} {S : Finset (List (Finset (Fin (n + 1))))}
    (hS : ∀ T ∈ S, HasShape ks T) (c : List (Finset (Fin (n + 1))) → K) :
    Semi (fun g : ℕ → Fin (n + 1) → K => ∑ T ∈ S, c T * seqMinor T g) (expo ks) :=
  semi_sum S c fun T hT => (hS T hT : _ = _) ▸ semi_seqMinor T

variable [IsDomain K] [Infinite K]

/-- **Independence of standard monomials.** A combination of products of minors, each standard below
some permutation of `Z`, that vanishes on the cells of `Z` is zero. -/
theorem std_independent : ∀ {ks : List ℕ}, (∀ k ∈ ks, k ≤ n + 1) → ∀ (Z : Set (Perm (Fin (n + 1))))
    (S : Finset (List (Finset (Fin (n + 1))))), (∀ T ∈ S, ∃ τ ∈ Z, IsStd τ ks T) →
    ∀ c : List (Finset (Fin (n + 1))) → K,
      (∀ w ∈ Z, Vanish (fun g => ∑ T ∈ S, c T * seqMinor T g) w) → ∀ T ∈ S, c T = 0
  | [], _, Z, S, hS, c, h, T, hT => by
    have h1 : ∀ T ∈ S, T = [] := fun T hT => by
      obtain ⟨τ, _, h⟩ := hS T hT
      cases T with
      | nil => rfl
      | cons _ _ => exact h.elim
    obtain ⟨τ, hτ, _⟩ := hS T hT
    have h2 := h τ hτ _ upper_single
    have h3 : S = {[]} := Finset.eq_singleton_iff_unique_mem.2 ⟨h1 T hT ▸ hT, h1⟩
    simpa [h3, seqMinor_nil, h1 T hT] using h2
  | k :: ks, hk, Z, S, hS, c, h, T0, hT0 => by
    by_contra hne
    have hk0 := hk k List.mem_cons_self
    have hks : ∀ j ∈ ks, j ≤ n + 1 := fun j hj => hk j (List.mem_cons_of_mem _ hj)
    have hsh : ∀ T ∈ S, HasShape (k :: ks) T := fun T hT => by
      obtain ⟨τ, _, h⟩ := hS T hT; exact IsStd.hasShape hk h
    -- choose a nonzero coefficient with lowest first set
    let E : List (Finset (Fin (n + 1))) → ℕ := fun T =>
      ∑ m ∈ Finset.range (n + 2), (n + 1 - cnt (T.headD ∅) m)
    obtain ⟨T1, ⟨hT1S, hc1⟩, hmin⟩ := Set.exists_min_image {T | T ∈ S ∧ c T ≠ 0} E
      (S.finite_toSet.subset fun T hT => hT.1) ⟨T0, hT0, hne⟩
    obtain ⟨C, T1', rfl⟩ : ∃ C T', T1 = C :: T' := by
      cases T1 with
      | nil => exact absurd (hsh _ hT1S) (by simp [HasShape])
      | cons C T' => exact ⟨C, T', rfl⟩
    have hlow : ∀ D T', D :: T' ∈ S → Below D C → D ≠ C → c (D :: T') = 0 := by
      intro D T' hD hb hDC
      by_contra hcD
      have h1 := hmin (D :: T') ⟨hD, hcD⟩
      have h2 : ∀ m ∈ Finset.range (n + 2), n + 1 - cnt D m ≤ n + 1 - cnt C m :=
        fun m _ => Nat.sub_le_sub_left (hb m) _
      have h3 := (Finset.sum_eq_sum_iff_of_le h2).1 ((Finset.sum_le_sum h2).antisymm h1)
      have h4 : ∀ m, m ≤ n + 1 → cnt D m ≤ cnt C m := fun m hm => by
        have := h3 m (Finset.mem_range.2 (by omega))
        have := cnt_le C m
        have := cnt_le D m
        omega
      refine hDC (hb.antisymm fun m => ?_)
      rcases le_total m (n + 1) with hm | hm
      · exact h4 m hm
      · rw [cnt_of_le D hm, cnt_of_le C hm]; exact h4 _ le_rfl
    let S' := (S.filter fun T => T.headD ∅ = C ∧ T ≠ []).image List.tail
    have hS' : ∀ T', T' ∈ S' ↔ C :: T' ∈ S := by
      intro T'
      simp only [S', Finset.mem_image, Finset.mem_filter]
      constructor
      · rintro ⟨T, ⟨h1, h2, h3⟩, rfl⟩
        cases T with
        | nil => exact absurd rfl h3
        | cons D T => obtain rfl : D = C := h2; exact h1
      · exact fun h => ⟨C :: T', ⟨h, rfl, List.cons_ne_nil _ _⟩, rfl⟩
    refine hc1 (std_independent hks {τ | col τ k = C ∧ ∃ w ∈ Z, Le τ w} S' (fun T' hT' => ?_)
      (fun T' => c (C :: T')) (fun τ hτ b hb => ?_) T1' ((hS' _).2 hT1S))
    · obtain ⟨w, hw, τ, h1, h2, h3⟩ := hS _ ((hS' _).1 hT')
      exact ⟨τ, ⟨h2, w, hw, h1⟩, h3⟩
    · obtain ⟨hτC, w, hw, hle⟩ := hτ
      have h1 := (h w hw).of_le hle (semi_comb hsh c) b hb
      have h2 : ∑ T ∈ S, c T * seqMinor T (point b τ) =
          setMinor C (point b τ) * ∑ T' ∈ S', c (C :: T') * seqMinor T' (point b τ) := by
        rw [Finset.mul_sum]
        symm
        refine Finset.sum_of_injOn (fun T' => C :: T') (fun _ _ _ _ h => (List.cons.inj h).2)
          (fun T' hT' => (hS' _).1 hT') (fun T hT hT' => ?_) (fun T' _ => ?_)
        · cases T with
          | nil => exact absurd (hsh _ hT) (by simp [HasShape])
          | cons D T =>
            by_cases hDC : D = C
            · subst hDC; exact absurd ⟨T, (hS' _).2 hT, rfl⟩ hT'
            · by_cases h0 : setMinor D (point b τ) = 0
              · rw [seqMinor_cons, h0, zero_mul, mul_zero]
              · have hDk : D.card = k := (List.cons.inj (hsh _ hT)).1
                rw [hlow D T hT (hτC ▸ below_of_ne_zero hk0 hDk hb h0) hDC, zero_mul]
        · rw [seqMinor_cons]; ring
      rw [h2] at h1
      exact (mul_eq_zero.1 h1).resolve_left (hτC ▸ setMinor_col_ne_zero hk0 hb τ)

end StandardMonomial
