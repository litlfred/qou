import HeckeTemperleyLieb.DominanceIsBruhat
import BraidKnotOctonion.CompositionCosetReduce
import BraidKnotOctonion.MurphyRefTab
import BraidKnotOctonion.SchenstedPartitionShape

/-!
# The tableau Young subgroup is the composition Young subgroup

Bean `qou-4lft`, on the Murphy-basis route of bean `qou-phir`. The corpus built Mathas' §3 on
**two** indexings that never met:

| | Young subgroup | coset representatives |
|---|---|---|
| tableau side | `HeckeMurphyYoung.youngSubgroup n h (refTab μ)` (row stabiliser of `t^μ`) | `TableauPerm.dOf t`, `IsRowStandard t` |
| composition side | `CompositionYoung.youngOfComp c` | `CompositionCosetSum.IsDistinguishedL c e` |

Mathas' Murphy element `murphyMRow` and Proposition 3.7 (`DominanceIsBruhat`) live on the
first; Corollary 3.4 in its working form (`CompositionCosetReduce.xComp_mul_Tw_reduce`) lives on
the second. Corollary 3.8 needs both at once, so this file is the dictionary.

## What is proved

* `rowComp μ h` — the composition of `n + 1` whose blocks are the row lengths of `μ`, and
  `sizeUpTo_rowComp`: its partial sums are `rowPrefix μ`.
* `index_rowComp` — the block containing label `X` is the row `t^μ` puts `X` in.
* `youngSubgroup_refTab_eq` — **the two Young subgroups are equal**, and
  `murphySum_youngSubgroup_eq_xComp`: so are the two `x_λ`.
* `isDistinguishedL_iff_isRowStandard` — **`d(t)` is a distinguished (minimal-length)
  left-coset representative exactly when `t` is row standard.** One direction is
  `DominanceIsBruhat.dOf_increasingOn_block`; the other is new.

## The orientation, checked against both definitions

`IsDistinguishedL c e` unfolds to `IsDistinguished c e⁻¹`, i.e. `e⁻¹` increasing on each block
of its **image**; read through `e`, that is `e` increasing on each block of its **domain**,
which is what `dOf_increasingOn_block` proves for a row-standard `t`. So the two conventions
agree with no inverse inserted: `e = toFinSucc h (dOf t)`.

-- Ref: [mathas1999] Mathas (1999), Proposition 3.3 and Corollary 3.4, pp. 28–29
-/

namespace QOU.BraidKnot.HeckeCellularYoungBridge

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.DominanceIsBruhat
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionMinimal
open QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.HeckeMurphyYoung (youngSubgroup)
open QOU.BraidKnot.HeckeMurphy (murphySum)

variable {μ : YoungDiagram} {n : ℕ}

/-! ## 1. The row composition -/

theorem rowLens_sum (μ : YoungDiagram) : μ.rowLens.sum = Specht.nOf μ :=
  (QOU.Mathlib.card_cells_eq_rowLens_sum μ).symm

/-- **The composition of `n + 1` with the row lengths of `μ` as its blocks.** -/
def rowComp (μ : YoungDiagram) (h : Specht.nOf μ = n + 1) : Composition (n + 1) :=
  ⟨μ.rowLens, fun hi => μ.pos_of_mem_rowLens _ hi, by rw [rowLens_sum, h]⟩

@[simp] theorem rowComp_blocks (h : Specht.nOf μ = n + 1) :
    (rowComp μ h).blocks = μ.rowLens := rfl

theorem rowComp_length (h : Specht.nOf μ = n + 1) :
    (rowComp μ h).length = μ.colLen 0 := YoungDiagram.length_rowLens

