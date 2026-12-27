import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Asymptotic.IsAsymptoticAtOfLarge
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Asymptotic.IsAsymptoticAtUnique

/-!
# McSpirit–Rolen, Corollary 1.6 (c): `summable_dd_pow`

A step of `Type6Resurgent`.

Archimedean step: T2 summable_dd_pow
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem summable_dd_pow {n : ℕ} (hn : 1 ≤ n) : Summable fun m : ℕ => dd m / (aa * m) ^ (n + 1) := by
  refine Summable.of_norm ((((summable_pow_mono hn hdd)).mul_left (1 / ‖aa‖ ^ (n + 1))).congr
    fun m => ?_)
  rw [norm_div, norm_pow, norm_mul, norm_natCast, mul_pow]
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
