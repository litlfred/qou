import MathlibExt.InjectionPairs
import MathlibExt.PairPartitionWeight
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.LinearAlgebra.Multilinear.Basic
import Mathlib.Data.Fintype.Perm

/-!
# Words whose pattern is a pair partition

A word `i : Fin m → ℕ` has the pattern of the fixed-point-free involution `V` when `i l = i k` exactly
for `l = k` and `l = V k`. Every sum over words splits into the pair patterns and the rest
(`sum_words_eq`); the words of pattern `V` are the injections of the pairs of `V` (`sum_pairedWords`);
and a word in the rest whose labels all repeat has fewer than `m / 2` labels (`card_image_lt`).
The numbers of crossings and nestings enter through `prod_edgeMean`.

-- Ref: [blitvic2012-clt] §2.1, Definition 1; §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

namespace PairPatternWords

open InjectionPairs PairPartitionWeight

/-- Pair partitions of `[m]`: fixed-point-free involutions. -/
def IsPairPartition {m : ℕ} (V : Equiv.Perm (Fin m)) : Prop :=
  ∀ x, V x ≠ x ∧ V (V x) = x

instance {m : ℕ} : DecidablePred (@IsPairPartition m) := fun V => by
  unfold IsPairPartition; infer_instance

/-- Definition 1: the number of crossings `w_i < w_j < z_i < z_j`. -/
def cross {m : ℕ} (V : Equiv.Perm (Fin m)) : ℕ :=
  ((Finset.univ : Finset (Fin m × Fin m)).filter
    (fun p => p.1 < p.2 ∧ p.2 < V p.1 ∧ V p.1 < V p.2)).card

/-- Definition 1: the number of nestings `w_i < w_j < z_j < z_i`. -/
def nest {m : ℕ} (V : Equiv.Perm (Fin m)) : ℕ :=
  ((Finset.univ : Finset (Fin m × Fin m)).filter
    (fun p => p.1 < p.2 ∧ p.2 < V p.2 ∧ V p.2 < V p.1)).card

variable {m : ℕ}

/-- A product of sums, expanded over all words. -/
theorem prod_sum_expand {A : Type*} [Ring A] (s : Finset ℕ) (h : Fin m → ℕ → A) :
    (List.ofFn fun k => ∑ j ∈ s, h k j).prod
      = ∑ i ∈ Fintype.piFinset fun _ : Fin m => s, (List.ofFn fun k => h k (i k)).prod := by
  have := (MultilinearMap.mkPiAlgebraFin ℤ m A).map_sum_finset h fun _ => s
  simpa only [MultilinearMap.mkPiAlgebraFin_apply] using this

/-- `i` has the pattern `V`. -/
def HasPattern (V : Equiv.Perm (Fin m)) (i : Fin m → ℕ) : Prop :=
  ∀ k l, i l = i k ↔ l = k ∨ l = V k

instance (V : Equiv.Perm (Fin m)) (i : Fin m → ℕ) : Decidable (HasPattern V i) := by
  unfold HasPattern; infer_instance

