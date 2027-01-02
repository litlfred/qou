import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.InChartApply

/-!
# Beltrami, step 10 of 12: `chart_ne_zero`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 chart_ne_zero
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

/-- The Reeb vector in a chart. -/
def chartReeb (b : Module.Basis (Fin 3) ℝ E) (α : ManifoldForm I M ℝ 1) (x₀ : M) (z : E) : E :=
  (lin (α.inChart x₀ z) (ReebVector.reebRaw b (α.extDeriv.inChart x₀ z).toAlternatingMap))⁻¹ •
    ReebVector.reebRaw b (α.extDeriv.inChart x₀ z).toAlternatingMap

omit [FiniteDimensional ℝ E] in
theorem chart_ne_zero (b : Module.Basis (Fin 3) ℝ E) (hα : α.IsContactForm) (x₀ : M) {z : E}
    (hz : z ∈ (extChartAt I x₀).target) :
    lin (α.inChart x₀ z) (ReebVector.reebRaw b (α.extDeriv.inChart x₀ z).toAlternatingMap) ≠ 0 := by
  intro h0
  have : IsManifold I 1 M := IsManifold.of_le (n := ∞) (by simp)
  set y := (extChartAt I x₀).symm z with hy
  set e := trivializationAt E (TangentSpace I) x₀ with he
  have hye : y ∈ e.baseSet := by
    rw [he, TangentBundle.trivializationAt_baseSet, ← extChartAt_source (I := I)]
    exact (extChartAt I x₀).map_target hz
  let b' : Module.Basis (Fin 3) ℝ (TangentSpace I y) :=
    b.map (e.continuousLinearEquivAt ℝ y hye).symm.toLinearEquiv
  have hb' : ∀ i, b' i = e.symmL ℝ y (b i) := fun i =>
    (b.map_apply _ i).trans (congrFun (Bundle.Trivialization.symm_continuousLinearEquivAt_eq (R := ℝ) e hye) (b i))
  have h1 : ReebVector.vol b (α.inChart x₀ z).toAlternatingMap
      (α.extDeriv.inChart x₀ z).toAlternatingMap = 0 := by
    rw [← ReebVector.oneForm_reebRaw]; exact (lin_apply (E := E) _ _).symm.trans h0
  rw [ReebVector.vol, ReebVector.wedge12_apply] at h1
  refine hα y (ContinuousAlternatingMap.toAlternatingMap_injective
    (ReebVector.eq_zero_of_frame b' _ ?_))
  have h2 : (⇑b' : Fin 3 → TangentSpace I y) = ![b' 0, b' 1, b' 2] := by
    funext i; fin_cases i <;> rfl
  rw [h2]
  refine (wedge_apply α α.extDeriv y _ _ _).trans ?_
  have c1 : ∀ u, α.inChart x₀ z ![u] = α y ![e.symmL ℝ y u] := fun u => by
    rw [inChart_apply α x₀ hz]; congr 1; funext i; fin_cases i; rfl
  have c2 : ∀ u w, α.extDeriv.inChart x₀ z ![u, w] = α.extDeriv y ![e.symmL ℝ y u, e.symmL ℝ y w] :=
    fun u w => by rw [inChart_apply _ x₀ hz]; congr 1; funext i; fin_cases i <;> rfl
  rw [hb', hb', hb', ← c1, ← c1, ← c1, ← c2, ← c2, ← c2]
  exact h1

end ManifoldForm

end ManifoldForms

end
