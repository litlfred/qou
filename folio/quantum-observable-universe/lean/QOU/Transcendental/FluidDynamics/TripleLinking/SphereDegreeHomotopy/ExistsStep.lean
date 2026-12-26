import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `exists_step`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `exists_step`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A continuous homotopy of periodic maps is uniformly continuous in time. -/
lemma exists_step {F : Type*} [NormedAddCommGroup F] {H : ℝ × E3 → F} (hH : Continuous H) (p : ∀ t, IsPer fun x => H (t, x)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, 0 < N ∧ ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, |s - t| ≤ 1 / N → ∀ x, ‖H (s, x) - H (t, x)‖ ≤ ε := by
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuousOn_iff.1
    ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod (isCompact_Icc (a := (0 : E3)) (b := 1)) |>.uniformContinuousOn_of_continuous hH.continuousOn) ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n + 1, n.succ_pos, fun s hs t ht hst x => ?_⟩
  obtain ⟨y, hy, c, rfl, hp⟩ := IsPer.exists_cube (A := F) x
  rw [hp (p s), hp (p t), ← dist_eq_norm]
  refine (h (s, y) ⟨hs, hy⟩ (t, y) ⟨ht, hy⟩ ?_).le
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
  push_cast at hst
  exact hst.trans_lt hn

end QOU.TripleLinking
