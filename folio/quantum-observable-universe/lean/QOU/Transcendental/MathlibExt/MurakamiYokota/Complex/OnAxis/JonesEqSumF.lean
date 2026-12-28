import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LargestProduct.LogTopProd
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.LimitOffAxis
import QOU.Transcendental.QCalculus.CLiTwoClosedDisc

/-!
# The limit on the imaginary axis: `jones_eq_sumF`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `jones_eq_sumF`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt)
open BlochWignerLobachevsky (Cl_2_neg)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- For imaginary `u = ib` the polynomial is a real sum. -/
theorem jones_eq_sumF (b : ℝ) {N : ℕ} (hN : 0 < N) :
    coloredJones41 (exp ((b * I + 2 * Real.pi * I) / N)) N = (sumF b N : ℂ) := by
  have hpi := Real.pi_ne_zero
  have hpc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast hpi
  have h := coloredJones41_eq_realJones (-b / (2 * Real.pi)) hN
  have e : (-(2 * Real.pi * ((-b / (2 * Real.pi) : ℝ) : ℂ) * I) : ℂ) = b * I := by
    push_cast; field_simp
  rw [e] at h
  rw [h]
  congr 1
  unfold realJones sumF fac cosF
  refine Finset.sum_congr rfl fun k _ => Finset.prod_congr rfl fun j _ => ?_
  rw [show 2 * Real.pi * (-b / (2 * Real.pi)) = -b by field_simp, Real.cos_neg]
  congr 3
  field_simp; ring

end MathlibExt.MurakamiYokota
