import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.CrossIntegralInv

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 10 of 12: `crossIntegral_one_sub`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.crossIntegral_one_sub`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- Replacing the cross-ratio `z` by `1 - z` changes the sign. -/
theorem crossIntegral_one_sub {z : ℂ} (h0 : z ≠ 0) (h1 : z ≠ 1) : crossIntegral (1 - z) = -crossIntegral z := by
  have h1' := sub_ne_zero.2 h1
  have h1'' := sub_ne_zero.2 (Ne.symm h1)
  have h := idealIntegral_cycle_swap (a := ![1, 0]) (b := ![0, 1]) (c := ![z, 1]) (e := ![1, 1])
    (by simp [area]) (by simp [area]) (by simp [area]) (by simpa [area] using h0) (by simp [area]) (by simpa [area] using h1')
  rw [idealIntegral_eq_crossIntegral (by simp [area]) (by simp [area]) (by simp [area]) (by simpa [area] using h1'') (by simp [area])
    (by simpa [area] using h0)] at h
  refine Eq.trans (congrArg crossIntegral ?_) h
  simp [area]

end MathlibExt.GeneralLinear