/-- **The partial sums of the row composition are `rowPrefix`**, at every index. -/
theorem sizeUpTo_rowComp (h : Specht.nOf μ = n + 1) (i : ℕ) :
    (rowComp μ h).sizeUpTo i = QOU.BraidKnot.rowPrefix μ i := by
  induction i with
  | zero => simp [Composition.sizeUpTo]
  | succ i ih =>
      rw [QOU.BraidKnot.rowPrefix_succ, ← ih]
      by_cases hi : i < (rowComp μ h).length
      · rw [Composition.sizeUpTo_succ _ hi]
        congr 1
        show μ.rowLens[i] = μ.rowLen i
        exact YoungDiagram.get_rowLens
      · have hle : (rowComp μ h).length ≤ i := by omega
        rw [Composition.sizeUpTo_ofLength_le _ _ (by omega),
          Composition.sizeUpTo_ofLength_le _ _ hle]
        rw [rowComp_length] at hle
        have : μ.rowLen i = 0 := by
          by_contra hne
          have hmem : (i, 0) ∈ μ := YoungDiagram.mem_iff_lt_rowLen.mpr (by omega)
          have := YoungDiagram.mem_iff_lt_colLen.mp hmem
          omega
        rw [this, add_zero]

/-- **The block containing label `X` is the row `t^μ` puts it in.** -/
theorem index_rowComp (h : Specht.nOf μ = n + 1) (X : Fin (n + 1)) :
    ((rowComp μ h).index X : ℕ) = Specht.rowPattern (refTab μ) ((finCongr h).symm X) := by
  set c := rowComp μ h
  have h1 := c.sizeUpTo_index_le X
  have h2 := c.lt_sizeUpTo_index_succ X
  rw [sizeUpTo_rowComp] at h1
  rw [Fin.val_succ, sizeUpTo_rowComp] at h2
  exact (rowPattern_refTab_eq_of_block ((finCongr h).symm X) (by simpa using h1)
    (by simpa using h2)).symm

theorem index_rowComp_eq_iff (h : Specht.nOf μ = n + 1) (X Y : Fin (n + 1)) :
    (rowComp μ h).index X = (rowComp μ h).index Y ↔
      Specht.rowPattern (refTab μ) ((finCongr h).symm X)
        = Specht.rowPattern (refTab μ) ((finCongr h).symm Y) := by
  rw [Fin.ext_iff, index_rowComp, index_rowComp]

/-! ## 2. The two Young subgroups, and the two `x_λ` -/

/-- **The tableau Young subgroup is the composition Young subgroup.** -/
theorem youngSubgroup_refTab_eq (h : Specht.nOf μ = n + 1) :
    youngSubgroup n h (refTab μ) = youngOfComp (rowComp μ h) := by
  ext σ
  rw [youngSubgroup, Subgroup.mem_map_equiv, mem_youngOfComp]
  simp only [Specht.rowStab, MulAction.mem_stabilizer_iff, index_rowComp_eq_iff]
  constructor
  · intro hs X
    have := congrFun hs ((finCongr h).symm X)
    simpa [Equiv.permCongrHom, Equiv.permCongr_apply, Equiv.permCongr_def, Equiv.symm_trans_apply, finCongr_apply, finCongr_symm] using this
  · intro hs
    funext x
    have := hs (finCongr h x)
    simpa [Equiv.permCongrHom, Equiv.permCongr_apply, Equiv.permCongr_def, Equiv.symm_trans_apply, finCongr_apply, finCongr_symm] using this

/-- **The two `x_λ` are the same element.** Decidability instances aside, they sum `T_w` over
the same finite set. -/
theorem murphySum_youngSubgroup_eq_xComp (K : Type*) [CommRing K] (q : K)
    (h : Specht.nOf μ = n + 1)
    [DecidablePred (· ∈ youngSubgroup n h (refTab μ))]
    [DecidablePred (· ∈ youngOfComp (rowComp μ h))] :
    murphySum K q n {w | w ∈ youngSubgroup n h (refTab μ)}
      = QOU.BraidKnot.CompositionMurphy.xComp K q (rowComp μ h) := by
  rw [QOU.BraidKnot.CompositionMurphy.xComp]
  congr 1
  ext w
  simp [youngSubgroup_refTab_eq]

/-! ## 3. Row-standard tableaux are the distinguished representatives -/

