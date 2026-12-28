/-
Copyright (c) 2026 QOU contributors. Released under the project licence.

# The cell expansion of an observable is exhaustive

Human statement. Let `O` assign a value (in any abelian group) to every finite cluster
`S` of sites. Its *cell term* on `S` is the Möbius cumulant
`φ_O(S) = Σ_{T ⊆ S} (-1)^{|S \ T|} O(T)`.

1. Exhaustiveness (`sum_cellTerm`): `O(X) = Σ_{S ⊆ X} φ_O(S)` for every cluster `X`.
2. Uniqueness (`cellTerm_unique`): any family `ψ` with `O(X) = Σ_{S ⊆ X} ψ(S)` for all
   `X` equals `φ_O`. So a model written as a sum of cell weights has exactly those
   weights as its cell terms (`cellTerm_cellSum`), and the cell terms of
   `target − model` are the missing cells (`cellTerm_sub`).
3. Connected support (`sum_connected_cellTerm`, `separable_iff_cellTerm`): fix any
   hereditary "apartness" relation between disjoint clusters (no interaction between
   them: for nucleons, no adjacency; for sublinks, a splitting sphere). An observable
   adds over apart parts iff its cell terms vanish on every cluster that splits into
   two apart parts. Then `O(X)` is the sum of its cell terms over the connected
   sub-clusters of `X`, and over nothing else.
4. Shape (`cellTerm_map_equiv`): if `O` is invariant under a relabelling of sites, so is
   every cell term; cell terms depend only on the cluster's shape.

Mathlib only. No analysis: everything is finite sums over power sets.
-/
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.BigOperators

open Finset

namespace QOU.Core.CellExpansion

variable {ι : Type*} [DecidableEq ι] {M : Type*} [AddCommGroup M]

