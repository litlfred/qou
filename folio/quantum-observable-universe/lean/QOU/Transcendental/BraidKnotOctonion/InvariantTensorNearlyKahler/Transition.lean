import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler

/-!
# Invariant nearly Kähler structures from tensor fields in one chart, step 1 of 6: `transition`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantTensors.transition`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology

open Filter

/-- A smooth almost Hermitian structure in the chart `φ` that the group preserves. -/
structure InvariantTensors {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M]
    (C : ChartedAction G M) where
  g : E6 → E6 →L[ℝ] E6 →L[ℝ] ℝ
  J : E6 → E6 →L[ℝ] E6
  symm : ∀ v w, g 0 v w = g 0 w v
  pos : ∀ v, v ≠ 0 → 0 < g 0 v v
  sq : ∀ v, J 0 (J 0 v) = -v
  orth : ∀ v w, g 0 (J 0 v) (J 0 w) = g 0 v w
  g_move : ∀ (h : G) (u : E6), u ∈ C.φ.target → h • C.φ.symm u ∈ C.φ.source → ∀ v w,
    g (C.move h u) (fderiv ℝ (C.move h) u v) (fderiv ℝ (C.move h) u w) = g u v w
  J_move : ∀ (h : G) (u : E6), u ∈ C.φ.target → h • C.φ.symm u ∈ C.φ.source → ∀ v,
    J (C.move h u) (fderiv ℝ (C.move h) u v) = fderiv ℝ (C.move h) u (J u v)
  g_smooth : ContDiffAt ℝ ∞ g 0
  J_smooth : ContDiffAt ℝ ∞ J 0

/-- The data of an invariant strict nearly Kähler structure as tensors in the chart `φ`. -/
structure NearlyKahlerTensors {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M]
    (C : ChartedAction G M) extends InvariantTensors C where
  nJ : E6 →L[ℝ] (E6 →L[ℝ] E6)
  /-- `nJ` is the derivative of `J` for the Levi-Civita connection. -/
  hnJ : ∀ X v w, g 0 (nJ X v) w = g 0 (fderiv ℝ J 0 X v) w +
    (fderiv ℝ g 0 X (J 0 v) w + fderiv ℝ g 0 (J 0 v) X w - fderiv ℝ g 0 w X (J 0 v)) / 2 +
    (fderiv ℝ g 0 X v (J 0 w) + fderiv ℝ g 0 v X (J 0 w) - fderiv ℝ g 0 (J 0 w) X v) / 2
  nearly : ∀ X, nJ X X = 0
  anti : ∀ X v, nJ X (J 0 v) = -(J 0 (nJ X v))
  strict : nJ ≠ 0

namespace InvariantTensors

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantTensors C)

/-- The change to the chart at another point. -/
theorem transition (x : C.Space) {u : E6} (hu : u ∈ C.φ.target) :
    ∃ h : G, h • C.φ.symm u ∈ C.φ.source ∧ C.move h u = 0 ∧
      dChartSymm x u = fderiv ℝ (C.move h) u := by
  refine ⟨(C.sec ((chartAt E6 x).symm u))⁻¹ * C.sec x, ?_, ?_, (C.hasMFDerivAt_symm x hu).mfderiv⟩
  all_goals
    have h1 : ((C.sec ((chartAt E6 x).symm u))⁻¹ * C.sec x) • (C.φ.symm u : C.Space) = C.base := by
      rw [mul_smul, ← C.chartAt_symm_apply]; erw [C.sec_inv_smul]
  · exact h1 ▸ C.mem
  · exact (congrArg C.φ h1).trans C.zero

end InvariantTensors

end QOU.Eightfold.ButruilleNK
