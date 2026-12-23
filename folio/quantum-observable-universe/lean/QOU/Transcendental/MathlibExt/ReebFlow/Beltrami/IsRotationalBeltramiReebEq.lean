import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.IsContactFormExtDerivReeb

/-!
# Beltrami, step 6 of 12: `IsRotationalBeltrami.reeb_eq`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 IsRotationalBeltrami.reeb_eq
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

/-- **A rotational Beltrami field is a positive multiple of a Reeb field**: the Reeb field of `g (X, ·)` is
`X / g (X, X)`. -/
theorem IsRotationalBeltrami.reeb_eq [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (h : IsRotationalBeltrami g μ X f α) (hg : ∀ x v, v ≠ 0 → 0 < g x v v) (x : M) :
    (h.isContactForm hE hg).reeb hE x = (g x (X x) (X x))⁻¹ • X x := by
  symm
  refine IsContactForm.eq_reeb hE _ ?_ fun w => ?_
  · rw [h.form_eq, map_smul, smul_eq_mul, inv_mul_cancel₀ (hg x _ (h.field x)).ne']
  · have hz : μ x ![X x, X x, w] = 0 := (μ x).map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
    refine (ReebVector.leftLin_apply (α.extDeriv x).toAlternatingMap w _).symm.trans ?_
    rw [map_smul]
    have : ReebVector.leftLin (α.extDeriv x).toAlternatingMap w (X x) = 0 :=
      (ReebVector.leftLin_apply _ _ _).trans ((h.curl_eq x _ _).trans (by rw [hz, mul_zero]))
    rw [this, smul_zero]

end ManifoldForm

end ManifoldForms

end
