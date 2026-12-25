import QOU.Transcendental.MathlibExt.CompactSurface.IntegralOperator.NormPairingLe

/-!
# `1 + A` for an integral operator `A` with a continuous kernel: `pairing_sub`

One step towards `finite_codim`; see `IntegralOperator.lean`.

Archimedean step: T3 pairing_sub
-/

set_option autoImplicit false
open Set Filter Topology MeasureTheory

namespace IntegralOperator

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] [MeasurableSpace K]
  [BorelSpace K] (μ : Measure K) [IsFiniteMeasure μ]

theorem pairing_sub (f f' g : C(K, ℂ)) : pairing μ (f - f') g = pairing μ f g - pairing μ f' g := by
  simp only [pairing_apply, ContinuousMap.sub_apply, sub_mul]
  exact integral_sub (integrable_mul μ f g) (integrable_mul μ f' g)

end IntegralOperator