/-- A word has at most one pair pattern. -/
theorem HasPattern.unique {V V' : Equiv.Perm (Fin m)} (hV : IsPairPartition V)
    {i : Fin m → ℕ} (h : HasPattern V i) (h' : HasPattern V' i) : V = V' := by
  ext1 k
  rcases (h' k (V k)).1 ((h k (V k)).2 (Or.inr rfl)) with e | e
  · exact absurd e (hV k).1
  · exact e

/-- If every label occurs at least twice and the pattern is not a pair partition, there are fewer
than `m / 2` labels. -/
theorem card_image_lt (i : Fin m → ℕ) (h2 : ∀ k, ∃ l, l ≠ k ∧ i l = i k)
    (hn : ∀ V : Equiv.Perm (Fin m), IsPairPartition V → ¬ HasPattern V i) :
    2 * (Finset.univ.image i).card + 1 ≤ m := by
  have hfib : ∀ j ∈ Finset.univ.image i, 2 ≤ (Finset.univ.filter fun k => i k = j).card := by
    intro j hj
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hj
    obtain ⟨l, hl, hl'⟩ := h2 k
    refine Finset.one_lt_card.2 ⟨l, ?_, k, ?_, hl⟩
    · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, hl'⟩
    · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, rfl⟩
  have hsum : m = ∑ j ∈ Finset.univ.image i, (Finset.univ.filter fun k => i k = j).card := by
    conv_lhs => rw [← Fintype.card_fin m, ← Finset.card_univ]
    exact Finset.card_eq_sum_card_image i _
  by_contra hcon
  have hle : ∑ j ∈ Finset.univ.image i, 2 = m := by
    refine le_antisymm ?_ ?_
    · conv_rhs => rw [hsum]
      exact Finset.sum_le_sum hfib
    · rw [Finset.sum_const, smul_eq_mul]; omega
  have heq : ∀ j ∈ Finset.univ.image i, 2 = (Finset.univ.filter fun k => i k = j).card :=
    (Finset.sum_eq_sum_iff_of_le hfib).1 (hle.trans hsum)
  choose v hv hv' using h2
  have huniq (k l : Fin m) (hlk : l ≠ k) (e : i l = i k) : l = v k := by
    by_contra hne
    have h3 : 2 < (Finset.univ.filter fun l => i l = i k).card := by
      refine Finset.two_lt_card.2 ⟨l, ?_, k, ?_, v k, ?_, hlk, hne, (hv k).symm⟩
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, e⟩
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, rfl⟩
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, hv' k⟩
    have := heq (i k) (Finset.mem_image_of_mem _ (Finset.mem_univ _))
    omega
  have hinv (k : Fin m) : v (v k) = k := (huniq (v k) k (hv k).symm (hv' k).symm).symm
  let V : Equiv.Perm (Fin m) := ⟨v, v, hinv, hinv⟩
  refine hn V (fun k => ⟨hv k, hinv k⟩) fun k l => ⟨fun e => ?_, ?_⟩
  · by_cases h : l = k
    · exact Or.inl h
    · exact Or.inr (huniq k l h e)
  · rintro (rfl | rfl)
    · rfl
    · exact hv' k

/-- Words with at most `r` different labels are few. -/
theorem card_few_labels (m r N : ℕ) (hm : 0 < m) :
    ((Fintype.piFinset fun _ : Fin m => Finset.range N).filter
      fun i => (Finset.univ.image i).card ≤ r).card ≤ N ^ r * r ^ m := by
  let g : (Fin r → Fin N) × (Fin m → Fin r) → Fin m → ℕ := fun p k => p.1 (p.2 k)
  have h : (Fintype.piFinset fun _ : Fin m => Finset.range N).filter
      (fun i => (Finset.univ.image i).card ≤ r) ⊆ Finset.univ.image g := by
    intro i hi
    obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hi
    have h1 : ∀ k, i k < N := fun k => Finset.mem_range.1 (Fintype.mem_piFinset.1 h1 k)
    let k0 : Fin m := ⟨0, hm⟩
    let s := Finset.univ.image i
    have hs : s.card ≤ r := h2
    let e : s ≃ Fin s.card := s.equivFin
    let u : Fin r → Fin N := fun j =>
      if hj : j.1 < s.card then ⟨(e.symm ⟨j.1, hj⟩).1, by
        obtain ⟨k, -, hk⟩ := Finset.mem_image.1 (e.symm ⟨j.1, hj⟩).2
        rw [← hk]; exact h1 k⟩ else ⟨i k0, h1 k0⟩
    let v : Fin m → Fin r := fun k =>
      ⟨(e ⟨i k, Finset.mem_image_of_mem _ (Finset.mem_univ k)⟩).1, lt_of_lt_of_le (e _).2 hs⟩
    refine Finset.mem_image.2 ⟨(u, v), Finset.mem_univ _, ?_⟩
    funext k
    show (u (v k)).1 = i k
    simp only [u, v]
    rw [dif_pos (e _).2]
    simp
  refine (Finset.card_le_card h).trans (Finset.card_image_le.trans (le_of_eq ?_))
  rw [Finset.card_univ, Fintype.card_prod, Fintype.card_fun, Fintype.card_fun, Fintype.card_fin,
    Fintype.card_fin, Fintype.card_fin]

/-- The words which are not of pair type. -/
def unpairedWords (m N : ℕ) : Finset (Fin m → ℕ) :=
  (Fintype.piFinset fun _ : Fin m => Finset.range N).filter
    fun i => ∀ V : Equiv.Perm (Fin m), IsPairPartition V → ¬ HasPattern V i

/-- The words of pattern `V`. -/
def pairedWords (V : Equiv.Perm (Fin m)) (N : ℕ) : Finset (Fin m → ℕ) :=
  (Fintype.piFinset fun _ : Fin m => Finset.range N).filter (HasPattern V)

/-- A sum over all words splits by pair pattern. -/
theorem sum_words_eq (N : ℕ) {M : Type*} [AddCommMonoid M] (W : (Fin m → ℕ) → M) :
    ∑ i ∈ Fintype.piFinset fun _ : Fin m => Finset.range N, W i
      = ∑ V ∈ (Finset.univ : Finset (Equiv.Perm (Fin m))).filter IsPairPartition,
          ∑ i ∈ pairedWords V N, W i + ∑ i ∈ unpairedWords m N, W i := by
  rw [← Finset.sum_filter_add_sum_filter_not _
    (fun i => ∀ V : Equiv.Perm (Fin m), IsPairPartition V → ¬ HasPattern V i), add_comm]
  congr 1
  rw [← Finset.sum_biUnion]
  · refine Finset.sum_congr ?_ fun _ _ => rfl
    ext i
    simp only [Finset.mem_filter, Finset.mem_biUnion, pairedWords, Finset.mem_univ, true_and, not_forall,
      not_not]
    constructor
    · rintro ⟨h, V, hV, hi⟩; exact ⟨V, hV, h, hi⟩
    · rintro ⟨V, hV, h, hi⟩; exact ⟨h, V, hV, hi⟩
  · intro V hV V' _ hne
    refine Finset.disjoint_left.2 fun i hi hi' => hne ?_
    exact HasPattern.unique (Finset.mem_filter.1 hV).2
      (Finset.mem_filter.1 hi).2 (Finset.mem_filter.1 hi').2

/-- The first elements of the pairs of `V`, as a type. -/
abbrev Opener (V : Equiv.Perm (Fin m)) := {w : Fin m // w < V w}

/-- A pair partition of `Fin m` has `m / 2` pairs. -/
theorem two_mul_card_opener {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) :
    m = 2 * Fintype.card (Opener V) := by
  have h := prod_eq_openers (R := ℤ) (V := V) hV fun _ => 2
  rw [Finset.prod_const, Finset.prod_const, Finset.card_univ, Fintype.card_fin] at h
  have h2 : Fintype.card (Opener V) = (openers V).card := Fintype.card_subtype _
  rw [h2]
  have h3 : (2 : ℕ) ^ m = 2 ^ (2 * (openers V).card) := by
    rw [pow_mul]; exact_mod_cast h
  exact Nat.pow_right_injective le_rfl h3

/-- The first element of the pair of `k`. -/
def openerOf {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) (k : Fin m) : Opener V :=
  if h : k < V k then ⟨k, h⟩ else ⟨V k, by
    rw [(hV k).2]; exact lt_of_le_of_ne (not_lt.1 h) (hV k).1⟩

/-- The first element of a pair is its own representative. -/
theorem openerOf_opener {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) (w : Opener V) :
    openerOf hV w.1 = w := by
  unfold openerOf; rw [dif_pos w.2]

/-- Partners have the same representative. -/
theorem openerOf_partner {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) (k : Fin m) :
    openerOf hV (V k) = openerOf hV k := by
  unfold openerOf
  by_cases h : k < V k
  · have h' : ¬ V k < V (V k) := by rw [(hV k).2]; exact lt_asymm h
    rw [dif_pos h, dif_neg h']
    exact Subtype.ext (hV k).2
  · have h' : V k < V (V k) := by
      rw [(hV k).2]; exact lt_of_le_of_ne (not_lt.1 h) (hV k).1
    rw [dif_neg h, dif_pos h']

/-- Two positions have the same representative exactly when they are equal or partners. -/
theorem openerOf_eq_iff {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) (k l : Fin m) :
    openerOf hV l = openerOf hV k ↔ l = k ∨ l = V k := by
  constructor
  · intro e
    have key (k : Fin m) : (openerOf hV k).1 = k ∨ (openerOf hV k).1 = V k := by
      unfold openerOf; split_ifs
      · exact Or.inl rfl
      · exact Or.inr rfl
    have e := congrArg Subtype.val e
    rcases key l with h | h <;> rcases key k with h' | h'
    · exact Or.inl (by rw [← h, ← h', e])
    · exact Or.inr (by rw [← h, ← h', e])
    · refine Or.inr ?_
      rw [← h', ← e, h, (hV l).2]
    · refine Or.inl (V.injective ?_)
      rw [← h, ← h', e]
  · rintro (rfl | rfl)
    · rfl
    · exact openerOf_partner hV k

/-- Words of pattern `V` are injections of the pairs of `V`. -/
theorem sum_pairedWords {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) (N : ℕ)
    {M : Type*} [AddCommMonoid M] (W : (Fin m → ℕ) → M) :
    ∑ i ∈ pairedWords V N, W i = ∑ g ∈ injections (Opener V) N, W fun k => g (openerOf hV k) := by
  symm
  refine Finset.sum_bij (fun g _ k => g (openerOf hV k)) ?_ ?_ ?_ ?_
  · intro g hg
    refine Finset.mem_filter.2 ⟨Fintype.mem_piFinset.2 fun k =>
      Finset.mem_range.2 (mem_injections.1 hg _), fun k l => ?_⟩
    rw [g.injective.eq_iff]
    exact openerOf_eq_iff hV k l
  · intro g _ g' _ h
    ext w
    have := congrFun h w.1
    simpa only [openerOf_opener] using this
  · intro i hi
    obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hi
    have hinj : Function.Injective fun w : Opener V => i w.1 := by
      intro w w' h
      rcases (h2 w'.1 w.1).1 h with e | e
      · exact Subtype.ext e
      · have := w.2
        rw [e, (hV _).2] at this
        exact absurd this (lt_asymm w'.2)
    refine ⟨⟨_, hinj⟩, mem_injections.2 fun w => Finset.mem_range.1 (Fintype.mem_piFinset.1 h1 _), ?_⟩
    funext k
    show i (openerOf hV k).1 = i k
    refine (h2 k _).2 ((openerOf_eq_iff hV k _).1 (openerOf_opener hV _))
  · intro g _; rfl

/-- A product over orderedPair pairs of first elements is a product over edges. -/
theorem prod_openers_eq_prod_edge {R : Type*} [CommRing R] (V : Equiv.Perm (Fin m)) (G : Fin m → Fin m → R) :
    (∏ w ∈ openers V, ∏ w' ∈ openers V, if w < w' then G w w' else 1)
      = ∏ e : Edge (Opener V), G e.1.1.1 e.1.2.1 := by
  have h1 (F : Fin m → R) : ∏ w ∈ openers V, F w = ∏ w : Opener V, F w.1 :=
    Finset.prod_subtype (openers V) (fun w => mem_openers) F
  rw [h1]
  simp only [h1]
  rw [← Fintype.prod_prod_type' fun (w w' : Opener V) => if w.1 < w'.1 then G w.1 w'.1 else 1,
    ← Finset.prod_filter]
  exact Finset.prod_subtype (p := fun e : Opener V × Opener V => e.1 < e.2) _
    (fun e => by simp) fun e => G e.1.1 e.2.1

/-- The mean of the factor of an edge: `1` for disjoint pairs, `q` for a crossing, `t` for a nesting. -/
def edgeMean {R : Type*} [One R] (V : Equiv.Perm (Fin m)) (q t : R) (w w' : Fin m) : R :=
  if V w < w' then 1 else if V w < V w' then q else t

/-- The product of the edge means is `q ^ cross V * t ^ nest V`. -/
theorem prod_edgeMean {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) {R : Type*} [CommRing R] (q t : R) :
    ∏ e : Edge (Opener V), edgeMean V q t e.1.1.1 e.1.2.1 = q ^ cross V * t ^ nest V := by
  rw [← prod_openers_eq_prod_edge V (edgeMean V q t)]
  have h1 : (∏ w ∈ openers V, ∏ w' ∈ openers V, if w < w' then edgeMean V q t w w' else 1)
      = ∏ w, ∏ w', (if w < w' ∧ w' < V w ∧ V w < V w' then q else 1)
        * (if w < w' ∧ w' < V w' ∧ V w' < V w then t else 1) := by
    unfold openers
    rw [Finset.prod_filter]
    refine Finset.prod_congr rfl fun w _ => ?_
    by_cases hw : w < V w
    · rw [if_pos hw, Finset.prod_filter]
      refine Finset.prod_congr rfl fun w' _ => ?_
      by_cases hww : w < w'
      · by_cases hw' : w' < V w'
        · rw [if_pos hw', if_pos hww]
          unfold edgeMean
          rcases lt_trichotomy (V w) w' with h | h | h
          · have a1 : ¬ w' < V w := lt_asymm h
            have a2 : ¬ V w' < V w := lt_asymm (h.trans hw')
            simp [h, a1, a2]
          · rw [← h, (hV w).2] at hw'
            exact absurd hw' (lt_asymm hw)
          · have a1 : ¬ V w < w' := lt_asymm h
            rcases lt_trichotomy (V w) (V w') with d | d | d
            · simp [hww, h, a1, d, lt_asymm d]
            · exact absurd (V.injective d) hww.ne
            · simp [hww, hw', a1, d, lt_asymm d]
        · rw [if_neg hw']
          have b1 : ¬ (w' < V w ∧ V w < V w') := fun h => hw' (h.1.trans h.2)
          simp [b1, hw']
      · simp [hww]
    · rw [if_neg hw]
      refine (Finset.prod_eq_one fun w' _ => ?_).symm
      have b1 : ¬ (w < w' ∧ w' < V w ∧ V w < V w') := fun h => hw (h.1.trans h.2.1)
      have b2 : ¬ (w < w' ∧ w' < V w' ∧ V w' < V w) := fun h =>
        hw (h.1.trans (h.2.1.trans h.2.2))
      rw [if_neg b1, if_neg b2, one_mul]
  rw [h1, ← Fintype.prod_prod_type' fun w w' =>
    (if w < w' ∧ w' < V w ∧ V w < V w' then q else 1)
      * (if w < w' ∧ w' < V w' ∧ V w' < V w then t else 1), Finset.prod_mul_distrib,
    ← Finset.prod_filter, ← Finset.prod_filter, Finset.prod_const, Finset.prod_const]
  rfl

/-- The factor of an edge: `1` for disjoint pairs, `t x` for a crossing, and `t x²` or `t` for a
nesting, according to the order of the labels. -/
def edgeFactor {R : Type*} [CommRing R] (V : Equiv.Perm (Fin m)) (t : R) (e : Edge (Opener V)) (o : Bool) (x : R) : R :=
  if V e.1.1.1 < e.1.2.1 then 1
  else if V e.1.1.1 < V e.1.2.1 then t * x
  else if o then x * (t * x) else t

end PairPatternWords
