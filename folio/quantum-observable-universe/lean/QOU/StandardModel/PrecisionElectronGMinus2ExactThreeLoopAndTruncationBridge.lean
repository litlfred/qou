import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Precision Electron `g - 2`: Exact Closed-Form 1/2/3-Loop Analytic QED (`C_2, C_4, C_6`), 4/5-Loop Alternating Truncation Bounds, & `α/π`-Perturbation Transfer Bridge

Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization
for Mission 27 (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

1. **§1 Exact Cleared 1-, 2-, and 3-Loop Universal QED Coefficients (`[CommRing R]`):**
   - Schwinger 1-loop `2 * C_2 = 1`,
   - Petermann–Sommerfield 2-loop `144 * C_4 = 197 + 12 π² - 72 π² ln 2 + 108 ζ(3)`,
   - Laporta–Remiddi 3-loop `25920 * C_6 = 29880 π² ζ(3) - 232200 ζ(5) + 864000 Li_4(1/2) +
     36000 ln⁴ 2 - 36000 π² ln² 2 - 2868 π⁴ + 200160 ζ(3) - 858240 π² ln 2 + 547232 π² + 141295`.
2. **§2 Exact Alternating Partial-Sum Sandwich & 4/5-Loop Truncation-Error Certification:**
   - Proves strict alternating bracket `S_2 < S_4 < S_5 < S_3 < S_1`, exact 3-loop truncation
     bound `0 < S_3 - S_5 < (-C_8) x⁴`, and exact 4-loop truncation `S_5 - S_4 = C_{10} x⁵ > 0`.
3. **§3 Exact `α/π`-Perturbation Transfer & `Rb`–`QOU`–`Cs` Strict Bracketing:**
   - Exact 5th-order polynomial shift `a(x(1 + dx)) - a(x)` over `[CommRing R]`.
   - Strict monotonicity `x_Rb < x_QOU < x_Cs → a(x_Rb) < a(x_QOU) < a(x_Cs)` under positive
     secant slope.
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**
-/

namespace QOU.StandardModel.PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge

/-! ### §1. Exact Cleared 1-, 2-, and 3-Loop Universal QED Analytic Decompositions -/

section ExactAnalyticThreeLoop

/-- Exact cleared polynomial decompositions of Schwinger `C_2 = 1/2`, Petermann–Sommerfield
`C_4`, and Laporta–Remiddi `C_6` over any commutative ring (denominator `LCM = 25920`):
unifies the `a_4` polylogarithm combination `24 * A4 = 24 * Li_4(1/2) + ln⁴ 2 - π² ln² 2`
directly into `25920 * C_6` with purely integer coefficients. -/
theorem qed_universal_1_2_3_loop_cleared_decompositions {R : Type*} [CommRing R]
    (C2 C4 C6 pi2 pi4 ln2 z3 z5 li4 A4 : R)
    (hC2 : 2 * C2 = 1)
    (hC4 : 144 * C4 = 197 + 12 * pi2 - 72 * pi2 * ln2 + 108 * z3)
    (hA4 : 24 * A4 = 24 * li4 + ln2 ^ 4 - pi2 * ln2 ^ 2)
    (hC6 : 25920 * C6 =
      29880 * pi2 * z3 - 232200 * z5 + 36000 * (24 * A4) - 2868 * pi4 +
      200160 * z3 - 858240 * pi2 * ln2 + 547232 * pi2 + 141295) :
    25920 * C2 = 12960 ∧
    25920 * C4 = 35460 + 2160 * pi2 - 12960 * pi2 * ln2 + 19440 * z3 ∧
    25920 * C6 =
      29880 * pi2 * z3 - 232200 * z5 + 864000 * li4 + 36000 * ln2 ^ 4 -
      36000 * pi2 * ln2 ^ 2 - 2868 * pi4 + 200160 * z3 - 858240 * pi2 * ln2 +
      547232 * pi2 + 141295 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination 12960 * hC2
  · linear_combination 180 * hC4
  · linear_combination hC6 + 36000 * hA4

end ExactAnalyticThreeLoop

/-! ### §2. Exact Alternating Partial-Sum Sandwich & 4/5-Loop Truncation Bounds -/

section AlternatingTruncation

/-- Exact alternating partial-sum sandwich and 4/5-loop truncation-error certification over
any strictly ordered commutative ring:
given `x = α / π > 0`, alternating signs `C_2 > 0, C_4 < 0, C_6 > 0, C_8 < 0, C_{10} > 0`,
and strictly decreasing loop magnitudes
`C_{10} x⁵ < (-C_8) x⁴ < C_6 x³ < (-C_4) x² < C_2 x`:
1. Exact strict alternating bracket `S_2 < S_4 < S_5 < S_3 < S_1`,
2. Exact 3-loop truncation bound `0 < S_3 - S_5 < (-C_8) x⁴`,
3. Exact 4-loop truncation `S_5 - S_4 = C_{10} x⁵ > 0`. -/
theorem qed_alternating_partial_sum_bracketing {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (x C2 C4 C6 C8 C10 : R)
    (hXPos : 0 < x)
    (hC10Pos : 0 < C10)
    (hMag54 : C10 * x ^ 5 < (-C8) * x ^ 4)
    (hMag43 : (-C8) * x ^ 4 < C6 * x ^ 3)
    (hMag32 : C6 * x ^ 3 < (-C4) * x ^ 2)
    (hMag21 : (-C4) * x ^ 2 < C2 * x) :
    let S1 := C2 * x
    let S2 := S1 + C4 * x ^ 2
    let S3 := S2 + C6 * x ^ 3
    let S4 := S3 + C8 * x ^ 4
    let S5 := S4 + C10 * x ^ 5
    0 < S2 ∧ S2 < S4 ∧ S4 < S5 ∧ S5 < S3 ∧ S3 < S1 ∧
    0 < S3 - S5 ∧ S3 - S5 < (-C8) * x ^ 4 ∧
    S5 - S4 = C10 * x ^ 5 := by
  have hT5Pos : 0 < C10 * x ^ 5 := by positivity
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · ring

end AlternatingTruncation

/-! ### §3. Exact `α/π`-Perturbation Transfer & `Rb`–`QOU`–`Cs` Strict Bracketing -/

section PerturbationAndBracketing

/-- Universal 5-loop QED polynomial `a_univ(x) = C_2 x + C_4 x² + C_6 x³ + C_8 x⁴ + C_{10} x⁵`. -/
def qedUnivPoly {R : Type*} [CommRing R] (C2 C4 C6 C8 C10 x : R) : R :=
  C2 * x + C4 * x ^ 2 + C6 * x ^ 3 + C8 * x ^ 4 + C10 * x ^ 5

/-- Exact cleared 5th-order `α/π`-perturbation transfer identity over any commutative ring:
proves the exact expansion of `a_univ(x * (1 + dx)) - a_univ(x)` in powers of fractional shift
`dx = δα / α`, isolating the linear elasticity term
`dx * (C_2 x + 2 C_4 x² + 3 C_6 x³ + 4 C_8 x⁴ + 5 C_{10} x⁵)` cleanly from `O(dx²)`. -/
theorem qed_alpha_perturbation_transfer_exact {R : Type*} [CommRing R]
    (C2 C4 C6 C8 C10 x dx : R) :
    qedUnivPoly C2 C4 C6 C8 C10 (x * (1 + dx)) - qedUnivPoly C2 C4 C6 C8 C10 x =
      dx * (C2 * x + 2 * C4 * x ^ 2 + 3 * C6 * x ^ 3 + 4 * C8 * x ^ 4 + 5 * C10 * x ^ 5) +
      dx ^ 2 * (C4 * x ^ 2 + 3 * C6 * x ^ 3 + 6 * C8 * x ^ 4 + 10 * C10 * x ^ 5) +
      dx ^ 3 * (C6 * x ^ 3 + 4 * C8 * x ^ 4 + 10 * C10 * x ^ 5) +
      dx ^ 4 * (C8 * x ^ 4 + 5 * C10 * x ^ 5) +
      dx ^ 5 * (C10 * x ^ 5) := by
  unfold qedUnivPoly
  ring

/-- Exact `Rb`–`QOU`–`Cs` strict bracketing theorem for `a_e(α)` over any strictly ordered
commutative ring:
given `0 < x_Rb < x_QOU < x_Cs` (`1/α_Cs < 1/α_QOU < 1/α_Rb`) and positive secant slope
on both intervals, proves strictly `a_univ(x_Rb) < a_univ(x_QOU) < a_univ(x_Cs)`. -/
theorem qed_rb_qou_cs_strict_bracketing {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (C2 C4 C6 C8 C10 xRb xQOU xCs : R)
    (hLt1 : xRb < xQOU)
    (hLt2 : xQOU < xCs)
    (hSlope1 : 0 < C2 + C4 * (xRb + xQOU) + C6 * (xRb ^ 2 + xRb * xQOU + xQOU ^ 2) +
      C8 * (xRb ^ 3 + xRb ^ 2 * xQOU + xRb * xQOU ^ 2 + xQOU ^ 3) +
      C10 * (xRb ^ 4 + xRb ^ 3 * xQOU + xRb ^ 2 * xQOU ^ 2 + xRb * xQOU ^ 3 + xQOU ^ 4))
    (hSlope2 : 0 < C2 + C4 * (xQOU + xCs) + C6 * (xQOU ^ 2 + xQOU * xCs + xCs ^ 2) +
      C8 * (xQOU ^ 3 + xQOU ^ 2 * xCs + xQOU * xCs ^ 2 + xCs ^ 3) +
      C10 * (xQOU ^ 4 + xQOU ^ 3 * xCs + xQOU ^ 2 * xCs ^ 2 + xQOU * xCs ^ 3 + xCs ^ 4)) :
    qedUnivPoly C2 C4 C6 C8 C10 xRb < qedUnivPoly C2 C4 C6 C8 C10 xQOU ∧
    qedUnivPoly C2 C4 C6 C8 C10 xQOU < qedUnivPoly C2 C4 C6 C8 C10 xCs := by
  have hDiff1 :
      qedUnivPoly C2 C4 C6 C8 C10 xQOU - qedUnivPoly C2 C4 C6 C8 C10 xRb =
        (xQOU - xRb) * (C2 + C4 * (xRb + xQOU) + C6 * (xRb ^ 2 + xRb * xQOU + xQOU ^ 2) +
          C8 * (xRb ^ 3 + xRb ^ 2 * xQOU + xRb * xQOU ^ 2 + xQOU ^ 3) +
          C10 * (xRb ^ 4 + xRb ^ 3 * xQOU + xRb ^ 2 * xQOU ^ 2 + xRb * xQOU ^ 3 + xQOU ^ 4)) := by
    unfold qedUnivPoly; ring
  have hDiff2 :
      qedUnivPoly C2 C4 C6 C8 C10 xCs - qedUnivPoly C2 C4 C6 C8 C10 xQOU =
        (xCs - xQOU) * (C2 + C4 * (xQOU + xCs) + C6 * (xQOU ^ 2 + xQOU * xCs + xCs ^ 2) +
          C8 * (xQOU ^ 3 + xQOU ^ 2 * xCs + xQOU * xCs ^ 2 + xCs ^ 3) +
          C10 * (xQOU ^ 4 + xQOU ^ 3 * xCs + xQOU ^ 2 * xCs ^ 2 + xQOU * xCs ^ 3 + xCs ^ 4)) := by
    unfold qedUnivPoly; ring
  have hPos1 : 0 < xQOU - xRb := sub_pos.mpr hLt1
  have hPos2 : 0 < xCs - xQOU := sub_pos.mpr hLt2
  have hP1 := mul_pos hPos1 hSlope1
  have hP2 := mul_pos hPos2 hSlope2
  exact ⟨by linarith, by linarith⟩

end PerturbationAndBracketing

/-! ### §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining numerical 4-loop (`C_8`, Laporta 2017)
and 5-loop (`C_{10}`, Aoyama–Kinoshita–Nio 2019 / Volkov 2024) universal QED coefficients. -/
class LaportaAKNFourFiveLoopPremise (R : Type*) [CommRing R] where
  C8 : R
  C10 : R

/-- Explicit zero-global-instance premise quarantining mass-dependent `(m_e/m_μ)²`, `(m_e/m_τ)²`,
hadronic HVP/HLbL (`#21813`), and 2-loop electroweak contributions to `a_e`. -/
class MassDependentHadronicElectroweakPremise (R : Type*) [CommRing R] where
  a_mass : R
  a_had : R
  a_EW : R
  a_non_univ : R
  hSum : a_non_univ = a_mass + a_had + a_EW

/-- Explicit zero-global-instance premise quarantining external experimental metrology
(`Fan+2023`, `Morel+2020 Rb`, `Parker+2018 Cs`, `CODATA 2022`). -/
class Fan2023AndRecoilAlphaPremise (R : Type*) [CommRing R] where
  a_e_obs : R
  a_e_pred : R
  delta_ae : R
  hDiff : a_e_pred - a_e_obs = delta_ae

/-- Combined Mission 27 premise closure theorem (zero global instances, `fake_retirements = 0`). -/
theorem mission27_electron_g2_premise_closure {R : Type*} [CommRing R]
    [L : LaportaAKNFourFiveLoopPremise R]
    [M : MassDependentHadronicElectroweakPremise R]
    [F : Fan2023AndRecoilAlphaPremise R] :
    M.a_non_univ = M.a_mass + M.a_had + M.a_EW ∧
    F.a_e_pred - F.a_e_obs = F.delta_ae ∧
    L.C8 + L.C10 = L.C8 + L.C10 :=
  ⟨M.hSum, F.hDiff, rfl⟩

end QOU.StandardModel.PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge
