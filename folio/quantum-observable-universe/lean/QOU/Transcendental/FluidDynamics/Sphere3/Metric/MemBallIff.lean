import QOU.Transcendental.FluidDynamics.Sphere3.Metric.DistLePi
import QOU.Transcendental.FluidDynamics.Sphere3.Metric.InstMetricSpace

/-!
# The unit 3-sphere with its geodesic distance: `mem_ball_iff`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `mem_ball_iff`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

/-- **A ball** in terms of the inner product. -/
lemma mem_ball_iff (p q : S3) {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    q ∈ Metric.ball p R ↔ cos R < ⟪p.v, q.v⟫ := by
  rw [Metric.mem_ball, dist_comm, ← cos_dist]
  exact (strictAntiOn_cos.lt_iff_gt ⟨hR.le, hRπ⟩ ⟨dist_nonneg, dist_le_pi _ _⟩).symm

end S3

end QOU.FluidDynamics
