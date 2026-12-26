import HeckeTemperleyLieb.StandardMonomial.Exchange
import HeckeTemperleyLieb.StandardMonomial.Independent
import Mathlib.Combinatorics.Colex

/-!
# Straightening

Let `K` be a domain of characteristic zero, and let the sizes `ks` decrease. A sequence of sets is
*semistandard* if every set lies componentwise below the next one. Every product of minors with sizes
`ks` has a nonzero integer multiple that is a combination of the products over semistandard sequences
(`straighten`): the exchange relation at a violation writes a multiple of the product by products in
which the left set is smaller in the order of binary expansions.

-- Ref: [fulton1997] §8.1
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function Demazure

variable {K : Type*} [CommRing K] {n : ℕ}

/-- The binary number of a set. -/
def code (C : Finset (Fin (n + 1))) : ℕ := ∑ i ∈ C.map Fin.valEmbedding, 2 ^ i

theorem code_lt (C : Finset (Fin (n + 1))) : code C < 2 ^ (n + 1) :=
  Nat.geomSum_lt le_rfl fun i hi => by
    obtain ⟨y, _, rfl⟩ := Finset.mem_map.1 hi
    exact y.2

/-- The number of a sequence of sets, the first set being the leading digit. -/
def val : List (Finset (Fin (n + 1))) → ℕ
  | [] => 0
  | C :: T => code C * (2 ^ (n + 1)) ^ T.length + val T

