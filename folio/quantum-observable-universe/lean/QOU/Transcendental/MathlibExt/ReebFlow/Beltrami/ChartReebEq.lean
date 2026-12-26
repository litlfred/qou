import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.ChartNeZero

/-!
# Beltrami, step 11 of 12: `chartReeb_eq`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 chartReeb_eq
-/

set_option autoImplicit false

open Set Bundle Topology ContDiff

open scoped Manifold

noncomputable section

namespace ManifoldForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

namespace ManifoldForm

variable {g : ∀ x : M, TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ} {μ : ManifoldForm I M ℝ 3}
  {X : ∀ x : M, TangentSpace I x} {f : M → ℝ} {α : ManifoldForm I M ℝ 1}

variable [I.Boundaryless] [IsManifold I ∞ M]

variable [FiniteDimensional ℝ E]

theorem chartReeb_eq (hE : Module.finrank ℝ E = 3) (b : Module.Basis (Fin 3) ℝ E) (hα : α.IsContactForm)
    (x₀ : M) {z : E} (hz : z ∈ (extChartAt I x₀).target) :
    (trivializationAt E (TangentSpace I) x₀).continuousLinearMapAt ℝ ((extChartAt I x₀).symm z)
      (hα.reeb hE ((extChartAt I x₀).symm z)) = chartReeb b α x₀ z := by
  have : IsManifold I 1 M := IsManifold.of_le (n := ∞) (by simp)
  have hn := chart_ne_zero b hα x₀ hz
  set y := (extChartAt I x₀).symm z with hy
  set e := trivializationAt E (TangentSpace I) x₀ with he
  have hye : y ∈ e.baseSet := by
    rw [he, TangentBundle.trivializationAt_baseSet, ← extChartAt_source (I := I)]
    exact (extChartAt I x₀).map_target hz
  have c1 : ∀ u, α.inChart x₀ z ![u] = α y ![e.symmL ℝ y u] := fun u => by
    rw [inChart_apply α x₀ hz]; congr 1; funext i; fin_cases i; rfl
  have c2 : ∀ u w, α.extDeriv.inChart x₀ z ![u, w] = α.extDeriv y ![e.symmL ℝ y u, e.symmL ℝ y w] :=
    fun u w => by rw [inChart_apply _ x₀ hz]; congr 1; funext i; fin_cases i <;> rfl
  have h : e.symmL ℝ y (chartReeb b α x₀ z) = hα.reeb hE y := by
    refine IsContactForm.eq_reeb hE hα ?_ fun w => ?_
    · rw [← c1, ← lin_apply, chartReeb, map_smul, smul_eq_mul, inv_mul_cancel₀ hn]
    · rw [← e.symmL_continuousLinearMapAt (R := ℝ) hye w, ← c2, chartReeb]
      refine (ReebVector.leftLin_apply (α.extDeriv.inChart x₀ z).toAlternatingMap _ _).symm.trans ?_
      rw [map_smul, ReebVector.leftLin_apply, ReebVector.contract_reebRaw, smul_zero]
  rw [← h, e.continuousLinearMapAt_symmL hye]

end ManifoldForm

end ManifoldForms

end
