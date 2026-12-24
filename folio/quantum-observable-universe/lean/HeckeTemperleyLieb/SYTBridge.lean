import HeckeTemperleyLieb.SigmaOneTrace
import HeckeTemperleyLieb.SeminormalCharacterConnector

/-!
# The two models of standard Young tableaux agree, and so do their same-row counts

`SeminormalGeneral.SYT μ n` models a standard tableau as a filling `Fin n → μ.cells` that is
onto and order-compatible; `QOU.Mathlib.StandardYoungTableau μ` models it as a semistandard
tableau whose entries on the cells are a bijection onto `{1, …, |μ|}`. For `|μ| = m + 2` the
maps `T ↦ (cell c ↦ 1 + the index of c)` and `S ↦ (k ↦ the cell holding k + 1)` are mutually
inverse, and they match "the first two entries share a row" on both sides. Hence the count
`SigmaOneTrace.rowCount μ m` in the trace `tr σ₁ = r q − k q⁻¹` is the count
`(SeminormalCharacterConnector.rowClass μ).card` that `ClambdaColumn` evaluates
(`1, 3, 8, 10` for `[2,1], [3,1,1], [3,2,1], [4,1,1,1]`).

Pure combinatorics over `ℕ`; no ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SYTBridge

open QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.BraidKnot.SeminormalCharacterConnector

variable {μ : YoungDiagram} {m : ℕ}

/-- The index of a cell in a standard filling. -/
noncomputable def idx (T : SYT μ (m + 2)) (c : μ.cells) : Fin (m + 2) :=
  (Equiv.ofBijective T.1 T.2.bijective).symm c

theorem apply_idx (T : SYT μ (m + 2)) (c : μ.cells) : T.1 (idx T c) = c :=
  (Equiv.ofBijective T.1 T.2.bijective).apply_symm_apply c

theorem idx_apply (T : SYT μ (m + 2)) (k : Fin (m + 2)) : idx T (T.1 k) = k :=
  (Equiv.ofBijective T.1 T.2.bijective).symm_apply_apply k

/-- The entry of the cell `(i, j)`: `1 +` its index, and `0` off the diagram. -/
noncomputable def ent (T : SYT μ (m + 2)) (i j : ℕ) : ℕ :=
  if h : (i, j) ∈ μ.cells then (idx T ⟨(i, j), h⟩ : ℕ) + 1 else 0

theorem idx_le (T : SYT μ (m + 2)) {c d : μ.cells} (h1 : c.1.1 ≤ d.1.1) (h2 : c.1.2 ≤ d.1.2) :
    idx T c ≤ idx T d :=
  T.2.2 _ _ (by rw [apply_idx, apply_idx]; exact h1) (by rw [apply_idx, apply_idx]; exact h2)

theorem idx_ne (T : SYT μ (m + 2)) {c d : μ.cells} (h : c ≠ d) : idx T c ≠ idx T d := by
  intro e; apply h; rw [← apply_idx T c, ← apply_idx T d, e]

/-- The semistandard tableau of a standard filling. -/
noncomputable def toSsyt (T : SYT μ (m + 2)) : SemistandardYoungTableau μ where
  entry := ent T
  row_weak' {i j1 j2} hlt hcell := by
    have hc2 : (i, j2) ∈ μ.cells := (YoungDiagram.mem_cells _).mpr hcell
    have hc1 : (i, j1) ∈ μ.cells := μ.up_left_mem le_rfl hlt.le hc2
    simp only [ent, dif_pos hc1, dif_pos hc2]
    have := idx_le T (c := ⟨_, hc1⟩) (d := ⟨_, hc2⟩) le_rfl hlt.le
    exact Nat.succ_le_succ this
  col_strict' {i1 i2 j} hlt hcell := by
    have hc2 : (i2, j) ∈ μ.cells := (YoungDiagram.mem_cells _).mpr hcell
    have hc1 : (i1, j) ∈ μ.cells := μ.up_left_mem hlt.le le_rfl hc2
    simp only [ent, dif_pos hc1, dif_pos hc2]
    have hle := idx_le T (c := ⟨_, hc1⟩) (d := ⟨_, hc2⟩) hlt.le le_rfl
    have hne := idx_ne T (c := ⟨_, hc1⟩) (d := ⟨_, hc2⟩)
      (by intro h; have := congrArg (fun x : μ.cells => x.1.1) h; simp at this; omega)
    have : idx T ⟨_, hc1⟩ < idx T ⟨_, hc2⟩ := lt_of_le_of_ne hle hne
    exact Nat.succ_lt_succ this
  zeros' {i j} h := by
    simp only [ent]
    rw [dif_neg (by rw [YoungDiagram.mem_cells]; exact h)]

