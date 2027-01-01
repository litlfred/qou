import QOU.MassTheory.FigureEightClassIndependence
import QOU.Transcendental.MassTheory.NahmRegulator.Zeta6Phi6
import QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive.Fig8ClassNsmulNeZero

/-!
# No relation between the figure-eight class and the classes of `R⁴L` and `R⁶L`

`QOU.MassTheory.FigureEightClassIndependence` shows that a relation `n · 2[ω] = m · c` forces `2n · 2[ω] = 0`. Over a
ring with a map to `ℂ`, no multiple of `2[ω]` vanishes, so `n = 0`.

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

/-- **`R⁴L`**: over `L[ω]`, the only relation with the figure-eight class has coefficient `0` on that class. -/
theorem mu_independent {L : Type*} [CommRing L] [Nontrivial (Hex L)] [DecidableEq (Hex L)] [Invertible (2 : Hex L)]
    (h3 : IsUnit (3 : Hex L)) (φ : Hex L →+* ℂ) (s : L)
    (hs : (AdjoinRoot.of _ s : Hex L) ^ 3 - 6 * AdjoinRoot.of _ s ^ 2 + 8 * AdjoinRoot.of _ s - 4 = 0) {n m : ℤ}
    (e : n • fig8Class (AdjoinRoot.root _ : Hex L) = m • nahmClass (muSolution hs)) : n = 0 := by
  have := nsmul_fig8Class_eq_zero φ (hex_root L) (mu_relation (conjW L) (hex_root L) (conjW_root L) h3 hs (conjW_of L s) e)
  omega

/-- **`R⁶L`**: the same statement. -/
theorem tau_independent {L : Type*} [CommRing L] [Nontrivial (Hex L)] [DecidableEq (Hex L)] (u2 : (Hex L)ˣ)
    (hu2 : (u2 : Hex L) = 2) (h3 : IsUnit (3 : Hex L)) (φ : Hex L →+* ℂ) (s : L)
    (hs : 3 * (AdjoinRoot.of _ s : Hex L) ^ 4 - 13 * AdjoinRoot.of _ s ^ 3 + 25 * AdjoinRoot.of _ s ^ 2
      - 22 * AdjoinRoot.of _ s + 8 = 0) {n m : ℤ}
    (e : n • fig8Class (AdjoinRoot.root _ : Hex L) = m • nahmClass (tauSolution u2 hu2 hs)) : n = 0 := by
  have := nsmul_fig8Class_eq_zero φ (hex_root L)
    (tau_relation u2 hu2 (conjW L) (hex_root L) (conjW_root L) h3 hs (conjW_of L s) e)
  omega

end QOU.Archimedean.FigureEightClassIndependence
