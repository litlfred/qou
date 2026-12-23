import QOU.Core.ConjPoly
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import QOU.Transcendental.Zeta.HaberlandPairing.EichlerAddOne
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.PeterssonEqArc
import QOU.Transcendental.Zeta.HaberlandPairing.SlashSPeriodPolynomial
import QOU.Transcendental.Zeta.HaberlandPairing.SlashSSlashTinvEichler
import QOU.Transcendental.Zeta.HaberlandPairing.TwoMulArc
import QOU.Transcendental.Zeta.HaberlandPairing
import MathlibExt.PeriodPolynomialCocycle

/-!
# Even weight

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 haberland_even
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- Even weight. -/
theorem haberland_even (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f)
    (hg : IsLevelOneCuspForm (w + 2) g) :
    6 * (-2 * I) ^ (w + 1) * petersson (w + 2) f g
      = haberlandForm w (periodPolynomial (w + 2) f) (conjPoly (periodPolynomial (w + 2) g)) := by
  have hz : 0 < (pt (-(1 / 2)) 0).im := by
    rw [(pt_re_im _ _).2, add_zero]; exact Real.sqrt_pos.mpr (by norm_num)
  have h1 := (petersson_eq_arc hw hf hg).2
  have h2 := two_mul_arc hw hf hg
  rw [eichler_add_one hw hg hz] at h2
  have hr := natDegree_periodPolynomial_le (w + 2) f
  have hs := natDegree_periodPolynomial_le (w + 2) g
  rw [Nat.add_sub_cancel] at hr hs
  have hrS := slashS_periodPolynomial hw hf
  have hrU := three_term hw hr (natDegree_eichler_le w f _) hrS (slashS_slashTinv_eichler hw hf)
  have hsS := congrArg conjPoly (slashS_periodPolynomial hw hg)
  have haU := congrArg conjPoly (slashS_slashTinv_eichler hw hg)
  have hcn : ∀ P : ℂ[X], conjPoly (-P) = -conjPoly P := fun P => Polynomial.map_neg _
  have hcs : ∀ P Q : ℂ[X], conjPoly (P - Q) = conjPoly P - conjPoly Q :=
    fun P Q => Polynomial.map_sub _
  have hct : ∀ P : ℂ[X], conjPoly (slashTinv P) = slashTinv (conjPoly P) :=
    fun P => (slashTinv_map _ P).symm
  rw [← slashS_conjPoly, hcn] at hsS
  rw [← slashS_conjPoly, hcs, hct] at haU
  rw [hct] at h2
  set r := periodPolynomial (w + 2) f
  set s := conjPoly (periodPolynomial (w + 2) g)
  set a := conjPoly (eichler w g (pt (-(1 / 2)) 0))
  have ha : a.natDegree ≤ w := natDegree_conjPoly_le (natDegree_eichler_le _ _ _)
  have hb : slashS w (C (1 / 2 : ℂ) * s) = C (1 / 2 : ℂ) * s - s := by
    have e : slashS w (C (1 / 2 : ℂ) * s) = C (1 / 2 : ℂ) * slashS w s := by
      simp only [slashS, coeff_C_mul, Finset.mul_sum, C_mul]
      exact Finset.sum_congr rfl fun n _ => by ring
    have e2 : C (1 / 2 : ℂ) * 2 = (1 : ℂ[X]) := by
      rw [show (2 : ℂ[X]) = C 2 from rfl, ← C_mul]; norm_num
    rw [e, hsS]; linear_combination (-s) * e2
  have h6 := six_mul_pairing_sub hr (natDegree_conjPoly_le hs) ha hrS hrU hsS hb haU
  have h7 : pairing w r (C (1 / 2 : ℂ) * s) = 1 / 2 * pairing w r s := by
    simp only [pairing, coeff_C_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun n _ => by ring
  have h8 := pairing_slashS w r (slashTinv a)
  rw [hrS, haU, pairing_sub_right] at h8
  have hn : ∀ Q : ℂ[X], pairing w (-r) Q = -pairing w r Q := fun Q => by
    simpa using pairing_smul_left w (-1) r Q
  rw [hn, hn] at h8
  rw [pairing_sub_right, h7] at h6
  rw [pow_succ, show (-2 * I : ℂ) = -1 * (2 * I) by ring, mul_pow, hw.neg_one_pow]
  linear_combination (6 * I) * h1 + (3 * I) * h2 + h6 - 3 * h8
    + 3 * (pairing w r a - pairing w r (slashTinv a)) * I_sq

end QOU.Transcendental.Zeta.Haberland
