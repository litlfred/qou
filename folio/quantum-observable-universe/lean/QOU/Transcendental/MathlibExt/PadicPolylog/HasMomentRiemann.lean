/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentIterate
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentNormLe
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentSub

/-!
# The integral as a limit of Riemann sums

Archimedean step: T3 `HasMoment.norm_sub_riemann_le`

With `N = p^m` this says that `a + p^m ℤ_p` has the measure `z^a / (1 - z^{p^m})`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- `(1 - z^N) ∫ g = ∑_{a < N} g(a) z^a` up to the largest value of `|g(x + N) - g(x)|`. -/
theorem HasMoment.norm_sub_riemann_le {g : C(ℤ_[p], ℤ_[p])} {z u m : R} (hz : ‖z‖ ≤ 1)
    (hu : ‖u‖ ≤ 1) (h : u * (1 - z) = 1) (hm : HasMoment g z u m) (N : ℕ) :
    ‖(1 - z ^ N) * m - ∑ a ∈ range N, coeff p R (g a) * z ^ a‖ ≤ ‖translate N g - g‖ := by
  obtain ⟨m', hm'⟩ := exists_hasMoment (translate N g) hz hu
  have e : (1 - z ^ N) * m - ∑ a ∈ range N, coeff p R (g a) * z ^ a = (m' - m) * z ^ N := by
    linear_combination hm.iterate hz hu h N hm'
  rw [e]
  exact (norm_mul_le_left (norm_pow_le_one hz N)).trans ((hm'.sub hm).norm_le hz hu)

end MathlibExt.PadicPolylog
