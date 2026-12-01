/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Group.Bounded

/-!
# Filter Disjointness Between Eventual Norm Bounds and Cobounded Preimages

Pure filter/bornology incompatibility lemma (`not_cobounded_of_eventually_norm_le`): on any
non-trivial filter `l`, a map into a seminormed group cannot be eventually bounded in norm while
pulling back complements of bounded balls into `l`. The meromorphic removable-singularity
consequences live in `QOU/Transcendental/MathlibExt/MeromorphicPuncturedBoundedReal.lean`.

TODO upstream: `Mathlib.Analysis.Normed.Group.Bounded` — eventual norm bound vs `cobounded`.
-/

set_option autoImplicit false

open Filter Bornology

namespace QOU.QBeta.MeromorphicPuncturedBounded

/-- On a `NeBot` filter `l`, `f` cannot be eventually bounded by `C` while pulling back the
complement of every bounded set into `l`. -/
theorem not_cobounded_of_eventually_norm_le {α E : Type*} [SeminormedAddCommGroup E]
    {l : Filter α} [l.NeBot] {f : α → E} {C : ℝ}
    (hbdd : ∀ᶠ w in l, ‖f w‖ ≤ C)
    (hcob : ∀ ⦃s : Set E⦄, IsBounded s → f ⁻¹' sᶜ ∈ l) : False := by
  have hball : IsBounded {w : E | ‖w‖ ≤ C} := by
    have hset : {w : E | ‖w‖ ≤ C} = Metric.closedBall (0 : E) C := by
      ext w; simp [Metric.mem_closedBall, dist_zero_right]
    rw [hset]; exact Metric.isBounded_closedBall
  have hcpre : f ⁻¹' {w : E | ‖w‖ ≤ C}ᶜ ∈ l := hcob hball
  have h1 : ∀ᶠ w in l, C < ‖f w‖ := by
    filter_upwards [hcpre] with w hw; simpa using hw
  have hfalse : ∀ᶠ w in l, False := by
    filter_upwards [hbdd, h1] with w hle hlt using absurd hle (not_le.mpr hlt)
  exact (NeBot.ne inferInstance) (Filter.eventually_false_iff_eq_bot.mp hfalse)

end QOU.QBeta.MeromorphicPuncturedBounded
