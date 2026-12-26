import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.MathlibExt.UpperPrimitive.Green
import QOU.Transcendental.MathlibExt.UpperPrimitive.HasDerivAtArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import QOU.Transcendental.MathlibExt.UpperPrimitive.SetIntegralDomain
import QOU.Transcendental.Zeta.HaberlandPairing.EichlerAddOne
import QOU.Transcendental.Zeta.HaberlandPairing.IsLevelOneCuspFormDecaying
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Core.PeterssonIntegrand
import QOU.Transcendental.Zeta.HaberlandPairing.PrimMulPoly
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# Haberland, step 1

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 petersson_eq_arc
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- The integrand of the boundary term. -/
noncomputable def bdry (w : ℕ) (f g : ℂ → ℂ) (z : ℂ) : ℂ := conj (g z) * (eichler w f z).eval (conj z)

/-- **Haberland, step 1**: the Petersson product is a boundary integral along the unit circle. -/
theorem petersson_eq_arc (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f)
    (hg : IsLevelOneCuspForm (w + 2) g) :
    IntervalIntegrable (fun x : ℝ => (arc' x + I) * bdry w f g (pt x 0)) volume
      (-(1 / 2)) (1 / 2) ∧
    -2 * (2 * I) ^ w * petersson (w + 2) f g
      = ∫ x in (-(1 / 2) : ℝ)..(1 / 2), (arc' x + I) * bdry w f g (pt x 0) := by
  have hG := fun n : ℕ => green (hg.decaying (w - n)) (hf.decaying n)
  set c : ℕ → ℂ := fun n => (w.choose n : ℂ) * (-1) ^ n
  have hB : ∀ z : ℂ, bdry w f g z = ∑ n ∈ Finset.range (w + 1),
      c n * (conj (g z * z ^ (w - n)) * prim (fun τ => f τ * τ ^ n) z) := fun z => by
    rw [bdry, eichler, eval_finset_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    simp only [eval_mul, eval_C, eval_pow, eval_X, moment, map_mul, map_pow, c]
    ring
  have hP := fun z => petersson_integrand hw (f z) (g z) z
  have hper : ∀ t ∈ Ioi (0 : ℝ), bdry w f g (pt (1 / 2) t) = bdry w f g (pt (-(1 / 2)) t) := by
    intro t ht
    have h1 : pt (1 / 2) t = pt (-(1 / 2)) t + 1 := by
      simp only [pt, arc]; push_cast; rw [neg_sq]; ring
    have hz : 0 < (pt (-(1 / 2)) t).im := by
      rw [(pt_re_im _ _).2]; exact add_pos_of_nonneg_of_pos (Real.sqrt_nonneg _) ht
    rw [h1, bdry, bdry, hg.2.1 _ hz, eichler_add_one hw hf hz, slashTinv, eval_comp]
    simp
  have hmem : ∀ s : ℝ, |s| = 1 / 2 → s ∈ Icc (-(1 / 2) : ℝ) (1 / 2) := fun s hs => abs_le.mp hs.le
  have hr : (1 / 2 : ℝ) ∈ Icc (-(1 / 2) : ℝ) (1 / 2) := ⟨by norm_num, le_rfl⟩
  have hl : (-(1 / 2) : ℝ) ∈ Icc (-(1 / 2) : ℝ) (1 / 2) := ⟨le_rfl, by norm_num⟩
  have key : (∫ t in Ioi (0 : ℝ), (bdry w f g (pt (1 / 2) t) - bdry w f g (pt (-(1 / 2)) t)))
      + ∫ x in (-(1 / 2) : ℝ)..(1 / 2), (arc' x + I) * bdry w f g (pt x 0)
      = -2 * (2 * I) ^ w * petersson (w + 2) f g := by
    have hpet : (2 * I) ^ w * petersson (w + 2) f g = ∑ n ∈ Finset.range (w + 1), c n *
        ∫ p in Icc (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ),
          conj (g (pt p.1 p.2) * pt p.1 p.2 ^ (w - n)) * (f (pt p.1 p.2) * pt p.1 p.2 ^ n) := by
      rw [petersson, fundamentalDomain, setIntegral_domain, ← integral_const_mul]
      simp only [Nat.add_sub_cancel, hP, ← integral_const_mul]
      exact integral_finset_sum _ fun n _ => ((hG n).2.2.1.const_mul _)
    have hray : (∫ t in Ioi (0 : ℝ), (bdry w f g (pt (1 / 2) t) - bdry w f g (pt (-(1 / 2)) t)))
        = ∑ n ∈ Finset.range (w + 1), c n * ∫ t in Ioi (0 : ℝ),
          (conj (g (pt (1 / 2) t) * pt (1 / 2) t ^ (w - n))
              * prim (fun τ => f τ * τ ^ n) (pt (1 / 2) t)
            - conj (g (pt (-(1 / 2)) t) * pt (-(1 / 2)) t ^ (w - n))
              * prim (fun τ => f τ * τ ^ n) (pt (-(1 / 2)) t)) := by
      simp only [hB, ← Finset.sum_sub_distrib, ← mul_sub, ← integral_const_mul]
      exact integral_finset_sum _ fun n _ =>
        ((((hG n).1 _ hr).sub ((hG n).1 _ hl)).const_mul _)
    have harc : (∫ x in (-(1 / 2) : ℝ)..(1 / 2), (arc' x + I) * bdry w f g (pt x 0))
        = ∑ n ∈ Finset.range (w + 1), c n * ∫ x in (-(1 / 2) : ℝ)..(1 / 2), (arc' x + I) *
          (conj (g (pt x 0) * pt x 0 ^ (w - n)) * prim (fun τ => f τ * τ ^ n) (pt x 0)) := by
      simp only [hB, Finset.mul_sum, ← intervalIntegral.integral_const_mul]
      rw [← intervalIntegral.integral_finset_sum fun n _ => ((hG n).2.1.const_mul _)]
      refine intervalIntegral.integral_congr fun x _ => ?_
      exact Finset.sum_congr rfl fun n _ => by ring
    rw [mul_assoc, hpet, hray, harc, ← Finset.sum_add_distrib, Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [← mul_add, ← (hG n).2.2.2]
    ring
  refine ⟨?_, ?_⟩
  · have := IntervalIntegrable.sum (μ := volume) (Finset.range (w + 1))
      fun n _ => (hG n).2.1.const_mul (c n)
    refine this.congr fun x _ => ?_
    simp only [hB, Finset.mul_sum, Finset.sum_apply]
    exact Finset.sum_congr rfl fun n _ => by ring
  rw [← key, setIntegral_congr_fun measurableSet_Ioi
    (g := fun _ => (0 : ℂ)) (fun t ht => by simp only [hper t ht, sub_self])]
  simp

end QOU.Transcendental.Zeta.Haberland
