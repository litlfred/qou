import BraidKnotOctonion.CellModuleRowColumn
import BraidKnotOctonion.HeckeWedderburnGeneral
import HeckeTemperleyLieb.Fig8SeminormalTrace

/-!
# The two one-dimensional blocks of the Hecke algebra, and the blocks beyond them

Under the Wedderburn map `heckeProductOf` the blocks of `H_{n+1}(q)` are labelled by the partitions
of `n + 1`. On the diagram `(n+1)` every generator acts as `q`, and on `(1^{n+1})` as `-q⁻¹`; each of
the two diagrams has a single standard tableau, so these blocks are one-dimensional. The reason is
that consecutive entries of a tableau on one row sit in adjacent cells, so the axial distance is
always `1`, and on one column always `-1`.

The partitions of `3` are `(3)`, `(2,1)`, `(1,1,1)`. For `N ≥ 4` the partitions `(N-2,2)` and
`(N-2,1,1)` of `N` are different from `(N)`, `(N-1,1)` and `(1^N)`.

Base ring: any commutative ring in which `q` and every `1 - q^m`, `m ≠ 0`, are units.
-/

namespace QOU.SchurWeyl.HeckeExtremalBlocks

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.Seminormal QOU.SchurWeyl.Fig8SeminormalTrace QOU.BraidKnot.CellModuleRowColumn

variable {μ : YoungDiagram}

theorem axialDist_row (h : ∀ c ∈ μ, c.1 = 0) (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) : axialDist T k = 1 := by
  obtain ⟨m1, e1⟩ := cellOf_spec T (k := k) ⟨hk, by omega⟩
  obtain ⟨m2, e2⟩ := cellOf_spec T (k := k + 1) ⟨by omega, hkn⟩
  have h1 := h _ ((YoungDiagram.mem_cells _).1 m1)
  have h2 := h _ ((YoungDiagram.mem_cells _).1 m2)
  refine axialDist_of_sameRow T (i := 0) (j₁ := (cellOf T k).2) (j₂ := (cellOf T (k + 1)).2) ?_ ?_ ?_ ?_
  · rw [← h1]; exact (YoungDiagram.mem_cells _).1 m1
  · rw [← h2]; exact (YoungDiagram.mem_cells _).1 m2
  · rw [← h1]; exact e1
  · rw [← h2]; exact e2

theorem axialDist_col (h : ∀ c ∈ μ, c.2 = 0) (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) : axialDist T k = -1 := by
  obtain ⟨m1, e1⟩ := cellOf_spec T (k := k) ⟨hk, by omega⟩
  obtain ⟨m2, e2⟩ := cellOf_spec T (k := k + 1) ⟨by omega, hkn⟩
  have h1 := h _ ((YoungDiagram.mem_cells _).1 m1)
  have h2 := h _ ((YoungDiagram.mem_cells _).1 m2)
  refine axialDist_of_sameCol T (j := 0) (i₁ := (cellOf T k).1) (i₂ := (cellOf T (k + 1)).1) ?_ ?_ ?_ ?_
  · rw [← h1]; exact (YoungDiagram.mem_cells _).1 m1
  · rw [← h2]; exact (YoungDiagram.mem_cells _).1 m2
  · rw [← h1]; exact e1
  · rw [← h2]; exact e2

/-- A tableau whose axial distances are all `d` has its entry `k` in a cell of content `(k-1) d`. -/
theorem content_cellOf (T : StandardYoungTableau μ) (d : ℤ)
    (h : ∀ k, 1 ≤ k → k + 1 ≤ μ.cells.card → axialDist T k = d) :
    ∀ k, k + 1 ≤ μ.cells.card → cellContent (cellOf T (k + 1)) = k * d := by
  intro k
  induction k with
  | zero =>
    intro hk
    rw [cellOf_one T (by omega)]; simp [cellContent]
  | succ k ih =>
    intro hk
    have h1 := h (k + 1) (by omega) hk
    have h2 := ih (by omega)
    simp only [axialDist, axialDistance] at h1
    push_cast
    linear_combination h1 + h2

