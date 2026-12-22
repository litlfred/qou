import QOU.Transcendental.MathlibExt.LiouvilleThird.ExistsCleanRadius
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

/-! ### Lattice coordinates and reduction to the fundamental parallelogram -/

section Coords

variable (ω₁ ω₂ : ℂ)

/-- Second lattice coordinate: `z = s ω₁ + t ω₂` gives `t = Im(z/ω₁) / Im(ω₂/ω₁)`. -/
noncomputable def tc (z : ℂ) : ℝ := (z / ω₁).im / (ω₂ / ω₁).im

/-- First lattice coordinate. -/
noncomputable def sc (z : ℂ) : ℝ := (z / ω₁).re - tc ω₁ ω₂ z * (ω₂ / ω₁).re
variable {ω₁ ω₂}

/-- Reduction modulo the lattice into the half-open fundamental parallelogram. -/
noncomputable def red (ω₁ ω₂ : ℂ) (z : ℂ) : ℂ :=
  z - (⌊sc ω₁ ω₂ z⌋ : ℂ) * ω₁ - (⌊tc ω₁ ω₂ z⌋ : ℂ) * ω₂

end Coords

open EllipticDivisorDegree EllipticAnnulusDescent EllipticAnnulusWinding
  ArgumentPrincipleAnnulus

theorem norm_exp_two_pi_I_mul (x : ℂ) :
    ‖exp (2 * Real.pi * I * x)‖ = Real.exp (-(2 * Real.pi * x.im)) := by
  rw [Complex.norm_exp]; congr 1; simp
end LiouvilleThird
