import BraidKnotOctonion.CentralIdempotentSignTwist
import HeckeTemperleyLieb.SytAdmissible
import HeckeTemperleyLieb.SytRowSuperstandard

/-!
# The diagrams with exactly one standard Young tableau

* `entry_of_row`: in a one-row diagram the entry in column `j` is `j + 1`.
* `subsingleton_syt_iff`: a diagram has at most one standard Young tableau exactly when it is one row or
  one column. If it contains the cells `(1, 0)` and `(0, 1)`, the row reading and the transpose of the row reading of the
  transposed diagram put `2` in different cells.
-/

namespace QOU.SchurWeyl.SytUnique

open QOU.Mathlib QOU.SchurWeyl.TableauCells QOU.BraidKnot.CentralIdempotentInvolution
open QOU.BraidKnot (rowSuperstandardStd rowSuperstandardSsyt rowSuperstandardSsyt_entry_of_mem rowPrefix)

/-- A tableau whose diagram has only the row `0` has the entry `j + 1` in column `j`. -/
theorem entry_of_row {μ : YoungDiagram} (h : (1, 0) ∉ μ) (T : StandardYoungTableau μ) {j : ℕ}
    (hj : (0, j) ∈ μ) : T.entry 0 j = j + 1 := by
  have hrow : ∀ c ∈ μ.cells, c.1 = 0 := fun c hc => by
    by_contra h0
    exact h (μ.up_left_mem (Nat.one_le_iff_ne_zero.mpr h0) (Nat.zero_le c.2) hc)
  have himg : μ.cells = (Finset.range (μ.rowLen 0)).image (fun k => ((0 : ℕ), k)) := by
    ext ⟨a, b⟩
    simp only [Finset.mem_image, Finset.mem_range, Prod.mk.injEq]
    constructor
    · intro hc
      have h0 := hrow _ hc
      simp only at h0
      subst h0
      exact ⟨b, YoungDiagram.mem_iff_lt_rowLen.mp hc, rfl, rfl⟩
    · rintro ⟨k, hk, rfl, rfl⟩
      exact YoungDiagram.mem_iff_lt_rowLen.mpr hk
  have hcard : μ.cells.card = μ.rowLen 0 := by
    rw [himg, Finset.card_image_of_injective _ (fun a b hab => (Prod.mk.inj hab).2), Finset.card_range]
  have hlow : ∀ k, k < μ.rowLen 0 → k + 1 ≤ T.entry 0 k := by
    intro k
    induction k with
    | zero => exact fun hk => (T.bijOn.mapsTo (YoungDiagram.mem_iff_lt_rowLen.mpr hk)).1
    | succ k ih => exact fun hk => Nat.succ_le_of_lt (lt_of_le_of_lt (ih (by omega))
        (T.row_strict (Nat.lt_succ_self k) (YoungDiagram.mem_iff_lt_rowLen.mpr hk)))
  have hup : ∀ d k, k + d + 1 = μ.rowLen 0 → T.entry 0 k ≤ k + 1 := by
    intro d
    induction d with
    | zero =>
        intro k hk
        have := (T.bijOn.mapsTo (YoungDiagram.mem_iff_lt_rowLen.mpr (by omega : k < μ.rowLen 0))).2
        rw [hcard] at this
        exact this.trans (by omega)
    | succ d ih =>
        intro k hk
        have h1 := ih (k + 1) (by omega)
        have h2 : T.entry 0 k < T.entry 0 (k + 1) := T.row_strict (Nat.lt_succ_self k)
          (YoungDiagram.mem_iff_lt_rowLen.mpr (by omega : k + 1 < μ.rowLen 0))
        omega
  have hj' := YoungDiagram.mem_iff_lt_rowLen.mp hj
  exact le_antisymm (hup (μ.rowLen 0 - j - 1) j (by omega)) (hlow j hj')

theorem subsingleton_of_row {μ : YoungDiagram} (h : (1, 0) ∉ μ) :
    Subsingleton (StandardYoungTableau μ) := by
  refine ⟨fun T U => syt_ext_on_cells fun i j hij => ?_⟩
  obtain rfl : i = 0 := by
    by_contra h0
    exact h (μ.up_left_mem (Nat.one_le_iff_ne_zero.mpr h0) (Nat.zero_le j) hij)
  rw [entry_of_row h T hij, entry_of_row h U hij]

theorem sytTranspose_injective {μ : YoungDiagram} : Function.Injective (sytTranspose (μ := μ)) :=
  fun T U h => syt_ext_on_cells fun i j _ => by
    rw [← entry_sytTranspose T j i, ← entry_sytTranspose U j i, h]

/-- **A diagram has at most one standard Young tableau exactly when it is a row or a column.** -/
theorem subsingleton_syt_iff (μ : YoungDiagram) :
    Subsingleton (StandardYoungTableau μ) ↔ (1, 0) ∉ μ ∨ (0, 1) ∉ μ := by
  constructor
  · intro hsub
    by_contra hcon
    push_neg at hcon
    obtain ⟨h10, h01⟩ := hcon
    have h10' : (0, 1) ∈ μ.transpose := by simpa [YoungDiagram.mem_transpose] using h10
    let T : StandardYoungTableau μ := rowSuperstandardStd μ
    let U : StandardYoungTableau μ.transpose := rowSuperstandardStd μ.transpose
    have hT : T.entry 0 1 = 2 := by
      show (rowSuperstandardSsyt μ).entry 0 1 = 2
      rw [rowSuperstandardSsyt_entry_of_mem μ h01]; simp [rowPrefix]
    have hU : U.entry 0 1 = 2 := by
      show (rowSuperstandardSsyt μ.transpose).entry 0 1 = 2
      rw [rowSuperstandardSsyt_entry_of_mem _ h10']; simp [rowPrefix]
    have h1 : sytTranspose T = U := by
      apply sytTranspose_injective
      have hall : ∀ (ν : YoungDiagram) (_ : ν = μ) (A B : StandardYoungTableau ν), A = B := by
        rintro ν rfl A B; exact Subsingleton.elim A B
      exact hall _ (YoungDiagram.transpose_transpose μ) _ _
    have h2 : T.entry 1 0 = 2 := by rw [← entry_sytTranspose T 0 1, h1, hU]
    have h3 := T.bijOn.injOn (x₁ := ((0, 1) : ℕ × ℕ)) (x₂ := ((1, 0) : ℕ × ℕ)) h01 h10 (hT.trans h2.symm)
    simp at h3
  · rintro (h | h)
    · exact subsingleton_of_row h
    · have := subsingleton_of_row (μ := μ.transpose) (by simpa [YoungDiagram.mem_transpose] using h)
      exact sytTranspose_injective.subsingleton

end QOU.SchurWeyl.SytUnique
