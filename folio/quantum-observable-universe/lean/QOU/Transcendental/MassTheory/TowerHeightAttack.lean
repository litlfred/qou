import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Core.GradedVolumeTowerFiltration
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.TowerHeightAttack

/-!
# QOU.Archimedean.TowerHeightAttack — the tower-height contrapositive, examined: the archimedean step

The algebraic part of this module lives in `QOU.Core.TowerHeightAttack` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `geomDecomp_level` (kept with it, because their statements or proofs are analytic or use it: `geomDecomp`, `geomDecomp_total`, `relation_does_not_force_closure`, `geomDecomp_relation`, `perpetual_excludes_baseline`, `GradedVolumeTowerDecomposition`, `VolumeTowerDecomposition.toGraded`, `csFaithful_nondividing_not_closedAbove`). Every declaration whose statement and proof are algebraic lives in Core.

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

@[simp] theorem geomDecomp_total (tower : QOU.Torsion.RecursiveBraneTower)
    (s r : ℝ) (hs : 0 < s) (hr0 : 0 ≤ r) (hr1 : r < 1) :
    (geomDecomp tower s r hs hr0 hr1).totalVolume = s * (1 - r)⁻¹ := rfl

/-- **The stated inference fails.**

There exist two tower decompositions — over *any* brane tower — with **every**
level contribution non-zero, whose totals satisfy the non-trivial ℚ-linear
relation `3·A − 2·B = 0`.

A relation among the totals is one real equation; it cannot reach the
individual levels. Since linear relations are polynomial relations, this
refutes the general step *"a polynomial relation would force the holonomy
contributions to close up after finitely many levels"* for the **ungraded**
`VolumeTowerDecomposition` the corpus actually defines.

Scope-(a): a statement about this inference, not about the conjecture. -/
theorem relation_does_not_force_closure :
    ∃ (ΦA ΦB : ℕ → ℝ) (VA VB : ℝ),
      HasSum ΦA VA ∧ HasSum ΦB VB ∧
      Summable (fun n => |ΦA n|) ∧ Summable (fun n => |ΦB n|) ∧
      (∀ n, ΦA n ≠ 0) ∧ (∀ n, ΦB n ≠ 0) ∧
      3 * VA - 2 * VB = 0 := by
  have hA : HasSum (fun n : ℕ => (1 : ℝ) * (1 / 2 : ℝ) ^ n) (1 * (1 - 1 / 2 : ℝ)⁻¹) :=
    (hasSum_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left 1
  have hB : HasSum (fun n : ℕ => (2 : ℝ) * (1 / 3 : ℝ) ^ n) (2 * (1 - 1 / 3 : ℝ)⁻¹) :=
    (hasSum_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left 2
  refine ⟨_, _, _, _, hA, hB, ?_, ?_, fun n => ?_, fun n => ?_, by norm_num⟩
  · exact hA.summable.congr fun n => (abs_of_nonneg (by positivity)).symm
  · exact hB.summable.congr fun n => (abs_of_nonneg (by positivity)).symm
  · positivity
  · positivity

/-- The same counterexample packaged as two genuine `VolumeTowerDecomposition`s
over one brane tower — every level non-zero, totals satisfying `3·A − 2·B = 0`.

Stated with a *single* universe-carrying binder (`tower`) and both
decompositions derived from it, per §7d U4. -/
theorem geomDecomp_relation (tower : QOU.Torsion.RecursiveBraneTower) :
    (∀ n, (geomDecomp tower 1 (1/2) one_pos (by norm_num) (by norm_num)
             ).levelContribution n ≠ 0) ∧
    (∀ n, (geomDecomp tower 2 (1/3) two_pos (by norm_num) (by norm_num)
             ).levelContribution n ≠ 0) ∧
    3 * (geomDecomp tower 1 (1/2) one_pos (by norm_num) (by norm_num)).totalVolume
      - 2 * (geomDecomp tower 2 (1/3) two_pos (by norm_num) (by norm_num)).totalVolume
      = 0 := by
  refine ⟨fun n => ?_, fun n => ?_, ?_⟩
  · simp only [geomDecomp_level, one_mul]; positivity
  · simp only [geomDecomp_level]; positivity
  · simp only [geomDecomp_total]; norm_num

/-- **No `CSEvaluationFaithful` over a perpetual tower can use a
`baselineDecomposition`.**

`baselineDecomposition` sets `Φ_n = 0` for `n ≥ 1` — a tower closed at height
`0`. Faithfulness over a perpetual tower forces every `Φ_n ≠ 0`. The two are
contradictory, so the corpus's only concrete decompositions
(`volumeTowerDecomp_4_1/5_2/B3`, all baseline) cannot instantiate step 3 of the
contrapositive. -/
theorem perpetual_excludes_baseline
    (csf : CSEvaluationFaithful)
    (h_tower : ∀ n, Nonempty (csf.ylc.obstructionClass n))
    (tower : QOU.Torsion.RecursiveBraneTower) (vol : ℝ) (hvol : 0 < vol)
    (hbase : csf.vtd = baselineDecomposition tower vol hvol) : False := by
  have h := QOU.Archimedean.infinitely_many_nonzero csf h_tower 1
  rw [hbase] at h
  exact h (by simp [baselineDecomposition])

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
