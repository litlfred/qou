import HeckeTemperleyLieb.Sl3AltFirstColumn
import BraidKnotOctonion.HeckeWedderburnAnyChar

/-!
# `Alt₄` and the seminormal matrix units: the coordinate half of `𝔰𝔩₃` faithfulness

This is the thin coordinate file of the faithfulness proof (`matrix-to-end` case 3: it indexes
the matrix units of the seminormal Wedderburn blocks, which are matrices over a field by
construction, `AnyChar.heckeWedderburnF`). Its last result is basis-free.

* `genMat_mul_single_colSYT`: on the column-superstandard unit `E_{TT}`, each of the first
  three seminormal generators acts by `−q⁻¹`.
* `seminormalRep_altAt_mul_single`: `ρ_μ(Alt₄) · E_{TT} = χ(Alt₄) · E_{TT}` on every block with at
  least four rows.
* `toA2_symm_single`: every matrix unit of such a block is `χ(Alt₄)⁻¹ · a · Alt₄ · b`, so lies in
  `⟨Alt₄⟩`.
* **`toA2_eq_zero_of_blocks`**: if every block with at most three rows kills `x`, then `x` maps
  to `0` in `H_{m+4}/⟨Alt₄⟩`.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace HeckeTemperleyLieb.Sl3AltBlockUnits

open QOU.SchurWeyl QOU.SchurWeyl.AnyChar QOU.MassTheory.BridgeASl3Tower
  HeckeTemperleyLieb.Sl3AltFirstColumn
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {K : Type*} [Field K] (q : K)

section Block

variable {μ : YoungDiagram}

