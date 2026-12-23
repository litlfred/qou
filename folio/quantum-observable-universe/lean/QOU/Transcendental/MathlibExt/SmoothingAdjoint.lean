import QOU.Transcendental.MathlibExt.SmoothingAdjoint.InnerSmoothing

/-!
# The adjoint of a smoothing operator, and vectors that the Lie algebra annihilates

Let `A` be a real Banach algebra of finite dimension and let `π` be a strongly continuous
representation of `Aˣ`.  The Haar measure is assumed to be invariant under inversion.  The operator
`v ↦ ∫ f(w) π(w) v dw` commutes with `π(k)` if the weight `f` is invariant under conjugation by `k`.
If `π` is orthogonal, then the adjoint of the operator has the weight `f(w⁻¹)`, which is again
smooth with compact support in the units.  A smooth vector that is annihilated by the Lie algebra is
fixed by the connected component of the group.

* `SmoothVectors.contDiff_comp_inverse`: the weight of the adjoint is smooth.
* `SmoothVectors.inner_smoothing_left`: the adjoint.
* `SmoothVectors.smoothing_apply_comm`: the operators commute with a subgroup.
* `SmoothVectors.apply_eq_of_lieHom_eq_zero`: annihilated vectors are fixed.

Archimedean step: T3 `SmoothVectors.apply_eq_of_lieHom_eq_zero`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable RingInverseSupport
open scoped ContDiff Topology InnerProductSpace

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {f : A → ℝ} {K : Set A} [MeasurableSpace A]
  [BorelSpace A] {l : Measure Aˣ}

/-- **The adjoint of a smoothing operator is a smoothing operator.** -/
theorem inner_smoothing_left [IsFiniteMeasureOnCompacts l] [CompleteSpace H] [l.IsInvInvariant]
    (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ)
    (hπc : ∀ v, Continuous fun g => π g v) (hf : ContDiff ℝ ∞ f) (hK : IsCompact K)
    (hKu : K ⊆ {x | IsUnit x}) (hfK : ∀ x, x ∉ K → f x = 0) (v w : H) :
    ⟪smoothing π l f v, w⟫_ℝ = ⟪v, smoothing π l (fun x => f (Ring.inverse x)) w⟫_ℝ := by
  have := borelSpace_units (A := A)
  rw [real_inner_comm, inner_smoothing hπc hf.continuous hK hKu hfK,
    inner_smoothing hπc (contDiff_comp_inverse hf hK hKu hfK).continuous
      (isCompact_inverse hK hKu) (inverse_subset hKu) (fun x => comp_inverse_eq_zero hfK hKu),
    ← integral_inv_eq_self]
  refine integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)
  change f ↑g⁻¹ * ⟪w, π g⁻¹ v⟫_ℝ = f (Ring.inverse (g : A)) * ⟪v, π g w⟫_ℝ
  rw [Ring.inverse_unit, ← hπ g w, ← ContinuousLinearMap.mul_apply, ← map_mul, mul_inv_cancel,
    map_one, real_inner_comm]
  rfl

end MathlibExt.SmoothVectors
