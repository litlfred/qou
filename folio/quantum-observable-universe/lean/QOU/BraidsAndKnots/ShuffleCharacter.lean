import MathlibExt.KLR.Shuffle
import MathlibExt.KLR.Degree
import QOU.BraidsAndKnots.CemeteryGroupInduction

/-!
# QOU.BraidsAndKnots.ShuffleCharacter — the recursive shuffle list is the list of shuffles

`CemeteryGroupInduction.shuffle c u v` is a list of pairs (word, degree), defined by recursion. This
file proves that it is the list of the words `(u v) ∘ d⁻¹` with the degrees `-cross c d (u v)`, one
for each shuffle `d`, that is, for each minimal coset representative of `S_m × S_n` in `S_{m+n}`
(`map_shuffles`).

The proof reads a shuffle `d` as the list `d⁻¹ 0, d⁻¹ 1, …` of all places, in which the first `m`
places and the last `n` places stay in order.
-/

namespace QOU.BraidsAndKnots.ShuffleCharacter

open CemeteryGroupInduction MathlibExt.KLR Equiv

section Lists

variable {ι κ : Type*}

theorem wt_map (c : ι → ι → ℤ) (f : κ → ι) (b : κ) (u : List κ) :
    wt c (f b) (u.map f) = wt (fun x y => c (f x) (f y)) b u := by
  simp [wt, List.map_map, Function.comp_def]

/-- The shuffles of two words come from the shuffles of the places of their letters. -/
theorem shuffle_map (c : ι → ι → ℤ) (f : κ → ι) (u v : List κ) :
    shuffle c (u.map f) (v.map f) =
      (shuffle (fun x y => c (f x) (f y)) u v).map fun t => (t.1.map f, t.2) := by
  induction u, v using shuffle.induct with
  | case1 v => simp [shuffle]
  | case2 u hu => cases u with
    | nil => simp [shuffle]
    | cons a u => simp [shuffle]
  | case3 a u b v ih1 ih2 =>
    rw [List.map_cons, List.map_cons, shuffle, shuffle, ← List.map_cons, ← List.map_cons, ih1, ih2]
    simp only [List.map_append, List.map_map]
    congr 1
    refine List.map_congr_left fun t _ => ?_
    simp only [Function.comp_apply, List.map_cons, ← wt_map, List.map_cons]

theorem perm_of_mem_shuffle (c : κ → κ → ℤ) {u v : List κ} {t : List κ × ℤ}
    (ht : t ∈ shuffle c u v) : t.1.Perm (u ++ v) ∧ u.Sublist t.1 ∧ v.Sublist t.1 := by
  induction u, v using shuffle.induct generalizing t with
  | case1 v => simp [shuffle] at ht; subst ht; simp
  | case2 u hu =>
    cases u with
    | nil => simp [shuffle] at ht; subst ht; simp
    | cons a u => simp [shuffle] at ht; subst ht; simp
  | case3 a u b v ih1 ih2 =>
    rw [shuffle, List.mem_append, List.mem_map, List.mem_map] at ht
    rcases ht with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
    · obtain ⟨h1, h2, h3⟩ := ih1 hs
      exact ⟨h1.cons a, h2.cons_cons a, h3.cons a⟩
    · obtain ⟨h1, h2, h3⟩ := ih2 hs
      exact ⟨(h1.cons b).trans List.perm_middle.symm, h2.cons b, h3.cons_cons b⟩

