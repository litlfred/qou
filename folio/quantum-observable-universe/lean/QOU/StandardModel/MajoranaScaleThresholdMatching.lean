/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.TwoStageWeinbergThresholdRG
import QOU.StandardModel.MajoranaCondensateScale

set_option autoImplicit false

/-!
# Can the two-stage Weinberg threshold fix the seesaw exponent `k`?

Front (ii) for `conj:majorana-condensate-scale` (preregistered in
`docs/audits/2026-12-18-sm-conditional-pmns.md` §9 before this file was written). The premise
`M_R (q² - 1)^k = M_Z` makes the infrared log interval of the two-stage running of
`thm:two-stage-weinberg-chiral-threshold-rg` equal to `t_IR = k · ℓ` (an archimedean
identification, not used in any proof here). This file asks what the threshold matching itself
says about `t_IR`, over any commutative ring, with the corpus's thirty-fold cleared slopes.

* `threshold_coupling_differences`: after `u_U` cancels, the two IR coupling differences
  `Δ₁₂ = u₁ - u₂`, `Δ₂₃ = u₂ - u₃` are linear in `(t_UV, t_IR)` with integer-polynomial
  coefficients in the scalar content `(N_Φ, N_χ, N_Δ, N_H)`.
* `threshold_cramer`: `D · t_IR = a Δ₂₃ - c Δ₁₂` and `D · t_UV = d Δ₁₂ - b Δ₂₃`.
* `threshold_determinant_eq`:
  `D = 30 (6 N_Δ N_H - 44 N_Δ + N_H N_χ + 22 N_H - 88 N_Φ - 22 N_χ - 484)`.
* `threshold_tIR_unique`: when `D` is regular, two trajectories with the same content and the
  same IR differences have the same `t_IR` (and `t_UV`).
* `threshold_tIR_realised`: every `t_IR` is realised by some IR differences: the matching
  alone does not constrain `t_IR`.

Reading: the threshold fixes `t_IR`, hence `k`, exactly when two IR coupling differences and the
scalar content are given. It fixes nothing from ring data alone. Ring-first, no fractions, no
measured values.

## References

- [amaldi-deboer-furstenau1991] one-loop unification triangle
- [mohapatra-senjanovic1980] left–right seesaw content
- [leitner2026] `thm:two-stage-weinberg-chiral-threshold-rg`, `conj:majorana-condensate-scale`
-/

namespace QOU.StandardModel.MajoranaScaleThresholdMatching

open QOU.StandardModel.TwoStageWeinbergThresholdRG

/-- `30×`-cleared colour slope in the left–right stage. The left–right scalars `Φ, χ, Δ` are
colour singlets, so the colour slope is the Standard-Model one, `40 N_g - 330`. -/
def lrBeta3Cleared30 {R : Type*} [CommRing R] (Ng : R) : R :=
  smBeta3Cleared30 Ng

/-- Two-stage inverse coupling `u_i = u_U + B_i^{LR} t_UV + B_i^{SM} t_IR`. -/
def twoStageU {R : Type*} [CommRing R] (uU bLR bSM tUV tIR : R) : R :=
  uU + bLR * tUV + bSM * tIR

/-- Slope differences of the linear system. -/
def coefA {R : Type*} [CommRing R] (NPhi Nchi NDelta : R) : R := 88 - 4 * NPhi + 4 * Nchi + 28 * NDelta
def coefB {R : Type*} [CommRing R] (NH : R) : R := 220 - 2 * NH
def coefC {R : Type*} [CommRing R] (NPhi Nchi NDelta : R) : R := 110 + 10 * NPhi + 5 * Nchi + 20 * NDelta
def coefD {R : Type*} [CommRing R] (NH : R) : R := 110 + 5 * NH

/-- Determinant of the threshold system. -/
def thresholdDet {R : Type*} [CommRing R] (NPhi Nchi NDelta NH : R) : R :=
  coefA NPhi Nchi NDelta * coefD NH - coefB NH * coefC NPhi Nchi NDelta

/-- After `u_U` cancels, the IR differences are linear in `(t_UV, t_IR)`; `N_g` drops out. -/
theorem threshold_coupling_differences {R : Type*} [CommRing R]
    (uU Ng NPhi Nchi NDelta NH tUV tIR : R) :
    twoStageU uU (lrBeta1Cleared30 Ng NPhi Nchi NDelta) (smBeta1Cleared30 Ng NH) tUV tIR -
        twoStageU uU (lrBeta2Cleared30 Ng NPhi Nchi NDelta) (smBeta2Cleared30 Ng NH) tUV tIR =
      coefA NPhi Nchi NDelta * tUV + coefB NH * tIR ∧
    twoStageU uU (lrBeta2Cleared30 Ng NPhi Nchi NDelta) (smBeta2Cleared30 Ng NH) tUV tIR -
        twoStageU uU (lrBeta3Cleared30 Ng) (smBeta3Cleared30 Ng) tUV tIR =
      coefC NPhi Nchi NDelta * tUV + coefD NH * tIR := by
  simp only [twoStageU, lrBeta1Cleared30, lrBeta2Cleared30, lrBeta3Cleared30, smBeta1Cleared30,
    smBeta2Cleared30, smBeta3Cleared30, coefA, coefB, coefC, coefD]
  constructor <;> ring

