import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MfderivChartAtSymm

/-!
# Step 4 of 31: `contDiffAt_clm_of_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.contDiffAt_clm_of_apply`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

/-- A map to linear maps on a finite-dimensional space is smooth if its values are smooth. -/
theorem contDiffAt_clm_of_apply {D E F : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ E] {n : WithTop ℕ∞} {f : D → E →L[ℝ] F} {x : D}
    (h : ∀ y, ContDiffAt ℝ n (fun u => f u y) x) : ContDiffAt ℝ n f x := by
  let d := Module.finrank ℝ E
  have hd : d = Module.finrank ℝ (Fin d → ℝ) := (Module.finrank_fin_fun ℝ).symm
  let e₁ := ContinuousLinearEquiv.ofFinrankEq hd
  let e₂ := (e₁.arrowCongr (1 : F ≃L[ℝ] F)).trans (ContinuousLinearEquiv.piRing (Fin d))
  rw [← Function.id_comp f, ← e₂.symm_comp_self]
  exact e₂.symm.contDiff.contDiffAt.comp x (contDiffAt_pi.mpr fun i => h _)

end QOU.Eightfold.ButruilleNK