/-- The cell term (Möbius cumulant) of an observable `O` on the finite cluster `S`. -/
def cellTerm (O : Finset ι → M) (S : Finset ι) : M :=
  ∑ T ∈ S.powerset, ((-1 : ℤ) ^ #(S \ T)) • O T

/-- The alternating sum over a power set. -/
lemma sum_neg_one_pow_card_powerset (Y : Finset ι) :
    ∑ U ∈ Y.powerset, ((-1 : ℤ) ^ #U) = if Y = ∅ then 1 else 0 :=
  sum_powerset_neg_one_pow_card

/-- Upper sign sum: over the clusters `S` with `T ⊆ S ⊆ X`. -/
lemma sum_sign_upper {T X : Finset ι} (hTX : T ⊆ X) :
    ∑ S ∈ X.powerset.filter (T ⊆ ·), ((-1 : ℤ) ^ #(S \ T)) = if T = X then 1 else 0 := by
  have h : ∑ S ∈ X.powerset.filter (T ⊆ ·), ((-1 : ℤ) ^ #(S \ T))
      = ∑ U ∈ (X \ T).powerset, ((-1 : ℤ) ^ #U) := by
    refine sum_nbij' (fun S => S \ T) (fun U => T ∪ U) ?_ ?_ ?_ ?_ ?_
    · intro S hS
      simp only [mem_filter, mem_powerset] at hS
      simp only [mem_powerset]
      exact sdiff_subset_sdiff hS.1 subset_rfl
    · intro U hU
      simp only [mem_powerset] at hU
      simp only [mem_filter, mem_powerset]
      exact ⟨union_subset hTX (hU.trans sdiff_subset), subset_union_left⟩
    · intro S hS
      simp only [mem_filter, mem_powerset] at hS
      exact union_sdiff_of_subset hS.2
    · intro U hU
      simp only [mem_powerset] at hU
      ext x
      simp only [mem_sdiff, mem_union]
      constructor
      · rintro ⟨h1 | h1, h2⟩
        · exact absurd h1 h2
        · exact h1
      · intro hx
        have := hU hx
        rw [mem_sdiff] at this
        exact ⟨Or.inr hx, this.2⟩
    · intro S _; rfl
  rw [h, sum_neg_one_pow_card_powerset]
  congr 1
  apply propext
  constructor
  · intro h0
    exact le_antisymm hTX (sdiff_eq_empty_iff_subset.mp h0)
  · intro h0; subst h0; simp

/-- Lower sign sum: over the clusters `T` with `U ⊆ T ⊆ S`. -/
lemma sum_sign_lower {U S : Finset ι} (hUS : U ⊆ S) :
    ∑ T ∈ S.powerset.filter (U ⊆ ·), ((-1 : ℤ) ^ #(S \ T)) = if U = S then 1 else 0 := by
  have h : ∑ T ∈ S.powerset.filter (U ⊆ ·), ((-1 : ℤ) ^ #(S \ T))
      = ∑ V ∈ (S \ U).powerset, ((-1 : ℤ) ^ #V) := by
    refine sum_nbij' (fun T => S \ T) (fun V => S \ V) ?_ ?_ ?_ ?_ ?_
    · intro T hT
      simp only [mem_filter, mem_powerset] at hT
      simp only [mem_powerset]
      exact sdiff_subset_sdiff subset_rfl hT.2
    · intro V hV
      simp only [mem_powerset] at hV
      simp only [mem_filter, mem_powerset]
      refine ⟨sdiff_subset, ?_⟩
      intro x hx
      rw [mem_sdiff]
      refine ⟨hUS hx, fun hxV => ?_⟩
      have := hV hxV
      rw [mem_sdiff] at this
      exact this.2 hx
    · intro T hT
      simp only [mem_filter, mem_powerset] at hT
      exact Finset.sdiff_sdiff_eq_self hT.1
    · intro V hV
      simp only [mem_powerset] at hV
      exact Finset.sdiff_sdiff_eq_self (hV.trans sdiff_subset)
    · intro T _; rfl
  rw [h, sum_neg_one_pow_card_powerset]
  congr 1
  apply propext
  constructor
  · intro h0
    exact Finset.Subset.antisymm hUS (sdiff_eq_empty_iff_subset.mp h0)
  · intro h0; subst h0; simp

/-- The full alternating sum over a nonempty cluster vanishes. -/
lemma sum_sign_eq_zero {B : Finset ι} (hB : B.Nonempty) :
    ∑ T ∈ B.powerset, ((-1 : ℤ) ^ #(B \ T)) = 0 := by
  have h := sum_sign_lower (U := (∅ : Finset ι)) (S := B) (empty_subset _)
  rw [if_neg (fun h0 => hB.ne_empty h0.symm)] at h
  rw [← h]
  congr 1
  ext T
  simp

/-- **Exhaustiveness.** Every observable is the sum of its cell terms over all
sub-clusters. -/
theorem sum_cellTerm (O : Finset ι → M) (X : Finset ι) :
    ∑ S ∈ X.powerset, cellTerm O S = O X := by
  unfold cellTerm
  rw [sum_comm' (t' := X.powerset) (s' := fun T => X.powerset.filter (T ⊆ ·))]
  · have : ∀ T ∈ X.powerset,
        ∑ S ∈ X.powerset.filter (T ⊆ ·), ((-1 : ℤ) ^ #(S \ T)) • O T
          = if T = X then O T else 0 := by
      intro T hT
      rw [← sum_smul, sum_sign_upper (mem_powerset.mp hT)]
      split_ifs <;> simp
    rw [sum_congr rfl this, sum_ite_eq' X.powerset X (fun T => O T)]
    simp
  · intro S T
    simp only [mem_powerset, mem_filter]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨⟨h1, h2⟩, h2.trans h1⟩
    · rintro ⟨⟨h1, h2⟩, _⟩; exact ⟨h1, h2⟩

/-- **Uniqueness.** If a family `ψ` of cluster weights reproduces `O` on every
cluster, then `ψ` is the family of cell terms: there is no other expansion. -/
theorem cellTerm_unique (O ψ : Finset ι → M)
    (h : ∀ X, ∑ S ∈ X.powerset, ψ S = O X) (S : Finset ι) :
    cellTerm O S = ψ S := by
  unfold cellTerm
  simp_rw [← h, smul_sum]
  rw [sum_comm' (t' := S.powerset) (s' := fun U => S.powerset.filter (U ⊆ ·))]
  · have : ∀ U ∈ S.powerset,
        ∑ T ∈ S.powerset.filter (U ⊆ ·), ((-1 : ℤ) ^ #(S \ T)) • ψ U
          = if U = S then ψ U else 0 := by
      intro U hU
      rw [← sum_smul, sum_sign_lower (mem_powerset.mp hU)]
      split_ifs <;> simp
    rw [sum_congr rfl this, sum_ite_eq' S.powerset S (fun U => ψ U)]
    simp
  · intro T U
    simp only [mem_powerset, mem_filter]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨⟨h1, h2⟩, h2.trans h1⟩
    · rintro ⟨⟨h1, h2⟩, _⟩; exact ⟨h1, h2⟩

/-- A model that sums weights `w` over a family `P` of cells has cell terms exactly `w`
on `P` and `0` off `P`. -/
theorem cellTerm_cellSum (w : Finset ι → M) (P : Finset ι → Prop) [DecidablePred P]
    (S : Finset ι) :
    cellTerm (fun X => ∑ C ∈ X.powerset.filter P, w C) S = if P S then w S else 0 := by
  refine cellTerm_unique _ (fun C => if P C then w C else 0) (fun X => ?_) S
  rw [sum_filter]

/-- Cell terms are additive in the observable. -/
theorem cellTerm_sub (O₁ O₂ : Finset ι → M) (S : Finset ι) :
    cellTerm (fun X => O₁ X - O₂ X) S = cellTerm O₁ S - cellTerm O₂ S := by
  unfold cellTerm
  rw [← sum_sub_distrib]
  exact sum_congr rfl (fun T _ => smul_sub _ _ _)

/-- **Missing cells.** If a model is a sum of cell weights over a family `P`, then on
every cluster outside `P` the cell term of the target equals the cell term of the
residual `target − model`: the residual's expansion lists exactly the missing cells. -/
theorem cellTerm_residual_off_family (O w : Finset ι → M) (P : Finset ι → Prop)
    [DecidablePred P] {S : Finset ι} (hS : ¬ P S) :
    cellTerm (fun X => O X - ∑ C ∈ X.powerset.filter P, w C) S = cellTerm O S := by
  rw [cellTerm_sub, cellTerm_cellSum, if_neg hS, sub_zero]

/-- **Local models.** An observable is a sum of local weights over a cell family `P` if and
only if its cell terms vanish off `P`. (Then the weights are its cell terms.) -/
theorem cellTerm_vanish_off_iff (O : Finset ι → M) (P : Finset ι → Prop) [DecidablePred P] :
    (∀ S, ¬ P S → cellTerm O S = 0) ↔
      ∃ w : Finset ι → M, ∀ X, O X = ∑ C ∈ X.powerset.filter P, w C := by
  constructor
  · intro h
    refine ⟨cellTerm O, fun X => ?_⟩
    rw [← sum_cellTerm O X]
    exact (sum_filter_of_ne (fun S _ hS => by
      by_contra hc; exact hS (h S hc))).symm
  · rintro ⟨w, hw⟩ S hS
    have : O = fun X => ∑ C ∈ X.powerset.filter P, w C := funext hw
    rw [this, cellTerm_cellSum, if_neg hS]

/-- **Rank truncation (Stokes collapse).** An observable that is a sum of local weights on
cells of at most `k` sites (for the face-centred cubic complex, simplices: `k = 4`) has no
cell term of rank above `k`; conversely, vanishing above rank `k` forces such a form. -/
theorem cellTerm_rank_truncation_iff (O : Finset ι → M) (k : ℕ) :
    (∀ S : Finset ι, k < #S → cellTerm O S = 0) ↔
      ∃ w : Finset ι → M, ∀ X, O X = ∑ C ∈ X.powerset.filter (fun C => #C ≤ k), w C := by
  rw [← cellTerm_vanish_off_iff]
  simp only [not_le]

/-! ### Star locality -/

/-- An observable that only sees the part of a cluster inside a fixed set `K` has no cell term
on any cluster that leaves `K`. -/
theorem cellTerm_restrict_eq_zero (F : Finset ι → M) (K : Finset ι) {S : Finset ι}
    (hS : ¬ S ⊆ K) : cellTerm (fun X => F (X ∩ K)) S = 0 := by
  obtain ⟨x, hxS, hxK⟩ := not_subset.mp hS
  obtain ⟨S', hxS', rfl⟩ : ∃ S', x ∉ S' ∧ S = insert x S' :=
    ⟨S.erase x, notMem_erase x S, (insert_erase hxS).symm⟩
  unfold cellTerm
  rw [sum_powerset_insert hxS', ← sum_add_distrib]
  refine sum_eq_zero (fun T hT => ?_)
  have hTS : T ⊆ S' := mem_powerset.mp hT
  have hxT : x ∉ T := fun h => hxS' (hTS h)
  have h1 : insert x S' \ T = insert x (S' \ T) := by
    ext y; simp only [mem_sdiff, mem_insert]
    constructor
    · rintro ⟨h | h, hy⟩
      · exact Or.inl h
      · exact Or.inr ⟨h, hy⟩
    · rintro (h | ⟨h, hy⟩)
      · subst h; exact ⟨Or.inl rfl, hxT⟩
      · exact ⟨Or.inr h, hy⟩
  have h2 : insert x S' \ insert x T = S' \ T := by
    ext y; simp only [mem_sdiff, mem_insert]
    constructor
    · rintro ⟨h | h, hy⟩
      · exact absurd (Or.inl h) hy
      · exact ⟨h, fun h' => hy (Or.inr h')⟩
    · rintro ⟨h, hy⟩
      refine ⟨Or.inr h, ?_⟩
      rintro (h' | h')
      · subst h'; exact hxS' h
      · exact hy h'
  have h3 : insert x T ∩ K = T ∩ K := by
    ext y; simp only [mem_inter, mem_insert]
    constructor
    · rintro ⟨h | h, hy⟩
      · subst h; exact absurd hy hxK
      · exact ⟨h, hy⟩
    · rintro ⟨h, hy⟩; exact ⟨Or.inr h, hy⟩
  have hnot : x ∉ S' \ T := fun h => hxS' (mem_sdiff.mp h).1
  simp only
  rw [h1, h2, h3, card_insert_of_notMem hnot, pow_succ, mul_neg_one, neg_smul, neg_add_cancel]

/-- Cell terms are additive over a finite sum of observables. -/
theorem cellTerm_finset_sum {κ : Type*} (V : Finset κ) (O : κ → Finset ι → M) (S : Finset ι) :
    cellTerm (fun X => ∑ v ∈ V, O v X) S = ∑ v ∈ V, cellTerm (O v) S := by
  unfold cellTerm
  simp_rw [smul_sum]
  exact sum_comm

/-- **Star locality.** If an observable is a sum, over sites `v`, of terms that each see only
the part of the cluster inside `v`'s star `K v`, then every nonzero cell term lies inside a
single star. (The star-cap reading of the port cap is of this form.) -/
theorem cellTerm_star_local {κ : Type*} (V : Finset κ) (K : κ → Finset ι)
    (F : κ → Finset ι → M) {S : Finset ι} (hS : ∀ v ∈ V, ¬ S ⊆ K v) :
    cellTerm (fun X => ∑ v ∈ V, F v (X ∩ K v)) S = 0 := by
  rw [cellTerm_finset_sum V (fun v X => F v (X ∩ K v))]
  exact sum_eq_zero (fun v hv => cellTerm_restrict_eq_zero (F v) (K v) (hS v hv))

/-! ### Connected clusters -/

section Connected

variable (apart : Finset ι → Finset ι → Prop)

/-- Apartness is hereditary: sub-clusters of apart clusters are apart. -/
def Hereditary : Prop :=
  ∀ ⦃A B A' B' : Finset ι⦄, A' ⊆ A → B' ⊆ B → apart A B → apart A' B'

/-- `S` splits into two nonempty, disjoint, apart parts. -/
def Splits (S : Finset ι) : Prop :=
  ∃ A B : Finset ι, A.Nonempty ∧ B.Nonempty ∧ Disjoint A B ∧ A ∪ B = S ∧ apart A B

/-- A connected cluster: nonempty and not split. -/
def Connected (S : Finset ι) : Prop := S.Nonempty ∧ ¬ Splits apart S

/-- An observable is *separable* if it vanishes on the empty cluster and adds over
disjoint apart parts. -/
def Separable (O : Finset ι → M) : Prop :=
  O ∅ = 0 ∧ ∀ A B : Finset ι, Disjoint A B → apart A B → O (A ∪ B) = O A + O B

/-- Pairwise apartness from an adjacency relation: no site of `A` is adjacent to a
site of `B` (the nuclear case). -/
def PairApart (adj : ι → ι → Prop) (A B : Finset ι) : Prop :=
  ∀ a ∈ A, ∀ b ∈ B, ¬ adj a b

omit [DecidableEq ι] in
lemma pairApart_hereditary (adj : ι → ι → Prop) : Hereditary (PairApart adj) :=
  fun _ _ _ _ hA hB h a ha b hb => h a (hA ha) b (hB hb)

variable {apart}

lemma cellTerm_empty (O : Finset ι → M) : cellTerm O ∅ = O ∅ := by
  simp [cellTerm]

/-- **Cell terms of a separable observable vanish on split clusters.** -/
theorem cellTerm_split_eq_zero (hH : Hereditary apart) {O : Finset ι → M}
    (hO : Separable apart O) {A B : Finset ι} (hA : A.Nonempty) (hB : B.Nonempty)
    (hd : Disjoint A B) (hs : apart A B) : cellTerm O (A ∪ B) = 0 := by
  unfold cellTerm
  have hsplit : ∀ p ∈ A.powerset ×ˢ B.powerset,
      ((-1 : ℤ) ^ #((A ∪ B) \ (p.1 ∪ p.2))) • O (p.1 ∪ p.2)
        = ((-1 : ℤ) ^ #(A \ p.1) * (-1 : ℤ) ^ #(B \ p.2)) • (O p.1 + O p.2) := by
    rintro ⟨P, Q⟩ hp
    simp only [mem_product, mem_powerset] at hp
    obtain ⟨hP, hQ⟩ := hp
    have hset : (A ∪ B) \ (P ∪ Q) = (A \ P) ∪ (B \ Q) := by
      ext x
      simp only [mem_sdiff, mem_union]
      constructor
      · rintro ⟨hx | hx, hn⟩
        · exact Or.inl ⟨hx, fun h => hn (Or.inl h)⟩
        · exact Or.inr ⟨hx, fun h => hn (Or.inr h)⟩
      · rintro (⟨hx, hn⟩ | ⟨hx, hn⟩)
        · refine ⟨Or.inl hx, ?_⟩
          rintro (h | h)
          · exact hn h
          · exact (disjoint_left.mp hd) hx (hQ h)
        · refine ⟨Or.inr hx, ?_⟩
          rintro (h | h)
          · exact (disjoint_left.mp hd) (hP h) hx
          · exact hn h
    have hdisj : Disjoint (A \ P) (B \ Q) :=
      disjoint_of_subset_left sdiff_subset (disjoint_of_subset_right sdiff_subset hd)
    simp only
    rw [hset, card_union_of_disjoint hdisj, pow_add]
    rw [hO.2 P Q (disjoint_of_subset_left hP (disjoint_of_subset_right hQ hd)) (hH hP hQ hs)]
  have hbij : ∑ T ∈ (A ∪ B).powerset, ((-1 : ℤ) ^ #((A ∪ B) \ T)) • O T
      = ∑ p ∈ A.powerset ×ˢ B.powerset,
          ((-1 : ℤ) ^ #((A ∪ B) \ (p.1 ∪ p.2))) • O (p.1 ∪ p.2) := by
    refine sum_nbij' (fun T => (T ∩ A, T ∩ B)) (fun p => p.1 ∪ p.2) ?_ ?_ ?_ ?_ ?_
    · intro T _
      simp only [mem_product, mem_powerset]
      exact ⟨inter_subset_right, inter_subset_right⟩
    · rintro ⟨P, Q⟩ hp
      simp only [mem_product, mem_powerset] at hp
      simp only [mem_powerset]
      exact union_subset_union hp.1 hp.2
    · intro T hT
      simp only [mem_powerset] at hT
      simp only
      rw [← inter_union_distrib_left]
      exact inter_eq_left.mpr hT
    · rintro ⟨P, Q⟩ hp
      simp only [mem_product, mem_powerset] at hp
      obtain ⟨hP, hQ⟩ := hp
      simp only [Prod.mk.injEq]
      constructor
      · ext x
        simp only [mem_inter, mem_union]
        constructor
        · rintro ⟨h | h, hx⟩
          · exact h
          · exact absurd hx (disjoint_right.mp hd (hQ h))
        · intro h; exact ⟨Or.inl h, hP h⟩
      · ext x
        simp only [mem_inter, mem_union]
        constructor
        · rintro ⟨h | h, hx⟩
          · exact absurd hx (disjoint_left.mp hd (hP h))
          · exact h
        · intro h; exact ⟨Or.inr h, hQ h⟩
    · intro T hT
      simp only [mem_powerset] at hT
      simp only
      rw [← inter_union_distrib_left, inter_eq_left.mpr hT]
  rw [hbij, sum_congr rfl hsplit, sum_product]
  simp_rw [smul_add, sum_add_distrib]
  have e1 : ∑ P ∈ A.powerset, ∑ Q ∈ B.powerset,
      ((-1 : ℤ) ^ #(A \ P) * (-1 : ℤ) ^ #(B \ Q)) • O P
        = (∑ Q ∈ B.powerset, (-1 : ℤ) ^ #(B \ Q)) •
            ∑ P ∈ A.powerset, ((-1 : ℤ) ^ #(A \ P)) • O P := by
    rw [smul_sum]
    refine sum_congr rfl (fun P _ => ?_)
    rw [sum_smul]
    refine sum_congr rfl (fun Q _ => ?_)
    rw [smul_smul]
    congr 1
    ring
  have e2 : ∑ P ∈ A.powerset, ∑ Q ∈ B.powerset,
      ((-1 : ℤ) ^ #(A \ P) * (-1 : ℤ) ^ #(B \ Q)) • O Q
        = (∑ P ∈ A.powerset, (-1 : ℤ) ^ #(A \ P)) •
            ∑ Q ∈ B.powerset, ((-1 : ℤ) ^ #(B \ Q)) • O Q := by
    rw [sum_smul]
    refine sum_congr rfl (fun P _ => ?_)
    rw [smul_sum]
    refine sum_congr rfl (fun Q _ => ?_)
    rw [smul_smul]
  rw [e1, e2, sum_sign_eq_zero hB, sum_sign_eq_zero hA]
  simp

/-- Cell terms of a separable observable vanish off connected clusters. -/
theorem cellTerm_eq_zero_of_not_connected (hH : Hereditary apart) {O : Finset ι → M}
    (hO : Separable apart O) {S : Finset ι} (hS : ¬ Connected apart S) :
    cellTerm O S = 0 := by
  unfold Connected at hS
  by_cases hne : S.Nonempty
  · have hsp : Splits apart S := by
      by_contra h; exact hS ⟨hne, h⟩
    obtain ⟨A, B, hA, hB, hd, rfl, hs⟩ := hsp
    exact cellTerm_split_eq_zero hH hO hA hB hd hs
  · rw [not_nonempty_iff_eq_empty.mp hne, cellTerm_empty, hO.1]

/-- **Exhaustive connected-cluster expansion.** A separable observable is the sum of
its cell terms over the connected sub-clusters, and nothing else. -/
theorem sum_connected_cellTerm (hH : Hereditary apart) {O : Finset ι → M}
    (hO : Separable apart O) [DecidablePred (Connected apart)] (X : Finset ι) :
    ∑ S ∈ X.powerset.filter (Connected apart), cellTerm O S = O X := by
  rw [← sum_cellTerm O X]
  refine sum_filter_of_ne (fun S _ h => ?_)
  by_contra hc
  exact h (cellTerm_eq_zero_of_not_connected hH hO hc)

/-- A connected cluster inside an apart union lies in one of the two parts. -/
lemma Connected.subset_or_subset (hH : Hereditary apart) {S A B : Finset ι}
    (hS : Connected apart S) (hsub : S ⊆ A ∪ B) (hd : Disjoint A B) (hs : apart A B) :
    S ⊆ A ∨ S ⊆ B := by
  by_contra h
  push_neg at h
  obtain ⟨hA, hB⟩ := h
  apply hS.2
  refine ⟨S ∩ A, S ∩ B, ?_, ?_, ?_, ?_, hH inter_subset_right inter_subset_right hs⟩
  · obtain ⟨x, hxS, hxB⟩ := not_subset.mp hB
    refine ⟨x, mem_inter.mpr ⟨hxS, ?_⟩⟩
    rcases mem_union.mp (hsub hxS) with h | h
    · exact h
    · exact absurd h hxB
  · obtain ⟨x, hxS, hxA⟩ := not_subset.mp hA
    refine ⟨x, mem_inter.mpr ⟨hxS, ?_⟩⟩
    rcases mem_union.mp (hsub hxS) with h | h
    · exact absurd h hxA
    · exact h
  · exact disjoint_of_subset_left inter_subset_right
      (disjoint_of_subset_right inter_subset_right hd)
  · rw [← inter_union_distrib_left]; exact inter_eq_left.mpr hsub

/-- **Converse.** If the cell terms vanish off connected clusters, the observable is
separable. -/
theorem separable_of_cellTerm (hH : Hereditary apart) {O : Finset ι → M}
    [DecidablePred (Connected apart)]
    (h : ∀ S, ¬ Connected apart S → cellTerm O S = 0) : Separable apart O := by
  have hX : ∀ X, ∑ S ∈ X.powerset.filter (Connected apart), cellTerm O S = O X := by
    intro X
    rw [← sum_cellTerm O X]
    refine sum_filter_of_ne (fun S _ hS => ?_)
    by_contra hc
    exact hS (h S hc)
  refine ⟨?_, ?_⟩
  · have h0 := h ∅ (fun hc => not_nonempty_empty hc.1)
    rwa [cellTerm_empty] at h0
  intro A B hd hs
  rw [← hX, ← hX A, ← hX B, ← sum_union]
  · congr 1
    ext S
    simp only [mem_filter, mem_powerset, mem_union]
    constructor
    · rintro ⟨hsub, hc⟩
      rcases hc.subset_or_subset hH hsub hd hs with h1 | h1
      · exact Or.inl ⟨h1, hc⟩
      · exact Or.inr ⟨h1, hc⟩
    · rintro (⟨h1, hc⟩ | ⟨h1, hc⟩)
      · exact ⟨h1.trans subset_union_left, hc⟩
      · exact ⟨h1.trans subset_union_right, hc⟩
  · rw [disjoint_left]
    intro S hSA hSB
    simp only [mem_filter, mem_powerset] at hSA hSB
    obtain ⟨x, hx⟩ := hSA.2.1
    exact disjoint_left.mp hd (hSA.1 hx) (hSB.1 hx)

/-- **Characterisation.** For a hereditary apartness, an observable is separable iff
its cell terms vanish on every cluster that is not connected. -/
theorem separable_iff_cellTerm (hH : Hereditary apart) {O : Finset ι → M}
    [DecidablePred (Connected apart)] :
    Separable apart O ↔ ∀ S, ¬ Connected apart S → cellTerm O S = 0 :=
  ⟨fun hO _ hS => cellTerm_eq_zero_of_not_connected hH hO hS, separable_of_cellTerm hH⟩

end Connected

/-! ### Symmetry: cell terms depend only on the shape of the cluster -/

/-- If the observable is invariant under a relabelling `g` of the sites, so is every
cell term. Cell terms are therefore functions of the cluster's orbit (its shape). -/
theorem cellTerm_map_equiv (O : Finset ι → M) (g : ι ≃ ι)
    (hO : ∀ S, O (S.map g.toEmbedding) = O S) (S : Finset ι) :
    cellTerm O (S.map g.toEmbedding) = cellTerm O S := by
  unfold cellTerm
  symm
  refine sum_nbij' (fun T => T.map g.toEmbedding) (fun U => U.map g.symm.toEmbedding)
    ?_ ?_ ?_ ?_ ?_
  · intro T hT
    simp only [mem_powerset] at hT ⊢
    exact map_subset_map.mpr hT
  · intro U hU
    simp only [mem_powerset] at hU ⊢
    intro x hx
    obtain ⟨y, hy, rfl⟩ := mem_map.mp hx
    obtain ⟨z, hz, rfl⟩ := mem_map.mp (hU hy)
    simpa using hz
  · intro T _
    simp [map_map]
  · intro U _
    simp [map_map]
  · intro T _
    rw [← map_sdiff, card_map, hO]

/-- **The cell expansion is exhaustive.**
1. An observable is the sum of its cell terms on every cluster.
2. The cell terms are the only family with this property.
3. A model that sums weights `w` over a family `P` has cell terms `w` on `P` and `0` off `P`, and on
   a cluster outside `P` the observable and the residual have the same cell term. -/
theorem cell_expansion_exhaustive (O : Finset ι → M) :
    (∀ X, O X = ∑ S ∈ X.powerset, cellTerm O S) ∧
    (∀ ψ : Finset ι → M, (∀ X, O X = ∑ S ∈ X.powerset, ψ S) → ψ = cellTerm O) ∧
    ∀ (w : Finset ι → M) (P : Finset ι → Prop) [DecidablePred P] (S : Finset ι),
      cellTerm (fun X => ∑ C ∈ X.powerset.filter P, w C) S = (if P S then w S else 0) ∧
      (¬ P S → cellTerm O S = cellTerm (fun X => O X - ∑ C ∈ X.powerset.filter P, w C) S) :=
  ⟨fun X => (sum_cellTerm O X).symm,
    fun ψ h => funext fun S => (cellTerm_unique O ψ (fun X => (h X).symm) S).symm,
    fun w P _ S => ⟨cellTerm_cellSum w P S, fun h => (cellTerm_residual_off_family O w P h).symm⟩⟩

/-- **Every item of the connected cell-expansion page.** For a hereditary apartness:
1. an observable is separable if and only if its cell term vanishes on every cluster that is not
   connected;
2. in that case it is the sum of its cell terms over the connected sub-clusters, on every cluster;
3. this is the only expansion over connected clusters;
4. if the observable is unchanged by a relabelling of the sites, so is every cell term. -/
theorem connected_expansion_every_item {apart : Finset ι → Finset ι → Prop} (hH : Hereditary apart)
    [DecidablePred (Connected apart)] (O : Finset ι → M) :
    (Separable apart O ↔ ∀ S, ¬ Connected apart S → cellTerm O S = 0) ∧
    (Separable apart O → (∀ X, O X = ∑ S ∈ X.powerset.filter (Connected apart), cellTerm O S) ∧
      ∀ ψ : Finset ι → M, (∀ X, O X = ∑ S ∈ X.powerset.filter (Connected apart), ψ S) →
        ∀ S, Connected apart S → ψ S = cellTerm O S) ∧
    ∀ g : ι ≃ ι, (∀ S, O (S.map g.toEmbedding) = O S) →
      ∀ S, cellTerm O (S.map g.toEmbedding) = cellTerm O S := by
  refine ⟨separable_iff_cellTerm hH, fun hO => ⟨fun X => (sum_connected_cellTerm hH hO X).symm,
    fun ψ h S hS => ?_⟩, cellTerm_map_equiv O⟩
  have : O = fun X => ∑ S ∈ X.powerset.filter (Connected apart), ψ S := funext h
  rw [this, cellTerm_cellSum, if_pos hS]

end QOU.Core.CellExpansion
