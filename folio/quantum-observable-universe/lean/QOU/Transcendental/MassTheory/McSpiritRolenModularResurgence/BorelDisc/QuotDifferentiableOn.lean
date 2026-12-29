import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Watson

/-!
# McSpirit–Rolen, Theorem 1.5: functions holomorphic near a Borel disc: `quot_differentiableOn`

A step of `BorelDisc`.

Archimedean step: T2 quot_differentiableOn
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The iterated difference quotients of `H` at `0`. -/
noncomputable def quot (H : ℂ → ℂ) : ℕ → ℂ → ℂ
  | 0 => H
  | n + 1 => dslope (quot H n) 0

/-- The Taylor series of `H` at `0`. -/
noncomputable def taylorSeries (H : ℂ → ℂ) : PowerSeries ℂ := PowerSeries.mk fun n => quot H n 0

theorem quot_differentiableOn {H : ℂ → ℂ} {U : Set ℂ} (hU : U ∈ 𝓝 (0 : ℂ))
    (hH : DifferentiableOn ℂ H U) (n : ℕ) : DifferentiableOn ℂ (quot H n) U := by
  induction n with
  | zero => exact hH
  | succ n ih => exact (differentiableOn_dslope hU).2 ih

end QOU.MassTheory.McSpiritRolenModularResurgence
