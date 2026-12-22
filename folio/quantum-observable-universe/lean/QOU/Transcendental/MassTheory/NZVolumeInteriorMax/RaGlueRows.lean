import QOU.Transcendental.MassTheory.NZVolumeInteriorMax
import QOU.Transcendental.MassTheory.NZVolumeCritical
import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsNzSolutionOfInteriorMax
import QOU.MassTheory.RaLAngleStructure
import QOU.MassTheory.TetraplecticNahmQuadraticClassification

/-!
# `NZVolumeInteriorMax`, step 2 of 7: `ra_glue_rows`

Split from `QOU.Transcendental.MassTheory.NZVolumeInteriorMax` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ra_glue_rows
-/

set_option autoImplicit false

namespace QOU.Archimedean.NZVolumeInteriorMax

open Real Filter Topology Set
open QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NZVolumeCritical
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.RaLSymplectic
open QOU.Archimedean.RaLDeterminant QOU.Archimedean.RaLAngleStructure
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator
open QOU.Archimedean.TetraplecticNahmQuadraticClassification
noncomputable section

/-- Explicit scalar forms of the gluing rows `k = 0, 1, 2` and `3 ≤ k ≤ a` of `RᵃL`. -/
theorem ra_glue_rows {a : ℕ} (h3 : 3 ≤ a) {α β : Fin (a + 1) → ℝ}
    (hg : Glue (raAE a) (raBE a) α β) :
    ((α ⟨0, by omega⟩ + β ⟨0, by omega⟩) + α ⟨a, by omega⟩ =
        (α ⟨a - 1, by omega⟩ + β ⟨a - 1, by omega⟩) + β ⟨a, by omega⟩) ∧
    (2 * β ⟨a - 1, by omega⟩ + 2 * β ⟨a, by omega⟩ =
        (α ⟨0, by omega⟩ + β ⟨0, by omega⟩) +
          (α ⟨a - 2, by omega⟩ + β ⟨a - 2, by omega⟩)) ∧
    (2 * β ⟨0, by omega⟩ =
        (α ⟨1, by omega⟩ + β ⟨1, by omega⟩) +
          (α ⟨a, by omega⟩ + β ⟨a, by omega⟩)) ∧
    (∀ (m : ℕ) (_ : 1 ≤ m) (_ : m ≤ a - 2),
      2 * β ⟨m, by omega⟩ =
        (α ⟨m - 1, by omega⟩ + β ⟨m - 1, by omega⟩) +
          (α ⟨m + 1, by omega⟩ + β ⟨m + 1, by omega⟩)) := by
  have h2 : 2 ≤ a := by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- Row `k = 0`
    have h0 := hg ⟨0, by omega⟩
    simp only [Finset.sum_sub_distrib, ent_raAE, ent_raBE, raA_apply h2, raB_apply h2, rowA, rowB, reduceIte] at h0
    simp (disch := omega) only [Int.cast_add, Int.cast_sub, Int.cast_neg, Int.cast_mul,
      Int.cast_ofNat, add_mul, sub_mul, neg_mul, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum,
      sum_iz_mul_real a] at h0
    have e0 : ((0 : ℤ)).toNat = 0 := rfl
    have ea1 : ((a : ℤ) - 1).toNat = a - 1 := by omega
    have ea : ((a : ℤ)).toNat = a := by omega
    simp only [e0, ea1, ea] at h0
    linarith
  · -- Row `k = 1`
    have h1 := hg ⟨1, by omega⟩
    simp only [Finset.sum_sub_distrib, ent_raAE, ent_raBE, raA_apply h2, raB_apply h2, rowA, rowB,
      Nat.one_ne_zero, reduceIte] at h1
    simp (disch := omega) only [Int.cast_add, Int.cast_sub, Int.cast_neg, Int.cast_mul,
      Int.cast_ofNat, add_mul, sub_mul, neg_mul, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum,
      sum_iz_mul_real a] at h1
    have e0 : ((0 : ℤ)).toNat = 0 := rfl
    have ea2 : ((a : ℤ) - 2).toNat = a - 2 := by omega
    have ea1 : ((a : ℤ) - 1).toNat = a - 1 := by omega
    have ea : ((a : ℤ)).toNat = a := by omega
    simp only [e0, ea2, ea1, ea] at h1
    linarith
  · -- Row `k = 2`
    have h2r := hg ⟨2, by omega⟩
    simp only [Finset.sum_sub_distrib, ent_raAE, ent_raBE, raA_apply h2, raB_apply h2, rowA, rowB,
      OfNat.ofNat_ne_zero, Nat.reduceEqDiff, reduceIte] at h2r
    simp (disch := omega) only [Int.cast_add, Int.cast_sub, Int.cast_neg, Int.cast_mul,
      Int.cast_ofNat, add_mul, sub_mul, neg_mul, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum,
      sum_iz_mul_real a] at h2r
    have e0 : ((0 : ℤ)).toNat = 0 := rfl
    have e1 : ((1 : ℤ)).toNat = 1 := rfl
    have ea : ((a : ℤ)).toNat = a := by omega
    simp only [e0, e1, ea] at h2r
    linarith
  · -- Row `k = m + 2` (`1 ≤ m ≤ a - 2`)
    intro m hm1 hma
    have hm := hg ⟨m + 2, by omega⟩
    have hk0 : m + 2 ≠ 0 := by omega
    have hk1 : m + 2 ≠ 1 := by omega
    have hk2 : m + 2 ≠ 2 := by omega
    simp only [Finset.sum_sub_distrib, ent_raAE, ent_raBE, raA_apply h2, raB_apply h2, rowA, rowB,
      hk0, hk1, hk2, reduceIte] at hm
    simp (disch := omega) only [Int.cast_add, Int.cast_sub, Int.cast_neg, Int.cast_mul,
      Int.cast_ofNat, add_mul, sub_mul, neg_mul, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum,
      sum_iz_mul_real a] at hm
    have em1 : (((m + 2 : ℕ) : ℤ) - 3).toNat = m - 1 := by omega
    have em0 : (((m + 2 : ℕ) : ℤ) - 2).toNat = m := by omega
    have emp : (((m + 2 : ℕ) : ℤ) - 1).toNat = m + 1 := by omega
    simp only [em1, em0, emp] at hm
    linarith

end

end QOU.Archimedean.NZVolumeInteriorMax
