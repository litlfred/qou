import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.AemeasurableGaussL

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `absGauss_bdry`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 absGauss_bdry
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  [ChartedSpace H M]

omit [ChartedSpace H M] in
/-- The absolute Gauss integral over the boundary of a cell. -/
lemma absGauss_bdry (R : ℝ) {a e₁ e₂ e₃ e₄ : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
    (h : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), ContinuousOn e (Icc 0 1) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) : absGauss k R a (bdry e₁ e₂ e₃ e₄) =
      absGauss k R a e₁ + absGauss k R a e₂ + absGauss k R a e₃ + absGauss k R a e₄ := by
  have h1 : ∀ x v, gaussL k (bdry e₁ e₂ e₃ e₄) x v =
      gaussL k e₁ x v + gaussL k e₂ x v + gaussL k e₃ x v + gaussL k e₄ x v := fun x v =>
    lineL_bdry (homog_gauss_right k x v) _ _ _ _
  have m := fun e he => aemeasurable_gaussL (k := k) R ha (h e he).1 (h e he).2
  simp_rw [absGauss_eq R ha, h1]
  rw [lintegral_add_right' _ (m e₄ (by simp)), lintegral_add_right' _ (m e₃ (by simp)),
    lintegral_add_right' _ (m e₂ (by simp))]

end

end

end MathlibExt.KhesinClosed
