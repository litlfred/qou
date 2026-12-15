import QOU.BraidsAndKnots.SeminormalCharacter
import BraidKnotOctonion.ClambdaColumn

/-!
# Counting the tableaux of the seminormal module, and the self-conjugate column

The seminormal module of `SeminormalGeneral` has as basis the standard tableaux
`SYT μ n` (bijective fillings `Fin n → cells`). The hook-length count of the corpus is
stated for `QOU.Mathlib.StandardYoungTableau μ` (entry maps `cells → {1, …, |μ|}`). The two
are the same tableaux read in opposite directions:

* `toMathlib` — reading off the entry of each cell, `entry c = p⁻¹(c) + 1`;
* `toMathlib_bijective` — this is a bijection, so `#SYT μ |μ|` is the hook-length count
  (`card_syt_eq`).

With `trace_gen_selfConj` this gives the self-conjugate column of the character table:
`χ_λ(σ₁) = c_λ·h` with `c_λ = 1, 3, 8, 10` for `[2,1], [3,1,1], [3,2,1], [4,1,1,1]`
(`chi_selfConj_column`).
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SeminormalCharacter

open QOU.BraidKnot.SeminormalGeneral QOU.Mathlib

variable {μ : YoungDiagram}

/-- The filling as an equivalence `Fin n ≃ cells`. -/
noncomputable def fillEquiv {n : ℕ} (T : SYT μ n) : Fin n ≃ μ.cells :=
  Equiv.ofBijective T.1 T.2.bijective

theorem fillEquiv_apply {n : ℕ} (T : SYT μ n) (k : Fin n) : fillEquiv T k = T.1 k := rfl

/-- The entry `p⁻¹(c) + 1` of a cell. -/
noncomputable def entryOf {n : ℕ} (T : SYT μ n) (i j : ℕ) : ℕ :=
  if h : (i, j) ∈ μ then ((fillEquiv T).symm ⟨(i, j), (YoungDiagram.mem_cells _).2 h⟩ : ℕ) + 1
  else 0

/-- Componentwise-ordered cells carry ordered entries. -/
theorem symm_le {n : ℕ} (T : SYT μ n) (c d : μ.cells) (h1 : c.1.1 ≤ d.1.1)
    (h2 : c.1.2 ≤ d.1.2) : (fillEquiv T).symm c ≤ (fillEquiv T).symm d := by
  apply T.2.2
  · rw [← fillEquiv_apply, Equiv.apply_symm_apply, ← fillEquiv_apply, Equiv.apply_symm_apply]
    exact h1
  · rw [← fillEquiv_apply, Equiv.apply_symm_apply, ← fillEquiv_apply, Equiv.apply_symm_apply]
    exact h2

/-- The semistandard tableau read off a seminormal basis tableau. -/
noncomputable def toSsyt {n : ℕ} (T : SYT μ n) : SemistandardYoungTableau μ where
  entry := entryOf T
  row_weak' := by
    intro i j1 j2 hj h2
    have h1 : (i, j1) ∈ μ := μ.up_left_mem le_rfl hj.le h2
    simp only [entryOf, dif_pos h1, dif_pos h2]
    have := symm_le T ⟨(i, j1), (YoungDiagram.mem_cells _).2 h1⟩
      ⟨(i, j2), (YoungDiagram.mem_cells _).2 h2⟩ le_rfl hj.le
    rw [Fin.le_iff_val_le_val] at this; omega
  col_strict' := by
    intro i1 i2 j hi h2
    have h1 : (i1, j) ∈ μ := μ.up_left_mem hi.le le_rfl h2
    simp only [entryOf, dif_pos h1, dif_pos h2]
    have hle := symm_le T ⟨(i1, j), (YoungDiagram.mem_cells _).2 h1⟩
      ⟨(i2, j), (YoungDiagram.mem_cells _).2 h2⟩ hi.le le_rfl
    have hne : (fillEquiv T).symm ⟨(i1, j), (YoungDiagram.mem_cells _).2 h1⟩ ≠
        (fillEquiv T).symm ⟨(i2, j), (YoungDiagram.mem_cells _).2 h2⟩ := by
      intro he
      have := congrArg (fun c : μ.cells => c.1.1) ((fillEquiv T).symm.injective he)
      simp only at this; omega
    have hlt : (fillEquiv T).symm ⟨(i1, j), (YoungDiagram.mem_cells _).2 h1⟩ <
        (fillEquiv T).symm ⟨(i2, j), (YoungDiagram.mem_cells _).2 h2⟩ := lt_of_le_of_ne hle hne
    rw [Fin.lt_iff_val_lt_val] at hlt; omega
  zeros' := by
    intro i j h; simp only [entryOf, dif_neg h]