/-- **`d(t)` is a distinguished left-coset representative iff `t` is row standard.** -/
theorem isDistinguishedL_iff_isRowStandard (h : Specht.nOf μ = n + 1) (t : Specht.Tableau μ) :
    IsDistinguishedL (rowComp μ h) (toFinSucc h (dOf t))
      ↔ QOU.BraidKnot.RowStandardTableau.IsRowStandard t := by
  set e := toFinSucc h (dOf t) with he
  -- `IsDistinguishedL c e` is "`e` increasing on each block", read through `e⁻¹`
  have hunfold : IsDistinguishedL (rowComp μ h) e ↔
      ∀ X Y : Fin (n + 1), (rowComp μ h).index X = (rowComp μ h).index Y → X < Y → e X < e Y := by
    unfold IsDistinguishedL IsDistinguished
    constructor
    · intro hd X Y hidx hXY
      rcases lt_trichotomy (e X) (e Y) with hlt | heq | hgt
      · exact hlt
      · exact absurd (e.injective heq) (ne_of_lt hXY)
      · have := hd (e Y) (e X) (by simpa using hidx.symm) hgt
        simp only [Equiv.Perm.coe_inv, Equiv.symm_apply_apply] at this
        exact absurd hXY (not_lt.mpr this.le)
    · intro hd a b hidx hab
      rcases lt_trichotomy (e⁻¹ a) (e⁻¹ b) with hlt | heq | hgt
      · exact hlt
      · exact absurd (e⁻¹.injective heq) (ne_of_lt hab)
      · have := hd (e⁻¹ b) (e⁻¹ a) hidx.symm hgt
        simp only [Equiv.Perm.coe_inv, Equiv.apply_symm_apply] at this
        exact absurd hab (not_lt.mpr this.le)
  rw [hunfold]
  constructor
  · -- distinguished ⇒ row standard
    intro hd l l' hrow hcol
    obtain ⟨x, rfl⟩ := (dOf t).surjective l
    obtain ⟨y, rfl⟩ := (dOf t).surjective l'
    rw [rowPattern_dOf, rowPattern_dOf] at hrow
    rw [colPattern_dOf, colPattern_dOf] at hcol
    have hxy : x < y := by
      have hx := refTab_val_eq x
      have hy := refTab_val_eq y
      rw [hrow] at hx
      exact Fin.lt_def.mpr (by omega)
    have hidx : (rowComp μ h).index (finCongr h x) = (rowComp μ h).index (finCongr h y) := by
      rw [index_rowComp_eq_iff]; simpa using hrow
    have := hd (finCongr h x) (finCongr h y) hidx (by simpa using hxy)
    simpa [he, toFinSucc, Equiv.permCongr_apply] using this
  · -- row standard ⇒ distinguished: `dOf_increasingOn_block`
    intro hrs X Y hidx hXY
    have hrow := (index_rowComp_eq_iff h X Y).mp hidx
    set r := Specht.rowPattern (refTab μ) ((finCongr h).symm X) with hr
    have hblock := dOf_increasingOn_block hrs h r
    have hXr := refTab_val_eq ((finCongr h).symm X)
    have hYr := refTab_val_eq ((finCongr h).symm Y)
    have hXc := colPattern_refTab_lt ((finCongr h).symm X)
    have hYc := colPattern_refTab_lt ((finCongr h).symm Y)
    rw [← hr] at hXr hXc
    rw [← hrow] at hYr hYc
    have hsucc := QOU.BraidKnot.rowPrefix_succ μ r
    have hXv : (((finCongr h).symm X : Fin (Specht.nOf μ)) : ℕ) = (X : ℕ) := by simp
    have hYv : (((finCongr h).symm Y : Fin (Specht.nOf μ)) : ℕ) = (Y : ℕ) := by simp
    have hXY' : (X : ℕ) < (Y : ℕ) := Fin.lt_def.mp hXY
    have := hblock X Y (by omega) hXY' (by omega)
    exact Fin.lt_def.mpr this

end QOU.BraidKnot.HeckeCellularYoungBridge