theorem ent_cell (T : SYT μ (m + 2)) (k : Fin (m + 2)) :
    ent T (T.1 k).1.1 (T.1 k).1.2 = (k : ℕ) + 1 := by
  simp only [ent, dif_pos (T.1 k).2]
  rw [show (⟨((T.1 k).1.1, (T.1 k).1.2), (T.1 k).2⟩ : μ.cells) = T.1 k from rfl, idx_apply]

/-- The standard tableau of a standard filling (`|μ| = m + 2`). -/
noncomputable def toStd (hc : μ.cells.card = m + 2) (T : SYT μ (m + 2)) :
    StandardYoungTableau μ where
  toSsyt := toSsyt T
  bijOn := by
    refine ⟨fun c hcell => ?_, fun c h1 d h2 e => ?_, fun v hv => ?_⟩
    · have hcell' : (c.1, c.2) ∈ μ.cells := hcell
      show ent T c.1 c.2 ∈ _
      simp only [ent, dif_pos hcell', Set.mem_Icc]
      have := (idx T ⟨_, hcell'⟩).2
      omega
    · have h1' : (c.1, c.2) ∈ μ.cells := h1
      have h2' : (d.1, d.2) ∈ μ.cells := h2
      change ent T c.1 c.2 = ent T d.1 d.2 at e
      simp only [ent, dif_pos h1', dif_pos h2'] at e
      have : idx T ⟨_, h1'⟩ = idx T ⟨_, h2'⟩ := Fin.ext (by omega)
      have := congrArg Subtype.val ((Equiv.ofBijective T.1 T.2.bijective).symm.injective this)
      exact this
    · obtain ⟨hv1, hv2⟩ := hv
      let k : Fin (m + 2) := ⟨v - 1, by omega⟩
      refine ⟨(T.1 k).1, Finset.mem_coe.mpr (T.1 k).2, ?_⟩
      show ent T (T.1 k).1.1 (T.1 k).1.2 = v
      rw [ent_cell]; simp [k]; omega

theorem toStd_entry_cell (hc : μ.cells.card = m + 2) (T : SYT μ (m + 2)) (k : Fin (m + 2)) :
    (toStd hc T).entry (T.1 k).1.1 (T.1 k).1.2 = (k : ℕ) + 1 :=
  ent_cell T k

theorem cellOf_toStd (hc : μ.cells.card = m + 2) (T : SYT μ (m + 2)) (k : Fin (m + 2)) :
    cellOf (toStd hc T) ((k : ℕ) + 1) = (T.1 k).1 :=
  cellOf_eq_of_entry _ (T.1 k).2 (toStd_entry_cell hc T k)

/-! ## The inverse map -/

/-- Entries are monotone in the product order on cells. -/
theorem entry_mono (S : StandardYoungTableau μ) {a b : ℕ × ℕ} (hb : b ∈ μ.cells)
    (h1 : a.1 ≤ b.1) (h2 : a.2 ≤ b.2) : S.entry a.1 a.2 ≤ S.entry b.1 b.2 := by
  have hb' : (b.1, b.2) ∈ μ := (YoungDiagram.mem_cells _).mp hb
  have hm : (a.1, b.2) ∈ μ := μ.up_left_mem h1 le_rfl hb'
  have r : S.entry a.1 a.2 ≤ S.entry a.1 b.2 := by
    rcases h2.lt_or_eq with h | h
    · exact S.toSsyt.row_weak h hm
    · rw [h]
  have c : S.entry a.1 b.2 ≤ S.entry b.1 b.2 := by
    rcases h1.lt_or_eq with h | h
    · exact (S.toSsyt.col_strict h hb').le
    · rw [h]
  exact r.trans c

theorem mem_range (hc : μ.cells.card = m + 2) (k : Fin (m + 2)) :
    (k : ℕ) + 1 ∈ Set.Icc 1 μ.cells.card := by
  rw [hc]; exact ⟨by omega, by omega⟩

/-- The filling of a standard tableau: `k ↦` the cell holding `k + 1`. -/
noncomputable def fill (hc : μ.cells.card = m + 2) (S : StandardYoungTableau μ) :
    Filling μ (m + 2) :=
  fun k => ⟨cellOf S ((k : ℕ) + 1), (cellOf_spec S (exists_cell_entry S (mem_range hc k))).1⟩

theorem entry_fill (hc : μ.cells.card = m + 2) (S : StandardYoungTableau μ) (k : Fin (m + 2)) :
    S.entry (fill hc S k).1.1 (fill hc S k).1.2 = (k : ℕ) + 1 :=
  (cellOf_spec S (exists_cell_entry S (mem_range hc k))).2

theorem isStd_fill (hc : μ.cells.card = m + 2) (S : StandardYoungTableau μ) :
    IsStd μ (m + 2) (fill hc S) := by
  refine ⟨fun c => ?_, fun k l h1 h2 => ?_⟩
  · have hv := S.bijOn.mapsTo (Finset.mem_coe.mpr c.2)
    obtain ⟨hv1, hv2⟩ := hv
    change 1 ≤ S.entry c.1.1 c.1.2 at hv1
    change S.entry c.1.1 c.1.2 ≤ μ.cells.card at hv2
    rw [hc] at hv2
    refine ⟨⟨S.entry c.1.1 c.1.2 - 1, by omega⟩, Subtype.ext ?_⟩
    show cellOf S _ = c.1
    exact cellOf_eq_of_entry S c.2 (by simp only; omega)
  · have := entry_mono S (fill hc S l).2 h1 h2
    rw [entry_fill, entry_fill] at this
    exact Fin.le_iff_val_le_val.mpr (by omega)

/-- The standard filling of a standard tableau. -/
noncomputable def ofStd (hc : μ.cells.card = m + 2) (S : StandardYoungTableau μ) :
    SYT μ (m + 2) :=
  ⟨fill hc S, isStd_fill hc S⟩

theorem ofStd_toStd (hc : μ.cells.card = m + 2) (T : SYT μ (m + 2)) :
    ofStd hc (toStd hc T) = T := by
  apply Subtype.ext; funext k
  exact Subtype.ext (cellOf_toStd hc T k)

theorem toStd_ofStd (hc : μ.cells.card = m + 2) (S : StandardYoungTableau μ) :
    toStd hc (ofStd hc S) = S := by
  apply StandardYoungTableau.encode_injective
  funext c
  apply Fin.ext
  obtain ⟨hv1, hv2⟩ := S.bijOn.mapsTo (Finset.mem_coe.mpr c.2)
  change 1 ≤ S.entry c.1.1 c.1.2 at hv1
  change S.entry c.1.1 c.1.2 ≤ μ.cells.card at hv2
  rw [hc] at hv2
  let k : Fin (m + 2) := ⟨S.entry c.1.1 c.1.2 - 1, by omega⟩
  have hk : (ofStd hc S).1 k = c := Subtype.ext
    (cellOf_eq_of_entry S c.2 (by simp only [k]; omega))
  have := toStd_entry_cell hc (ofStd hc S) k
  rw [hk] at this
  simp only [StandardYoungTableau.encode, StandardYoungTableau.entry] at this ⊢
  rw [show (toStd hc (ofStd hc S)).toSsyt.entry c.1.1 c.1.2 = (k : ℕ) + 1 from this]
  have he : S.toSsyt.entry c.1.1 c.1.2 = S.entry c.1.1 c.1.2 := rfl
  simp only [k]; omega

/-! ## Same row -/

theorem cell_zero (T : SYT μ (m + 2)) : (T.1 0).1 = (0, 0) := by
  have h := SigmaOneTrace.first_le T.2
  have h00 : ((0 : ℕ), (0 : ℕ)) ∈ μ.cells :=
    μ.up_left_mem (Nat.zero_le _) (Nat.zero_le _) (T.1 0).2
  obtain ⟨k, hk⟩ := T.2.1 ⟨(0, 0), h00⟩
  have := h k
  rw [hk] at this
  exact Prod.ext (by simp at this; omega) (by simp at this; omega)

theorem rho_eq_one_iff (hc : μ.cells.card = m + 2) (T : SYT μ (m + 2)) :
    rho T.1 0 1 = 1 ↔ sameRow12 (toStd hc T) := by
  have hn : 2 ≤ μ.cells.card := by omega
  have h1 := cellOf_toStd hc T 0
  have h2 := cellOf_toStd hc T 1
  simp only [Fin.val_zero, Fin.val_one, zero_add] at h1 h2
  have hz := cellOf_two_coord_zero (toStd hc T) hn
  have hne : (T.1 1).1 ≠ (0, 0) := by
    intro h
    have := T.2.injective (Subtype.ext (h.trans (cell_zero T).symm))
    exact absurd (congrArg Fin.val this) (by simp)
  have hr := SigmaOneTrace.rho_zero_one T
  unfold sameRow12
  rw [h1, h2, cell_zero T] at *
  simp only [rho, cell_zero T, cont] at hr ⊢
  rw [h2] at hz
  rcases hz with hz | hz
  · have : (T.1 1).1.2 ≠ 0 := fun h => hne (Prod.ext hz h)
    constructor
    · intro _; exact hz.symm
    · intro _; rw [hz]; simp only [Nat.cast_zero, sub_zero] at hr ⊢; omega
  · have : (T.1 1).1.1 ≠ 0 := fun h => hne (Prod.ext h hz)
    constructor
    · intro h; rw [hz] at h; simp at h; omega
    · intro h; exact absurd h.symm this

/-- **The same-row counts agree**: `rowCount μ m = #rowClass μ` when `|μ| = m + 2`. -/
theorem rowCount_eq_card_rowClass (hc : μ.cells.card = m + 2) :
    SigmaOneTrace.rowCount μ m = (rowClass μ).card := by
  unfold SigmaOneTrace.rowCount rowClass
  refine Finset.card_nbij' (toStd hc) (ofStd hc) ?_ ?_ (fun T _ => ofStd_toStd hc T)
    (fun S _ => toStd_ofStd hc S)
  · intro T hT
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hT ⊢
    exact (rho_eq_one_iff hc T).mp hT
  · intro S hS
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hS ⊢
    rw [rho_eq_one_iff hc, toStd_ofStd]; exact hS

/-- **The tabulated self-conjugate values enter the trace**: for a self-conjugate shape with
`|μ| = m + 2`, `tr σ₁ = #rowClass(μ) · (q − q⁻¹)`, the count that `ClambdaColumn` evaluates. -/
theorem trace_sigmaOne_rowClass {R : Type*} [CommRing R] (D : SeminormalData R)
    (hsc : μ.transpose = μ) (hc : μ.cells.card = m + 2) :
    LinearMap.trace R _ (SigmaOneTrace.sigmaOne (μ := μ) (m := m) D) =
      ((rowClass μ).card : R) * (D.q - D.qi) := by
  rw [(SigmaOneTrace.trace_sigmaOne_selfConj D hsc).1, rowCount_eq_card_rowClass hc]

end QOU.SchurWeyl.SYTBridge
