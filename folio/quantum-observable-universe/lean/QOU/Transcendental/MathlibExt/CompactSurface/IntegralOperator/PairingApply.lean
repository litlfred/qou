import QOU.Transcendental.MathlibExt.CompactSurface.IntegralOperator.IntegrableMul

/-!
# `1 + A` for an integral operator `A` with a continuous kernel: `pairing_apply`

One step towards `finite_codim`; see `IntegralOperator.lean`.

Archimedean step: T3 pairing_apply
-/

set_option autoImplicit false
open Set Filter Topology MeasureTheory

namespace IntegralOperator

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] [MeasurableSpace K]
  [BorelSpace K] (μ : Measure K) [IsFiniteMeasure μ]

/-- Integration against `f`. -/
noncomputable def pairing (f : C(K, ℂ)) : C(K, ℂ) →L[ℂ] ℂ :=
  LinearMap.mkContinuous
    { toFun := fun g => ∫ y, f y * g y ∂μ
      map_add' := fun g h => by
        simp only [ContinuousMap.add_apply, mul_add]
        exact integral_add (integrable_mul μ f g) (integrable_mul μ f h)
      map_smul' := fun c g => by
        simp only [ContinuousMap.smul_apply, smul_eq_mul, RingHom.id_apply]
        rw [← integral_const_mul]; congr 1; ext y; ring } (‖f‖ * μ.real univ) fun g => by
    refine (norm_integral_le_of_norm_le_const (C := ‖f‖ * ‖g‖)
        (Eventually.of_forall fun y => ?_)).trans
      (le_of_eq (by ring))
    rw [norm_mul]
    exact mul_le_mul (f.norm_coe_le_norm y) (g.norm_coe_le_norm y) (norm_nonneg _) (norm_nonneg _)

theorem pairing_apply (f g : C(K, ℂ)) : pairing μ f g = ∫ y, f y * g y ∂μ := rfl

end IntegralOperator
