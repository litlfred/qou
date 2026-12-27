import QOU.Transcendental.MathlibExt.CompactSurface.IntegralOperator.PairingApply

/-!
# `1 + A` for an integral operator `A` with a continuous kernel: `norm_pairing_le`

One step towards `finite_codim`; see `IntegralOperator.lean`.

Archimedean step: T3 norm_pairing_le
-/

set_option autoImplicit false
open Set Filter Topology MeasureTheory

namespace IntegralOperator

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] [MeasurableSpace K]
  [BorelSpace K] (μ : Measure K) [IsFiniteMeasure μ]

theorem norm_pairing_le (f g : C(K, ℂ)) : ‖pairing μ f g‖ ≤ ‖f‖ * μ.real univ * ‖g‖ :=
  by
    rw [pairing_apply]
    refine (norm_integral_le_of_norm_le_const (C := ‖f‖ * ‖g‖)
        (Eventually.of_forall fun y => ?_)).trans
      (le_of_eq (by ring))
    rw [norm_mul]
    exact mul_le_mul (f.norm_coe_le_norm y) (g.norm_coe_le_norm y) (norm_nonneg _) (norm_nonneg _)

end IntegralOperator
