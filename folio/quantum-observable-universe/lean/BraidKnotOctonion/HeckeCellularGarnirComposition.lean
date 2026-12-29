import BraidKnotOctonion.HeckeCellularCompositionKey
import BraidKnotOctonion.HeckeCellularYoungBridge
import BraidKnotOctonion.HeckeCellularGarnirBelt

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Garnir composition and the tableaux it sweeps out

Bean `qou-4lft`, brick 1 of Mathas' Lemma 3.12 (issue #13014). Fix a Garnir node `(i + 1, j)`
of `λ` and its belt: the `λ_i + 1` consecutive positions starting at position `j` of row `i` of
the reference tableau `t^λ`, running to position `j` of row `i + 1`. The **Garnir composition**
`ν` has the rows of `λ` as its blocks, except that the belt is one block and the parts of rows `i`
and `i + 1` outside the belt are blocks of their own. It is built here from a monotone key
(`HeckeCellularCompositionKey.ofKey`), so the empty parts that occur when `j = 0` or
`j = λ_{i+1} - 1` never need special handling.

What Lemma 3.12 uses about `ν` is proved here.

* `index_garnirComposition_eq_iff`: two positions share a `ν`-block exactly when both lie in the
  belt, or both lie outside it in the same row of `λ`.
* `toFinSucc_garnirPerm_mem`: the Garnir permutation lies in `S_ν`, since it only moves belt
  positions, and moves them inside the belt.
* `belt_of_mem`: if `d(t) = g v` with `g ∈ S_ν` and `v ∈ S_λ`, then `t` satisfies the three
  hypotheses of the Garnir-belt dominance lemma
  (`HeckeCellularGarnirBelt.domRel_garnirTab_of_belt`). It agrees with `t^λ` off the belt, keeps
  the belt in rows `i` and `i + 1`, and puts exactly `j + 1` belt labels in row `i + 1`.
-/

namespace QOU.BraidKnot.HeckeCellularGarnirComposition

open Equiv Finset
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.GarnirTableau QOU.BraidKnot.IntervalRotate
open QOU.BraidKnot.CompositionYoung
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.HeckeCellularCompositionKey
open QOU.BraidKnot.HeckeCellularGarnirBelt

variable {μ : YoungDiagram} {n : ℕ} (h : Specht.nOf μ = n + 1) (i j : ℕ)

/-- The row of `t^λ` that position `X` lies in: the block index of the row composition. -/
abbrev rowOf (X : Fin (n + 1)) : ℕ := ((rowComp μ h).index X : ℕ)

theorem le_rowOf_iff (k : ℕ) (X : Fin (n + 1)) : k ≤ rowOf h X ↔ rowPrefix μ k ≤ X := by
  rw [← sizeUpTo_rowComp h k]
  exact le_index_iff _ k X

theorem rowOf_mono {X Y : Fin (n + 1)} (hXY : X ≤ Y) : rowOf h X ≤ rowOf h Y :=
  index_le_index _ hXY

/-- `rowOf` is the row pattern of `t^λ`, read through `Fin (n + 1)`. -/
theorem rowOf_eq_rowPattern (l : Fin (Specht.nOf μ)) :
    rowOf h (finCongr h l) = Specht.rowPattern (refTab μ) l := by
  rw [rowOf, index_rowComp]
  simp

/-- **The Garnir key**: `2r` on row `r` before the belt, `2i + 1` on the belt, `2r + 1` on row
`r` after it. Its level sets are the blocks of the Garnir composition. -/
def garnirKey (X : Fin (n + 1)) : ℕ :=
  if (X : ℕ) < rowPrefix μ i + j then 2 * rowOf h X
  else if (X : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1) then 2 * i + 1
  else 2 * rowOf h X + 1

/-- **The Garnir composition** `ν` of the node `(i + 1, j)`. -/
def garnirComposition : Composition (n + 1) := ofKey (garnirKey h i j)

variable {i j}

