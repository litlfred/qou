/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsHasMoment

/-!
# The integral is bounded by the maximum norm

Archimedean step: T3 `HasMoment.norm_le`

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

theorem HasMoment.norm_le {g : C(ℤ_[p], ℤ_[p])} {z u m : R} (hz : ‖z‖ ≤ 1) (hu : ‖u‖ ≤ 1)
    (hm : HasMoment g z u m) : ‖m‖ ≤ ‖g‖ := by
  rw [← HasSum.tsum_eq hm]
  refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (norm_nonneg _) fun k => ?_
  rw [mul_assoc]
  refine (norm_mul_le_left (norm_mul_le_one (norm_pow_le_one hz k)
    (norm_pow_le_one hu (k + 1)))).trans ?_
  rw [norm_coeff]
  exact IsUltrametricDist.norm_fwdDiff_iter_apply_le 1 g 0 k

end MathlibExt.PadicPolylog
