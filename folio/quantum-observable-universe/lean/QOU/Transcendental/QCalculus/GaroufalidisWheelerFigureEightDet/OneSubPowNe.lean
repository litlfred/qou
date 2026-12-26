import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs

/-!
# `GaroufalidisWheelerFigureEightDet`, step 1 of 15: `one_sub_pow_ne`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 one_sub_pow_ne
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

theorem one_sub_pow_ne (hq : ‖q‖ < 1) (k : ℕ) : 1 - q ^ (k + 1) ≠ 0 := by
  intro h
  have h1 := congrArg norm (sub_eq_zero.1 h)
  rw [norm_one, norm_pow] at h1
  exact (pow_lt_one₀ (norm_nonneg _) hq (by omega)).ne h1.symm

end QOU.QCalculus.GaroufalidisWheelerFigureEight
