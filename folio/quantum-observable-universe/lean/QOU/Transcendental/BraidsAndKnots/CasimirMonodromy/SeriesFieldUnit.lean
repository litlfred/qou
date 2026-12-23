import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.SeriesField
import BraidKnotOctonion.RowsGeneric
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCSq
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors

/-!
# `q = e^{4πih}` is not a root of unity in the field of fractions of `ℂ⟦h⟧`

`sK_unit`: `qⁿ − 1` is a unit for `n > 0`, because its value at `h = i` is not `0` (`notRoot_of_im`).

Archimedean step: T3 `sK_unit`
-/

set_option autoImplicit false

namespace KZHolonomy

open ConvergentSeries PowerSeries KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.SchurWeyl.MatrixFock

theorem sK_unit (n : ℕ) (hn : 0 < n) : IsUnit ((sK ^ 2) ^ n - 1) := by
  have h : ((sS 1 zero_le_one).1 ^ 2) ^ n - 1 ≠ 0 := fun e => by
    have h1 : (sS 1 zero_le_one ^ 2) ^ n = 1 := Subtype.ext (sub_eq_zero.1 e)
    have h2 := congrArg (ev zero_le_one Complex.norm_I.le) h1
    rw [map_pow, map_pow, map_one, (ev_sS _ _).1, sC_sq] at h2
    exact notRoot_of_im (h := Complex.I) (by simp) n hn h2
  have h3 := IsLocalization.map_units KS (⟨_, mem_nonZeroDivisors_of_ne_zero h⟩ : nonZeroDivisors ℂ⟦X⟧)
  rw [map_sub, map_pow, map_pow, map_one] at h3
  exact h3

/-- `q = e^{4πih}` as a unit of `K`. -/
noncomputable def qK : KSˣ := sqU sK_mul

end KZHolonomy