/-- **Same-column eigenvalue on the basis matrix unit.** If labels `k` and `k + 1` sit at
`(k − 1, 0)` and `(k, 0)`, the seminormal generator acts on `E_{TT}` by `−q⁻¹`. -/
theorem genMat_mul_single_colSYT (hq0 : q ≠ 0) (hq21 : q ^ 2 ≠ 1) (k : ℕ) (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (h : (k, 0) ∈ μ) :
    SeminormalRep.genMat q k hk hkn * Matrix.single (colSYT μ) (colSYT μ) (1 : K)
      = (-q⁻¹) • Matrix.single (colSYT μ) (colSYT μ) 1 := by
  have h0 : (k - 1, 0) ∈ μ := μ.up_left_mem (Nat.sub_le k 1) (le_refl 0) h
  have c1 : TableauCells.cellOf (colSYT μ) k = (k - 1, 0) := by
    have := cellOf_colSYT (μ := μ) h0
    rwa [Nat.sub_add_cancel hk] at this
  have c2 : TableauCells.cellOf (colSYT μ) (k + 1) = (k, 0) := cellOf_colSYT h
  have hax : TableauCells.axialDist (colSYT μ) k = -1 := by
    refine TableauCells.axialDist_of_sameCol (colSYT μ) h0 h ?_ ?_
    · rw [colSYT_entry_firstCol h0]; omega
    · rw [colSYT_entry_firstCol h]
  have hna : ¬ TableauCells.SwapAdmissible (colSYT μ) k := by
    rintro ⟨_, hc⟩; exact hc (by rw [c1, c2])
  ext a b
  by_cases hb : b = colSYT μ
  · subst hb
    rw [Matrix.mul_single_apply_same, mul_one, Matrix.smul_apply, smul_eq_mul]
    by_cases ha : a = colSYT μ
    · subst ha
      rw [SeminormalRep.genMat_diag, hax, Seminormal.seminormalParam_neg_one q hq0 hq21,
        Matrix.single_apply_same, mul_one]
    · rw [SeminormalRep.genMat_of_not_admissible q k hk hkn ha hna]
      rw [Matrix.single_apply_of_ne _ _ _ _ _ (fun hh => ha hh.1.symm), mul_zero]
  · rw [Matrix.mul_apply, Matrix.smul_apply,
      Matrix.single_apply_of_ne _ _ _ _ _ (fun hh => hb hh.2.symm), smul_zero]
    exact Finset.sum_eq_zero fun c _ => by
      rw [Matrix.single_apply_of_ne _ _ _ _ _ (fun hh => hb hh.2.symm), mul_zero]

end Block

section BlockAlt

variable {μ : YoungDiagram}

/-- **`Alt₄` on a block with at least four rows.** With `T` the column-superstandard tableau,
`ρ_μ(Alt₄) · E_{TT} = χ(Alt₄) · E_{TT}`, `χ(Alt₄) = (1 + q⁻²)(1 + q⁻² + q⁻⁴)(1 + q⁻² + q⁻⁴ + q⁻⁶)`. -/
theorem seminormalRep_altAt_mul_single (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (hN : μ.cells.card = m + 3 + 1) (h3 : (3, 0) ∈ μ) :
    SeminormalRep.seminormalRep q hq0 hq2 (m + 3) hN (altAt K q q⁻¹ m)
        * Matrix.single (colSYT μ) (colSYT μ) (1 : K)
      = ((1 + q⁻¹ ^ 2) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4 + q⁻¹ ^ 6))
          • Matrix.single (colSYT μ) (colSYT μ) 1 := by
  have hq21 : q ^ 2 ≠ 1 := hq2 2 (by norm_num)
  rw [← iota_alt4, ← signChar_alt4 K q q⁻¹]
  refine mul_eigen_of_gen K q q⁻¹ 3
    ((SeminormalRep.seminormalRep q hq0 hq2 (m + 3) hN).comp (iota K q q⁻¹ m)) _ ?_ _
  intro i
  rw [AlgHom.comp_apply, iota_σ, SeminormalRep.seminormalRep_σ]
  have hi : (i : ℕ) + 1 ≤ 3 := by omega
  exact genMat_mul_single_colSYT q hq0 hq21 ((i : ℕ) + 1) (by omega) (by omega)
    (μ.up_left_mem hi (le_refl 0) h3)

end BlockAlt

section Blocks

variable (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)

include hq2 in
/-- The sign value of `Alt₄` is nonzero when `q` is not a root of unity. -/
theorem signAlt_ne_zero :
    (1 + q⁻¹ ^ 2) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4 + q⁻¹ ^ 6) ≠ 0 := by
  have hp : ∀ k : ℕ, 0 < k → q⁻¹ ^ k - 1 ≠ 0 := fun k hk h => by
    have h1 : q⁻¹ ^ k = 1 := sub_eq_zero.mp h
    rw [inv_pow] at h1
    exact hq2 k hk (inv_eq_one.mp h1)
  refine mul_ne_zero (mul_ne_zero ?_ ?_) ?_
  · intro h; apply hp 4 (by norm_num); linear_combination (q⁻¹ ^ 2 - 1) * h
  · intro h; apply hp 6 (by norm_num); linear_combination (q⁻¹ ^ 2 - 1) * h
  · intro h; apply hp 8 (by norm_num); linear_combination (q⁻¹ ^ 2 - 1) * h

variable (m : ℕ)

