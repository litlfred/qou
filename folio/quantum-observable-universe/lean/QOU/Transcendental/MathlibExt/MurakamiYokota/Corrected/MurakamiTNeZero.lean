import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.MathlibExt.MurakamiYokota.NoLimit

/-!
# The theorem of Murakami and Yokota, corrected for real parameters: `murakamiT_ne_zero`

A step of `Corrected`.

Archimedean step: T3 murakamiT_ne_zero
-/

set_option autoImplicit false

open Filter Topology MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

theorem murakamiT_ne_zero {u : ℝ} (hu : 0 < u) (hu1 : u < Real.log ((3 + √5) / 2)) :
    murakamiT u ≠ 0 := by
  have h := two_cosh_lt hu hu1
  rw [Real.cosh_eq] at h
  have h1 := Real.exp_pos u
  have h2 := Real.exp_pos (-u)
  have h3 : 0 < √(-((Real.exp u + Real.exp (-u) + 1) * (Real.exp u + Real.exp (-u) - 3))) := by
    refine Real.sqrt_pos.2 ?_
    nlinarith
  exact div_ne_zero two_ne_zero (mul_ne_zero Complex.I_ne_zero (by exact_mod_cast h3.ne'))

end MathlibExt.MurakamiYokota