/-- One standard tableau, when the content determines the cell. -/
theorem subsingleton_of_content (d : ℤ)
    (h : ∀ T : StandardYoungTableau μ, ∀ k, 1 ≤ k → k + 1 ≤ μ.cells.card → axialDist T k = d)
    (hinj : ∀ c ∈ μ, ∀ c' ∈ μ, cellContent c = cellContent c' → c = c') :
    Subsingleton (StandardYoungTableau μ) := by
  refine ⟨fun S T => syt_ext_on_cells fun i j hij => ?_⟩
  have he : S.entry i j ∈ Set.Icc 1 μ.cells.card := S.mapsTo_cells (StandardYoungTableau.mem_coe_cells hij)
  have hc : cellOf S (S.entry i j) = (i, j) := cellOf_unique S ((YoungDiagram.mem_cells _).mpr hij) rfl
  obtain ⟨k, hk⟩ : ∃ k, S.entry i j = k + 1 := ⟨S.entry i j - 1, by have := he.1; omega⟩
  rw [hk] at he hc
  obtain ⟨m2, e2⟩ := cellOf_spec T he
  have e : cellOf T (k + 1) = (i, j) := by
    refine hinj _ ((YoungDiagram.mem_cells _).1 m2) _ hij ?_
    rw [← hc, content_cellOf S d (h S) k he.2, content_cellOf T d (h T) k he.2]
  rw [e] at e2
  rw [hk]; exact e2.symm

theorem subsingleton_row (h : ∀ c ∈ μ, c.1 = 0) : Subsingleton (StandardYoungTableau μ) :=
  subsingleton_of_content 1 (fun T _ hk hkn => axialDist_row h T hk hkn) fun c hc c' hc' e => by
    have h1 := h c hc
    have h2 := h c' hc'
    simp only [cellContent, h1, h2] at e
    exact Prod.ext (h1.trans h2.symm) (by omega)

theorem subsingleton_col (h : ∀ c ∈ μ, c.2 = 0) : Subsingleton (StandardYoungTableau μ) :=
  subsingleton_of_content (-1) (fun T _ hk hkn => axialDist_col h T hk hkn) fun c hc c' hc' e => by
    have h1 := h c hc
    have h2 := h c' hc'
    simp only [cellContent, h1, h2] at e
    exact Prod.ext (by omega) (h1.trans h2.symm)

section Rep

variable {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)

include hqi hq2 in
theorem params : seminormalParam q 1 = q ∧ seminormalParam q (-1) = -qi := by
  have hq := isUnit_of_mul_eq_one q qi hqi
  have h4 : IsUnit (1 - q ^ 4) := by
    have := hq2 4 (by norm_num)
    rwa [show (4 : ℤ) = ((4 : ℕ) : ℤ) by norm_num, GenericParameter.rzpow_natCast] at this
  exact ⟨param_one hq h4, by rw [param_neg_one hq h4, GenericParameter.inverse_eq_of_mul_eq_one hqi]⟩

theorem rep_scalar (n : ℕ) (hN : μ.cells.card = n + 1) [hs : Subsingleton (StandardYoungTableau μ)] (d : ℤ)
    (hd : ∀ T : StandardYoungTableau μ, ∀ k, 1 ≤ k → k + 1 ≤ μ.cells.card → axialDist T k = d) (i : Fin n) :
    seminormalRepOf q qi hqi hq2 n hN (Hecke.σ R q qi n i) = algebraMap R _ (seminormalParam q d) := by
  rw [seminormalRepOf_σ]
  funext S T
  obtain rfl := hs.elim S T
  rw [seminormalGen, genMat_diag, hd _ _ (by omega) (by have := i.isLt; omega), Algebra.algebraMap_eq_smul_one]
  change _ = seminormalParam q d * (if S = S then (1 : R) else 0)
  rw [if_pos rfl, mul_one]

theorem mem_rowPart (n : ℕ) : ∀ c ∈ partitionShape (rowPart n), c.1 = 0 := fun c hc => by
  have h := YoungDiagram.mem_iff_lt_rowLen.1 (show (c.1, c.2) ∈ _ from hc)
  rw [rowLen_rowPart] at h
  by_contra h0
  rw [if_neg h0] at h
  exact Nat.not_lt_zero _ h

theorem mem_colPart (n : ℕ) : ∀ c ∈ partitionShape (colPart n), c.2 = 0 := fun c hc => by
  have h := YoungDiagram.mem_iff_lt_rowLen.1 (show (c.1, c.2) ∈ _ from hc)
  have h1 := (partitionShape (colPart n)).rowLen_anti 0 c.1 (Nat.zero_le _)
  rw [rowLen_colPart_zero] at h1
  omega

/-- **The blocks `(n+1)` and `(1^{n+1})`** are one-dimensional; `σ_i` acts on them as `q` and as `-q⁻¹`. -/
theorem extremal_blocks (n : ℕ) (i : Fin n) :
    (Fintype.card (StandardYoungTableau (partitionShape (rowPart n))) = 1 ∧
      heckeProductOf q qi hqi hq2 n (Hecke.σ R q qi n i) (rowPart n) = algebraMap R _ q) ∧
    Fintype.card (StandardYoungTableau (partitionShape (colPart n))) = 1 ∧
      heckeProductOf q qi hqi hq2 n (Hecke.σ R q qi n i) (colPart n) = algebraMap R _ (-qi) := by
  haveI := subsingleton_row (mem_rowPart n)
  haveI := subsingleton_col (mem_colPart n)
  obtain ⟨p1, p2⟩ := params q qi hqi hq2
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · exact le_antisymm (Fintype.card_le_one_iff_subsingleton.2 inferInstance) Fintype.card_pos
  · rw [heckeProductOf_apply, rep_scalar q qi hqi hq2 n _ 1
      (fun T _ hk hkn => axialDist_row (mem_rowPart n) T hk hkn), p1]
  · exact le_antisymm (Fintype.card_le_one_iff_subsingleton.2 inferInstance) Fintype.card_pos
  · rw [heckeProductOf_apply, rep_scalar q qi hqi hq2 n _ (-1)
      (fun T _ hk hkn => axialDist_col (mem_colPart n) T hk hkn), p2]

end Rep

/-! ### Partitions -/

/-- For `N ≥ 4` there are the two further partitions `(N-2, 2)` and `(N-2, 1, 1)`. -/
theorem further_partitions (N : ℕ) (hN : 4 ≤ N) (s : Multiset ℕ)
    (hs : s = {N - 2, 2} ∨ s = {N - 2, 1, 1}) :
    (∃ p : Nat.Partition N, p.parts = s) ∧
      s ≠ {N} ∧ s ≠ {N - 1, 1} ∧ s ≠ Multiset.replicate N 1 := by
  have hc : ∀ {a b : Multiset ℕ}, Multiset.card a ≠ Multiset.card b → a ≠ b := fun h e => h (e ▸ rfl)
  rcases hs with rfl | rfl
  · refine ⟨⟨⟨_, ?_, ?_⟩, rfl⟩, hc (by simp), fun h => ?_, hc (by simp; omega)⟩
    · intro i hi; simp at hi; omega
    · simp; omega
    · have h1 : (2 : ℕ) ∈ ({N - 1, 1} : Multiset ℕ) := h ▸ by simp
      simp at h1; omega
  · refine ⟨⟨⟨_, ?_, ?_⟩, rfl⟩, hc (by simp), hc (by simp), hc (by simp; omega)⟩
    · intro i hi; simp at hi; omega
    · simp; omega

end QOU.SchurWeyl.HeckeExtremalBlocks