/-- Cramer's rule for the threshold system, over any commutative ring. -/
theorem threshold_cramer {R : Type*} [CommRing R] (a b c d tUV tIR d12 d23 : R)
    (h12 : d12 = a * tUV + b * tIR) (h23 : d23 = c * tUV + d * tIR) :
    (a * d - b * c) * tIR = a * d23 - c * d12 ∧
      (a * d - b * c) * tUV = d * d12 - b * d23 := by
  subst h12 h23
  constructor <;> ring

/-- The determinant as an integer polynomial in the scalar content. -/
theorem threshold_determinant_eq {R : Type*} [CommRing R] (NPhi Nchi NDelta NH : R) :
    thresholdDet NPhi Nchi NDelta NH =
      30 * (6 * NDelta * NH - 44 * NDelta + NH * Nchi + 22 * NH - 88 * NPhi - 22 * Nchi - 484) := by
  simp only [thresholdDet, coefA, coefB, coefC, coefD]
  ring

/-- **Uniqueness.** If the determinant is regular, the scalar content and the two IR coupling
differences determine `t_IR` (and `t_UV`). -/
theorem threshold_tIR_unique {R : Type*} [CommRing R]
    (uU uU' Ng NPhi Nchi NDelta NH tUV tIR tUV' tIR' : R)
    (hD : IsLeftRegular (thresholdDet NPhi Nchi NDelta NH))
    (h12 :
      twoStageU uU (lrBeta1Cleared30 Ng NPhi Nchi NDelta) (smBeta1Cleared30 Ng NH) tUV tIR -
          twoStageU uU (lrBeta2Cleared30 Ng NPhi Nchi NDelta) (smBeta2Cleared30 Ng NH) tUV tIR =
        twoStageU uU' (lrBeta1Cleared30 Ng NPhi Nchi NDelta) (smBeta1Cleared30 Ng NH) tUV' tIR' -
          twoStageU uU' (lrBeta2Cleared30 Ng NPhi Nchi NDelta) (smBeta2Cleared30 Ng NH) tUV' tIR')
    (h23 :
      twoStageU uU (lrBeta2Cleared30 Ng NPhi Nchi NDelta) (smBeta2Cleared30 Ng NH) tUV tIR -
          twoStageU uU (lrBeta3Cleared30 Ng) (smBeta3Cleared30 Ng) tUV tIR =
        twoStageU uU' (lrBeta2Cleared30 Ng NPhi Nchi NDelta) (smBeta2Cleared30 Ng NH) tUV' tIR' -
          twoStageU uU' (lrBeta3Cleared30 Ng) (smBeta3Cleared30 Ng) tUV' tIR') :
    tIR = tIR' ∧ tUV = tUV' := by
  obtain ⟨e12, e23⟩ := threshold_coupling_differences uU Ng NPhi Nchi NDelta NH tUV tIR
  obtain ⟨e12', e23'⟩ := threshold_coupling_differences uU' Ng NPhi Nchi NDelta NH tUV' tIR'
  rw [e12, e12'] at h12
  rw [e23, e23'] at h23
  constructor
  · apply hD
    show thresholdDet NPhi Nchi NDelta NH * tIR = thresholdDet NPhi Nchi NDelta NH * tIR'
    simp only [thresholdDet]
    linear_combination coefA NPhi Nchi NDelta * h23 - coefC NPhi Nchi NDelta * h12
  · apply hD
    show thresholdDet NPhi Nchi NDelta NH * tUV = thresholdDet NPhi Nchi NDelta NH * tUV'
    simp only [thresholdDet]
    linear_combination coefD NH * h12 - coefB NH * h23

/-- **The matching alone does not constrain `t_IR`.** For every content, every `u_U`, `t_UV` and
every `t_IR` (in particular `t_IR = k ℓ` for any exponent `k`), the two-stage couplings satisfy
the threshold system with the IR differences they generate. So `k` is fixed only through the
IR differences, which are inputs, not ring data. -/
theorem threshold_tIR_realised {R : Type*} [CommRing R]
    (uU Ng NPhi Nchi NDelta NH tUV ell : R) (k : ℕ) :
    ∃ d12 d23 : R,
      d12 = coefA NPhi Nchi NDelta * tUV + coefB NH * ((k : R) * ell) ∧
      d23 = coefC NPhi Nchi NDelta * tUV + coefD NH * ((k : R) * ell) ∧
      d12 = twoStageU uU (lrBeta1Cleared30 Ng NPhi Nchi NDelta) (smBeta1Cleared30 Ng NH) tUV
          ((k : R) * ell) -
        twoStageU uU (lrBeta2Cleared30 Ng NPhi Nchi NDelta) (smBeta2Cleared30 Ng NH) tUV
          ((k : R) * ell) := by
  refine ⟨_, _, rfl, rfl, ?_⟩
  exact ((threshold_coupling_differences uU Ng NPhi Nchi NDelta NH tUV ((k : R) * ell)).1).symm

end QOU.StandardModel.MajoranaScaleThresholdMatching