theorem entryOf_cell {n : ℕ} (T : SYT μ n) (k : Fin n) :
    entryOf T (T.1 k).1.1 (T.1 k).1.2 = (k : ℕ) + 1 := by
  have hm : ((T.1 k).1.1, (T.1 k).1.2) ∈ μ := (YoungDiagram.mem_cells _).1 (T.1 k).2
  simp only [entryOf, dif_pos hm]
  have : (⟨((T.1 k).1.1, (T.1 k).1.2), (YoungDiagram.mem_cells _).2 hm⟩ : μ.cells) =
      fillEquiv T k := Subtype.ext rfl
  rw [this, Equiv.symm_apply_apply]

/-- **From seminormal basis tableaux to standard Young tableaux** (`n = |μ|`). -/
noncomputable def toMathlib (T : SYT μ μ.cells.card) : StandardYoungTableau μ where
  toSsyt := toSsyt T
  bijOn := by
    refine ⟨?_, ?_, ?_⟩
    · intro c hc
      have hm : (c.1, c.2) ∈ μ := (YoungDiagram.mem_cells _).1 (by simpa using hc)
      show entryOf T c.1 c.2 ∈ _
      simp only [entryOf, dif_pos hm, Set.mem_Icc]
      constructor
      · omega
      · have := ((fillEquiv T).symm ⟨(c.1, c.2), (YoungDiagram.mem_cells _).2 hm⟩).2; omega
    · intro c hc d hd he
      have hmc : (c.1, c.2) ∈ μ := (YoungDiagram.mem_cells _).1 (by simpa using hc)
      have hmd : (d.1, d.2) ∈ μ := (YoungDiagram.mem_cells _).1 (by simpa using hd)
      change entryOf T c.1 c.2 = entryOf T d.1 d.2 at he
      simp only [entryOf, dif_pos hmc, dif_pos hmd, add_left_inj] at he
      have := (fillEquiv T).symm.injective (Fin.ext he)
      have := congrArg Subtype.val this
      simpa using this
    · intro m hm
      rw [Set.mem_Icc] at hm
      let k : Fin μ.cells.card := ⟨m - 1, by omega⟩
      refine ⟨(T.1 k).1, by simp, ?_⟩
      show entryOf T (T.1 k).1.1 (T.1 k).1.2 = m
      rw [entryOf_cell]; simp only [k]; omega

