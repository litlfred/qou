import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.ArcGe
import QOU.Transcendental.MathlibExt.UpperPrimitive.HasDerivAtArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.PeterssonEqArc
import QOU.Transcendental.Zeta.HaberlandPairing.SlashSEichler
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# Haberland, step 2

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 arc_symm
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- **Haberland, step 2**: the reflection of the arc leaves only the period polynomial. -/
theorem arc_symm (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f)
    (hg : IsLevelOneCuspForm (w + 2) g) {x : ℝ} (hx : x ∈ Icc (-(1 / 2) : ℝ) (1 / 2)) :
    (arc' (-x) + I) * bdry w f g (pt (-x) 0) = -((arc' x + I) * bdry w f g (pt x 0))
      + (arc' x + I) * (conj (g (pt x 0)) * (periodPolynomial (w + 2) f).eval (conj (pt x 0))) := by
  have pt_neg : pt (-x) 0 = -1 / pt x 0 ∧ pt (-x) 0 = -conj (pt x 0) := by
    have h3 : ((arc x : ℝ) : ℂ) ^ 2 = 1 - x ^ 2 := by
      rw [← ofReal_pow, arc, Real.sq_sqrt (by linarith [one_sub_sq_ge hx])]; norm_num
    have h0 : pt x 0 ≠ 0 := fun h => by
      have := congrArg im h
      rw [(pt_re_im _ _).2, zero_im] at this; linarith [arc_ge hx]
    have ha : arc (-x) = arc x := by rw [arc, neg_sq]; rfl
    refine ⟨?_, ?_⟩
    · rw [eq_div_iff h0, pt, pt, ha]; push_cast
      linear_combination -h3 + ((arc x : ℝ) : ℂ) ^ 2 * I_sq
    · rw [pt, pt, ha]; simp; ring
  obtain ⟨h1, h2⟩ := pt_neg
  have hz : 0 < (pt x 0).im := by rw [(pt_re_im _ _).2]; linarith [arc_ge hx]
  set z := pt x 0 with hzdef
  have h0 : z ≠ 0 := fun h => by simp [h] at hz
  have hc0 : conj z ≠ 0 := (map_ne_zero _).mpr h0
  have hzz : z * conj z = 1 := by
    have h3 := h1.symm.trans h2
    rw [div_eq_iff h0] at h3; linear_combination h3
  have hE := congrArg (fun P : ℂ[X] => P.eval (conj z)) (slashS_eichler hw hf hz)
  simp only [eval_sub] at hE
  rw [eval_slashS (natDegree_eichler_le _ _ _) (isUnit_iff_ne_zero.mpr hc0), Ring.inverse_eq_inv',
    ← h1] at hE
  have hinv : (conj z)⁻¹ = z := inv_eq_of_mul_eq_one_left hzz
  rw [hinv] at hE
  have hcc : conj (pt (-x) 0) = -z := by rw [h2]; simp
  have hx1 : 1 / 2 ≤ √(1 - x ^ 2) := arc_ge hx
  have ha0 : ((arc x : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by linarith [arc_ge hx])
  have h3 : ((arc x : ℝ) : ℂ) ^ 2 = 1 - x ^ 2 := by
    rw [← ofReal_pow, arc, Real.sq_sqrt (by linarith [one_sub_sq_ge hx])]; norm_num
  have hd : ((arc' x : ℝ) : ℂ) * arc x = -x := by
    rw [← ofReal_mul, arc', arc, div_mul_cancel₀ _ (by linarith)]; norm_num
  have hdn : arc' (-x) = -arc' x := by rw [arc', arc', neg_sq]; ring
  have hv : (((arc' (-x) : ℝ) : ℂ) + I) * conj z ^ 2 = -(arc' x + I) := by
    refine mul_right_cancel₀ ha0 ?_
    rw [hdn, hzdef, pt]
    simp only [map_add, map_mul, conj_ofReal, conj_I]
    push_cast
    linear_combination (1 - ((x : ℂ) - arc x * I) ^ 2) * hd + ((x : ℂ) - arc x * I) * h3
      - ((x : ℂ) - arc x * I) * (arc x : ℂ) ^ 2 * I_sq
  rw [bdry, bdry, hcc, h1, hg.2.2.1 z hz, map_mul, map_pow, ← h1]
  rw [pow_add]
  linear_combination conj (g z) * (conj z ^ w * (eichler w f (pt (-x) 0)).eval (-z)) * hv
    - (arc' x + I) * conj (g z) * hE

end QOU.Transcendental.Zeta.Haberland
