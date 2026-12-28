import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ContMDiffSmul

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 15 of 30: `ext_g`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantNK.ext_g`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

/-- The derivative at `0` of the metric `g₀ (Θ v, Θ w)` in the direction `a`, for the derivative `θ`
of `Θ`. -/
noncomputable def metricDeriv (g₀ : E6 →L[ℝ] E6 →L[ℝ] ℝ) (θ : E6 →L[ℝ] E6 →L[ℝ] E6)
    (a b c : E6) : ℝ := g₀ (θ a b) c + g₀ b (θ a c)

/-- The data of an invariant strict nearly Kähler structure: tensors at the base point that the
stabiliser preserves, a section `σ` of the orbit map near the base point, the invariant coframe `Θ`,
and the covariant derivative of the almost complex structure at the base point. -/
structure InvariantNK {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M]
    (C : ChartedAction G M) where
  g₀ : E6 →L[ℝ] E6 →L[ℝ] ℝ
  symm : ∀ v w, g₀ v w = g₀ w v
  pos : ∀ v, v ≠ 0 → 0 < g₀ v v
  J₀ : E6 →L[ℝ] E6
  sq : ∀ v, J₀ (J₀ v) = -v
  orth : ∀ v w, g₀ (J₀ v) (J₀ w) = g₀ v w
  g_inv : ∀ h : G, h • C.o = C.o → ∀ v w,
    g₀ (fderiv ℝ (C.move h) 0 v) (fderiv ℝ (C.move h) 0 w) = g₀ v w
  J_inv : ∀ h : G, h • C.o = C.o → ∀ v,
    fderiv ℝ (C.move h) 0 (J₀ v) = J₀ (fderiv ℝ (C.move h) 0 v)
  σ : E6 → G
  hσ : ∀ u ∈ C.φ.target, σ u • C.o = C.φ.symm u
  Θ : E6 → E6 →L[ℝ] E6
  hΘ : ∀ u ∈ C.φ.target, HasFDerivAt (C.move (σ u)⁻¹) (Θ u) u
  Θ_smooth : ContDiffAt ℝ ∞ Θ 0
  Θ_zero : Θ 0 = ContinuousLinearMap.id ℝ E6
  nJ : E6 →L[ℝ] (E6 →L[ℝ] E6)
  /-- `nJ` is the derivative of `J₀` for the Levi-Civita connection. -/
  hnJ : ∀ X v w, g₀ (nJ X v) w =
    g₀ (J₀ (fderiv ℝ Θ 0 X v) - fderiv ℝ Θ 0 X (J₀ v)) w +
      (metricDeriv g₀ (fderiv ℝ Θ 0) X (J₀ v) w + metricDeriv g₀ (fderiv ℝ Θ 0) (J₀ v) X w -
        metricDeriv g₀ (fderiv ℝ Θ 0) w X (J₀ v)) / 2 +
      (metricDeriv g₀ (fderiv ℝ Θ 0) X v (J₀ w) + metricDeriv g₀ (fderiv ℝ Θ 0) v X (J₀ w) -
        metricDeriv g₀ (fderiv ℝ Θ 0) (J₀ w) X v) / 2
  nearly : ∀ X, nJ X X = 0
  anti : ∀ X v, nJ X (J₀ v) = -(J₀ (nJ X v))
  strict : nJ ≠ 0

namespace InvariantNK

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantNK C)

/-- The metric is nondegenerate. -/
theorem ext_g {v w : E6} (h : ∀ z, D.g₀ v z = D.g₀ w z) : v = w := by
  by_contra hne
  have h1 := D.pos _ (sub_ne_zero.mpr hne)
  have h2 : D.g₀ (v - w) (v - w) = D.g₀ v (v - w) - D.g₀ w (v - w) :=
    DFunLike.congr_fun (map_sub D.g₀ v w) _
  rw [h2, h, sub_self] at h1
  exact lt_irrefl _ h1

end InvariantNK

end QOU.Eightfold.ButruilleNK
