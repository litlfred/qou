import QOU.Transcendental.MassTheory.NZVolumeInteriorMax.RaExistsIsVolMax
import QOU.Transcendental.MassTheory.NZVolumeCritical
import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsNzSolutionOfInteriorMax
import QOU.MassTheory.RaLAngleStructure
import QOU.MassTheory.TetraplecticNahmQuadraticClassification

/-!
# `NZVolumeInteriorMax`, step 7 of 7: `raClass_unconditional_ne_zero`

Split from `QOU.Transcendental.MassTheory.NZVolumeInteriorMax` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 raClass_unconditional_ne_zero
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

/-- **Unconditional Upper-Half-Plane Gluing Solution & Nonzero Bloch Class for Every `RᵃL`
(`a ≥ 3`).** For every integer `a ≥ 3`, there exists a solution
`s : NZSolution ℂ (Fin (a + 1)) (raA a) (raB a)` of the `RᵃL` Neumann–Zagier gluing rows
whose shapes all lie in the upper half plane, whose Bloch class
`(raB a).det • nzClass s` lies in `BlochGroup ℂ`, and whose Bloch–Wigner regulator is
nonzero (`regulator (nzClass s) > 0` and `regulator ((raB a).det • nzClass s) ≠ 0`). -/
theorem raClass_unconditional_ne_zero {a : ℕ} (h3 : 3 ≤ a) :
    ∃ s : NZSolution ℂ (Fin (a + 1)) (raA a) (raB a),
      (∀ j, 0 < (s.w j : ℂ).im) ∧
      (raB a).det • nzClass s ∈ BlochGroup ℂ ∧
      0 < regulator (nzClass s) ∧
      regulator ((raB a).det • nzClass s) ≠ 0 := by
  obtain ⟨α, β, hv⟩ := ra_exists_isVolMax h3
  have key := exists_nzSolution_of_isVolMax (ra_nzSymm h3) hv
  rw [show LinearMap.toMatrix' (raAE a) = raA a from LinearMap.toMatrix'_toLin' _,
    show LinearMap.toMatrix' (raBE a) = raB a from LinearMap.toMatrix'_toLin' _] at key
  obtain ⟨s, hs⟩ := key
  have him : ∀ j, 0 < (s.w j : ℂ).im := fun j => (hs j).2
  refine ⟨s, him, raClass_mem_blochGroup_all h3 s,
    regulator_nzClass_pos s him, regulator_raClass_ne_zero h3 s him⟩

end



end QOU.Archimedean.NZVolumeInteriorMax