theorem exists_mem_shuffle (c : κ → κ → ℤ) {u v l : List κ} (hn : (u ++ v).Nodup)
    (hl : l.Perm (u ++ v)) (hu : u.Sublist l) (hv : v.Sublist l) :
    ∃ d, (l, d) ∈ shuffle c u v := by
  induction u, v using shuffle.induct generalizing l with
  | case1 v =>
    have h := hv.eq_of_length (by simpa using hl.length_eq.symm)
    exact ⟨0, by simp [shuffle, h]⟩
  | case2 u hu' =>
    have h := hu.eq_of_length (by simpa using hl.length_eq.symm)
    refine ⟨0, ?_⟩
    cases u with
    | nil => simp [shuffle, ← h]
    | cons a u => simp [shuffle, ← h]
  | case3 a u b v ih1 ih2 =>
    cases l with
    | nil => simp at hu
    | cons x l =>
      have hx : x ∈ a :: u ++ b :: v := hl.subset (List.mem_cons_self ..)
      have hln : (x :: l).Nodup := hl.symm.nodup hn
      have hxl := (List.nodup_cons.1 hln).1
      rw [shuffle]
      by_cases hxa : x = a
      · subst hxa
        have hne : b ≠ x := fun h => by
          subst h; exact (List.nodup_append.1 hn).2.2 b (by simp) b (by simp) rfl
        obtain ⟨d, hd⟩ := ih1 (l := l) (List.nodup_cons.1 hn).2 ((List.perm_cons x).1 hl)
          (List.cons_sublist_cons.1 hu) (hv.of_cons_of_ne hne)
        exact ⟨d, List.mem_append.2 (Or.inl (List.mem_map.2 ⟨_, hd, rfl⟩))⟩
      · have hu' : (a :: u).Sublist l := hu.of_cons_of_ne (Ne.symm hxa)
        by_cases hxb : x = b
        · subst hxb
          have hp : (x :: l).Perm (x :: (a :: u ++ v)) := hl.trans List.perm_middle
          obtain ⟨d, hd⟩ := ih2 (l := l)
            (List.nodup_cons.1 (List.perm_middle.nodup_iff.1 hn)).2 ((List.perm_cons x).1 hp)
            hu' (List.cons_sublist_cons.1 hv)
          exact ⟨_, List.mem_append.2 (Or.inr (List.mem_map.2 ⟨_, hd, rfl⟩))⟩
        · have hv' : (b :: v).Sublist l := hv.of_cons_of_ne (Ne.symm hxb)
          rcases List.mem_append.1 hx with h | h
          · exact absurd (hu'.subset h) hxl
          · exact absurd (hv'.subset h) hxl

theorem nodup_shuffle (c : κ → κ → ℤ) {u v : List κ} (hn : (u ++ v).Nodup) :
    ((shuffle c u v).map Prod.fst).Nodup := by
  induction u, v using shuffle.induct with
  | case1 v => simp [shuffle]
  | case2 u hu =>
    cases u with
    | nil => simp [shuffle]
    | cons a u => simp [shuffle]
  | case3 a u b v ih1 ih2 =>
    have h1 := ih1 (List.nodup_cons.1 hn).2
    have h2 := ih2 (List.nodup_cons.1 (List.perm_middle.nodup_iff.1 hn)).2
    have hab : a ≠ b := fun h => (List.nodup_append.1 hn).2.2 a (by simp) b (by simp) h
    rw [shuffle, List.map_append, List.map_map, List.map_map, List.nodup_append]
    refine ⟨?_, ?_, ?_⟩
    · have := h1.map (List.cons_injective (a := a))
      rwa [List.map_map] at this
    · have := h2.map (List.cons_injective (a := b))
      rwa [List.map_map] at this
    · intro x hx y hy hxy
      obtain ⟨s, _, rfl⟩ := List.mem_map.1 hx
      obtain ⟨t, _, rfl⟩ := List.mem_map.1 hy
      exact hab (List.cons.inj hxy).1

variable [LinearOrder κ]

/-- Minus the sum of `c y x` over the pairs `x`, `y` in the list, `x` before `y`, with `y < x`. -/
def listDeg (c : κ → κ → ℤ) : List κ → ℤ
  | [] => 0
  | x :: l => listDeg c l - wt c x (l.filter (· < x))

omit [LinearOrder κ] in
theorem wt_perm (c : κ → κ → ℤ) (b : κ) {l l' : List κ} (h : l.Perm l') : wt c b l = wt c b l' :=
  (h.map _).sum_eq

theorem listDeg_sorted (c : κ → κ → ℤ) {l : List κ} (h : l.Pairwise (· < ·)) :
    listDeg c l = 0 := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [List.pairwise_cons] at h
    rw [listDeg, ih h.2, List.filter_eq_nil_iff.2 fun y hy => by simpa using (h.1 y hy).le]
    simp [wt]

/-- The degrees of the recursion are the sums over the inversions. -/
theorem deg_of_mem_shuffle (c : κ → κ → ℤ) {u v : List κ} (hs : (u ++ v).Pairwise (· < ·))
    {t : List κ × ℤ} (ht : t ∈ shuffle c u v) : t.2 = listDeg c t.1 := by
  induction u, v using shuffle.induct generalizing t with
  | case1 v => simp [shuffle] at ht; subst ht; exact (listDeg_sorted c hs).symm
  | case2 u hu =>
    rw [List.append_nil] at hs
    cases u with
    | nil => simp [shuffle] at ht; subst ht; rfl
    | cons a u => simp [shuffle] at ht; subst ht; exact (listDeg_sorted c hs).symm
  | case3 a u b v ih1 ih2 =>
    rw [shuffle, List.mem_append, List.mem_map, List.mem_map] at ht
    have hs' := List.pairwise_append.1 hs
    rcases ht with ⟨s, hs1, rfl⟩ | ⟨s, hs1, rfl⟩
    · have h1 := (perm_of_mem_shuffle c hs1).1
      have h2 := List.pairwise_cons.1 hs
      change s.2 = listDeg c s.1 - _
      rw [← ih1 h2.2 hs1, List.filter_eq_nil_iff.2 fun y hy => by
        simpa using (h2.1 y (h1.subset hy)).le]
      simp [wt]
    · have h1 := (perm_of_mem_shuffle c hs1).1
      have h3 : (a :: u ++ v).Pairwise (· < ·) :=
        hs.sublist ((List.Sublist.refl _).append (List.sublist_cons_self b v))
      change s.2 - _ = listDeg c s.1 - _
      rw [← ih2 h3 hs1, wt_perm c b (h1.filter _), List.filter_append,
        List.filter_eq_self.2 fun y hy => by simpa using hs'.2.2 y hy b (by simp),
        List.filter_eq_nil_iff.2 fun y hy => by
          simpa using ((List.pairwise_cons.1 hs'.2.1).1 y hy).le, List.append_nil]

/-- The degree of a list, as a sum over pairs of places. -/
theorem listDeg_ofFn (c : κ → κ → ℤ) {N : ℕ} (τ : Fin N → κ) : listDeg c (List.ofFn τ) =
    -∑ i, ∑ j, if i < j ∧ τ j < τ i then c (τ j) (τ i) else 0 := by
  induction N with
  | zero => simp [listDeg]
  | succ N ih =>
    rw [List.ofFn_succ, listDeg, ih, Fin.sum_univ_succ, Fin.sum_univ_succ]
    have h1 : ∀ i : Fin N, (∑ j, if i.succ < j ∧ τ j < τ i.succ then c (τ j) (τ i.succ) else 0) =
        ∑ j : Fin N, if i < j ∧ τ j.succ < τ i.succ then c (τ j.succ) (τ i.succ) else 0 := by
      intro i
      rw [Fin.sum_univ_succ, if_neg (by simp), zero_add]
      simp [Fin.succ_lt_succ_iff]
    have h2 : wt c (τ 0) ((List.ofFn fun i : Fin N => τ i.succ).filter (· < τ 0)) =
        ∑ j : Fin N, if (0 : Fin (N + 1)) < j.succ ∧ τ j.succ < τ 0 then c (τ j.succ) (τ 0) else 0 := by
      have h3 : ∀ l : List κ, wt c (τ 0) (l.filter (· < τ 0)) =
          (l.map fun x => if x < τ 0 then c x (τ 0) else 0).sum := by
        intro l
        induction l with
        | nil => rfl
        | cons x l ih =>
          rw [List.filter_cons, List.map_cons, List.sum_cons, ← ih]
          split_ifs with h h' h' <;> simp_all [wt]
      rw [h3, List.map_ofFn, List.sum_ofFn]
      simp [Fin.succ_pos]
    rw [h2, if_neg (by simp), zero_add]
    simp only [h1]
    ring

end Lists

/-! ## Shuffles as lists -/

variable {m n : ℕ}

theorem listDeg_perm (c : Fin (m + n) → Fin (m + n) → ℤ) (σ : Perm (Fin (m + n))) :
    listDeg c (List.ofFn ⇑σ⁻¹) = -cross c σ id := by
  rw [listDeg_ofFn, cross, ← Finset.sum_product', QOU.Hecke.Inversions.invSet, Finset.sum_filter,
    Finset.univ_product_univ]
  congr 1
  refine Fintype.sum_equiv ((Equiv.prodComm _ _).trans (Equiv.prodCongr σ⁻¹ σ⁻¹)) _ _ ?_
  rintro ⟨i, j⟩
  simp [and_comm]

theorem sublist_ofFn_iff {l : ℕ} {f : Fin l → Fin (m + n)} (σ : Perm (Fin (m + n))) :
    (List.ofFn f).Sublist (List.ofFn ⇑σ⁻¹) ↔ ∀ i j, i < j → σ (f i) < σ (f j) := by
  rw [List.sublist_iff_exists_fin_orderEmbedding_get_eq]
  constructor
  · rintro ⟨φ, hφ⟩ i j hij
    have h1 : ∀ i : Fin l, (σ (f i) : ℕ) = φ (Fin.cast (List.length_ofFn).symm i) := fun i => by
      have h2 := hφ (Fin.cast (List.length_ofFn).symm i)
      simp only [List.get_ofFn, Fin.cast_cast, Fin.cast_eq_self] at h2
      simp only [h2, Perm.inv_def, Equiv.apply_symm_apply, Fin.coe_cast]
    rw [Fin.lt_def, h1, h1]
    exact φ.strictMono (by simpa using hij)
  · intro h
    refine ⟨OrderEmbedding.ofStrictMono (fun i => Fin.cast (List.length_ofFn).symm
      (σ (f (Fin.cast List.length_ofFn i)))) (fun i j hij => ?_), fun i => ?_⟩
    · exact h _ _ (by simpa using hij)
    · (try simp only [List.get_ofFn, OrderEmbedding.coe_ofStrictMono, Fin.cast_cast, Fin.cast_eq_self,
        Perm.inv_def, Equiv.symm_apply_apply])
      exact (σ.symm_apply_apply _).symm

/-- The places `0, …, m + n - 1` are the first `m` and the last `n`. -/
theorem ofFn_append_ofFn : (List.ofFn (Fin.castAdd n : Fin m → Fin (m + n))) ++
    List.ofFn (Fin.natAdd m) = List.ofFn (id : Fin (m + n) → Fin (m + n)) := by
  rw [← List.ofFn_fin_append]
  congr 1
  funext i
  refine Fin.addCases (fun i => ?_) (fun i => ?_) i <;> simp

theorem isShuffle_iff (σ : Perm (Fin (m + n))) : IsShuffle m n σ ↔
    (List.ofFn (Fin.castAdd n : Fin m → Fin (m + n))).Sublist (List.ofFn ⇑σ⁻¹) ∧
      (List.ofFn (Fin.natAdd m : Fin n → Fin (m + n))).Sublist (List.ofFn ⇑σ⁻¹) := by
  rw [sublist_ofFn_iff, sublist_ofFn_iff]; rfl

theorem ofFn_perm (σ : Perm (Fin (m + n))) :
    (List.ofFn ⇑σ⁻¹).Perm (List.ofFn (id : Fin (m + n) → Fin (m + n))) :=
  Equiv.Perm.ofFn_comp_perm σ⁻¹ id

theorem exists_perm_of_list {N : ℕ} {l : List (Fin N)}
    (hl : l.Perm (List.ofFn (id : Fin N → Fin N))) : ∃ σ : Perm (Fin N), l = List.ofFn ⇑σ⁻¹ := by
  have hlen : l.length = N := by simpa using hl.length_eq
  have hn : l.Nodup := hl.symm.nodup (List.nodup_ofFn.2 Function.injective_id)
  let τ : Fin N → Fin N := fun i => l.get (Fin.cast hlen.symm i)
  have hτ : Function.Injective τ := (List.nodup_iff_injective_get.1 hn).comp (Fin.cast_injective _)
  refine ⟨(Equiv.ofBijective τ (Finite.injective_iff_bijective.1 hτ))⁻¹, ?_⟩
  rw [inv_inv]
  refine List.ext_get (by simp [hlen]) fun i h1 h2 => ?_
  simp [τ]

/-- The shuffles of the places: the list of the recursion is the list of all shuffles. -/
theorem map_shuffles_places (c : Fin (m + n) → Fin (m + n) → ℤ) :
    (Finset.univ : Finset (Shuffles m n)).val.map
        (fun d : Shuffles m n => (List.ofFn ⇑d.1⁻¹, -cross c d.1 id)) =
      (shuffle c (List.ofFn (Fin.castAdd n)) (List.ofFn (Fin.natAdd m)) :
        Multiset (List (Fin (m + n)) × ℤ)) := by
  have hs : (List.ofFn (Fin.castAdd n : Fin m → Fin (m + n)) ++
      List.ofFn (Fin.natAdd m)).Pairwise (· < ·) := by
    rw [ofFn_append_ofFn, List.pairwise_ofFn]; exact fun i j h => h
  have hn := hs.imp (S := (· ≠ ·)) fun h => ne_of_lt h
  refine (Multiset.Nodup.ext ?_ ?_).2 fun t => ?_
  · refine Finset.univ.nodup.map fun d d' h => Subtype.ext ?_
    have h1 := List.ofFn_injective (congrArg Prod.fst h)
    exact inv_injective (Equiv.coe_fn_injective h1)
  · exact Multiset.coe_nodup.2 (nodup_shuffle c hn).of_map
  · rw [Multiset.mem_map, Multiset.mem_coe]
    constructor
    · rintro ⟨d, _, rfl⟩
      have h1 := (isShuffle_iff d.1).1 d.2
      obtain ⟨a, ha⟩ := exists_mem_shuffle c hn
        (by rw [ofFn_append_ofFn]; exact ofFn_perm d.1) h1.1 h1.2
      have h2 := deg_of_mem_shuffle c hs ha
      change a = listDeg c (List.ofFn ⇑d.1⁻¹) at h2
      rwa [h2, listDeg_perm] at ha
    · intro ht
      obtain ⟨h1, h2, h3⟩ := perm_of_mem_shuffle c ht
      rw [ofFn_append_ofFn] at h1
      obtain ⟨σ, hσ⟩ := exists_perm_of_list h1
      rw [hσ] at h2 h3
      refine ⟨⟨σ, (isShuffle_iff σ).2 ⟨h2, h3⟩⟩, Finset.mem_univ _, ?_⟩
      have h4 := deg_of_mem_shuffle c hs ht
      rw [hσ, listDeg_perm] at h4
      exact Prod.ext hσ.symm h4.symm

/-- **The recursive shuffle list is the list of shuffles**: `shuffle c u v` has one entry for each
shuffle `d`, with the word `(u v) ∘ d⁻¹` and the degree `-cross c d (u v)`. -/
theorem map_shuffles {ι : Type*} (c : ι → ι → ℤ) (u : Fin m → ι) (v : Fin n → ι) :
    (Finset.univ : Finset (Shuffles m n)).val.map
        (fun d : Shuffles m n => (List.ofFn (Fin.append u v ∘ ⇑d.1⁻¹), -cross c d.1 (Fin.append u v))) =
      (shuffle c (List.ofFn u) (List.ofFn v) : Multiset (List ι × ℤ)) := by
  have hu : List.ofFn u = (List.ofFn (Fin.castAdd n)).map (Fin.append u v) := by
    rw [List.map_ofFn]; congr 1; funext i; simp
  have hv : List.ofFn v = (List.ofFn (Fin.natAdd m)).map (Fin.append u v) := by
    rw [List.map_ofFn]; congr 1; funext i; simp
  rw [hu, hv, shuffle_map, ← Multiset.map_coe, ← map_shuffles_places, Multiset.map_map]
  refine Multiset.map_congr rfl fun d _ => ?_
  simp only [Function.comp_apply, List.map_ofFn]
  rfl

end QOU.BraidsAndKnots.ShuffleCharacter
