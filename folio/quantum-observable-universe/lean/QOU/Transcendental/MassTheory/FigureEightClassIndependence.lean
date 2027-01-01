import QOU.MassTheory.FigureEightClassIndependence
import QOU.Transcendental.MassTheory.NahmRegulator.Zeta6Phi6
import QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive.Fig8ClassNsmulNeZero

/-!
# No relation between the figure-eight class and the classes of `R⁴L` and `R⁶L`

`QOU.MassTheory.FigureEightClassIndependence` shows that a relation `n · 2[ω] = m · c` forces `2n · 2[ω] = 0`. Over a
ring with a map to `ℂ`, no multiple of `2[ω]` vanishes. This is the hypothesis of `mu_independent` and `tau_independent`
there, so `n = 0`.

Archimedean step: T1 nsmul_fig8Class_eq_zero (through `fig8Class_nsmul_ne_zero`, the positive volume)
-/

namespace QOU.Archimedean.FigureEightClassIndependence

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
  QOU.Archimedean.PreBlochSymmetry QOU.Archimedean.LeptonBundleNahm QOU.Archimedean.SubstantiveFillers
  QOU.Archimedean.Fig8WeightTwoPrimitive

set_option autoImplicit false

variable {K : Type*} [CommRing K] [Nontrivial K] [DecidableEq K]

/-- **No multiple of the figure-eight class vanishes**, over every ring with a map to `ℂ`. -/
theorem nsmul_fig8Class_eq_zero (φ : K →+* ℂ) {ω : K} (h : ω ^ 2 - ω + 1 = 0) {k : ℤ}
    (e : k • fig8Class ω = 0) : k = 0 := by
  have hz : zeta6 ^ 2 - zeta6 + 1 = 0 := QOU.Archimedean.NahmRegulator.zeta6_phi6
  have h' : φ ω ^ 2 - φ ω + 1 = 0 := by simpa using congrArg φ h
  have e1 := congrArg (mapP φ) e
  rw [map_zsmul, map_zero, mapP_fig8Class φ h] at e1
  have e2 : k • fig8Class zeta6 = 0 := by
    have h3 : (φ ω - zeta6) * (φ ω - (1 - zeta6)) = 0 := by linear_combination h' - hz
    rcases mul_eq_zero.1 h3 with h4 | h4
    · rwa [sub_eq_zero.1 h4] at e1
    · rw [sub_eq_zero.1 h4, fig8Class_one_sub hz (by norm_num) (by norm_num), smul_neg, neg_eq_zero] at e1
      exact e1
  by_contra hk
  refine fig8Class_nsmul_ne_zero (Int.natAbs_ne_zero.2 hk) ?_
  rcases Int.natAbs_eq k with h5 | h5
  · rw [h5, natCast_zsmul] at e2; exact e2
  · rw [h5, neg_smul, natCast_zsmul, neg_eq_zero] at e2; exact e2

end QOU.Archimedean.FigureEightClassIndependence
