/-
# `QOU.BraidKnot.SeminormalCharacterTable` — the Hecke characters of `prop:symbolic-character-table`

Characters of Hoefsmit's seminormal representation
`seminormalRepOf q qi hqi hGU : H_{n+1}(q) → End(K^{SYT μ})` (`HeckeTemperleyLieb.SeminormalRep`,
all three Hecke relations proved), computed as diagonal sums over standard Young tableaux.
Base: a commutative ring `K`, `q ∈ K` a unit with inverse `qi` (`hqi : q * qi = 1`), and
`1 − q^m` a unit for every integer `m ≠ 0` (`hGU : GenericParameter.GenericUnits q`; over a
field this is "`q` not a root of unity"). The seminormal entries
`a(d) = (q − qi)·(1 − q^{−2d})⁻¹` invert exactly those elements, so this is the ring the
statement really needs.

* `seminormalCharacter_σ_zero` — for every shape `μ`: `χ_μ(σ₁) = r_μ q − k_μ qi`, `r_μ` / `k_μ`
  the numbers of tableaux with `1, 2` in a row / a column; `σ₁` is diagonal because `1, 2` always
  sit in the corner.
* `sq_sub_one_mul_seminormalCharacter_σ_zero` — the ring form of `c_μ ∈ ℚ(q²)`:
  `(q² − 1)·χ_μ(σ₁) = (r_μ q² − k_μ)(q − qi)`.
* `seminormalCharacter_σ_zero_of_selfConj` and the four instances `_21`, `_311`, `_321`, `_4111` —
  self-conjugate shapes: `χ_μ(σ₁) = c_μ (q − qi)` with `2 c_μ = #SYT(μ)`, `c = 1, 3, 8, 10`.
* `genMat_mul_genMat_diag`, `genMat_mul_genMat_mul_genMat_diag` — for distinct generators the
  diagonal of a product of two or three seminormal generators is the product of the diagonals
  (no composite of distinct swaps returns a tableau to itself).
* `seminormalCharacter311_*` — on `[3,1,1]`: `χ(σ_iσ_{i+1}) = h²`, `χ(σ_iσ_j) = h² − 2` for
  `|i − j| ≥ 2`, `χ(σ_iσ_{i+1}σ_{i+2}) = −h`, from the six tableaux, their axial distances, and
  ring identities (`alg_*`, `linear_combination` certificates after cancelling the unit
  denominators `1 − q^{2d}`, `1 − qi^{2d}`).

