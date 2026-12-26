import QOU.Transcendental.Observations.QVolumeCarrier
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# `QVolumeCarrier`, step 2 of 2: `sum_family_forces_c`

Split from `QOU.Transcendental.Observations.QVolumeCarrier` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_family_forces_c
-/


namespace QOU.Observations.QVolumeCarrier

open Filter Topology


/-- **The carrier forces `c = T_e(1)`.** Over a Hausdorff topological commutative ring, let `m`
be the mass ratio, `ℏ_q²·W_μ = m·W_e` with `W_e = T_e` (the electron has no tetrahedra). If
`m → V` (that is, `m_μ/m_e ~ V/ℏ_q²`) and `V` is not a zero divisor, the coefficient of the
volume term must be the electron's classical trace. A necessary condition only. -/
theorem sum_family_forces_c {α R : Type*} [CommRing R] [TopologicalSpace R]
    [IsTopologicalRing R] [T2Space R] {l : Filter α} [l.NeBot]
    (h m Te Tmu Gmu : α → R) (te tmu V c : R)
    (hh : Tendsto h l (𝓝 0))
    (hTe : Tendsto Te l (𝓝 te)) (hTmu : Tendsto Tmu l (𝓝 tmu))
    (hG : Tendsto (fun q => h q ^ 2 * Gmu q) l (𝓝 V)) (hV : V ∈ nonZeroDivisors R)
    (hm : ∀ q, h q ^ 2 * (Tmu q + c * Gmu q) = m q * Te q) (hcar : Tendsto m l (𝓝 V)) :
    c = te := by
  have heq : c * V = V * te := tendsto_nhds_unique (sum_family_leading h Tmu Gmu tmu V c hh hTmu hG)
    ((hcar.mul hTe).congr fun q => (hm q).symm)
  refine sub_eq_zero.mp ((mul_right_mem_nonZeroDivisors_eq_zero_iff hV).mp ?_)
  linear_combination heq

end QOU.Observations.QVolumeCarrier
