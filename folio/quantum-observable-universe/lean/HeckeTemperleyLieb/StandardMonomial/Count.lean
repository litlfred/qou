import HeckeTemperleyLieb.StandardMonomial.Straighten

/-!
# Counting semistandard sequences

The semistandard sequences with the column lengths of a Young diagram `μ` map injectively to the
semistandard tableaux of shape `μ` (`ncard_semistd_le`), and the number of sequences that are standard
below `w` does not depend on the order of the column lengths (`card_std_perm`). Every decreasing list of
positive numbers is the list of the column lengths of a Young diagram (`exists_cols`).
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function Demazure MvPolynomial QOU.Hecke.SymmetricCoxeter

variable {n : ℕ}

/-- The `i`-th element of a set, `0` if there is none. -/
def nth (C : Finset (Fin (n + 1))) (i : ℕ) : ℕ :=
  if h : i < C.card then (C.orderEmbOfFin rfl ⟨i, h⟩ : Fin (n + 1)) else 0

theorem nth_lt (C : Finset (Fin (n + 1))) (i : ℕ) : nth C i < n + 1 := by
  unfold nth; split_ifs
  · exact Fin.isLt _
  · exact Nat.succ_pos n

theorem nth_strict (C : Finset (Fin (n + 1))) {i j : ℕ} (h : i < j) (hj : j < C.card) :
    nth C i < nth C j := by
  rw [nth, nth, dif_pos (h.trans hj), dif_pos hj]
  exact (C.orderEmbOfFin rfl).strictMono (Fin.mk_lt_mk.2 h)

theorem cnt_eq (C : Finset (Fin (n + 1))) (m : ℕ) :
    cnt C m = (Finset.univ.filter fun a => (C.orderEmbOfFin rfl a : ℕ) < m).card := by
  have h := cnt_image (C.orderEmbOfFin rfl).injective m
  rwa [image_orderEmb] at h

theorem nth_le_of_below {C D : Finset (Fin (n + 1))} (h : Below C D) {i : ℕ} (hC : i < C.card)
    (hD : i < D.card) : nth C i ≤ nth D i := by
  by_contra hlt
  have h1 := h (nth D i + 1)
  rw [cnt_eq, cnt_eq] at h1
  have h2 : (Finset.univ.filter fun a : Fin C.card => (C.orderEmbOfFin rfl a : ℕ) < nth D i + 1).card ≤
      i := by
    refine (Finset.card_le_card (t := Finset.Iio ⟨i, hC⟩) fun a ha => ?_).trans (by simp)
    rw [Finset.mem_Iio]
    by_contra hai
    have h3 := (C.orderEmbOfFin rfl).monotone (not_lt.1 hai)
    have h4 := (Finset.mem_filter.1 ha).2
    rw [nth, dif_pos hC] at hlt
    have h5 := Fin.le_def.1 h3
    omega
  have h3 : i + 1 ≤
      (Finset.univ.filter fun a : Fin D.card => (D.orderEmbOfFin rfl a : ℕ) < nth D i + 1).card := by
    refine (by simp : i + 1 ≤ (Finset.Iic (⟨i, hD⟩ : Fin D.card)).card).trans (Finset.card_le_card fun a ha => ?_)
    refine Finset.mem_filter.2 ⟨Finset.mem_univ _, Nat.lt_succ_of_le ?_⟩
    rw [nth, dif_pos hD]
    exact (D.orderEmbOfFin rfl).monotone (Finset.mem_Iic.1 ha)
  omega

