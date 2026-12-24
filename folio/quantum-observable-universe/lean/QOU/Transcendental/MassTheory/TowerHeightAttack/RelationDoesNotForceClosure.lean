import QOU.Transcendental.MassTheory.TowerHeightAttack.GeomDecompTotal

/-!
# `TowerHeightAttack`, step 3 of 6: `relation_does_not_force_closure`

Split from `QOU.Transcendental.MassTheory.TowerHeightAttack` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TowerHeightAttack.lean`.

Archimedean step: T2 relation_does_not_force_closure
-/

namespace QOU.Archimedean.TowerHeight
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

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

end QOU.Archimedean.TowerHeight