include hq0 hq2 in
/-- Every matrix unit of a block with at least four rows comes from the ideal `⟨Alt₄⟩`. -/
theorem toA2_symm_single (lam : Nat.Partition (m + 3 + 1)) (h3 : (3, 0) ∈ partitionShape lam)
    (S U : StandardYoungTableau (partitionShape lam)) :
    toA2 K q q⁻¹ m ((heckeWedderburnF q hq0 hq2 (m + 3)).symm
      (Pi.single lam (Matrix.single S U 1))) = 0 := by
  set e := heckeWedderburnF q hq0 hq2 (m + 3)
  set T := colSYT (partitionShape lam)
  set c := (1 + q⁻¹ ^ 2) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4) * (1 + q⁻¹ ^ 2 + q⁻¹ ^ 4 + q⁻¹ ^ 6) with hc
  have hc0 : c ≠ 0 := signAlt_ne_zero q hq2
  set a := e.symm (Pi.single lam (Matrix.single S T 1))
  set b := e.symm (Pi.single lam (Matrix.single T U 1))
  have hblock := seminormalRep_altAt_mul_single q hq0 hq2 m (partitionShape_card_succ lam) h3
  have key : e.symm (Pi.single lam (Matrix.single S U 1)) = c⁻¹ • (a * altAt K q q⁻¹ m * b) := by
    apply e.injective
    rw [AlgEquiv.apply_symm_apply, map_smul, map_mul, map_mul, AlgEquiv.apply_symm_apply,
      AlgEquiv.apply_symm_apply]
    funext mu
    by_cases hmu : mu = lam
    · subst hmu
      simp only [Pi.smul_apply, Pi.mul_apply, Pi.single_eq_same]
      have hΦ : e (altAt K q q⁻¹ m) mu
          = SeminormalRep.seminormalRep q hq0 hq2 (m + 3) (partitionShape_card_succ mu)
              (altAt K q q⁻¹ m) := rfl
      rw [hΦ]
      have hTU : Matrix.single T U (1 : K) = Matrix.single T T 1 * Matrix.single T U 1 := by
        rw [Matrix.single_mul_single_same, mul_one]
      have hST : Matrix.single S T (1 : K) * Matrix.single T U 1 = Matrix.single S U 1 := by
        rw [Matrix.single_mul_single_same, mul_one]
      have hST' : Matrix.single S T (1 : K) * Matrix.single T T 1 = Matrix.single S T 1 := by
        rw [Matrix.single_mul_single_same, mul_one]
      rw [hTU, ← mul_assoc, mul_assoc (Matrix.single S T 1), hblock, mul_smul_comm, smul_mul_assoc,
        hST', hST, smul_smul, inv_mul_cancel₀ hc0, one_smul]
    · simp only [Pi.smul_apply, Pi.mul_apply, Pi.single_eq_of_ne hmu, zero_mul, mul_zero,
        smul_zero]
  rw [key, map_smul, map_mul, map_mul, toA2_alt, mul_zero, zero_mul, smul_zero]

include hq0 hq2 in
/-- **Blocks with at most three rows detect `⟨Alt₄⟩`.** If every Wedderburn block whose shape has
at most three rows kills `x`, then `x` lies in the ideal generated by `Alt₄`. -/
theorem toA2_eq_zero_of_blocks (x : Hecke K q q⁻¹ (m + 3))
    (hx : ∀ lam : Nat.Partition (m + 3 + 1), (3, 0) ∉ partitionShape lam →
      heckeWedderburnF q hq0 hq2 (m + 3) x lam = 0) :
    toA2 K q q⁻¹ m x = 0 := by
  set e := heckeWedderburnF q hq0 hq2 (m + 3)
  have hblk : ∀ lam, Pi.single (M := fun mu : Nat.Partition (m + 3 + 1) =>
        Matrix (StandardYoungTableau (partitionShape mu)) (StandardYoungTableau (partitionShape mu)) K)
        lam (e x lam)
      = ∑ S, ∑ U, e x lam S U • Pi.single (M := fun mu : Nat.Partition (m + 3 + 1) =>
        Matrix (StandardYoungTableau (partitionShape mu)) (StandardYoungTableau (partitionShape mu)) K)
        lam (Matrix.single S U (1 : K)) := by
    intro lam
    conv_lhs => rw [Matrix.matrix_eq_sum_single (e x lam)]
    rw [← AddMonoidHom.single_apply, map_sum]
    refine Finset.sum_congr rfl fun S _ => ?_
    rw [map_sum]
    refine Finset.sum_congr rfl fun U _ => ?_
    rw [AddMonoidHom.single_apply, ← Pi.single_smul, Matrix.smul_single, smul_eq_mul, mul_one]
  have hx' : x = ∑ lam, ∑ S, ∑ U, e x lam S U • e.symm (Pi.single lam (Matrix.single S U 1)) := by
    apply e.injective
    simp only [map_sum, map_smul, AlgEquiv.apply_symm_apply]
    conv_lhs => rw [← Finset.univ_sum_single (e x)]
    exact Finset.sum_congr rfl fun lam _ => hblk lam
  rw [hx', map_sum]
  refine Finset.sum_eq_zero fun lam _ => ?_
  by_cases h3 : (3, 0) ∈ partitionShape lam
  · rw [map_sum]
    refine Finset.sum_eq_zero fun S _ => ?_
    rw [map_sum]
    refine Finset.sum_eq_zero fun U _ => ?_
    rw [map_smul, toA2_symm_single q hq0 hq2 m lam h3, smul_zero]
  · have h0 := hx lam h3
    simp only [h0, Matrix.zero_apply, zero_smul, Finset.sum_const_zero, map_zero]

end Blocks

end HeckeTemperleyLieb.Sl3AltBlockUnits