/-- Positions before the belt lie in rows `≤ i`; positions after it in rows `≥ i + 1`. -/
theorem rowOf_bounds (hg : (i + 1, j) ∈ μ) (X : Fin (n + 1)) :
    ((X : ℕ) < rowPrefix μ i + j → rowOf h X ≤ i) ∧
      (rowPrefix μ i + j + (μ.rowLen i + 1) ≤ X → i + 1 ≤ rowOf h X) ∧
      (rowPrefix μ i + j ≤ X → i ≤ rowOf h X) ∧
      ((X : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1) → rowOf h X ≤ i + 1) ∧
      (rowPrefix μ (i + 1) ≤ X ↔ i + 1 ≤ rowOf h X) := by
  have hj : j < μ.rowLen (i + 1) := YoungDiagram.mem_iff_lt_rowLen.1 hg
  have hanti : μ.rowLen (i + 1) ≤ μ.rowLen i := μ.rowLen_anti i (i + 1) (by omega)
  have p1 := rowPrefix_succ μ i
  have p2 := rowPrefix_succ μ (i + 1)
  have e1 := le_rowOf_iff h (i + 1) X
  have e2 := le_rowOf_iff h i X
  have e3 := le_rowOf_iff h (i + 1 + 1) X
  refine ⟨fun hX => ?_, fun hX => ?_, fun hX => ?_, fun hX => ?_, e1.symm⟩
  · by_contra hc; have := e1.1 (by omega); omega
  · exact e1.2 (by omega)
  · exact e2.2 (by omega)
  · by_contra hc; have := e3.1 (by omega); omega

theorem garnirKey_mono (hg : (i + 1, j) ∈ μ) : Monotone (garnirKey h i j) := by
  intro X Y hXY
  have hm := rowOf_mono h hXY
  have hXY' : (X : ℕ) ≤ Y := hXY
  obtain ⟨x1, x2, -, -, -⟩ := rowOf_bounds h hg X
  obtain ⟨y1, y2, -, -, -⟩ := rowOf_bounds h hg Y
  unfold garnirKey
  split_ifs <;> omega

/-- **The blocks of `ν`**: two positions share a block exactly when both lie in the belt, or
both lie outside it in the same row of `λ`. -/
theorem index_garnirComposition_eq_iff (hg : (i + 1, j) ∈ μ) (X Y : Fin (n + 1)) :
    (garnirComposition h i j).index X = (garnirComposition h i j).index Y ↔
      ((rowPrefix μ i + j ≤ X ∧ (X : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)) ∧
          (rowPrefix μ i + j ≤ Y ∧ (Y : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1))) ∨
        (¬ (rowPrefix μ i + j ≤ X ∧ (X : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)) ∧
          ¬ (rowPrefix μ i + j ≤ Y ∧ (Y : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)) ∧
          rowOf h X = rowOf h Y) := by
  rw [garnirComposition, index_ofKey_eq_iff _ (garnirKey_mono h hg)]
  obtain ⟨x1, x2, -, -, -⟩ := rowOf_bounds h hg X
  obtain ⟨y1, y2, -, -, -⟩ := rowOf_bounds h hg Y
  unfold garnirKey
  constructor
  · intro he
    split_ifs at he <;> omega
  · intro hc
    split_ifs <;> omega

/-- The `ν`-block of a position decides whether it lies in the belt. -/
theorem inBelt_iff_of_index_eq (hg : (i + 1, j) ∈ μ) {X Y : Fin (n + 1)}
    (he : (garnirComposition h i j).index X = (garnirComposition h i j).index Y) :
    (rowPrefix μ i + j ≤ X ∧ (X : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)) ↔
      (rowPrefix μ i + j ≤ Y ∧ (Y : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)) := by
  rcases (index_garnirComposition_eq_iff h hg X Y).1 he with ⟨hX, hY⟩ | ⟨hX, hY, -⟩
  · exact iff_of_true hX hY
  · exact iff_of_false hX hY

/-- **The Garnir permutation lies in `S_ν`.** It fixes every position off the belt and rotates
the belt into itself. -/
theorem toFinSucc_garnirPerm_mem (hg : (i + 1, j) ∈ μ) :
    toFinSucc h (garnirPerm i j hg) ∈ youngOfComp (garnirComposition h i j) := by
  rw [mem_youngOfComp]
  intro X
  have hval : (((toFinSucc h (garnirPerm i j hg)).symm X : Fin (n + 1)) : ℕ)
      = (((garnirPerm i j hg).symm ((finCongr h).symm X) : Fin (Specht.nOf μ)) : ℕ) := rfl
  rw [index_garnirComposition_eq_iff h hg, hval, garnirPerm_symm_val]
  have hM : 0 < μ.rowLen i + 1 := Nat.succ_pos _
  have hXv : (((finCongr h).symm X : Fin (Specht.nOf μ)) : ℕ) = X := rfl
  rw [hXv]
  by_cases hX : rowPrefix μ i + j ≤ (X : ℕ) ∧ (X : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)
  · left
    rw [rotNat_of_mem hX]
    have := Nat.mod_lt ((X : ℕ) - (rowPrefix μ i + j) +
      (μ.rowLen i + 1 - (j + 1) % (μ.rowLen i + 1))) hM
    exact ⟨⟨by omega, by omega⟩, hX⟩
  · right
    have hfix : (toFinSucc h (garnirPerm i j hg)).symm X = X := by
      refine Fin.ext ?_
      rw [hval, garnirPerm_symm_val, hXv, rotNat_of_not_mem hX]
    rw [rotNat_of_not_mem hX, hfix]
    exact ⟨hX, hX, rfl⟩

