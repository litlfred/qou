import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Shell and chain inertia in the variable `u` with `q = u²` (Conditional readings)

Over a commutative ring `R` with `ui` inverse to `u` (`u ui = 1`), no square root appears.
Shell (kinematic) inertia of one strand at `m_e = 1`: `(u² − 1) ui²`. Chain mass (inverse band
curvature): `(u² − 1) ui`, i.e. `u − ui`. Their ratio is `u`, for `n` strands under the additive
law (`n x`) and under the series law (`x / n`, carried as `ni` with `n ni = 1`).
-/

set_option autoImplicit false

namespace QOU.Observations.ShellChainInertiaU

variable {R : Type*} [CommRing R]

def shell (u ui : R) : R := (u ^ 2 - 1) * ui ^ 2
def chain (u ui : R) : R := (u ^ 2 - 1) * ui

theorem chain_eq_u_mul_shell (u ui : R) (h : u * ui = 1) : chain u ui = u * shell u ui := by
  unfold chain shell
  linear_combination (-(u ^ 2 - 1) * ui) * h

theorem chain_eq_sub (u ui : R) (h : u * ui = 1) : chain u ui = u - ui := by
  unfold chain
  linear_combination u * h

/-- Additive law for `n` strands keeps the ratio `u`. -/
theorem additive_ratio (n : R) (u ui : R) (h : u * ui = 1) :
    n * chain u ui = u * (n * shell u ui) := by
  rw [chain_eq_u_mul_shell u ui h]; ring

/-- Series law (`ni` inverse to `n`) keeps the ratio `u`. -/
theorem series_ratio (ni : R) (u ui : R) (h : u * ui = 1) :
    ni * chain u ui = u * (ni * shell u ui) := by
  rw [chain_eq_u_mul_shell u ui h]; ring

end QOU.Observations.ShellChainInertiaU
