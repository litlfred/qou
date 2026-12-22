import QOU.Transcendental.MassTheory.NZVolumeInteriorMax.RaGlueRows
import QOU.Transcendental.MassTheory.NZVolumeCritical
import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsNzSolutionOfInteriorMax
import QOU.MassTheory.RaLAngleStructure
import QOU.MassTheory.TetraplecticNahmQuadraticClassification

/-!
# `NZVolumeInteriorMax`, step 3 of 7: `ra_beta_border_formulas`

Split from `QOU.Transcendental.MassTheory.NZVolumeInteriorMax` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ra_beta_border_formulas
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

/-- Scalar equations for `β_{a-1}`, `β_a`, and `β_{a-1} + β_a` in terms of `α` on `RᵃL`. -/
theorem ra_beta_border_formulas {a : ℕ} (h3 : 3 ≤ a) {α β : Fin (a + 1) → ℝ}
    (hg : Glue (raAE a) (raBE a) α β) :
    (((a : ℝ) - 2) * β ⟨a, Nat.lt_succ_self a⟩ =
        ∑ j : Fin (a + 1), (vLast a j : ℝ) * α j) ∧
    (((a : ℝ) - 2) * β ⟨a - 1, by omega⟩ =
        ∑ j : Fin (a + 1), (vPrev a j : ℝ) * α j) ∧
    (β ⟨a - 1, by omega⟩ + β ⟨a, Nat.lt_succ_self a⟩ =
        ∑ j : Fin (a + 1), (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) * α j) := by
  have hLast : (((a : ℤ) - 2 : ℤ) : ℝ) * β ⟨a, Nat.lt_succ_self a⟩ =
      ∑ j, (vLast a j : ℝ) * α j :=
    glue_scalar_of_mulVec (ra_isSymm_all h3) (raB_det_ne_zero h3) (raB_mulVec_vLast h3) hg
  have hPrev : (((a : ℤ) - 2 : ℤ) : ℝ) * β ⟨a - 1, by omega⟩ =
      ∑ j, (vPrev a j : ℝ) * α j :=
    glue_scalar_of_mulVec (ra_isSymm_all h3) (raB_det_ne_zero h3) (raB_mulVec_vPrev h3) hg
  push_cast at hLast hPrev
  refine ⟨hLast, hPrev, ?_⟩
  have ha2 : (0 : ℝ) < (a : ℝ) - 2 := by
    have : (3 : ℝ) ≤ (a : ℝ) := by exact_mod_cast h3
    linarith
  apply mul_left_cancel₀ ha2.ne'
  rw [mul_add, hPrev, hLast, ← Finset.sum_add_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hj := j.isLt
  by_cases hja : (j : ℕ) = a
  · have hjaZ : ((j : ℕ) : ℤ) = (a : ℤ) := by exact_mod_cast hja
    have hnlt : ¬ (j : ℕ) < a - 1 := by omega
    simp only [vPrev, vPrevFn, vLast, vLastFn, hjaZ, if_true, hnlt, if_false]
    push_cast; ring
  · by_cases hja1 : (j : ℕ) = a - 1
    · have hjaZ : ((j : ℕ) : ℤ) ≠ (a : ℤ) := by exact_mod_cast hja
      have hja1Z : ((j : ℕ) : ℤ) = (a : ℤ) - 1 := by omega
      have hnlt : ¬ (j : ℕ) < a - 1 := by omega
      simp only [vPrev, vPrevFn, vLast, vLastFn]
      rw [if_neg hjaZ, if_pos hja1Z, if_neg hjaZ, if_neg hnlt, hja1Z]
      push_cast; ring
    · have hjaZ : ((j : ℕ) : ℤ) ≠ (a : ℤ) := by exact_mod_cast hja
      have hja1Z : ((j : ℕ) : ℤ) ≠ (a : ℤ) - 1 := by omega
      have hlt : (j : ℕ) < a - 1 := by omega
      simp only [vPrev, vPrevFn, vLast, vLastFn, hjaZ, hja1Z, hlt, if_true, if_false]
      push_cast; ring

end

end QOU.Archimedean.NZVolumeInteriorMax