/-- **A tableau in a Garnir double coset satisfies the belt hypotheses.** If
`d(t) = g v` with `g ∈ S_ν` and `v ∈ S_λ`, then `t` agrees with `t^λ` off the belt, keeps the
belt in rows `i` and `i + 1`, and puts exactly `j + 1` belt labels in row `i + 1`: the three
hypotheses of `HeckeCellularGarnirBelt.domRel_garnirTab_of_belt`. -/
theorem belt_of_mem (hg : (i + 1, j) ∈ μ) (t : Specht.Tableau μ) {g v : Perm (Fin (n + 1))}
    (hgν : g ∈ youngOfComp (garnirComposition h i j)) (hv : v ∈ youngOfComp (rowComp μ h))
    (he : toFinSucc h (dOf t) = g * v) :
    (∀ l, ¬ InBelt i j l → Specht.rowPattern t l = Specht.rowPattern (refTab μ) l) ∧
      (∀ l, InBelt i j l → Specht.rowPattern t l = i ∨ Specht.rowPattern t l = i + 1) ∧
      (univ.filter fun l : Fin (Specht.nOf μ) =>
        InBelt i j l ∧ Specht.rowPattern t l = i + 1).card = j + 1 := by
  -- the row of label `l` in `t` is the row of `g⁻¹ l` in `t^λ`
  have hrow : ∀ l, Specht.rowPattern t l = rowOf h (g.symm (finCongr h l)) := by
    intro l
    have h1 : Specht.rowPattern t l = Specht.rowPattern (refTab μ) ((dOf t).symm l) := by
      conv_lhs => rw [← smul_refTab t]
      rfl
    have h2 : finCongr h ((dOf t).symm l) = v.symm (g.symm (finCongr h l)) := by
      have : (toFinSucc h (dOf t)).symm (finCongr h l) = finCongr h ((dOf t).symm l) := by
        rfl
      rw [← this, he]
      rfl
    rw [h1, ← rowOf_eq_rowPattern h, h2]
    exact congrArg Fin.val ((mem_youngOfComp.1 hv) _)
  -- `g⁻¹` keeps the belt
  have hbelt : ∀ X : Fin (n + 1),
      (rowPrefix μ i + j ≤ (g.symm X : ℕ) ∧
          ((g.symm X : Fin (n + 1)) : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)) ↔
        (rowPrefix μ i + j ≤ (X : ℕ) ∧ (X : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)) :=
    fun X => inBelt_iff_of_index_eq h hg ((mem_youngOfComp.1 hgν) X)
  refine ⟨fun l hl => ?_, fun l hl => ?_, ?_⟩
  · -- off the belt, `g⁻¹ l` is in the same row as `l`
    rw [hrow, ← rowOf_eq_rowPattern h]
    have he' := (mem_youngOfComp.1 hgν) (finCongr h l)
    rcases (index_garnirComposition_eq_iff h hg _ _).1 he' with ⟨-, hX⟩ | ⟨-, -, hr⟩
    · exact absurd hX hl
    · exact hr
  · -- on the belt, `g⁻¹ l` is on the belt, which lies in rows `i` and `i + 1`
    rw [hrow]
    have hb := (hbelt (finCongr h l)).2 hl
    obtain ⟨-, -, b3, b4, -⟩ := rowOf_bounds h hg (g.symm (finCongr h l))
    have := b3 hb.1
    have := b4 hb.2
    omega
  · -- count through the bijection `l ↦ g⁻¹ l` of the belt
    set ψ : Perm (Fin (Specht.nOf μ)) := (finCongr h).trans (g.symm.trans (finCongr h).symm)
      with hψ
    have hψv : ∀ l, ((ψ l : Fin (Specht.nOf μ)) : ℕ) = ((g.symm (finCongr h l) : Fin (n + 1)) : ℕ) :=
      fun _ => rfl
    have hcard : (univ.filter fun l : Fin (Specht.nOf μ) =>
          InBelt i j l ∧ Specht.rowPattern t l = i + 1).card
        = (univ.filter fun m : Fin (Specht.nOf μ) =>
          rowPrefix μ (i + 1) ≤ (m : ℕ) ∧
            (m : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)).card := by
      refine Finset.card_equiv ψ fun l => ?_
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, InBelt]
      rw [hrow, hψv]
      have hb := hbelt (finCongr h l)
      obtain ⟨-, -, b3, b4, b5⟩ := rowOf_bounds h hg (g.symm (finCongr h l))
      have hlv : ((finCongr h l : Fin (n + 1)) : ℕ) = l := rfl
      rw [hlv] at hb
      constructor
      · rintro ⟨hl, hr⟩
        have hb' := hb.2 hl
        exact ⟨b5.2 (by omega), hb'.2⟩
      · rintro ⟨h1, h2⟩
        have hpre : rowPrefix μ i + j ≤ rowPrefix μ (i + 1) := by
          have hj : j < μ.rowLen (i + 1) := YoungDiagram.mem_iff_lt_rowLen.1 hg
          have hanti : μ.rowLen (i + 1) ≤ μ.rowLen i := μ.rowLen_anti i (i + 1) (by omega)
          rw [rowPrefix_succ]
          omega
        have hb' := hb.1 ⟨by omega, h2⟩
        have := b4 h2
        have := b5.1 h1
        exact ⟨hb', by omega⟩
    rw [hcard, card_filter_interval]
    · rw [rowPrefix_succ]
      omega
    · have := belt_end_le hg
      have hle : rowPrefix μ (i + 1 + 1) ≤ Specht.nOf μ := by
        have := sizeUpTo_rowComp h (i + 1 + 1)
        have := (rowComp μ h).sizeUpTo_le (i + 1 + 1)
        omega
      omega