-- Ref: [hoefsmit1974] Hoefsmit, PhD thesis (UBC 1974) — the seminormal form.
-- Ref: [sagan2001] The Symmetric Group, §3.3 (Young's seminormal form).
-/
import HeckeTemperleyLieb.SeminormalRep
import HeckeTemperleyLieb.SeminormalCharacterConnector
import BraidKnotOctonion.ClambdaColumn

open QOU.Mathlib (StandardYoungTableau)
open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.Seminormal

namespace QOU.BraidKnot.SeminormalCharacterTable

attribute [-instance] QOU.BraidKnot.SeminormalCharacterConnector.instFintypeSYT



variable {μ : YoungDiagram} {K : Type*} [CommRing K] (q : K)

local notation "SCC.rowClass" => QOU.BraidKnot.SeminormalCharacterConnector.rowClass
local notation "SCC.colClass" => QOU.BraidKnot.SeminormalCharacterConnector.colClass

/-- The tableaux in which `1` and `2` share a row (decidable form of `SCC.rowClass`). -/
noncomputable def rowClass1 (μ : YoungDiagram) : Finset (StandardYoungTableau μ) :=
  Finset.univ.filter (fun T => (cellOf T 1).1 = (cellOf T (1 + 1)).1)

/-- The tableaux in which `1` and `2` share a column (decidable form of `SCC.colClass`). -/
noncomputable def colClass1 (μ : YoungDiagram) : Finset (StandardYoungTableau μ) :=
  Finset.univ.filter (fun T => (cellOf T 1).2 = (cellOf T (1 + 1)).2)

theorem rowClass1_eq (μ : YoungDiagram) : rowClass1 μ = SCC.rowClass μ := by
  ext T
  simp only [rowClass1, QOU.BraidKnot.SeminormalCharacterConnector.rowClass,
    Finset.mem_filter, Finset.mem_univ, true_and]
  exact Iff.rfl

theorem colClass1_eq (μ : YoungDiagram) : colClass1 μ = SCC.colClass μ := by
  ext T
  simp only [colClass1, QOU.BraidKnot.SeminormalCharacterConnector.colClass,
    Finset.mem_filter, Finset.mem_univ, true_and]
  exact Iff.rfl

theorem axialDist_one_of_mem_rowClass (hn : 2 ≤ μ.cells.card) {T : StandardYoungTableau μ}
    (hT : T ∈ SCC.rowClass μ) : axialDist T 1 = 1 := by
  rw [← rowClass1_eq] at hT
  have hrow : (cellOf T 1).1 = (cellOf T (1 + 1)).1 := (Finset.mem_filter.1 hT).2
  have h1 : (1 : ℕ) ∈ Set.Icc 1 μ.cells.card := ⟨le_rfl, by omega⟩
  have h2 : (1 + 1 : ℕ) ∈ Set.Icc 1 μ.cells.card := ⟨by omega, by omega⟩
  have hm₁ : cellOf T 1 ∈ μ.cells := cellOf_mem T h1
  have hm₂ : cellOf T (1 + 1) ∈ μ.cells := cellOf_mem T h2
  have hμ₁ : ((cellOf T 1).1, (cellOf T 1).2) ∈ μ := by
    rw [← YoungDiagram.mem_cells]; simpa using hm₁
  have hμ₂ : ((cellOf T (1 + 1)).1, (cellOf T (1 + 1)).2) ∈ μ := by
    rw [← YoungDiagram.mem_cells]; simpa using hm₂
  exact axialDist_of_sameRow T hμ₁ (by rw [← hrow] at hμ₂; exact hμ₂) (entry_cellOf T h1)
    (by have := entry_cellOf T h2; rw [← hrow] at this; exact this)

theorem axialDist_one_of_mem_colClass (hn : 2 ≤ μ.cells.card) {T : StandardYoungTableau μ}
    (hT : T ∈ SCC.colClass μ) : axialDist T 1 = -1 := by
  rw [← colClass1_eq] at hT
  have hcol : (cellOf T 1).2 = (cellOf T (1 + 1)).2 := (Finset.mem_filter.1 hT).2
  have h1 : (1 : ℕ) ∈ Set.Icc 1 μ.cells.card := ⟨le_rfl, by omega⟩
  have h2 : (1 + 1 : ℕ) ∈ Set.Icc 1 μ.cells.card := ⟨by omega, by omega⟩
  have hm₁ : cellOf T 1 ∈ μ.cells := cellOf_mem T h1
  have hm₂ : cellOf T (1 + 1) ∈ μ.cells := cellOf_mem T h2
  have hμ₁ : ((cellOf T 1).1, (cellOf T 1).2) ∈ μ := by
    rw [← YoungDiagram.mem_cells]; simpa using hm₁
  have hμ₂ : ((cellOf T (1 + 1)).1, (cellOf T (1 + 1)).2) ∈ μ := by
    rw [← YoungDiagram.mem_cells]; simpa using hm₂
  exact axialDist_of_sameCol T hμ₁ (by rw [← hcol] at hμ₂; exact hμ₂) (entry_cellOf T h1)
    (by have := entry_cellOf T h2; rw [← hcol] at this; exact this)

/-! ## Unit facts and the seminormal parameters as ring relations

The base is a commutative ring `K`; `qi` is the inverse of `q` (`hqi : q * qi = 1`), and
`GenericParameter.GenericUnits q` says that `1 - q^m` is a unit for every integer `m ≠ 0`
(over a field: `q` not a root of unity). These are exactly the denominators the seminormal
entries `a(d) = (q − qi)(1 − q^{−2d})⁻¹` invert. -/

/-- `1 − q^m` is a unit for `m > 0`. -/
theorem isUnit_one_sub_pow (hGU : GenericParameter.GenericUnits q) {m : ℕ} (hm : 0 < m) :
    IsUnit ((1 : K) - q ^ m) := by
  have h := hGU.isUnit (m := (m : ℤ)) (by omega)
  rwa [GenericParameter.rzpow_natCast] at h

/-- `1 − qi^m` is a unit for `m > 0`. -/
theorem isUnit_one_sub_qi_pow {qi : K} (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q)
    {m : ℕ} (hm : 0 < m) : IsUnit ((1 : K) - qi ^ m) := by
  have h := hGU.isUnit (m := -(m : ℤ)) (by omega)
  rwa [GenericParameter.rzpow_neg_natCast, GenericParameter.inverse_eq_of_mul_eq_one hqi] at h

/-- Same-row eigenvalue `a(1) = q`. -/
theorem seminormalParam_one' (qi : K) (hqi : q * qi = 1)
    (hGU : GenericParameter.GenericUnits q) : seminormalParam q 1 = q :=
  seminormalParam_one_of_isUnit q (isUnit_of_mul_eq_one q qi hqi) (hGU.isUnit (by norm_num))

/-- Same-column eigenvalue `a(−1) = −qi`. -/
theorem seminormalParam_neg_one' (qi : K) (hqi : q * qi = 1)
    (hGU : GenericParameter.GenericUnits q) : seminormalParam q (-1) = -qi := by
  rw [seminormalParam_neg_one_of_isUnit q (isUnit_of_mul_eq_one q qi hqi)
    (hGU.isUnit (by norm_num)), GenericParameter.inverse_eq_of_mul_eq_one hqi]

/-- For `d > 0`: `a(d)·(1 − qi^{2d}) = q − qi`. -/
theorem seminormalParam_mul_pos (qi : K) (hqi : q * qi = 1)
    (hGU : GenericParameter.GenericUnits q) (d : ℕ) (hd : 0 < d) :
    seminormalParam q d * (1 - qi ^ (2 * d)) = q - qi := by
  have hz : GenericParameter.rzpow q (-2 * (d : ℤ)) = qi ^ (2 * d) := by
    rw [show (-2 * (d : ℤ)) = -((2 * d : ℕ) : ℤ) by push_cast; ring,
      GenericParameter.rzpow_neg_natCast, GenericParameter.inverse_eq_of_mul_eq_one hqi]
  rw [seminormalParam, hz, GenericParameter.inverse_eq_of_mul_eq_one hqi, mul_assoc,
    Ring.inverse_mul_cancel _ (isUnit_one_sub_qi_pow q hqi hGU (by omega)), mul_one]

/-- For `d > 0`: `a(−d)·(1 − q^{2d}) = q − qi`. -/
theorem seminormalParam_mul_neg (qi : K) (hqi : q * qi = 1)
    (hGU : GenericParameter.GenericUnits q) (d : ℕ) (hd : 0 < d) :
    seminormalParam q (-(d : ℤ)) * (1 - q ^ (2 * d)) = q - qi := by
  have hz : GenericParameter.rzpow q (-2 * -(d : ℤ)) = q ^ (2 * d) := by
    rw [show (-2 * -(d : ℤ)) = ((2 * d : ℕ) : ℤ) by push_cast; ring,
      GenericParameter.rzpow_natCast]
  rw [seminormalParam, hz, GenericParameter.inverse_eq_of_mul_eq_one hqi, mul_assoc,
    Ring.inverse_mul_cancel _ (isUnit_one_sub_pow q hGU (by omega)), mul_one]

theorem diag_sum_genMat_one (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q)
    (hn : 2 ≤ μ.cells.card) :
    ∑ T, genMat q 1 le_rfl hn T T
      = ((SCC.rowClass μ).card : K) * q - ((SCC.colClass μ).card : K) * qi := by
  simp only [genMat_diag]
  have hU : SCC.rowClass μ ∪ SCC.colClass μ = Finset.univ := by
    rw [← rowClass1_eq, ← colClass1_eq, Finset.eq_univ_iff_forall]; intro T
    rw [Finset.mem_union, rowClass1, colClass1, Finset.mem_filter, Finset.mem_filter]
    rcases QOU.BraidKnot.SeminormalCharacterConnector.sameRow12_or_sameCol12 T hn with h | h
    · exact Or.inl ⟨Finset.mem_univ T, h⟩
    · exact Or.inr ⟨Finset.mem_univ T, h⟩
  rw [← hU, Finset.sum_union (QOU.BraidKnot.SeminormalCharacterConnector.disjoint_rowClass_colClass hn)]
  have hr : ∑ T ∈ SCC.rowClass μ, seminormalParam q (axialDist T 1)
      = ∑ _T ∈ SCC.rowClass μ, q := Finset.sum_congr rfl (fun T hT => by
        rw [axialDist_one_of_mem_rowClass hn hT, seminormalParam_one' q qi hqi hGU])
  have hc : ∑ T ∈ SCC.colClass μ, seminormalParam q (axialDist T 1)
      = ∑ _T ∈ SCC.colClass μ, -qi := Finset.sum_congr rfl (fun T hT => by
        rw [axialDist_one_of_mem_colClass hn hT, seminormalParam_neg_one' q qi hqi hGU])
  rw [hr, hc, Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
  ring

theorem genMat_apply_eq_zero_of_ne (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T S : StandardYoungTableau μ} (hne : T ≠ S)
    (h : ∀ hadm : SwapAdmissible S k, swapTableau S k hk hkn hadm ≠ T) :
    genMat q k hk hkn T S = 0 := by
  by_cases hadm : SwapAdmissible S k
  · exact genMat_apply_of_ne q k hk hkn hne hadm (h hadm).symm
  · exact genMat_of_not_admissible q k hk hkn hne hadm

theorem ne_of_entry_ne {T S : StandardYoungTableau μ} (i j : ℕ)
    (h : T.entry i j ≠ S.entry i j) : T ≠ S := fun e => h (by rw [e])

theorem swapVal_two_ne {k l : ℕ} (h : k ≠ l) : swapVal k (swapVal l l) ≠ l := by
  unfold swapVal; split_ifs <;> omega

theorem swapVal_two_min_ne {l m : ℕ} (h : l ≠ m) :
    swapVal l (swapVal m (min l m)) ≠ min l m := by
  unfold swapVal; split_ifs <;> omega

theorem swapVal_three_min_ne {k l m : ℕ} (hkl : k ≠ l) (hkm : k ≠ m) (hlm : l ≠ m) :
    swapVal k (swapVal l (swapVal m (min k (min l m)))) ≠ min k (min l m) := by
  unfold swapVal; split_ifs <;> omega

/-- For distinct generators `σ_k`, `σ_l`, the diagonal entry of the product is the product
of the diagonal entries: the swap `s_l·T` is never brought back to `T` by `s_k`. -/
theorem genMat_mul_genMat_diag {k l : ℕ} (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (hl : 1 ≤ l) (hln : l + 1 ≤ μ.cells.card) (hkl : k ≠ l) (T : StandardYoungTableau μ) :
    (genMat q k hk hkn * genMat q l hl hln) T T
      = seminormalParam q (axialDist T k) * seminormalParam q (axialDist T l) := by
  by_cases hadm : SwapAdmissible T l
  · rw [genMat_mul_apply q l hl hln _ hadm T, genMat_diag]
    have hlI : l ∈ Set.Icc 1 μ.cells.card := ⟨hl, by omega⟩
    have hz : genMat q k hk hkn T (swapTableau T l hl hln hadm) = 0 := by
      refine genMat_apply_eq_zero_of_ne q k hk hkn (swapTableau_ne T hl hln hadm).symm ?_
      intro hadm'
      refine (ne_of_entry_ne (cellOf T l).1 (cellOf T l).2 ?_)
      rw [swapTableau_entry, swapTableau_entry, entry_cellOf T hlI]
      exact swapVal_two_ne hkl
    rw [hz, zero_mul, add_zero]
  · rw [genMat_mul_apply_of_not_admissible q l hl hln _ hadm T, genMat_diag]

/-- For three pairwise distinct generators the diagonal entry of the product is again the
product of the diagonal entries. -/
theorem genMat_mul_genMat_mul_genMat_diag {k l m : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hl : 1 ≤ l) (hln : l + 1 ≤ μ.cells.card) (hm : 1 ≤ m)
    (hmn : m + 1 ≤ μ.cells.card) (hkl : k ≠ l) (hkm : k ≠ m) (hlm : l ≠ m)
    (T : StandardYoungTableau μ) :
    (genMat q k hk hkn * genMat q l hl hln * genMat q m hm hmn) T T
      = seminormalParam q (axialDist T k) * seminormalParam q (axialDist T l)
        * seminormalParam q (axialDist T m) := by
  have hmI : m ∈ Set.Icc 1 μ.cells.card := ⟨hm, by omega⟩
  have hjI : min l m ∈ Set.Icc 1 μ.cells.card := ⟨le_min hl hm, by omega⟩
  have hj3I : min k (min l m) ∈ Set.Icc 1 μ.cells.card :=
    ⟨le_min hk (le_min hl hm), by omega⟩
  by_cases hadm : SwapAdmissible T m
  · rw [genMat_mul_apply q m hm hmn _ hadm T, genMat_mul_genMat_diag q hk hkn hl hln hkl T]
    set U := swapTableau T m hm hmn hadm with hU
    have hAU : genMat q k hk hkn T U = 0 := by
      refine genMat_apply_eq_zero_of_ne q k hk hkn (swapTableau_ne T hm hmn hadm).symm ?_
      intro hadm'
      refine (ne_of_entry_ne (cellOf T m).1 (cellOf T m).2 ?_)
      rw [swapTableau_entry, hU, swapTableau_entry, entry_cellOf T hmI]
      exact swapVal_two_ne hkm
    have hz : (genMat q k hk hkn * genMat q l hl hln) T U = 0 := by
      by_cases hadmU : SwapAdmissible U l
      · rw [genMat_mul_apply q l hl hln _ hadmU T, hAU]
        set V := swapTableau U l hl hln hadmU with hV
        have hAV : genMat q k hk hkn T V = 0 := by
          have hTV : T ≠ V := by
            refine ne_of_entry_ne (cellOf T (min l m)).1 (cellOf T (min l m)).2 ?_
            rw [hV, swapTableau_entry, hU, swapTableau_entry, entry_cellOf T hjI]
            exact (swapVal_two_min_ne hlm).symm
          refine genMat_apply_eq_zero_of_ne q k hk hkn hTV ?_
          intro hadm'
          refine (ne_of_entry_ne (cellOf T (min k (min l m))).1
            (cellOf T (min k (min l m))).2 ?_)
          rw [swapTableau_entry, hV, swapTableau_entry, hU, swapTableau_entry,
            entry_cellOf T hj3I]
          exact swapVal_three_min_ne hkl hkm hlm
        rw [hAV]; ring
      · rw [genMat_mul_apply_of_not_admissible q l hl hln _ hadmU T, hAU, zero_mul]
    rw [hz, zero_mul, add_zero]
  · rw [genMat_mul_apply_of_not_admissible q m hm hmn _ hadm T,
      genMat_mul_genMat_diag q hk hkn hl hln hkl T]


/-! ## The shape `[3,1,1]` and its six standard tableaux -/

/-- The hook shape `[3,1,1]`. -/
abbrev μ311 : YoungDiagram := YoungDiagram.ofRowLens [3, 1, 1] (by decide)

theorem card_cells_μ311 : μ311.cells.card = 5 := by
  rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl

theorem card_syt311 : Fintype.card (StandardYoungTableau μ311) = 6 := by
  rw [← Nat.card_eq_fintype_card, ← QOU.Mathlib.numStandardYoungTableaux_eq_natCard,
    ← QOU.Mathlib.SYTEnum.numSYTenum_eq_numStandardYoungTableaux,
    QOU.Mathlib.SYTEnum.numSYTenum_eq_dimHLF _ (by decide) (by decide)]
  decide

/-- A standard tableau of shape `[3,1,1]` from its row-major filling. -/
def tab (a : List ℕ) (hp : a.Perm ((List.range ([3, 1, 1] : List ℕ).sum).map (· + 1)))
    (hs : QOU.Mathlib.SYTEnum.isStdFilling [3, 1, 1] a = true) : StandardYoungTableau μ311 :=
  QOU.Mathlib.SYTEnum.listToSYT (by decide) a hp hs

theorem axialDist_eq_of {ν : YoungDiagram} (T : StandardYoungTableau ν) (k : ℕ) (c c' : ℕ × ℕ)
    (hc : c ∈ ν.cells) (hc' : c' ∈ ν.cells) (he : T.entry c.1 c.2 = k)
    (he' : T.entry c'.1 c'.2 = k + 1) :
    axialDist T k = ((c'.2 : ℤ) - c'.1) - ((c.2 : ℤ) - c.1) := by
  rw [axialDist, cellOf_unique T hc he, cellOf_unique T hc' he']
  rfl

/-- The standard tableau of shape `[3,1,1]` with row-major filling `[1, 2, 3, 4, 5]`. -/
def t1 : StandardYoungTableau μ311 := tab [1, 2, 3, 4, 5] (by decide) (by decide)

/-- The standard tableau of shape `[3,1,1]` with row-major filling `[1, 2, 4, 3, 5]`. -/
def t2 : StandardYoungTableau μ311 := tab [1, 2, 4, 3, 5] (by decide) (by decide)

/-- The standard tableau of shape `[3,1,1]` with row-major filling `[1, 2, 5, 3, 4]`. -/
def t3 : StandardYoungTableau μ311 := tab [1, 2, 5, 3, 4] (by decide) (by decide)

/-- The standard tableau of shape `[3,1,1]` with row-major filling `[1, 3, 4, 2, 5]`. -/
def t4 : StandardYoungTableau μ311 := tab [1, 3, 4, 2, 5] (by decide) (by decide)

/-- The standard tableau of shape `[3,1,1]` with row-major filling `[1, 3, 5, 2, 4]`. -/
def t5 : StandardYoungTableau μ311 := tab [1, 3, 5, 2, 4] (by decide) (by decide)

/-- The standard tableau of shape `[3,1,1]` with row-major filling `[1, 4, 5, 2, 3]`. -/
def t6 : StandardYoungTableau μ311 := tab [1, 4, 5, 2, 3] (by decide) (by decide)

theorem axialDist_t1_1 : axialDist t1 1 = 1 := by
  rw [axialDist_eq_of t1 1 (0, 0) (0, 1) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t1_2 : axialDist t1 2 = 1 := by
  rw [axialDist_eq_of t1 2 (0, 1) (0, 2) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t1_3 : axialDist t1 3 = -3 := by
  rw [axialDist_eq_of t1 3 (0, 2) (1, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t1_4 : axialDist t1 4 = -1 := by
  rw [axialDist_eq_of t1 4 (1, 0) (2, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t2_1 : axialDist t2 1 = 1 := by
  rw [axialDist_eq_of t2 1 (0, 0) (0, 1) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t2_2 : axialDist t2 2 = -2 := by
  rw [axialDist_eq_of t2 2 (0, 1) (1, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t2_3 : axialDist t2 3 = 3 := by
  rw [axialDist_eq_of t2 3 (1, 0) (0, 2) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t2_4 : axialDist t2 4 = -4 := by
  rw [axialDist_eq_of t2 4 (0, 2) (2, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t3_1 : axialDist t3 1 = 1 := by
  rw [axialDist_eq_of t3 1 (0, 0) (0, 1) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t3_2 : axialDist t3 2 = -2 := by
  rw [axialDist_eq_of t3 2 (0, 1) (1, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t3_3 : axialDist t3 3 = -1 := by
  rw [axialDist_eq_of t3 3 (1, 0) (2, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t3_4 : axialDist t3 4 = 4 := by
  rw [axialDist_eq_of t3 4 (2, 0) (0, 2) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t4_1 : axialDist t4 1 = -1 := by
  rw [axialDist_eq_of t4 1 (0, 0) (1, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t4_2 : axialDist t4 2 = 2 := by
  rw [axialDist_eq_of t4 2 (1, 0) (0, 1) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t4_3 : axialDist t4 3 = 1 := by
  rw [axialDist_eq_of t4 3 (0, 1) (0, 2) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t4_4 : axialDist t4 4 = -4 := by
  rw [axialDist_eq_of t4 4 (0, 2) (2, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t5_1 : axialDist t5 1 = -1 := by
  rw [axialDist_eq_of t5 1 (0, 0) (1, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t5_2 : axialDist t5 2 = 2 := by
  rw [axialDist_eq_of t5 2 (1, 0) (0, 1) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t5_3 : axialDist t5 3 = -3 := by
  rw [axialDist_eq_of t5 3 (0, 1) (2, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t5_4 : axialDist t5 4 = 4 := by
  rw [axialDist_eq_of t5 4 (2, 0) (0, 2) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t6_1 : axialDist t6 1 = -1 := by
  rw [axialDist_eq_of t6 1 (0, 0) (1, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t6_2 : axialDist t6 2 = -1 := by
  rw [axialDist_eq_of t6 2 (1, 0) (2, 0) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t6_3 : axialDist t6 3 = 3 := by
  rw [axialDist_eq_of t6 3 (2, 0) (0, 1) (by decide) (by decide) rfl rfl]; norm_num

theorem axialDist_t6_4 : axialDist t6 4 = 1 := by
  rw [axialDist_eq_of t6 4 (0, 1) (0, 2) (by decide) (by decide) rfl rfl]; norm_num

/-- The six tableaux, listed. -/
def tabs311 : Fin 6 → StandardYoungTableau μ311 := ![t1, t2, t3, t4, t5, t6]

theorem tabs311_bijective : Function.Bijective tabs311 := by
  have hk : Function.Injective (fun i => ((tabs311 i).entry 0 1, (tabs311 i).entry 0 2)) := by
    decide
  refine (Fintype.bijective_iff_injective_and_card tabs311).2 ⟨Function.Injective.of_comp (f := fun T : StandardYoungTableau μ311 => (T.entry 0 1, T.entry 0 2)) hk, ?_⟩
  rw [card_syt311, Fintype.card_fin]

/-- **Every sum over `SYT([3,1,1])` is the sum over the six listed tableaux.** -/
theorem sum_syt311 {M : Type*} [AddCommMonoid M] (f : StandardYoungTableau μ311 → M) :
    ∑ T, f T = f t1 + f t2 + f t3 + f t4 + f t5 + f t6 := by
  rw [← tabs311_bijective.sum_comp f, Fin.sum_univ_six]
  rfl

/-! ## Ring identities behind the `[3,1,1]` traces -/

theorem alg_adj12 (q qi A2 B2 : K) (h0 : q * qi = 1) (hA2 : A2 * (1 - qi ^ 4) = q - qi) (hB2 : B2 * (1 - q ^ 4) = q - qi)
    (hD : IsUnit ((1 - q^4)*(1 - qi^4))) :
    -2*A2*qi + 2*B2*q + q^2 + qi^2 = (q - qi)^2 := by
  apply hD.mul_left_cancel
  linear_combination (-2*qi*(1 - q^4)) * hA2 + (-2*q*qi^4 + 2*q) * hB2 + (2*q^4*qi^4 + 2*q^3*qi^3 - 2*q^3*qi + 2*q^2*qi^2 - 2*q^2 - 2*q*qi^3 + 2*q*qi - 2*qi^2) * h0

theorem alg_adj23 (q qi A2 A3 B2 B3 : K) (h0 : q * qi = 1) (hA2 : A2 * (1 - qi ^ 4) = q - qi) (hA3 : A3 * (1 - qi ^ 6) = q - qi) (hB2 : B2 * (1 - q ^ 4) = q - qi) (hB3 : B3 * (1 - q ^ 6) = q - qi)
    (hD : IsUnit ((1 - q^4)*(1 - q^6)*(1 - qi^4)*(1 - qi^6))) :
    A2*B3 + A2*q + A3*B2 - A3*qi - B2*qi + B3*q = (q - qi)^2 := by
  apply hD.mul_left_cancel
  linear_combination ((1 - q^4)*(1 - q^6)*(1 - qi^6)*(B3 + q)) * hA2 + ((1 - q^6)*(1 - qi^6)*(-A3*qi^4 + A3 + qi^5 - qi)) * hB2 + ((1 - q^6)*(-q^4*qi^5 + q^4*qi - q*qi^4 + q + 2*qi^5 - 2*qi)) * hA3 + (-q^5*qi^10 + 2*q^5*qi^6 + q^5*qi^4 - 2*q^5 - q^4*qi^7 + q^4*qi + q*qi^10 - 2*q*qi^6 - q*qi^4 + 2*q + qi^7 - qi) * hB3 + (-q^11*qi^9 + q^11*qi^3 + 2*q^10*qi^10 - q^10*qi^8 - q^10*qi^6 - q^10*qi^4 + q^10*qi^2 - q^9*qi^11 + 2*q^9*qi^9 - q^9*qi^5 - q^9*qi^3 + q^9*qi - q^8*qi^10 + 2*q^8*qi^8 - q^8*qi^4 - q^8*qi^2 + q^8 + 2*q^7*qi^7 - q^7*qi^3 - q^7*qi - q^6*qi^10 + 2*q^6*qi^6 - 2*q^6*qi^4 - q^6*qi^2 + 2*q^6 - q^5*qi^9 + 6*q^5*qi^5 - 2*q^5*qi^3 - 3*q^5*qi - q^4*qi^10 - q^4*qi^8 - 2*q^4*qi^6 + 6*q^4*qi^4 - 2*q^4*qi^2 + q^3*qi^11 - q^3*qi^9 - q^3*qi^7 - 2*q^3*qi^5 + 6*q^3*qi^3 - 3*q^3*qi + q^2*qi^10 - q^2*qi^8 - q^2*qi^6 - 2*q^2*qi^4 + 6*q^2*qi^2 - 3*q^2 + q*qi^9 - q*qi^7 - 3*q*qi^5 - 3*q*qi^3 + 6*q*qi + qi^8 + 2*qi^6 - 3*qi^2) * h0

theorem alg_adj34 (q qi A3 A4 B3 B4 : K) (h0 : q * qi = 1) (hA3 : A3 * (1 - qi ^ 6) = q - qi) (hA4 : A4 * (1 - qi ^ 8) = q - qi) (hB3 : B3 * (1 - q ^ 6) = q - qi) (hB4 : B4 * (1 - q ^ 8) = q - qi)
    (hD : IsUnit ((1 - q^6)*(1 - q^8)*(1 - qi^6)*(1 - qi^8))) :
    A3*B4 + A3*q + A4*B3 - A4*qi - B3*qi + B4*q = (q - qi)^2 := by
  apply hD.mul_left_cancel
  linear_combination ((1 - q^6)*(1 - q^8)*(1 - qi^8)*(B4 + q)) * hA3 + ((1 - q^8)*(1 - qi^8)*(-A4*qi^6 + A4 + qi^7 - qi)) * hB3 + ((1 - q^8)*(-q^6*qi^7 + q^6*qi - q*qi^6 + q + 2*qi^7 - 2*qi)) * hA4 + (-q^7*qi^14 + 2*q^7*qi^8 + q^7*qi^6 - 2*q^7 - q^6*qi^9 + q^6*qi + q*qi^14 - 2*q*qi^8 - q*qi^6 + 2*q + qi^9 - qi) * hB4 + (-q^15*qi^13 + q^15*qi^5 + 2*q^14*qi^14 - q^14*qi^12 - q^14*qi^8 - q^14*qi^6 + q^14*qi^4 - q^13*qi^15 + 2*q^13*qi^13 - q^13*qi^11 + q^13*qi^9 - q^13*qi^7 - q^13*qi^5 + q^13*qi^3 - q^12*qi^14 + 2*q^12*qi^12 - q^12*qi^10 + q^12*qi^8 - q^12*qi^6 - q^12*qi^4 + q^12*qi^2 - q^11*qi^13 + 2*q^11*qi^11 - q^11*qi^9 + q^11*qi^7 - q^11*qi^5 - q^11*qi^3 + q^11*qi - q^10*qi^12 + 2*q^10*qi^10 - q^10*qi^8 + q^10*qi^6 - q^10*qi^4 - q^10*qi^2 + q^10 + q^9*qi^13 - q^9*qi^11 + 2*q^9*qi^9 - q^9*qi^7 + q^9*qi^5 - q^9*qi^3 - q^9*qi - q^8*qi^14 + q^8*qi^12 - q^8*qi^10 + 2*q^8*qi^8 - 3*q^8*qi^6 + q^8*qi^4 - q^8*qi^2 + 2*q^8 - q^7*qi^13 + q^7*qi^11 - q^7*qi^9 + 6*q^7*qi^7 - 3*q^7*qi^5 + q^7*qi^3 - 3*q^7*qi - q^6*qi^14 - q^6*qi^12 + q^6*qi^10 - 3*q^6*qi^8 + 6*q^6*qi^6 - 3*q^6*qi^4 + q^6*qi^2 + q^5*qi^15 - q^5*qi^13 - q^5*qi^11 + q^5*qi^9 - 3*q^5*qi^7 + 6*q^5*qi^5 - 3*q^5*qi^3 + q^4*qi^14 - q^4*qi^12 - q^4*qi^10 + q^4*qi^8 - 3*q^4*qi^6 + 6*q^4*qi^4 - 3*q^4*qi^2 + q^3*qi^13 - q^3*qi^11 - q^3*qi^9 + q^3*qi^7 - 3*q^3*qi^5 + 6*q^3*qi^3 - 3*q^3*qi + q^2*qi^12 - q^2*qi^10 - q^2*qi^8 + q^2*qi^6 - 3*q^2*qi^4 + 6*q^2*qi^2 - 3*q^2 + q*qi^11 - q*qi^9 - 3*q*qi^7 - 3*q*qi^3 + 6*q*qi + qi^10 + 2*qi^8 - 3*qi^2) * h0

theorem alg_far13 (q qi A3 B3 : K) (h0 : q * qi = 1) (hA3 : A3 * (1 - qi ^ 6) = q - qi) (hB3 : B3 * (1 - q ^ 6) = q - qi)
    (hD : IsUnit ((1 - q^6)*(1 - qi^6))) :
    A3*q - A3*qi + B3*q - B3*qi - 2*q*qi = (q - qi)^2 - 2 := by
  apply hD.mul_left_cancel
  linear_combination ((1 - q^6)*(q - qi)) * hA3 + (-q*qi^6 + q + qi^7 - qi) * hB3 + (-q^7*qi^5 - q^6*qi^4 + 2*q^6 - q^5*qi^7 + 2*q^5*qi^5 - q^5*qi^3 - q^4*qi^6 + 2*q^4*qi^4 - q^4*qi^2 - q^3*qi^5 + 2*q^3*qi^3 - q^3*qi - q^2*qi^4 + 2*q^2*qi^2 - q^2 - q*qi^3 + 2*q*qi + 2*qi^6 - qi^2 - 2) * h0

theorem alg_far14 (q qi A4 B4 : K) (h0 : q * qi = 1) (hA4 : A4 * (1 - qi ^ 8) = q - qi) (hB4 : B4 * (1 - q ^ 8) = q - qi)
    (hD : IsUnit ((1 - q^8)*(1 - qi^8))) :
    A4*q - A4*qi + B4*q - B4*qi - 2*q*qi = (q - qi)^2 - 2 := by
  apply hD.mul_left_cancel
  linear_combination ((1 - q^8)*(q - qi)) * hA4 + (-q*qi^8 + q + qi^9 - qi) * hB4 + (-q^9*qi^7 - q^8*qi^6 + 2*q^8 - q^7*qi^9 + 2*q^7*qi^7 - q^7*qi^5 - q^6*qi^8 + 2*q^6*qi^6 - q^6*qi^4 - q^5*qi^7 + 2*q^5*qi^5 - q^5*qi^3 - q^4*qi^6 + 2*q^4*qi^4 - q^4*qi^2 - q^3*qi^5 + 2*q^3*qi^3 - q^3*qi - q^2*qi^4 + 2*q^2*qi^2 - q^2 - q*qi^3 + 2*q*qi + 2*qi^8 - qi^2 - 2) * h0

theorem alg_far24 (q qi A2 A4 B2 B4 : K) (h0 : q * qi = 1) (hA2 : A2 * (1 - qi ^ 4) = q - qi) (hA4 : A4 * (1 - qi ^ 8) = q - qi) (hB2 : B2 * (1 - q ^ 4) = q - qi) (hB4 : B4 * (1 - q ^ 8) = q - qi)
    (hD : IsUnit ((1 - q^4)*(1 - q^8)*(1 - qi^4)*(1 - qi^8))) :
    A2*A4 + A2*B4 + A4*B2 + B2*B4 - 2*q*qi = (q - qi)^2 - 2 := by
  apply hD.mul_left_cancel
  linear_combination ((1 - q^4)*(1 - q^8)*(1 - qi^8)*(A4 + B4)) * hA2 + ((1 - q^8)*(1 - qi^8)*(-A4*qi^4 + A4 - B4*qi^4 + B4)) * hB2 + ((1 - q^8)*(-q^5 + q^4*qi - q*qi^4 + 2*q + qi^5 - 2*qi)) * hA4 + (q^5*qi^8 - q^5 - q^4*qi^9 + q^4*qi + q*qi^12 - 2*q*qi^8 - q*qi^4 + 2*q - qi^13 + 2*qi^9 + qi^5 - 2*qi) * hB4 + (-q^13*qi^11 + q^13*qi^7 + q^13*qi^3 - q^12*qi^10 + q^12*qi^6 + q^12*qi^2 - 2*q^12 - q^11*qi^13 + 2*q^11*qi^11 - 2*q^11*qi^7 + 2*q^11*qi^5 - 2*q^11*qi^3 + q^11*qi - q^10*qi^12 + 2*q^10*qi^10 - 2*q^10*qi^6 + 2*q^10*qi^4 - 2*q^10*qi^2 + q^10 + 2*q^9*qi^9 - q^9*qi^7 - 2*q^9*qi^5 + 2*q^9*qi^3 - 2*q^9*qi + 2*q^8*qi^8 - q^8*qi^6 - 4*q^8*qi^4 + 2*q^8*qi^2 + 2*q^8 + q^7*qi^13 - 2*q^7*qi^11 - q^7*qi^9 + 4*q^7*qi^7 - q^7*qi^5 - 2*q^7*qi^3 + q^7*qi + q^6*qi^12 - 2*q^6*qi^10 - q^6*qi^8 + 4*q^6*qi^6 - q^6*qi^4 - 2*q^6*qi^2 + q^6 + 2*q^5*qi^11 - 2*q^5*qi^9 - q^5*qi^7 + 4*q^5*qi^5 - 2*q^5*qi^3 - 2*q^5*qi + 2*q^4*qi^10 - 4*q^4*qi^8 - q^4*qi^6 + 4*q^4*qi^4 - 2*q^4*qi^2 + 2*q^4 + q^3*qi^13 - 2*q^3*qi^11 + 2*q^3*qi^9 - 2*q^3*qi^7 - 2*q^3*qi^5 + 6*q^3*qi^3 - 3*q^3*qi + q^2*qi^12 - 2*q^2*qi^10 + 2*q^2*qi^8 - 2*q^2*qi^6 - 2*q^2*qi^4 + 6*q^2*qi^2 - 3*q^2 + q*qi^11 - 2*q*qi^9 + q*qi^7 - 2*q*qi^5 - 3*q*qi^3 + 6*q*qi - 2*qi^12 + qi^10 + 2*qi^8 + qi^6 + 2*qi^4 - 3*qi^2 - 2) * h0

theorem alg_tri123 (q qi A2 A3 B2 B3 : K) (h0 : q * qi = 1) (hA2 : A2 * (1 - qi ^ 4) = q - qi) (hA3 : A3 * (1 - qi ^ 6) = q - qi) (hB2 : B2 * (1 - q ^ 4) = q - qi) (hB3 : B3 * (1 - q ^ 6) = q - qi)
    (hD : IsUnit ((1 - q^4)*(1 - q^6)*(1 - qi^4)*(1 - qi^6))) :
    -A2*B3*qi - A2*q*qi + A3*B2*q + A3*qi^2 - B2*q*qi + B3*q^2 = -q + qi := by
  apply hD.mul_left_cancel
  linear_combination ((1 - q^4)*(1 - q^6)*(1 - qi^6)*(-B3*qi - q*qi)) * hA2 + ((1 - q^6)*(1 - qi^6)*(-A3*q*qi^4 + A3*q + q*qi^5 - q*qi)) * hB2 + ((1 - q^6)*(q^4*qi^6 - q^4*qi^2 - q^2*qi^4 + q^2 + q*qi^5 - q*qi - qi^6 + qi^2)) * hA3 + (-q^6*qi^10 + q^6*qi^6 + q^6*qi^4 - q^6 - q^5*qi^7 + q^5*qi + q^4*qi^8 - q^4*qi^2 + q^2*qi^10 - q^2*qi^6 - q^2*qi^4 + q^2 + q*qi^7 - q*qi - qi^8 + qi^2) * hB3 + (q^11*qi^6 - q^11 + q^10*qi^9 - q^10*qi^7 - q^10*qi^5 - q^10*qi^3 + 2*q^10*qi - q^9*qi^10 + q^9*qi^8 + q^9*qi^6 - 2*q^9*qi^2 + q^9 - q^8*qi^9 + q^8*qi^7 + q^8*qi^5 + q^8*qi^3 - 2*q^8*qi + q^7*qi^10 - q^7*qi^8 - q^7*qi^6 - 2*q^7*qi^4 + q^7*qi^2 + 2*q^7 - q^6*qi^11 - q^6*qi^9 + q^6*qi^7 + 4*q^6*qi^5 - 3*q^6*qi + q^5*qi^10 - q^5*qi^8 - 4*q^5*qi^6 + 2*q^5*qi^4 + q^5*qi^2 + q^5 + 2*q^4*qi^7 - 2*q^4*qi^5 + 3*q^4*qi^3 - 3*q^4*qi + q^3*qi^10 - q^3*qi^8 - 3*q^3*qi^4 + 5*q^3*qi^2 - 2*q^3 + 2*q^2*qi^9 - q^2*qi^7 - q^2*qi^5 - 5*q^2*qi^3 + 5*q^2*qi - 2*q*qi^10 + 2*q*qi^8 + 3*q*qi^6 + 3*q*qi^4 - 5*q*qi^2 - q + qi^11 - qi^9 - 2*qi^7 - qi^5 + 2*qi^3 + qi) * h0

theorem alg_tri234 (q qi A2 A3 A4 B2 B3 B4 : K) (h0 : q * qi = 1) (hA2 : A2 * (1 - qi ^ 4) = q - qi) (hA3 : A3 * (1 - qi ^ 6) = q - qi) (hA4 : A4 * (1 - qi ^ 8) = q - qi) (hB2 : B2 * (1 - q ^ 4) = q - qi) (hB3 : B3 * (1 - q ^ 6) = q - qi) (hB4 : B4 * (1 - q ^ 8) = q - qi)
    (hD : IsUnit ((1 - q^4)*(1 - q^6)*(1 - q^8)*(1 - qi^4)*(1 - qi^6)*(1 - qi^8))) :
    A2*A4*B3 + A2*B4*q + A3*B2*B4 - A3*q*qi - A4*B2*qi - B3*q*qi = -q + qi := by
  apply hD.mul_left_cancel
  linear_combination ((1 - q^4)*(1 - q^6)*(1 - q^8)*(1 - qi^6)*(1 - qi^8)*(A4*B3 + B4*q)) * hA2 + ((1 - q^6)*(1 - q^8)*(1 - qi^6)*(1 - qi^8)*(-A3*B4*qi^4 + A3*B4 + A4*qi^5 - A4*qi)) * hB2 + ((1 - q^6)*(1 - q^8)*(1 - qi^8)*(-B4*q*qi^4 + B4*q + B4*qi^5 - B4*qi - q^5*qi^5 + q^5*qi + q*qi^5 - q*qi)) * hA3 + ((1 - q^8)*(1 - qi^8)*(A4*q^5*qi^6 - A4*q^5 - A4*q^4*qi^7 + A4*q^4*qi - A4*q*qi^6 + A4*q + A4*qi^7 - A4*qi + q^5*qi^11 - q^5*qi^7 - q^5*qi^5 + q^5*qi - q*qi^11 + q*qi^7 + q*qi^5 - q*qi)) * hB3 + ((1 - q^8)*(q^7*qi^11 - q^7*qi^7 - q^7*qi^5 + q^7*qi - q^6*qi^12 + q^6*qi^8 + 2*q^6*qi^6 - q^6*qi^2 - q^6 - 2*q^5*qi^7 + 2*q^5*qi + q^4*qi^8 - q^4*qi^2 - q^2*qi^6 + q^2 - q*qi^11 + 3*q*qi^7 + q*qi^5 - 3*q*qi + qi^12 - 2*qi^8 - qi^6 + 2*qi^2)) * hA4 + (q^12*qi^14 - q^12*qi^8 - q^12*qi^6 + q^12 - q^11*qi^15 + q^11*qi^9 + q^11*qi^7 - q^11*qi - q^8*qi^14 - q^8*qi^12 + 2*q^8*qi^8 + q^8*qi^6 + q^8*qi^4 - 2*q^8 + q^7*qi^15 + 2*q^7*qi^13 - 3*q^7*qi^9 - q^7*qi^7 - 2*q^7*qi^5 + 3*q^7*qi - 2*q^6*qi^14 + q^6*qi^10 + q^6*qi^8 + 2*q^6*qi^6 - q^6*qi^2 - q^6 + q^5*qi^15 - q^5*qi^9 - q^5*qi^7 + q^5*qi + q^2*qi^14 + q^2*qi^12 - 2*q^2*qi^8 - q^2*qi^6 - q^2*qi^4 + 2*q^2 - q*qi^15 - 2*q*qi^13 + 3*q*qi^9 + q*qi^7 + 2*q*qi^5 - 3*q*qi + qi^14 - qi^10 - qi^6 + qi^2) * hB4 + (q^19*qi^12 - q^19*qi^8 - q^19*qi^4 + q^19 + q^18*qi^17 - 2*q^18*qi^13 + 2*q^18*qi^5 - q^18*qi - q^17*qi^18 + q^17*qi^16 + q^17*qi^14 - q^17*qi^12 + q^17*qi^10 - q^17*qi^8 - q^17*qi^6 + q^17*qi^4 - q^16*qi^17 + q^16*qi^15 + q^16*qi^13 - q^16*qi^11 + q^16*qi^9 - q^16*qi^7 - q^16*qi^5 + q^16*qi^3 - q^15*qi^16 + q^15*qi^14 - 2*q^15*qi^10 + 2*q^15*qi^8 + q^15*qi^4 + q^15*qi^2 - 2*q^15 - q^14*qi^17 - q^14*qi^15 + 3*q^14*qi^13 + 3*q^14*qi^11 - 2*q^14*qi^9 - q^14*qi^7 - 5*q^14*qi^5 + 4*q^14*qi + 2*q^13*qi^18 - q^13*qi^16 - 3*q^13*qi^14 - q^13*qi^12 + q^13*qi^10 + 2*q^13*qi^8 + 5*q^13*qi^6 - 2*q^13*qi^4 - q^13*qi^2 - 2*q^13 - q^12*qi^19 + q^12*qi^17 + q^12*qi^13 + q^12*qi^11 - 4*q^12*qi^7 + q^12*qi^5 - 3*q^12*qi^3 + 4*q^12*qi + q^11*qi^16 - 3*q^11*qi^14 - q^11*qi^12 + 5*q^11*qi^8 - q^11*qi^6 + 3*q^11*qi^4 - 4*q^11*qi^2 - q^10*qi^17 + 2*q^10*qi^15 - q^10*qi^13 - q^10*qi^9 + 3*q^10*qi^7 - 2*q^10*qi^5 + 2*q^10*qi^3 - 2*q^10*qi - q^9*qi^16 + 2*q^9*qi^14 + q^9*qi^10 - 2*q^9*qi^8 - q^9*qi^6 - 4*q^9*qi^4 + 2*q^9*qi^2 + 3*q^9 + q^8*qi^19 + q^8*qi^17 - 2*q^8*qi^15 - 2*q^8*qi^13 - 5*q^8*qi^11 + 2*q^8*qi^9 + 7*q^8*qi^7 + 5*q^8*qi^5 - 2*q^8*qi^3 - 5*q^8*qi + q^7*qi^16 + q^7*qi^14 + 4*q^7*qi^12 - 3*q^7*qi^10 - 7*q^7*qi^8 + 2*q^7*qi^6 - q^7*qi^4 + 3*q^7 + q^6*qi^17 - 5*q^6*qi^13 + q^6*qi^11 + q^6*qi^9 - 2*q^6*qi^7 + 11*q^6*qi^5 - 7*q^6*qi - 2*q^5*qi^18 + q^5*qi^16 + 5*q^5*qi^14 - q^5*qi^12 + 2*q^5*qi^10 - 5*q^5*qi^8 - 11*q^5*qi^6 + 8*q^5*qi^4 + 2*q^5*qi^2 + q^5 + q^4*qi^19 - q^4*qi^17 - q^4*qi^15 + 2*q^4*qi^13 - 3*q^4*qi^11 + 4*q^4*qi^9 + q^4*qi^7 - 8*q^4*qi^5 + 9*q^4*qi^3 - 4*q^4*qi - q^3*qi^16 + 3*q^3*qi^12 - 2*q^3*qi^10 + 2*q^3*qi^8 - 9*q^3*qi^4 + 10*q^3*qi^2 - 3*q^3 - q^2*qi^15 + q^2*qi^13 + 4*q^2*qi^11 - 2*q^2*qi^9 - 2*q^2*qi^5 - 10*q^2*qi^3 + 10*q^2*qi + q*qi^18 - 4*q*qi^14 - 4*q*qi^12 + 2*q*qi^10 + 5*q*qi^8 + 7*q*qi^6 + 4*q*qi^4 - 10*q*qi^2 - q - qi^19 + 2*qi^15 + 2*qi^13 - 3*qi^9 - 3*qi^7 - qi^5 + 3*qi^3 + qi) * h0

/-! ## The `[3,1,1]` pair and triple traces -/

theorem trace311_adj12 (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q) :
    ∑ T : StandardYoungTableau μ311, (genMat (μ := μ311) q 1 (by decide) (by decide) * genMat (μ := μ311) q 2 (by decide) (by decide)) T T = (q - qi) ^ 2 := by
  rw [Finset.sum_congr rfl (fun T _ => genMat_mul_genMat_diag q _ _ _ _ (by decide) T), sum_syt311]
  simp only [axialDist_t1_1, axialDist_t1_2, axialDist_t2_1, axialDist_t2_2, axialDist_t3_1, axialDist_t3_2, axialDist_t4_1, axialDist_t4_2, axialDist_t5_1, axialDist_t5_2, axialDist_t6_1, axialDist_t6_2]
  simp only [seminormalParam_one' q qi hqi hGU, seminormalParam_neg_one' q qi hqi hGU]
  have hA2 : seminormalParam q 2 * (1 - qi ^ 4) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 2 (by norm_num)
  have hB2 : seminormalParam q (-2) * (1 - q ^ 4) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 2 (by norm_num)
  linear_combination alg_adj12 q qi (seminormalParam q 2) (seminormalParam q (-2)) hqi hA2 hB2
    (by apply_rules [IsUnit.mul, isUnit_one_sub_pow q hGU, isUnit_one_sub_qi_pow q hqi hGU] <;> norm_num)

theorem trace311_adj23 (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q) :
    ∑ T : StandardYoungTableau μ311, (genMat (μ := μ311) q 2 (by decide) (by decide) * genMat (μ := μ311) q 3 (by decide) (by decide)) T T = (q - qi) ^ 2 := by
  rw [Finset.sum_congr rfl (fun T _ => genMat_mul_genMat_diag q _ _ _ _ (by decide) T), sum_syt311]
  simp only [axialDist_t1_2, axialDist_t1_3, axialDist_t2_2, axialDist_t2_3, axialDist_t3_2, axialDist_t3_3, axialDist_t4_2, axialDist_t4_3, axialDist_t5_2, axialDist_t5_3, axialDist_t6_2, axialDist_t6_3]
  simp only [seminormalParam_one' q qi hqi hGU, seminormalParam_neg_one' q qi hqi hGU]
  have hA2 : seminormalParam q 2 * (1 - qi ^ 4) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 2 (by norm_num)
  have hA3 : seminormalParam q 3 * (1 - qi ^ 6) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 3 (by norm_num)
  have hB2 : seminormalParam q (-2) * (1 - q ^ 4) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 2 (by norm_num)
  have hB3 : seminormalParam q (-3) * (1 - q ^ 6) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 3 (by norm_num)
  linear_combination alg_adj23 q qi (seminormalParam q 2) (seminormalParam q 3) (seminormalParam q (-2)) (seminormalParam q (-3)) hqi hA2 hA3 hB2 hB3
    (by apply_rules [IsUnit.mul, isUnit_one_sub_pow q hGU, isUnit_one_sub_qi_pow q hqi hGU] <;> norm_num)

theorem trace311_adj34 (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q) :
    ∑ T : StandardYoungTableau μ311, (genMat (μ := μ311) q 3 (by decide) (by decide) * genMat (μ := μ311) q 4 (by decide) (by decide)) T T = (q - qi) ^ 2 := by
  rw [Finset.sum_congr rfl (fun T _ => genMat_mul_genMat_diag q _ _ _ _ (by decide) T), sum_syt311]
  simp only [axialDist_t1_3, axialDist_t1_4, axialDist_t2_3, axialDist_t2_4, axialDist_t3_3, axialDist_t3_4, axialDist_t4_3, axialDist_t4_4, axialDist_t5_3, axialDist_t5_4, axialDist_t6_3, axialDist_t6_4]
  simp only [seminormalParam_one' q qi hqi hGU, seminormalParam_neg_one' q qi hqi hGU]
  have hA3 : seminormalParam q 3 * (1 - qi ^ 6) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 3 (by norm_num)
  have hA4 : seminormalParam q 4 * (1 - qi ^ 8) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 4 (by norm_num)
  have hB3 : seminormalParam q (-3) * (1 - q ^ 6) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 3 (by norm_num)
  have hB4 : seminormalParam q (-4) * (1 - q ^ 8) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 4 (by norm_num)
  linear_combination alg_adj34 q qi (seminormalParam q 3) (seminormalParam q 4) (seminormalParam q (-3)) (seminormalParam q (-4)) hqi hA3 hA4 hB3 hB4
    (by apply_rules [IsUnit.mul, isUnit_one_sub_pow q hGU, isUnit_one_sub_qi_pow q hqi hGU] <;> norm_num)

theorem trace311_far13 (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q) :
    ∑ T : StandardYoungTableau μ311, (genMat (μ := μ311) q 1 (by decide) (by decide) * genMat (μ := μ311) q 3 (by decide) (by decide)) T T = (q - qi) ^ 2 - 2 := by
  rw [Finset.sum_congr rfl (fun T _ => genMat_mul_genMat_diag q _ _ _ _ (by decide) T), sum_syt311]
  simp only [axialDist_t1_1, axialDist_t1_3, axialDist_t2_1, axialDist_t2_3, axialDist_t3_1, axialDist_t3_3, axialDist_t4_1, axialDist_t4_3, axialDist_t5_1, axialDist_t5_3, axialDist_t6_1, axialDist_t6_3]
  simp only [seminormalParam_one' q qi hqi hGU, seminormalParam_neg_one' q qi hqi hGU]
  have hA3 : seminormalParam q 3 * (1 - qi ^ 6) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 3 (by norm_num)
  have hB3 : seminormalParam q (-3) * (1 - q ^ 6) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 3 (by norm_num)
  linear_combination alg_far13 q qi (seminormalParam q 3) (seminormalParam q (-3)) hqi hA3 hB3
    (by apply_rules [IsUnit.mul, isUnit_one_sub_pow q hGU, isUnit_one_sub_qi_pow q hqi hGU] <;> norm_num)

theorem trace311_far14 (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q) :
    ∑ T : StandardYoungTableau μ311, (genMat (μ := μ311) q 1 (by decide) (by decide) * genMat (μ := μ311) q 4 (by decide) (by decide)) T T = (q - qi) ^ 2 - 2 := by
  rw [Finset.sum_congr rfl (fun T _ => genMat_mul_genMat_diag q _ _ _ _ (by decide) T), sum_syt311]
  simp only [axialDist_t1_1, axialDist_t1_4, axialDist_t2_1, axialDist_t2_4, axialDist_t3_1, axialDist_t3_4, axialDist_t4_1, axialDist_t4_4, axialDist_t5_1, axialDist_t5_4, axialDist_t6_1, axialDist_t6_4]
  simp only [seminormalParam_one' q qi hqi hGU, seminormalParam_neg_one' q qi hqi hGU]
  have hA4 : seminormalParam q 4 * (1 - qi ^ 8) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 4 (by norm_num)
  have hB4 : seminormalParam q (-4) * (1 - q ^ 8) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 4 (by norm_num)
  linear_combination alg_far14 q qi (seminormalParam q 4) (seminormalParam q (-4)) hqi hA4 hB4
    (by apply_rules [IsUnit.mul, isUnit_one_sub_pow q hGU, isUnit_one_sub_qi_pow q hqi hGU] <;> norm_num)

theorem trace311_far24 (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q) :
    ∑ T : StandardYoungTableau μ311, (genMat (μ := μ311) q 2 (by decide) (by decide) * genMat (μ := μ311) q 4 (by decide) (by decide)) T T = (q - qi) ^ 2 - 2 := by
  rw [Finset.sum_congr rfl (fun T _ => genMat_mul_genMat_diag q _ _ _ _ (by decide) T), sum_syt311]
  simp only [axialDist_t1_2, axialDist_t1_4, axialDist_t2_2, axialDist_t2_4, axialDist_t3_2, axialDist_t3_4, axialDist_t4_2, axialDist_t4_4, axialDist_t5_2, axialDist_t5_4, axialDist_t6_2, axialDist_t6_4]
  simp only [seminormalParam_one' q qi hqi hGU, seminormalParam_neg_one' q qi hqi hGU]
  have hA2 : seminormalParam q 2 * (1 - qi ^ 4) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 2 (by norm_num)
  have hA4 : seminormalParam q 4 * (1 - qi ^ 8) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 4 (by norm_num)
  have hB2 : seminormalParam q (-2) * (1 - q ^ 4) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 2 (by norm_num)
  have hB4 : seminormalParam q (-4) * (1 - q ^ 8) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 4 (by norm_num)
  linear_combination alg_far24 q qi (seminormalParam q 2) (seminormalParam q 4) (seminormalParam q (-2)) (seminormalParam q (-4)) hqi hA2 hA4 hB2 hB4
    (by apply_rules [IsUnit.mul, isUnit_one_sub_pow q hGU, isUnit_one_sub_qi_pow q hqi hGU] <;> norm_num)

theorem trace311_tri123 (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q) :
    ∑ T : StandardYoungTableau μ311, (genMat (μ := μ311) q 1 (by decide) (by decide) * genMat (μ := μ311) q 2 (by decide) (by decide) * genMat (μ := μ311) q 3 (by decide) (by decide)) T T = -(q - qi) := by
  rw [Finset.sum_congr rfl (fun T _ => genMat_mul_genMat_mul_genMat_diag q _ _ _ _ _ _ (by decide) (by decide) (by decide) T), sum_syt311]
  simp only [axialDist_t1_1, axialDist_t1_2, axialDist_t1_3, axialDist_t2_1, axialDist_t2_2, axialDist_t2_3, axialDist_t3_1, axialDist_t3_2, axialDist_t3_3, axialDist_t4_1, axialDist_t4_2, axialDist_t4_3, axialDist_t5_1, axialDist_t5_2, axialDist_t5_3, axialDist_t6_1, axialDist_t6_2, axialDist_t6_3]
  simp only [seminormalParam_one' q qi hqi hGU, seminormalParam_neg_one' q qi hqi hGU]
  have hA2 : seminormalParam q 2 * (1 - qi ^ 4) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 2 (by norm_num)
  have hA3 : seminormalParam q 3 * (1 - qi ^ 6) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 3 (by norm_num)
  have hB2 : seminormalParam q (-2) * (1 - q ^ 4) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 2 (by norm_num)
  have hB3 : seminormalParam q (-3) * (1 - q ^ 6) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 3 (by norm_num)
  linear_combination alg_tri123 q qi (seminormalParam q 2) (seminormalParam q 3) (seminormalParam q (-2)) (seminormalParam q (-3)) hqi hA2 hA3 hB2 hB3
    (by apply_rules [IsUnit.mul, isUnit_one_sub_pow q hGU, isUnit_one_sub_qi_pow q hqi hGU] <;> norm_num)

theorem trace311_tri234 (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q) :
    ∑ T : StandardYoungTableau μ311, (genMat (μ := μ311) q 2 (by decide) (by decide) * genMat (μ := μ311) q 3 (by decide) (by decide) * genMat (μ := μ311) q 4 (by decide) (by decide)) T T = -(q - qi) := by
  rw [Finset.sum_congr rfl (fun T _ => genMat_mul_genMat_mul_genMat_diag q _ _ _ _ _ _ (by decide) (by decide) (by decide) T), sum_syt311]
  simp only [axialDist_t1_2, axialDist_t1_3, axialDist_t1_4, axialDist_t2_2, axialDist_t2_3, axialDist_t2_4, axialDist_t3_2, axialDist_t3_3, axialDist_t3_4, axialDist_t4_2, axialDist_t4_3, axialDist_t4_4, axialDist_t5_2, axialDist_t5_3, axialDist_t5_4, axialDist_t6_2, axialDist_t6_3, axialDist_t6_4]
  simp only [seminormalParam_one' q qi hqi hGU, seminormalParam_neg_one' q qi hqi hGU]
  have hA2 : seminormalParam q 2 * (1 - qi ^ 4) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 2 (by norm_num)
  have hA3 : seminormalParam q 3 * (1 - qi ^ 6) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 3 (by norm_num)
  have hA4 : seminormalParam q 4 * (1 - qi ^ 8) = q - qi :=
    seminormalParam_mul_pos q qi hqi hGU 4 (by norm_num)
  have hB2 : seminormalParam q (-2) * (1 - q ^ 4) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 2 (by norm_num)
  have hB3 : seminormalParam q (-3) * (1 - q ^ 6) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 3 (by norm_num)
  have hB4 : seminormalParam q (-4) * (1 - q ^ 8) = q - qi :=
    seminormalParam_mul_neg q qi hqi hGU 4 (by norm_num)
  linear_combination alg_tri234 q qi (seminormalParam q 2) (seminormalParam q 3) (seminormalParam q 4) (seminormalParam q (-2)) (seminormalParam q (-3)) (seminormalParam q (-4)) hqi hA2 hA3 hA4 hB2 hB3 hB4
    (by apply_rules [IsUnit.mul, isUnit_one_sub_pow q hGU, isUnit_one_sub_qi_pow q hqi hGU] <;> norm_num)

/-! ## The seminormal character of `H_{n+1}(q)`

`seminormalRep` is the Hoefsmit representation of `H_{n+1}(q)` on the free module with basis
`SYT μ`; its character is the diagonal sum. -/

section Character

variable (qi : K) (hqi : q * qi = 1) (hGU : GenericParameter.GenericUnits q)

/-- **The seminormal character** `χ_μ(x)`: the sum over standard tableaux `T` of the
`T`-coefficient of `x · v_T` in the seminormal module `S^μ`. -/
noncomputable def seminormalCharacter (n : ℕ) (hN : μ.cells.card = n + 1)
    (x : Hecke K q qi n) : K :=
  ∑ T, seminormalRepOf q qi hqi hGU n hN x T T

theorem seminormalRep_σ_eq_genMat (n : ℕ) (hN : μ.cells.card = n + 1) (i : Fin n) :
    seminormalRepOf q qi hqi hGU n hN (Hecke.σ K q qi n i)
      = genMat q ((i : ℕ) + 1) (by omega) (by have := i.isLt; omega) := by
  rw [seminormalRepOf_σ]; rfl

/-- **The single-generator character on every shape**:
`χ_μ(σ₁) = r_μ q − k_μ qi`, with `r_μ` (`k_μ`) the number of standard tableaux in which
`1, 2` share a row (a column). -/
theorem seminormalCharacter_σ_zero (n : ℕ) (hN : μ.cells.card = n + 1) (hn : 0 < n) :
    seminormalCharacter q qi hqi hGU n hN (Hecke.σ K q qi n ⟨0, hn⟩)
      = ((SCC.rowClass μ).card : K) * q - ((SCC.colClass μ).card : K) * qi := by
  rw [seminormalCharacter, seminormalRep_σ_eq_genMat]
  exact diag_sum_genMat_one q qi hqi hGU (by omega)

/-- **The coefficient lies in `ℚ(q²)`**, in ring form:
`(q² − 1)·χ_μ(σ₁) = (r_μ q² − k_μ)·(q − qi)`, so `χ_μ(σ₁) = c_μ h` with
`c_μ = (r_μ q² − k_μ)/(q² − 1)`. -/
theorem sq_sub_one_mul_seminormalCharacter_σ_zero (n : ℕ) (hN : μ.cells.card = n + 1)
    (hn : 0 < n) :
    (q ^ 2 - 1) * seminormalCharacter q qi hqi hGU n hN (Hecke.σ K q qi n ⟨0, hn⟩)
      = (((SCC.rowClass μ).card : K) * q ^ 2 - ((SCC.colClass μ).card : K)) * (q - qi) := by
  rw [seminormalCharacter_σ_zero q qi hqi hGU n hN hn]
  linear_combination (((SCC.rowClass μ).card : K) - ((SCC.colClass μ).card : K)) * q
    * hqi

/-- **Self-conjugate shapes**: `χ_μ(σ₁) = r_μ·(q − qi)` with `2 r_μ = #SYT(μ)`, so the
coefficient is the integer `f^μ/2`. -/
theorem seminormalCharacter_σ_zero_of_selfConj (n : ℕ) (hN : μ.cells.card = n + 1) (hn : 0 < n)
    (hsc : μ.transpose = μ) :
    seminormalCharacter q qi hqi hGU n hN (Hecke.σ K q qi n ⟨0, hn⟩)
        = ((SCC.rowClass μ).card : K) * (q - qi)
      ∧ 2 * (SCC.rowClass μ).card = Nat.card (StandardYoungTableau μ) := by
  have hn2 : 2 ≤ μ.cells.card := by omega
  refine ⟨?_, ?_⟩
  · rw [seminormalCharacter_σ_zero q qi hqi hGU n hN hn,
      ← QOU.BraidKnot.SeminormalCharacterConnector.card_rowClass_eq_colClass hsc hn2]
    ring
  · rw [@Nat.card_eq_fintype_card _ (QOU.BraidKnot.SeminormalCharacterConnector.instFintypeSYT μ)]
    exact QOU.BraidKnot.SeminormalCharacterConnector.two_mul_card_rowClass_eq_card hsc hn2

/-- **The tabulated self-conjugate column** `c_λ = 1, 3, 8, 10` for
`λ = [2,1], [3,1,1], [3,2,1], [4,1,1,1]`. -/
theorem seminormalCharacter_σ_zero_21 :
    seminormalCharacter (μ := YoungDiagram.ofRowLens [2, 1] (by decide)) q qi hqi hGU 2
        (by rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl) (Hecke.σ K q qi 2 ⟨0, by norm_num⟩)
      = 1 * (q - qi) := by
  rw [(seminormalCharacter_σ_zero_of_selfConj q qi hqi hGU _ _ _
    (by apply YoungDiagram.ext; decide)).1, QOU.BraidKnot.ClambdaColumn.clambda_21]
  norm_num

theorem seminormalCharacter_σ_zero_311 :
    seminormalCharacter (μ := YoungDiagram.ofRowLens [3, 1, 1] (by decide)) q qi hqi hGU 4
        (by rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl) (Hecke.σ K q qi 4 ⟨0, by norm_num⟩)
      = 3 * (q - qi) := by
  rw [(seminormalCharacter_σ_zero_of_selfConj q qi hqi hGU _ _ _
    (by apply YoungDiagram.ext; decide)).1, QOU.BraidKnot.ClambdaColumn.clambda_311]
  norm_num

theorem seminormalCharacter_σ_zero_321 :
    seminormalCharacter (μ := YoungDiagram.ofRowLens [3, 2, 1] (by decide)) q qi hqi hGU 5
        (by rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl) (Hecke.σ K q qi 5 ⟨0, by norm_num⟩)
      = 8 * (q - qi) := by
  rw [(seminormalCharacter_σ_zero_of_selfConj q qi hqi hGU _ _ _
    (by apply YoungDiagram.ext; decide)).1, QOU.BraidKnot.ClambdaColumn.clambda_321]
  norm_num

theorem seminormalCharacter_σ_zero_4111 :
    seminormalCharacter (μ := YoungDiagram.ofRowLens [4, 1, 1, 1] (by decide)) q qi hqi hGU 6
        (by rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl) (Hecke.σ K q qi 6 ⟨0, by norm_num⟩)
      = 10 * (q - qi) := by
  rw [(seminormalCharacter_σ_zero_of_selfConj q qi hqi hGU _ _ _
    (by apply YoungDiagram.ext; decide)).1, QOU.BraidKnot.ClambdaColumn.clambda_4111]
  norm_num

/-- The `[3,1,1]` pair and triple characters (generators `σ₁,…,σ₄` are `Hecke.σ 0,…,3`). -/
theorem seminormalCharacter311_adj12 :
    seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 0 * Hecke.σ K q qi 4 1) = (q - qi) ^ 2 := by
  rw [seminormalCharacter, map_mul, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat]
  exact trace311_adj12 q qi hqi hGU

theorem seminormalCharacter311_adj23 :
    seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 1 * Hecke.σ K q qi 4 2) = (q - qi) ^ 2 := by
  rw [seminormalCharacter, map_mul, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat]
  exact trace311_adj23 q qi hqi hGU

theorem seminormalCharacter311_adj34 :
    seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 2 * Hecke.σ K q qi 4 3) = (q - qi) ^ 2 := by
  rw [seminormalCharacter, map_mul, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat]
  exact trace311_adj34 q qi hqi hGU

theorem seminormalCharacter311_far13 :
    seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 0 * Hecke.σ K q qi 4 2) = (q - qi) ^ 2 - 2 := by
  rw [seminormalCharacter, map_mul, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat]
  exact trace311_far13 q qi hqi hGU

theorem seminormalCharacter311_far14 :
    seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 0 * Hecke.σ K q qi 4 3) = (q - qi) ^ 2 - 2 := by
  rw [seminormalCharacter, map_mul, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat]
  exact trace311_far14 q qi hqi hGU

theorem seminormalCharacter311_far24 :
    seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 1 * Hecke.σ K q qi 4 3) = (q - qi) ^ 2 - 2 := by
  rw [seminormalCharacter, map_mul, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat]
  exact trace311_far24 q qi hqi hGU

theorem seminormalCharacter311_tri123 :
    seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 0 * Hecke.σ K q qi 4 1 * Hecke.σ K q qi 4 2) = -(q - qi) := by
  rw [seminormalCharacter, map_mul, map_mul, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat]
  exact trace311_tri123 q qi hqi hGU

theorem seminormalCharacter311_tri234 :
    seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 1 * Hecke.σ K q qi 4 2 * Hecke.σ K q qi 4 3) = -(q - qi) := by
  rw [seminormalCharacter, map_mul, map_mul, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat, seminormalRep_σ_eq_genMat]
  exact trace311_tri234 q qi hqi hGU

/-- **`prop:symbolic-character-table`, bundled.** (i) For every shape `μ`, the seminormal
character of `σ₁` is `r_μ q − k_μ qi`, and `(q² − 1)χ_μ(σ₁) = (r_μ q² − k_μ)(q − qi)`
(the coefficient lies in `ℚ(q²)`); (ii) the self-conjugate column `1, 3, 8, 10`; (iii) the
`[3,1,1]` pair and triple characters `h²`, `h² − 2`, `−h`. -/
theorem symbolic_character_table_hecke :
    (∀ (ν : YoungDiagram) (n : ℕ) (hN : ν.cells.card = n + 1) (hn : 0 < n),
      seminormalCharacter q qi hqi hGU n hN (Hecke.σ K q qi n ⟨0, hn⟩)
          = ((SCC.rowClass ν).card : K) * q - ((SCC.colClass ν).card : K) * qi
        ∧ (q ^ 2 - 1) * seminormalCharacter q qi hqi hGU n hN (Hecke.σ K q qi n ⟨0, hn⟩)
          = (((SCC.rowClass ν).card : K) * q ^ 2 - ((SCC.colClass ν).card : K)) * (q - qi))
    ∧ (seminormalCharacter (μ := YoungDiagram.ofRowLens [2, 1] (by decide)) q qi hqi hGU 2
          (by rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl)
          (Hecke.σ K q qi 2 ⟨0, by norm_num⟩) = 1 * (q - qi)
      ∧ seminormalCharacter (μ := YoungDiagram.ofRowLens [3, 1, 1] (by decide)) q qi hqi hGU 4
          (by rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl)
          (Hecke.σ K q qi 4 ⟨0, by norm_num⟩) = 3 * (q - qi)
      ∧ seminormalCharacter (μ := YoungDiagram.ofRowLens [3, 2, 1] (by decide)) q qi hqi hGU 5
          (by rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl)
          (Hecke.σ K q qi 5 ⟨0, by norm_num⟩) = 8 * (q - qi)
      ∧ seminormalCharacter (μ := YoungDiagram.ofRowLens [4, 1, 1, 1] (by decide)) q qi hqi hGU 6
          (by rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens]; rfl)
          (Hecke.σ K q qi 6 ⟨0, by norm_num⟩) = 10 * (q - qi))
    ∧ (seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 0 * Hecke.σ K q qi 4 1) = (q - qi) ^ 2
      ∧ seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 1 * Hecke.σ K q qi 4 2) = (q - qi) ^ 2
      ∧ seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 2 * Hecke.σ K q qi 4 3) = (q - qi) ^ 2
      ∧ seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 0 * Hecke.σ K q qi 4 2)
          = (q - qi) ^ 2 - 2
      ∧ seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 0 * Hecke.σ K q qi 4 3)
          = (q - qi) ^ 2 - 2
      ∧ seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 1 * Hecke.σ K q qi 4 3)
          = (q - qi) ^ 2 - 2
      ∧ seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 0 * Hecke.σ K q qi 4 1 * Hecke.σ K q qi 4 2)
          = -(q - qi)
      ∧ seminormalCharacter (μ := μ311) q qi hqi hGU 4 card_cells_μ311 (Hecke.σ K q qi 4 1 * Hecke.σ K q qi 4 2 * Hecke.σ K q qi 4 3)
          = -(q - qi)) :=
  ⟨fun ν n hN hn => ⟨seminormalCharacter_σ_zero (μ := ν) q qi hqi hGU n hN hn,
      sq_sub_one_mul_seminormalCharacter_σ_zero (μ := ν) q qi hqi hGU n hN hn⟩,
    ⟨seminormalCharacter_σ_zero_21 q qi hqi hGU, seminormalCharacter_σ_zero_311 q qi hqi hGU,
      seminormalCharacter_σ_zero_321 q qi hqi hGU, seminormalCharacter_σ_zero_4111 q qi hqi hGU⟩,
    ⟨seminormalCharacter311_adj12 q qi hqi hGU, seminormalCharacter311_adj23 q qi hqi hGU,
      seminormalCharacter311_adj34 q qi hqi hGU, seminormalCharacter311_far13 q qi hqi hGU,
      seminormalCharacter311_far14 q qi hqi hGU, seminormalCharacter311_far24 q qi hqi hGU,
      seminormalCharacter311_tri123 q qi hqi hGU, seminormalCharacter311_tri234 q qi hqi hGU⟩⟩

end Character

end QOU.BraidKnot.SeminormalCharacterTable
