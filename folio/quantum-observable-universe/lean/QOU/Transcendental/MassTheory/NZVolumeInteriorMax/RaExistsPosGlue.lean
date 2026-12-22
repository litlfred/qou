import QOU.Transcendental.MassTheory.NZVolumeInteriorMax.RaPosOfDichotomy
import QOU.Transcendental.MassTheory.NZVolumeCritical
import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsNzSolutionOfInteriorMax
import QOU.MassTheory.RaLAngleStructure
import QOU.MassTheory.TetraplecticNahmQuadraticClassification

/-!
# `NZVolumeInteriorMax`, step 5 of 7: `ra_exists_pos_glue`

Split from `QOU.Transcendental.MassTheory.NZVolumeInteriorMax` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ra_exists_pos_glue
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

/-- Explicit real-valued positive angle structure on `RᵃL` (`a ≥ 3`), obtained by scaling
`RaLAngleStructure.ra_angleStructure` by `π / N`. -/
theorem ra_exists_pos_glue {a : ℕ} (h3 : 3 ≤ a) :
    ∃ α_in β_in : Fin (a + 1) → ℝ,
      Pos α_in β_in ∧ Glue (raAE a) (raBE a) α_in β_in := by
  obtain ⟨N, αZ, βZ, hposZ, hglueZ⟩ := ra_angleStructure h3
  have hNpos : (0 : ℝ) < (N : ℝ) := by
    obtain ⟨h0, h1, h2⟩ := hposZ ⟨0, by omega⟩
    have : (0 : ℤ) < N := by omega
    exact_mod_cast this
  set c : ℝ := π / (N : ℝ)
  have hc : 0 < c := div_pos pi_pos hNpos
  refine ⟨fun j => c * (αZ j : ℝ), fun j => c * (βZ j : ℝ), fun j => ?_, fun k => ?_⟩
  · obtain ⟨ha, hb, hab⟩ := hposZ j
    have haR : (0 : ℝ) < (αZ j : ℝ) := by exact_mod_cast ha
    have hbR : (0 : ℝ) < (βZ j : ℝ) := by exact_mod_cast hb
    have habR : (αZ j : ℝ) + (βZ j : ℝ) < (N : ℝ) := by exact_mod_cast hab
    refine ⟨mul_pos hc haR, mul_pos hc hbR, ?_⟩
    calc c * (αZ j : ℝ) + c * (βZ j : ℝ)
        = c * ((αZ j : ℝ) + (βZ j : ℝ)) := by ring
      _ < c * (N : ℝ) := mul_lt_mul_of_pos_left habR hc
      _ = π := div_mul_cancel₀ π hNpos.ne'
  · have hzk : ((∑ j, (raA a k j * αZ j - raB a k j * βZ j) : ℤ) : ℝ) = 0 := by
      simp [hglueZ k]
    push_cast at hzk
    simp only [ent_raAE, ent_raBE]
    calc ∑ j, ((raA a k j : ℝ) * (c * (αZ j : ℝ)) - (raB a k j : ℝ) * (c * (βZ j : ℝ)))
        = c * ∑ j, ((raA a k j : ℝ) * (αZ j : ℝ) - (raB a k j : ℝ) * (βZ j : ℝ)) := by
            rw [Finset.mul_sum]
            exact Finset.sum_congr rfl fun j _ => by ring
      _ = 0 := by rw [hzk, mul_zero]

end

end QOU.Archimedean.NZVolumeInteriorMax