/-- **The converse of `belt_of_mem`:** `d(t)` is in `S_ν S_λ` for every `t` that dominates `g_{ij}`. -/
theorem mem_of_domRel (hg : (i + 1, j) ∈ μ) {t : Specht.Tableau μ}
    (ht : SpechtDominanceCore.domRel (Specht.Tabloid.mk (garnirTab i j hg)) (Specht.Tabloid.mk t)) :
    ∃ a ∈ youngOfComp (garnirComposition h i j), ∃ b ∈ youngOfComp (rowComp μ h), a * b = toFinSucc h (dOf t) := by
  obtain ⟨σ, h1, h2⟩ := exists_perm_of_domRel hg ht
  obtain ⟨h3, -⟩ := belt_of_domRel hg ht
  set a := toFinSucc h σ⁻¹
  have ha : ∀ X, a.symm X = finCongr h (σ ((finCongr h).symm X)) := fun X => rfl
  have hrow : ∀ X, rowOf h ((toFinSucc h (dOf t)).symm X) = Specht.rowPattern t ((finCongr h).symm X) := fun X => by
    have e1 : Specht.rowPattern t ((finCongr h).symm X) = Specht.rowPattern (refTab μ) ((dOf t).symm ((finCongr h).symm X)) := by
      conv_lhs => rw [← smul_refTab t]
      rfl
    rw [e1, ← rowOf_eq_rowPattern h]
    rfl
  refine ⟨a, mem_youngOfComp.2 fun X => ?_, a⁻¹ * toFinSucc h (dOf t), mem_youngOfComp.2 fun X => ?_, mul_inv_cancel_left _ _⟩
  · rw [ha, index_garnirComposition_eq_iff h hg]
    have hb := h1 ((finCongr h).symm X)
    by_cases hX : InBelt i j ((finCongr h).symm X)
    · exact Or.inl ⟨hb.2 hX, hX⟩
    · refine Or.inr ⟨fun h => hX (hb.1 h), hX, ?_⟩
      rw [rowOf_eq_rowPattern, h2, h3 _ hX, ← rowOf_eq_rowPattern h]
      rfl
  · refine Fin.ext ?_
    have e : (a⁻¹ * toFinSucc h (dOf t)).symm X = (toFinSucc h (dOf t)).symm (a X) := rfl
    rw [e]
    refine (hrow (a X)).trans ?_
    rw [← h2, ← rowOf_eq_rowPattern h, ← ha, Equiv.symm_apply_apply]

end QOU.BraidKnot.HeckeCellularGarnirComposition

