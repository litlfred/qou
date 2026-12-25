import QOU.Transcendental.MathlibExt.CompactSurface.IntegralOperator.FiniteQuotient

/-!
# `1 + A` for an integral operator `A` with a continuous kernel: `integrable_mul`

One step towards `finite_codim`; see `IntegralOperator.lean`.

Archimedean step: T3 integrable_mul
-/

set_option autoImplicit false
open Set Filter Topology MeasureTheory

namespace IntegralOperator

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] [MeasurableSpace K]
  [BorelSpace K] (μ : Measure K) [IsFiniteMeasure μ]

theorem integrable_mul (f g : C(K, ℂ)) : MeasureTheory.Integrable (fun y => f y * g y) μ :=
  (f * g).continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

end IntegralOperator
