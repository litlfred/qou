/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.SummableOfBounded
import QOU.Transcendental.MathlibExt.PadicPolylog.TendstoCoeff

/-!
# The integral against Coleman's measure

Archimedean step: T3 `exists_hasMoment`

The series on the Mahler basis converges for `‖z‖ ≤ 1` and `‖u‖ ≤ 1`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- `m` is the integral of `g` against the measure `μ_z(a + p^m ℤ_p) = z^a / (1 - z^{p^m})`, written
on the Mahler basis: `binom(x, k)` has the integral `z^k / (1 - z)^{k+1}`. Here `u` is the inverse
of `1 - z`. The values on the sets `a + p^m ℤ_p` are recovered in `HasMoment.norm_sub_riemann_le`.
-/
def HasMoment (g : C(ℤ_[p], ℤ_[p])) (z u m : R) : Prop :=
  HasSum (fun k => coeff p R (Δ_[1]^[k] g 0) * z ^ k * u ^ (k + 1)) m

theorem exists_hasMoment (g : C(ℤ_[p], ℤ_[p])) {z u : R} (hz : ‖z‖ ≤ 1) (hu : ‖u‖ ≤ 1) :
    ∃ m, HasMoment g z u m := by
  have := summable_of_bounded (tendsto_coeff (R := R) g)
    (fun k => norm_mul_le_one (norm_pow_le_one hz k) (norm_pow_le_one hu (k + 1)))
  simp only [← mul_assoc] at this
  exact this

end MathlibExt.PadicPolylog
