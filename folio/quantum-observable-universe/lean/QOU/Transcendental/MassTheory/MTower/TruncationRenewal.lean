import Mathlib.Topology.Algebra.Ring.Basic
import QOU.MassTheory.MTower.TruncationRenewal

/-!
# The infinite `q`-Pochhammer satisfies its `q`-difference equation

Archimedean step: T2 qdiff_of_tendsto

Bean `qou-9f4h`. The one limit step behind `TruncationRenewal.qdiff_iterate`: wherever the
cuts `poch qi z k` converge at `z` and at `qi z`, the limits satisfy
`Ψ z = (1 − qi z) Ψ(qi z)`. No measured value, no `q₀`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.MTower.TruncationRenewal

open Filter Topology QOU.MassTheory.MTower.TruncationRenewal

variable {R : Type*} [CommRing R] [TopologicalSpace R] [IsTopologicalRing R] [T2Space R]

/-- **The limit step.** -/
theorem qdiff_of_tendsto (qi : R) (Ψ : R → R) (z : R)
    (hz : Tendsto (poch qi z) atTop (𝓝 (Ψ z)))
    (hq : Tendsto (poch qi (qi * z)) atTop (𝓝 (Ψ (qi * z)))) :
    Ψ z = (1 - qi * z) * Ψ (qi * z) := by
  have h1 : Tendsto (fun k => poch qi z (k + 1)) atTop (𝓝 (Ψ z)) :=
    hz.comp (tendsto_add_atTop_nat 1)
  have h2 : Tendsto (fun k => poch qi z (k + 1)) atTop (𝓝 ((1 - qi * z) * Ψ (qi * z))) := by
    simp_rw [poch_succ_left]
    exact hq.const_mul _
  exact tendsto_nhds_unique h1 h2

end QOU.Transcendental.MassTheory.MTower.TruncationRenewal
