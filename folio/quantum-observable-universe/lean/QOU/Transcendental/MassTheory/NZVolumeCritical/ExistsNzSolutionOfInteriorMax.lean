import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsIsMaxOnClosedPolytope

/-!
# `NZVolumeCritical`, step 13 of 13: `exists_nzSolution_of_interior_max`

Split from `QOU.Transcendental.MassTheory.NZVolumeCritical` so that each module carries one archimedean step.
The file's overview is in `NZVolumeCritical.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_nzSolution_of_interior_max
-/

namespace QOU.Archimedean.NZVolumeCritical
open Real Filter Topology QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NeumannZagierBloch
set_option linter.unusedSimpArgs false
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **Reduction to the boundary question.** If a maximum of the volume on the closed
polytope has every angle strictly inside `(0, π)`, it is a volume maximum over the angle
structures, so it gives an upper-half-plane solution of the gluing rows. -/
theorem exists_nzSolution_of_interior_max {A B : Module.End ℤ (ι → ℤ)} (hS : NZSymm A B)
    {p : (ι → ℝ) × (ι → ℝ)} (hp : p ∈ closedPolytope A B)
    (hmax : IsMaxOn (fun q => totV q.1 q.2) (closedPolytope A B) p) (hint : Pos p.1 p.2) :
    ∃ s : NeumannZagierBloch.NZSolution ℂ ι (LinearMap.toMatrix' (A : (ι → ℤ) →ₗ[ℤ] (ι → ℤ))) (LinearMap.toMatrix' (B : (ι → ℤ) →ₗ[ℤ] (ι → ℤ))), ∀ j,
      (s.w j : ℂ) = Complex.exp (shapeExp (p.1 j) (p.2 j)) ∧ 0 < (s.w j : ℂ).im := by
  have hv : IsVolMax A B p.1 p.2 := by
    refine ⟨hint, hp.2, fun α' β' h1 h2 => ?_⟩
    have hmem : (α', β') ∈ closedPolytope A B := by
      refine ⟨fun j => ?_, h2⟩
      exact ⟨(h1 j).1.le, (h1 j).2.1.le, (h1 j).2.2.le⟩
    have h3 := (isMaxOn_iff.1 hmax) (α', β') hmem
    exact h3
  exact exists_nzSolution_of_isVolMax hS hv

end
end QOU.Archimedean.NZVolumeCritical
