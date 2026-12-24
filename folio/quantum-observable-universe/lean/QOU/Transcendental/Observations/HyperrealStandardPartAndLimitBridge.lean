import QOU.Transcendental.HyperrealLimitTransfer
import QOU.Observations.DyadicBirthdayHyperreal
import QOU.Observations.LocalInfinitesimalJetAndHaloRigidity
import QOU.Core.HyperrealStandardPartAndLimitBridge

/-!
# Hyperreal Standard-Part Coherence, `TendstoReal ↔ Filter.Tendsto`, and Non-Vacuity Witnesses (`hypr`, `cj52`): the archimedean step

The algebraic part of this module lives in `QOU.Core.HyperrealStandardPartAndLimitBridge` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: the cut-style limit `TendstoReal` agrees with Mathlib's `Tendsto … atTop (nhds L)`. The standard-part algebra on cuts lives in Core.

Archimedean step: T2 tendstoReal_iff_tendsto_atTop
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.HyperrealStandardPartBridge

open QOU.AppendixSurreals
open QOU.AppendixSurreals.HyperrealTransfer
open QOU.AppendixSurreals.JetAndHaloRigidity

/-- `TendstoReal a L` (the topology-free ε–N convergence of `SurrealLimitTransfer.lean`)
is equivalent to Mathlib's `Filter.Tendsto a Filter.atTop (nhds L)`. -/
theorem tendstoReal_iff_tendsto_atTop (a : ℕ → ℝ) (L : ℝ) :
    TendstoReal a L ↔ Filter.Tendsto a Filter.atTop (nhds L) := by
  refine ⟨tendsto_atTop_of_tendstoReal, fun h => ?_⟩
  rw [Metric.tendsto_atTop] at h
  intro ε hε
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun n hn => by rw [← Real.dist_eq]; exact hN n hn⟩

end QOU.Transcendental.Observations.HyperrealStandardPartBridge
