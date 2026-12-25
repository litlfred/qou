import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.Core.GradedVolumeTowerFiltration
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.TowerHeightAttack

/-!
# `TowerHeightAttack`, step 1 of 6: `geomDecomp_level`

Split from `QOU.Transcendental.MassTheory.TowerHeightAttack` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TowerHeightAttack.lean`.

Archimedean step: T3 geomDecomp_level
-/

namespace QOU.Archimedean.TowerHeight

open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- Geometric tower with ratio `r`, every level non-zero, total `s·(1-r)⁻¹`.
Used to package the counterexample as a genuine `VolumeTowerDecomposition`. -/
noncomputable def geomDecomp (tower : QOU.Torsion.RecursiveBraneTower)
    (s r : ℝ) (hs : 0 < s) (hr0 : 0 ≤ r) (hr1 : r < 1) :
    VolumeTowerDecomposition where
  tower := tower
  totalVolume := s * (1 - r)⁻¹
  totalVolume_pos := by
    have : 0 < 1 - r := by linarith
    positivity
  levelContribution := fun n => s * r ^ n
  summable := by
    have hgeo : Summable (fun n : ℕ => s * r ^ n) :=
      ((hasSum_geometric_of_lt_one hr0 hr1).mul_left s).summable
    refine hgeo.congr (fun n => ?_)
    exact (abs_of_nonneg (by positivity)).symm
  sum_eq := (hasSum_geometric_of_lt_one hr0 hr1).mul_left s
  baseline_dominant := by simpa using hs

@[simp] theorem geomDecomp_level (tower : QOU.Torsion.RecursiveBraneTower)
    (s r : ℝ) (hs : 0 < s) (hr0 : 0 ≤ r) (hr1 : r < 1) (n : ℕ) :
    (geomDecomp tower s r hs hr0 hr1).levelContribution n = s * r ^ n := rfl

end QOU.Archimedean.TowerHeight