theorem val_lt : ∀ T : List (Finset (Fin (n + 1))), val T < (2 ^ (n + 1)) ^ T.length
  | [] => by simp [val]
  | C :: T => by
    have h1 := val_lt T
    have h2 : (code C + 1) * (2 ^ (n + 1)) ^ T.length ≤ 2 ^ (n + 1) * (2 ^ (n + 1)) ^ T.length :=
      Nat.mul_le_mul_right _ (code_lt C)
    rw [val, List.length_cons, pow_succ' (2 ^ (n + 1))]
    rw [add_mul, one_mul] at h2
    omega

theorem val_append_lt (L : List (Finset (Fin (n + 1)))) {S T : List (Finset (Fin (n + 1)))}
    (hl : S.length = T.length) (h : val S < val T) : val (L ++ S) < val (L ++ T) := by
  induction L with
  | nil => exact h
  | cons C L ih =>
    rw [List.cons_append, List.cons_append, val, val, List.length_append, List.length_append, hl]
    exact Nat.add_lt_add_left ih _

theorem val_cons_lt {C C' : Finset (Fin (n + 1))} (h : code C' < code C)
    {S T : List (Finset (Fin (n + 1)))} (hl : S.length = T.length) : val (C' :: S) < val (C :: T) := by
  have h1 := val_lt S
  have h2 : (code C' + 1) * (2 ^ (n + 1)) ^ T.length ≤ code C * (2 ^ (n + 1)) ^ T.length :=
    Nat.mul_le_mul_right _ h
  rw [val, val, hl]
  rw [hl] at h1
  rw [add_mul, one_mul] at h2
  omega

/-- The number drops if elements `≥ m` are removed, at least one, and only elements `< m` are added. -/
theorem code_lt_code {C C' : Finset (Fin (n + 1))} (m : ℕ) (h1 : ∀ y ∈ C', y ∉ C → (y : ℕ) < m)
    {b : Fin (n + 1)} (hb : b ∈ C) (hbm : m ≤ b) (hb' : b ∉ C') : code C' < code C := by
  rw [code, code, Finset.geomSum_lt_geomSum_iff_toColex_lt_toColex le_rfl,
    Finset.Colex.toColex_lt_toColex]
  refine ⟨fun h => hb' ?_, fun a ha ha' => ⟨b, ?_, ?_, ?_⟩⟩
  · rwa [Finset.map_injective _ h]
  · exact Finset.mem_map_of_mem _ hb
  · rw [Finset.mem_map]
    rintro ⟨y, hy, h⟩
    exact hb' (Fin.val_injective h ▸ hy)
  · obtain ⟨y, hy, rfl⟩ := Finset.mem_map.1 ha
    exact (h1 y hy fun h => ha' (Finset.mem_map_of_mem _ h)).le.trans hbm

/-- The semistandard sequences with the sizes `ks`. -/
def Semistd (ks : List ℕ) (T : List (Finset (Fin (n + 1)))) : Prop := HasShape ks T ∧ T.IsChain Below

variable [IsDomain K]

/-- The functions with a nonzero multiple in the span of the semistandard products. -/
def reach (K : Type*) [CommRing K] [IsDomain K] (n : ℕ) (ks : List ℕ) :
    Submodule K ((ℕ → Fin (n + 1) → K) → K) where
  carrier := {F | ∃ m : K, m ≠ 0 ∧ m • F ∈ Submodule.span K (seqMinor '' {T | Semistd ks T})}
  zero_mem' := ⟨1, one_ne_zero, by rw [smul_zero]; exact Submodule.zero_mem _⟩
  add_mem' := by
    rintro F G ⟨m, hm, hF⟩ ⟨m', hm', hG⟩
    refine ⟨m' * m, mul_ne_zero hm' hm, ?_⟩
    have h := Submodule.add_mem _ (Submodule.smul_mem _ m' hF) (Submodule.smul_mem _ m hG)
    rwa [smul_smul, smul_smul, mul_comm m m', ← smul_add] at h
  smul_mem' := by
    rintro c F ⟨m, hm, hF⟩
    exact ⟨m, hm, by rw [smul_comm]; exact Submodule.smul_mem _ c hF⟩

theorem mem_reach_of_smul {ks : List ℕ} {F : (ℕ → Fin (n + 1) → K) → K} {m : K} (hm : m ≠ 0)
    (h : m • F ∈ reach K n ks) : F ∈ reach K n ks := by
  obtain ⟨m', hm', h⟩ := h
  exact ⟨m' * m, mul_ne_zero hm' hm, by rwa [mul_smul]⟩

/-- **Straightening.** -/
theorem straighten [CharZero K] {ks : List ℕ} (hks : ks.Pairwise (· ≥ ·)) :
    ∀ (N : ℕ) (T : List (Finset (Fin (n + 1)))), val T < N → HasShape ks T →
      seqMinor T ∈ reach K n ks
  | 0, _, h, _ => absurd h (Nat.not_lt_zero _)
  | N + 1, T, hN, hT => by
    by_cases hch : T.IsChain Below
    · exact ⟨1, one_ne_zero, by rw [one_smul]; exact Submodule.subset_span ⟨T, ⟨hT, hch⟩, rfl⟩⟩
    rw [List.isChain_iff_forall_rel_of_append_cons_cons] at hch
    push_neg at hch
    obtain ⟨C, D, L, R, rfl, hCD⟩ := hch
    simp only [Below, not_forall, not_le] at hCD
    obtain ⟨m, hm⟩ := hCD
    have hlk : D.card ≤ C.card := by
      rw [← hT, List.map_append, List.pairwise_append] at hks
      exact (List.pairwise_cons.1 hks.2.1).1 _ (by simp)
    let r := C.orderEmbOfFin rfl
    let s := D.orderEmbOfFin rfl
    let P : Fin C.card → Prop := fun a => m ≤ (r a : ℕ)
    let Q : Fin D.card → Prop := fun b => (s b : ℕ) < m
    have hP : Fintype.card {a // ¬ P a} = cnt C m := by
      conv_rhs => rw [← image_orderEmb (rfl : C.card = _), cnt_image r.injective]
      rw [Fintype.card_subtype]
      simp only [P, not_le]
    have hQ : Fintype.card {b // Q b} = cnt D m := by
      conv_rhs => rw [← image_orderEmb (rfl : D.card = _), cnt_image s.injective]
      rw [Fintype.card_subtype]
    have hcard : C.card < Fintype.card ({a // P a} ⊕ {b // Q b}) := by
      have h1 := Fintype.card_subtype_compl P
      have h2 := Fintype.card_subtype_le P
      rw [Fintype.card_fin] at h1 h2
      rw [Fintype.card_sum, hQ]
      omega
    let G : Perm ({a // P a} ⊕ {b // Q b}) → (ℕ → Fin (n + 1) → K) → K := fun σ g =>
      seqMinor L g * ((Perm.sign σ : ℤ) •
        (flagMinor (rowL r s P Q σ) g * flagMinor (rowR r s P Q σ) g)) * seqMinor R g
    have hsum : ∑ σ, G σ = 0 := by
      funext g
      rw [Finset.sum_apply, ← Finset.sum_mul, ← Finset.mul_sum, exchange r s P Q hlk hcard, mul_zero,
        zero_mul, Pi.zero_apply]
    let H := (Perm.sumCongrHom {a // P a} {b // Q b}).range
    have hgood : ∀ σ ∈ H, G σ = seqMinor (L ++ C :: D :: R) := fun σ hσ => by
      funext g
      rw [seqMinor_append, seqMinor_cons, seqMinor_cons, ← mul_assoc (setMinor C g), ← mul_assoc]
      simp only [G]
      rw [exchange_term r s P Q hσ]
      rfl
    have hbad : ∀ σ ∉ H, G σ ∈ reach K n ks := fun σ hσ => by
      by_cases hL : Injective (rowL r s P Q σ)
      swap
      · convert Submodule.zero_mem _
        funext g
        simp only [G, flagMinor_of_not_injective hL, zero_mul, smul_zero, mul_zero, Pi.zero_apply]
      by_cases hR : Injective (rowR r s P Q σ)
      swap
      · convert Submodule.zero_mem _
        funext g
        simp only [G, flagMinor_of_not_injective hR, zero_mul, smul_zero, mul_zero, Pi.zero_apply]
      set C' := Finset.univ.image (rowL r s P Q σ) with hC'
      set D' := Finset.univ.image (rowR r s P Q σ) with hD'
      have cC : C'.card = C.card := by
        rw [hC', Finset.card_image_of_injective _ hL, Finset.card_univ, Fintype.card_fin]
      have cD : D'.card = D.card := by
        rw [hD', Finset.card_image_of_injective _ hR, Finset.card_univ, Fintype.card_fin]
      obtain ⟨σ1, h1⟩ := flagMinor_eq_sign (K := K) hL
      obtain ⟨σ2, h2⟩ := flagMinor_eq_sign (K := K) hR
      have hcode : code C' < code C := by
        obtain ⟨a, b, hab⟩ := exists_inr hσ
        refine code_lt_code m (fun y hy hyC => ?_) (b := r a) (Finset.orderEmbOfFin_mem _ _ _) a.2 ?_
        · obtain ⟨a', -, rfl⟩ := Finset.mem_image.1 hy
          unfold rowL at hyC ⊢
          split_ifs at hyC ⊢ with h
          · rcases hs : σ (.inl ⟨a', h⟩) with a'' | b'
            · rw [hs] at hyC
              exact absurd (Finset.orderEmbOfFin_mem _ _ _) hyC
            · exact b'.2
          · exact absurd (Finset.orderEmbOfFin_mem _ _ _) hyC
        · intro hy
          obtain ⟨a', -, h⟩ := Finset.mem_image.1 hy
          unfold rowL at h
          split_ifs at h with h'
          · rcases hs : σ (.inl ⟨a', h'⟩) with a'' | b'
            · rw [hs] at h
              have h3 : a'' = a := Subtype.ext (r.injective h)
              rw [h3, ← hab] at hs
              exact absurd (σ.injective hs) (by simp)
            · rw [hs] at h
              have h3 := b'.2
              have h4 := a.2
              have h5 : s b' = r a := h
              simp only [P, Q, h5] at h3 h4
              omega
          · exact h' (r.injective h ▸ a.2)
      have hmem := straighten hks N (L ++ C' :: D' :: R)
        (Nat.lt_of_lt_of_le (val_append_lt L (T := C :: D :: R) rfl (val_cons_lt hcode rfl))
          (Nat.lt_succ_iff.1 hN))
        (by rw [HasShape, ← hT]; simp [cC, cD])
      have e : G σ = (((Perm.sign σ : ℤ) * ((Perm.sign σ1 : ℤ) * (Perm.sign σ2 : ℤ)) : ℤ) : K) •
          seqMinor (L ++ C' :: D' :: R) := by
        funext g
        rw [Pi.smul_apply, seqMinor_append, seqMinor_cons, seqMinor_cons]
        simp only [G, h1, h2, zsmul_eq_mul, smul_eq_mul]
        push_cast
        ring
      rw [e]
      exact Submodule.smul_mem _ _ hmem
    rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (· ∈ H),
      Finset.sum_congr rfl fun σ hσ => hgood σ (Finset.mem_filter.1 hσ).2, Finset.sum_const] at hsum
    have hne : (((Finset.univ.filter (· ∈ H)).card : ℕ) : K) ≠ 0 := by
      rw [Nat.cast_ne_zero, Finset.card_ne_zero]
      exact ⟨1, Finset.mem_filter.2 ⟨Finset.mem_univ _, H.one_mem⟩⟩
    refine mem_reach_of_smul hne ?_
    rw [Nat.cast_smul_eq_nsmul, eq_neg_of_add_eq_zero_left hsum]
    exact Submodule.neg_mem _ (Submodule.sum_mem _ fun σ hσ => hbad σ (Finset.mem_filter.1 hσ).2)

end StandardMonomial
