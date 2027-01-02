import QOU.Transcendental.MathlibExt.LiouvilleThird.ExistsCleanRadius
import QOU.MathlibExt.LiouvilleThirdLattice
import QOU.Transcendental.MathlibExt.EllipticDivisorDegree
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `LiouvilleThird`, step 3 of 4: `norm_exp_two_pi_I_mul`

Split from `QOU.Transcendental.MathlibExt.LiouvilleThird` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_exp_two_pi_I_mul
-/

open Filter Topology Complex Metric
namespace LiouvilleThird

/-! The lattice coordinates `tc`, `sc` and the reduction `red` live in
`QOU.MathlibExt.LiouvilleThirdLattice` (names unchanged). -/

open EllipticDivisorDegree EllipticAnnulusDescent EllipticAnnulusWinding
  ArgumentPrincipleAnnulus

theorem norm_exp_two_pi_I_mul (x : ℂ) :
    ‖exp (2 * Real.pi * I * x)‖ = Real.exp (-(2 * Real.pi * x.im)) := by
  rw [Complex.norm_exp]; congr 1; simp
end LiouvilleThird