theorem eq_of_nth {C D : Finset (Fin (n + 1))} (hc : C.card = D.card)
    (h : ∀ i < C.card, nth C i = nth D i) : C = D := by
  rw [← image_orderEmb (rfl : D.card = _), ← image_orderEmb hc]
  congr 1
  funext a
  have ha : (a : ℕ) < C.card := by rw [hc]; exact a.2
  have h1 := h a ha
  rw [nth, nth, dif_pos ha, dif_pos a.2] at h1
  exact ((Finset.orderEmbOfFin_eq_orderEmbOfFin_iff (h := hc) (h' := rfl) (j := ⟨a, ha⟩)).2 rfl).trans (Fin.ext h1)

instance : IsTrans (Finset (Fin (n + 1))) Below := ⟨fun _ _ _ => Below.trans⟩

theorem length_cols (μ : YoungDiagram) : (cols μ).length = μ.rowLen 0 := by simp [cols]

section Tableau

variable {μ : YoungDiagram} {T : List (Finset (Fin (n + 1)))}

theorem Semistd.length (hT : Semistd (cols μ) T) : T.length = μ.rowLen 0 := by
  rw [← length_cols, ← (hT.1 : _ = _), List.length_map]

theorem Semistd.card_getD (hT : Semistd (cols μ) T) {j : ℕ} (hj : j < μ.rowLen 0) :
    (T.getD j ∅).card = μ.colLen j := by
  have h1 : j < T.length := hT.length ▸ hj
  have h2 : (T.map Finset.card)[j]'(by simpa using h1) = (cols μ)[j]'(by simpa [length_cols] using hj)  :=
    List.getElem_of_eq hT.1 _
  rw [List.getD_eq_getElem _ _ h1]
  simpa [cols] using h2

theorem lt_rowLen {i j : ℕ} (h : (i, j) ∈ μ) : j < μ.rowLen 0 :=
  YoungDiagram.mem_iff_lt_rowLen.1 (μ.up_left_mem (Nat.zero_le _) le_rfl h)

theorem Semistd.lt_card (hT : Semistd (cols μ) T) {i j : ℕ} (h : (i, j) ∈ μ) :
    i < (T.getD j ∅).card := by
  rw [hT.card_getD (lt_rowLen h)]; exact YoungDiagram.mem_iff_lt_colLen.1 h

/-- The tableau whose columns are the sets of a semistandard sequence. -/
def toTableau (hT : Semistd (cols μ) T) : SemistandardYoungTableau μ where
  entry i j := if (i, j) ∈ μ then nth (T.getD j ∅) i else 0
  row_weak' {i j1 j2} hj h := by
    have h1 : (i, j1) ∈ μ := μ.up_left_mem le_rfl hj.le h
    rw [if_pos h, if_pos h1]
    refine nth_le_of_below ?_ (hT.lt_card h1) (hT.lt_card h)
    have hl1 : j1 < T.length := hT.length ▸ lt_rowLen h1
    have hl2 : j2 < T.length := hT.length ▸ lt_rowLen h
    rw [List.getD_eq_getElem _ _ hl1, List.getD_eq_getElem _ _ hl2]
    exact List.pairwise_iff_getElem.1 (List.isChain_iff_pairwise.1 hT.2) _ _ _ _ hj
  col_strict' {i1 i2 j} hi h := by
    have h1 : (i1, j) ∈ μ := μ.up_left_mem hi.le le_rfl h
    rw [if_pos h, if_pos h1]
    exact nth_strict _ hi (hT.lt_card h)
  zeros' h := if_neg h

theorem toTableau_apply (hT : Semistd (cols μ) T) {i j : ℕ} (h : (i, j) ∈ μ) :
    toTableau hT i j = nth (T.getD j ∅) i := if_pos h

end Tableau

theorem finite_semistd (n : ℕ) (ks : List ℕ) : {T : List (Finset (Fin (n + 1))) | Semistd ks T}.Finite :=
  (seqs n ks.length).finite_toSet.subset fun T hT => mem_seqs.2 (by
    rw [← (hT.1 : _ = _), List.length_map])

theorem ncard_semistd_le (n : ℕ) (μ : YoungDiagram) :
    {T : List (Finset (Fin (n + 1))) | Semistd (cols μ) T}.ncard ≤ (tableaux μ (n + 1)).card := by
  rw [← Set.ncard_coe_finset, ← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq]
  refine Nat.card_le_card_of_injective (fun T => ⟨toTableau T.2, mem_tableaux.2 fun i j h => by
    rw [toTableau_apply _ h]; exact nth_lt _ _⟩) fun T T' h => ?_
  have h0 : toTableau T.2 = toTableau T'.2 := congrArg Subtype.val h
  apply Subtype.ext
  refine List.ext_getElem ((Semistd.length T.2).trans (Semistd.length T'.2).symm) fun j h1 h2 => ?_
  have hj : j < μ.rowLen 0 := Semistd.length T.2 ▸ h1
  have c1 := Semistd.card_getD T.2 hj
  have c2 := Semistd.card_getD T'.2 hj
  rw [← List.getD_eq_getElem _ ∅ h1, ← List.getD_eq_getElem _ ∅ h2]
  refine eq_of_nth (c1.trans c2.symm) fun i hi => ?_
  have hm : (i, j) ∈ μ := YoungDiagram.mem_iff_lt_colLen.2 (c1 ▸ hi)
  rw [← toTableau_apply T.2 hm, h0, toTableau_apply T'.2 hm]

theorem aeval_one_colMon (C : Finset (Fin (n + 1))) :
    aeval (fun _ => (1 : ℤ)) (colMon C) = 1 := by simp [colMon]

theorem card_std (w : Perm (Fin (n + 1))) (ks : List ℕ) : ((std w ks).card : ℤ) =
    aeval (fun _ => (1 : ℤ)) (demPerm w (ks.map fun k => colMon (col 1 k)).prod) := by
  rw [demPerm_prod_colMon, map_sum, Finset.sum_congr rfl fun T _ => ?_, Finset.sum_const,
    nsmul_eq_mul, mul_one]
  rw [map_list_prod, List.map_map]
  exact List.prod_eq_one fun x hx => by
    obtain ⟨C, -, rfl⟩ := List.mem_map.1 hx
    exact aeval_one_colMon C

theorem card_std_perm (w : Perm (Fin (n + 1))) {ks ks' : List ℕ} (h : ks.Perm ks') :
    (std w ks).card = (std w ks').card := by
  have := card_std w ks
  rw [(h.map _).prod_eq, ← card_std] at this
  exact_mod_cast this

/-- The number of standard sequences below the longest permutation. -/
theorem card_std_longest (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n + 1) :
    (std (longest n) (cols μ)).card = (tableaux μ (n + 1)).card :=
  (demazure_share.{0, 0} (R := ℤ) μ hμ).2.2.2.2.2.2

theorem exists_cols {ks : List ℕ} (hs : ks.Pairwise (· ≥ ·)) (hp : ∀ k ∈ ks, 0 < k) :
    ∃ μ : YoungDiagram, cols μ = ks := by
  refine ⟨(YoungDiagram.ofRowLens ks hs.sortedGE).transpose, ?_⟩
  have h := YoungDiagram.rowLens_ofRowLens_eq_self (hw := hs.sortedGE) hp
  conv_rhs => rw [← h]
  rw [cols, YoungDiagram.rowLens, YoungDiagram.rowLen_transpose]
  exact List.map_congr_left fun j _ => YoungDiagram.colLen_transpose _ j

end StandardMonomial
