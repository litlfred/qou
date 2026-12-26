import QOU.Core.ConjPoly
import QOU.Transcendental.MathlibExt.UpperPrimitive.ArcGe
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.MathlibExt.UpperPrimitive.HasDerivAtArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import QOU.Transcendental.Zeta.HaberlandPairing.ArcSymm
import QOU.Transcendental.Zeta.HaberlandPairing.HasDerivAtPt
import QOU.Transcendental.Zeta.HaberlandPairing.IsLevelOneCuspFormDecaying
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.PairingEichler
import QOU.Transcendental.Zeta.HaberlandPairing.PeterssonEqArc
import QOU.Transcendental.Zeta.HaberlandPairing.PrimMulPoly
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# Haberland, step 3

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 two_mul_arc
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- **Haberland, step 3**: the arc integral of the period polynomial, by the fundamental theorem
of calculus. -/
theorem two_mul_arc (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f)
    (hg : IsLevelOneCuspForm (w + 2) g) :
    2 * ∫ x in (-(1 / 2) : ℝ)..(1 / 2), (arc' x + I) * bdry w f g (pt x 0)
      = I * (pairing w (periodPolynomial (w + 2) f) (conjPoly (eichler w g (pt (-(1 / 2)) 0)))
        - pairing w (periodPolynomial (w + 2) f)
            (conjPoly (eichler w g (pt (-(1 / 2)) 0 + 1)))) := by
  obtain ⟨hF, -⟩ := petersson_eq_arc hw hf hg
  set F : ℝ → ℂ := fun x => (arc' x + I) * bdry w f g (pt x 0)
  set r := periodPolynomial (w + 2) f
  have hr : (conjPoly r).natDegree ≤ w := natDegree_conjPoly_le (natDegree_periodPolynomial_le _ f)
  have hu : uIcc (-(1 / 2) : ℝ) (1 / 2) = Icc (-(1 / 2)) (1 / 2) := uIcc_of_le (by norm_num)
  have hF' : IntervalIntegrable (fun x => F (-x)) volume (-(1 / 2)) (1 / 2) := by
    have := (IntervalIntegrable.iff_comp_neg (f := F)).mp hF; rw [neg_neg] at this; exact this.symm
  have hneg : ∫ x in (-(1 / 2) : ℝ)..(1 / 2), F (-x) = ∫ x in (-(1 / 2) : ℝ)..(1 / 2), F x := by
    rw [intervalIntegral.integral_comp_neg, neg_neg]
  set P : ℂ → ℂ := fun z => ∑ n ∈ Finset.range (w + 1), (conjPoly r).coeff n * moment g n z
  have hP : ∀ z, 0 < z.im → conj (P z) = pairing w r (conjPoly (eichler w g z)) := fun z hz => by
    rw [show P z = _ from (prim_mul_poly hg hr hz).symm, ← pairing_eichler hg hr hz, ← pairing_map]
    exact congrArg (fun q => pairing w q _) (conjPoly_conjPoly r)
  have hPd : ∀ z, 0 < z.im → HasDerivAt P (-(g z * (conjPoly r).eval z)) z := fun z hz => by
    refine (HasDerivAt.fun_sum fun n _ =>
      ((hg.decaying n).hasDerivAt_prim hz).const_mul ((conjPoly r).coeff n)).congr_deriv ?_
    rw [eval_eq_sum_range' (Nat.lt_succ_of_le hr), Finset.mul_sum, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun n _ => by ring
  have hpos : ∀ {x : ℝ}, x ∈ Icc (-(1 / 2) : ℝ) (1 / 2) → 0 < (pt x 0).im := fun hx => by
    rw [(pt_re_im _ _).2]; linarith [arc_ge hx]
  have hder : ∀ x ∈ uIcc (-(1 / 2) : ℝ) (1 / 2),
      HasDerivAt (fun x : ℝ => -I * conj (P (pt x 0))) (F (-x) + F x) x := fun x hx => by
    rw [hu] at hx
    have h1 := ((conjCLE.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt x
      ((hPd _ (hpos hx)).comp x (hasDerivAt_pt hx))).const_mul (-I))
    refine h1.congr_deriv ?_
    have h2 := arc_symm hw hf hg hx
    have h3 := conj_eval (conjPoly r) (pt x 0)
    rw [conjPoly_conjPoly] at h3
    change -I * conj (-(g (pt x 0) * (conjPoly r).eval (pt x 0)) * (1 + arc' x * I)) = _
    simp only [F]
    rw [h2, ← h3]
    simp only [map_mul, map_neg, map_add, map_one, conj_ofReal, conj_I]
    linear_combination (-(arc' x : ℂ)) * conj (g (pt x 0)) * conj ((conjPoly r).eval (pt x 0)) * I_sq
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hder (hF'.add hF)
  rw [intervalIntegral.integral_add hF' hF, hneg] at hftc
  have e1 : pt (1 / 2) 0 = pt (-(1 / 2)) 0 + 1 := by
    simp only [pt, arc]; push_cast; rw [neg_sq]; ring
  have hl : (-(1 / 2) : ℝ) ∈ Icc (-(1 / 2) : ℝ) (1 / 2) := ⟨le_rfl, by norm_num⟩
  rw [two_mul, hftc, ← hP _ (hpos hl), ← hP _ (by simpa using hpos hl), e1]
  ring

end QOU.Transcendental.Zeta.Haberland
