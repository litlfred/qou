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


/-- **The carrier forces `c = T_e(1)`.** If the sum family's leading carrier is `V`
(that is, `m_μ/m_e ~ V/ℏ_q²`) and `V ≠ 0`, the coefficient of the volume term must be the
electron's classical trace. A necessary condition only. -/
theorem sum_family_forces_c {α R : Type*} [Field R] [TopologicalSpace R]
    [IsTopologicalRing R] [ContinuousInv₀ R] [T2Space R] {l : Filter α} [l.NeBot]
    (h Te Tmu Gmu : α → R) (te tmu V c : R)
    (hh : Tendsto h l (𝓝 0))
    (hTe : Tendsto Te l (𝓝 te)) (hte : te ≠ 0)
    (hTmu : Tendsto Tmu l (𝓝 tmu))
    (hG : Tendsto (fun q => h q ^ 2 * Gmu q) l (𝓝 V)) (hV : V ≠ 0)
    (hcar : Tendsto (fun q => h q ^ 2 * (Tmu q + c * Gmu q) / (Te q + c * 0))
      l (𝓝 V)) :
    c = te := by
  have hlead := sum_family_leading h Te Tmu Gmu te tmu V c hh hTe hte hTmu hG
  have heq : c * V / te = V := tendsto_nhds_unique hlead hcar
  have hc : c * V = te * V := by
    rw [div_eq_iff hte] at heq
    linear_combination heq
  exact mul_right_cancel₀ hV hc


end QOU.Observations.QVolumeCarrier
