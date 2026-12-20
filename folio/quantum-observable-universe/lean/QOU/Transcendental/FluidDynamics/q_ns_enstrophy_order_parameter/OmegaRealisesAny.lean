import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.OmegaSingle
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 5 of 14: `omega_realises_any`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omega_realises_any
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **Every nonnegative profile is realised.**  For any `f : ℝ → ℝ` with
    `f ≥ 0` on `q > 1`, the `q`-dependent datum `a(q) = √(f q)·δ_{k,1}` has
    `Ω(q) = f q`.  So "`Ω(q) ~ (q−1)^{−α}` for suitable data" holds for every
    `α`, and for no divergence at all, depending only on how the data are chosen. -/
theorem omega_realises_any (f : ℝ → ℝ) (hf : ∀ q, 1 < q → 0 ≤ f q) :
    ∃ a : ℝ → ℕ → ℝ, ∀ q, 1 < q → omega (a q) q = f q :=
  ⟨fun q k => if k = 1 then Real.sqrt (f q) else 0, fun q hq => by
    rw [omega_single _ q hq, Real.sq_sqrt (hf q hq)]⟩

end QOU.FluidDynamics.EnstrophyOrderParameter
