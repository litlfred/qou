import QOU.Transcendental.MassTheory.TowerHeightAttack.PerpetualExcludesBaseline

/-!
# QOU.Archimedean.TowerHeightAttack — the tower-height contrapositive, examined: the archimedean step

The algebraic part of this module lives in `QOU.Core.TowerHeightAttack` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `geomDecomp_level` (kept with it, because their statements or proofs are analytic or use it: `geomDecomp`, `geomDecomp_total`, `relation_does_not_force_closure`, `geomDecomp_relation`, `perpetual_excludes_baseline`, `GradedVolumeTowerDecomposition`, `VolumeTowerDecomposition.toGraded`, `csFaithful_nondividing_not_closedAbove`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `TowerHeightAttack/`, one
archimedean step each (issue #12834).

Archimedean step: T3 csFaithful_nondividing_not_closedAbove
-/

namespace QOU.Archimedean.TowerHeight
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- **Graded Volume-Tower Decomposition (`qou-zynz` repair of plain `VolumeTowerDecomposition`):**
Packages an archimedean `VolumeTowerDecomposition` together with its canonical `PowerSeries ℝ`
graded lift `series = towerPowerSeries levelContribution`, exposing gradewise coefficients and
`jetFiltration ℝ` depth alongside the classical `HasSum` specialization. -/
structure GradedVolumeTowerDecomposition extends VolumeTowerDecomposition where
  /-- Formal `PowerSeries ℝ` graded lift of the tower level sequence. -/
  gradedSeries : PowerSeries ℝ
  /-- Exact coefficient compatibility between the graded series and `levelContribution`. -/
  coeff_eq : gradedSeries =
    QOU.Core.GradedVolumeTowerFiltration.towerPowerSeries toVolumeTowerDecomposition.levelContribution

/-- Canonical `PowerSeries ℝ` graded lift of any `VolumeTowerDecomposition`. -/
noncomputable def VolumeTowerDecomposition.toGraded
    (vtd : VolumeTowerDecomposition) : GradedVolumeTowerDecomposition where
  toVolumeTowerDecomposition := vtd
  gradedSeries := QOU.Core.GradedVolumeTowerFiltration.towerPowerSeries vtd.levelContribution
  coeff_eq := rfl

/-- **Cofinal Kummer Non-Vanishing (`n ∤ m`, `m ≥ 2`) Excludes Finite-Height Closure (`qou-zynz`):**
Even after the `qou-lx8f` restriction (`κ_n ≠ 0` only for `n ∤ χ`, e.g. `m = 6 = |χ(𝒳₅)|`),
any `CSEvaluationFaithful` witness whose obstruction class is non-empty on `{n | ¬ (m ∣ n)}`
cannot close above any finite height `H`. -/
theorem csFaithful_nondividing_not_closedAbove
    (csf : CSEvaluationFaithful) {m : ℕ} (hm : 2 ≤ m)
    (hkummer : ∀ n : ℕ, ¬ (m ∣ n) → Nonempty (csf.ylc.obstructionClass n)) :
    ¬ ∃ H : ℕ, QOU.Core.GradedVolumeTowerFiltration.ClosedAbove csf.vtd.levelContribution H :=
  QOU.Core.GradedVolumeTowerFiltration.cofinal_obstruction_not_closedAbove hm
    (fun n hnd => csf.faithful n (hkummer n hnd))

end QOU.Archimedean.TowerHeight
