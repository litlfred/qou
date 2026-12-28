import QOU.Transcendental.MathlibExt.LieCohomologyComplexPlace.Trace
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces

/-!
# The weighted trace over the infinite places

The linear form `(X, Y) ↦ ∑_v tr X_v + 2 ∑_w Re tr Y_w` on `∏_v 𝔤𝔩(V v) × ∏_w 𝔤𝔩(W w)` is a trace
form for the pair of the infinite places. It is the derivative of the logarithm of
`∏_v |det g_v| · ∏_w |det g_w|²`.

Archimedean step: T3 isTraceForm_places (the orthonormal bases of real inner product spaces, and
`isTraceForm_unitary`).
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

variable {ι₁ ι₂ : Type} (V : ι₁ → Type u) (W : ι₂ → Type u)
variable [∀ v, NormedAddCommGroup (V v)] [∀ v, InnerProductSpace ℝ (V v)]
variable [∀ v, FiniteDimensional ℝ (V v)]
variable [∀ w, NormedAddCommGroup (W w)] [∀ w, InnerProductSpace ℂ (W w)]
variable [∀ w, FiniteDimensional ℂ (W w)] [∀ w, Module ℝ (W w)] [∀ w, IsScalarTower ℝ ℂ (W w)]
variable [Fintype ι₁] [Fintype ι₂]

/-- The weighted trace `∑_v tr X_v + 2 ∑_w Re tr Y_w`, the derivative of the logarithm of
`∏_v |det g_v| · ∏_w |det g_w|²`. -/
noncomputable def placesTrace : PlacesLie V W →ₗ[ℝ] ℝ :=
  (∑ v, LinearMap.trace ℝ (V v) ∘ₗ LinearMap.proj v).coprod
    ((2 : ℝ) • ∑ w, complexReTrace (W w) ∘ₗ LinearMap.proj w)

/-- The weighted trace is a trace form for the pair of the infinite places. -/
theorem isTraceForm_places : IsTraceForm (placesK V W)
    (placesConj V W) (placesTrace V W) :=
  (IsTraceForm.pi fun v => isTraceForm_orthogonal (B := innerₗ (V v))
    (b := (stdOrthonormalBasis ℝ (V v)).toBasis) (fun i j => by
      rw [OrthonormalBasis.coe_toBasis, innerₗ_apply_apply]
      exact orthonormal_iff_ite.mp (stdOrthonormalBasis ℝ (V v)).orthonormal i j)
    (isUnit_iff_ne_zero.mpr two_ne_zero)).prod
  ((IsTraceForm.pi fun w => isTraceForm_unitary (W w)).smul 2)

end LieCohomology