theorem toMathlib_injective : Function.Injective (toMathlib (μ := μ)) := by
  intro T T' h
  apply Subtype.ext
  funext k
  have h1 := congrArg (fun S : StandardYoungTableau μ => S.toSsyt.entry (T.1 k).1.1 (T.1 k).1.2) h
  change entryOf T _ _ = entryOf T' _ _ at h1
  rw [entryOf_cell] at h1
  have hm : ((T.1 k).1.1, (T.1 k).1.2) ∈ μ := (YoungDiagram.mem_cells _).1 (T.1 k).2
  simp only [entryOf, dif_pos hm, add_left_inj] at h1
  have h2 : (fillEquiv T').symm ⟨((T.1 k).1.1, (T.1 k).1.2), (YoungDiagram.mem_cells _).2 hm⟩
      = k := Fin.ext h1.symm
  have h3 := congrArg (fillEquiv T') h2
  rw [Equiv.apply_symm_apply, fillEquiv_apply] at h3
  have h4 := congrArg Subtype.val h3
  apply Subtype.ext; rw [h4]

/-- SSYT entries are monotone in both coordinates. -/
theorem entry_mono (S : StandardYoungTableau μ) {c d : ℕ × ℕ} (hd : d ∈ μ)
    (h1 : c.1 ≤ d.1) (h2 : c.2 ≤ d.2) : S.toSsyt.entry c.1 c.2 ≤ S.toSsyt.entry d.1 d.2 := by
  have hm : (c.1, d.2) ∈ μ := μ.up_left_mem h1 le_rfl hd
  have e1 : S.toSsyt.entry c.1 c.2 ≤ S.toSsyt.entry c.1 d.2 := by
    rcases h2.lt_or_eq with h | h
    · exact S.toSsyt.row_weak' h hm
    · rw [h]
  have e2 : S.toSsyt.entry c.1 d.2 ≤ S.toSsyt.entry d.1 d.2 := by
    rcases h1.lt_or_eq with h | h
    · exact (S.toSsyt.col_strict' h hd).le
    · rw [h]
  exact e1.trans e2

theorem toMathlib_surjective : Function.Surjective (toMathlib (μ := μ)) := by
  intro S
  let E := S.bijOn.equiv
  have hEc : ∀ c : (μ.cells : Set (ℕ × ℕ)), ((E c : ℕ)) = S.toSsyt.entry c.1.1 c.1.2 :=
    fun c => rfl
  -- the cell holding entry `k + 1`
  let cellAt : Fin μ.cells.card → μ.cells := fun k =>
    let c := E.symm ⟨(k : ℕ) + 1, by rw [Set.mem_Icc]; omega⟩
    ⟨c.1, by simpa using c.2⟩
  have hcell : ∀ k, S.toSsyt.entry (cellAt k).1.1 (cellAt k).1.2 = (k : ℕ) + 1 := by
    intro k
    have := hEc (E.symm ⟨(k : ℕ) + 1, by rw [Set.mem_Icc]; omega⟩)
    rw [Equiv.apply_symm_apply] at this
    exact this.symm
  have hstd : IsStd μ μ.cells.card cellAt := by
    refine ⟨fun c => ?_, fun k l h1 h2 => ?_⟩
    · have hc : (c.1 : ℕ × ℕ) ∈ (μ.cells : Set (ℕ × ℕ)) := by simpa using c.2
      have he := (E ⟨c.1, hc⟩).2
      rw [Set.mem_Icc] at he
      refine ⟨⟨(E ⟨c.1, hc⟩ : ℕ) - 1, by omega⟩, Subtype.ext ?_⟩
      show (E.symm ⟨((E ⟨c.1, hc⟩ : ℕ) - 1) + 1, _⟩).1 = c.1
      have : (⟨((E ⟨c.1, hc⟩ : ℕ) - 1) + 1, by rw [Set.mem_Icc]; omega⟩ :
          Set.Icc 1 μ.cells.card) = E ⟨c.1, hc⟩ := Subtype.ext (by simp only; omega)
      rw [this, Equiv.symm_apply_apply]
    · have hd : (cellAt l).1 ∈ μ := (YoungDiagram.mem_cells _).1 (cellAt l).2
      have := entry_mono S hd h1 h2
      rw [hcell, hcell] at this
      rw [Fin.le_iff_val_le_val]; omega
  refine ⟨⟨cellAt, hstd⟩, ?_⟩
  -- equal entries everywhere
  have key : ∀ i j, entryOf ⟨cellAt, hstd⟩ i j = S.toSsyt.entry i j := by
    intro i j
    by_cases hm : (i, j) ∈ μ
    · obtain ⟨k, hk⟩ := hstd.1 ⟨(i, j), (YoungDiagram.mem_cells _).2 hm⟩
      have e1 := entryOf_cell (⟨cellAt, hstd⟩ : SYT μ μ.cells.card) k
      have e2 := hcell k
      simp only [hk] at e1 e2
      rw [e1, e2]
    · simp only [entryOf, dif_neg hm]; exact (S.toSsyt.zeros' hm).symm
  cases S with
  | mk ssyt hb =>
    simp only [toMathlib, StandardYoungTableau.mk.injEq]
    exact SemistandardYoungTableau.ext key

/-- **The seminormal basis has `#SYT(μ)` elements.** -/
theorem card_syt_eq :
    Nat.card (SYT μ μ.cells.card) = Nat.card (StandardYoungTableau μ) :=
  Nat.card_congr (Equiv.ofBijective _ ⟨toMathlib_injective, toMathlib_surjective⟩)

/-- For a self-conjugate shape with at least two cells, `#SYT = 2·|R_row|`, read off the
hook-length column of the corpus. -/
theorem card_syt_eq_two_rowClass (h : μ.transpose = μ) (hn : 2 ≤ μ.cells.card) :
    Fintype.card (SYT μ μ.cells.card) =
      2 * (SeminormalCharacterConnector.rowClass μ).card := by
  rw [SeminormalCharacterConnector.two_mul_card_rowClass_eq_card h hn, ← Nat.card_eq_fintype_card,
    card_syt_eq, Nat.card_eq_fintype_card]

/-- **The self-conjugate column.** For a self-conjugate shape with `n = |μ| ≥ 2` and any
seminormal data, `χ_λ(σ₁) = c·h` where `c = |R_row|` is the hook-length number of the corpus
(`1, 3, 8, 10` for `[2,1], [3,1,1], [3,2,1], [4,1,1,1]`). -/
theorem chi_selfConj_eq_rowClass {R : Type*} [CommRing R] (D : SeminormalData R) (h : μ.transpose = μ)
    (hn : 2 ≤ μ.cells.card) {i j : Fin μ.cells.card} (hij : (j : ℕ) = i + 1) :
    trace (gen μ D i j) =
      ((SeminormalCharacterConnector.rowClass μ).card : R) * (D.q - D.qi) := by
  obtain ⟨e1, e2⟩ := trace_gen_selfConj μ D h hij
  rw [e1, card_syt_eq_two_rowClass h hn] at *
  have : (posSet μ μ.cells.card i j).card + (rowSet μ μ.cells.card i j).card =
      (SeminormalCharacterConnector.rowClass μ).card := by omega
  rw [← this]; push_cast; ring

/-- The shape `[3,2,1]`. -/
def sh321 : YoungDiagram := YoungDiagram.ofRowLens [3, 2, 1] (by decide)
/-- The shape `[4,1,1,1]`. -/
def sh4111 : YoungDiagram := YoungDiagram.ofRowLens [4, 1, 1, 1] (by decide)

/-- **`χ_[3,2,1](σ₁) = 8h`.** -/
theorem chi321 {R : Type*} [CommRing R] (D : SeminormalData R) :
    trace (gen sh321 D (⟨0, by decide⟩ : Fin sh321.cells.card) ⟨1, by decide⟩) = 8 * (D.q - D.qi) := by
  rw [chi_selfConj_eq_rowClass D (by apply YoungDiagram.ext; decide) (by decide) rfl]
  have := ClambdaColumn.clambda_321
  simp only [sh321] at *
  rw [this]; norm_num

/-- **`χ_[4,1,1,1](σ₁) = 10h`.** -/
theorem chi4111 {R : Type*} [CommRing R] (D : SeminormalData R) :
    trace (gen sh4111 D (⟨0, by decide⟩ : Fin sh4111.cells.card) ⟨1, by decide⟩) = 10 * (D.q - D.qi) := by
  rw [chi_selfConj_eq_rowClass D (by apply YoungDiagram.ext; decide) (by decide) rfl]
  have := ClambdaColumn.clambda_4111
  simp only [sh4111] at *
  rw [this]; norm_num

end QOU.BraidKnot.SeminormalCharacter
