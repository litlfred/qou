import QOU.Transcendental.MathlibExt.KhesinClosed.DivCurl.FderivSwap

/-!
# The curl of a `C¹` field has no divergence

`a` is a field of class `C¹` on `ℝ³`, and its curl is of class `C¹` too. Then `div (curl a) = 0`
(`divE_curlE`). The second derivatives of `a` need not exist, so the proof tests the divergence
against smooth functions and integrates by parts twice.

Archimedean step: T2 divE_curlE by parts against test functions
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal
open MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- **The curl of a `C¹` field has no divergence**, if it is of class `C¹`. -/
theorem divE_curlE {a : V3 → V3} (ha : ContDiff ℝ 1 a) (hc : ContDiff ℝ 1 (curlE a)) (x : V3) :
    divE (curlE a) x = 0 := by
  have hcont : Continuous (divE (curlE a)) := by
    unfold divE
    refine continuous_finset_sum _ fun i _ => ?_
    have : Continuous fun x => fderiv ℝ (curlE a) x (ee i) :=
      (hc.continuous_fderiv one_ne_zero).clm_apply continuous_const
    exact (EuclideanSpace.proj i : V3 →L[ℝ] ℝ).continuous.comp this
  have hz : ∀ φ : V3 → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
      ∫ x, φ x • divE (curlE a) x = 0 := by
    intro φ hφ hs
    have hck : ∀ k, ContDiff ℝ 1 fun x => curlE a x k := (contDiff_piLp 2).1 hc
    have hφ1 : ContDiff ℝ 1 φ := hφ.of_le (by simp)
    have h1 : ∀ i, ∫ x, φ x * fderiv ℝ (curlE a) x (ee i) i =
        - ∫ x, fderiv ℝ φ x (ee i) * curlE a x i := by
      intro i
      have e : (fun x => φ x * fderiv ℝ (curlE a) x (ee i) i) = fun x =>
          φ x * fderiv ℝ (fun y => curlE a y i) x (ee i) := funext fun x => by
        rw [fderiv_coord (hc.differentiable one_ne_zero x) i]
      rw [e]
      refine integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable ?_ ?_ ?_
        (fun x _ => hφ1.differentiable one_ne_zero x)
        (fun x _ => (hck i).differentiable one_ne_zero x)
      · exact (((hφ1.continuous_fderiv one_ne_zero).clm_apply continuous_const).mul
          (hck i).continuous).integrable_of_hasCompactSupport
            (hs.fderiv_apply (𝕜 := ℝ) (ee i)).mul_right
      · exact (hφ.continuous.mul (((hck i).continuous_fderiv one_ne_zero).clm_apply
          continuous_const)).integrable_of_hasCompactSupport hs.mul_right
      · exact (hφ.continuous.mul (hck i).continuous).integrable_of_hasCompactSupport hs.mul_right
    have i1 : ∀ i, Integrable fun x => φ x * fderiv ℝ (curlE a) x (ee i) i := fun i =>
      (hφ.continuous.mul ((EuclideanSpace.proj i : V3 →L[ℝ] ℝ).continuous.comp
        ((hc.continuous_fderiv one_ne_zero).clm_apply
          continuous_const))).integrable_of_hasCompactSupport hs.mul_right
    have i2 : ∀ i j k, Integrable fun x => fderiv ℝ φ x (ee i) * pd a j k x := fun i j k => by
      have hc1 : Continuous fun x => pd a j k x :=
        (EuclideanSpace.proj k : V3 →L[ℝ] ℝ).continuous.comp
          ((ha.continuous_fderiv one_ne_zero).clm_apply continuous_const)
      exact (((hφ1.continuous_fderiv one_ne_zero).clm_apply continuous_const).mul
        hc1).integrable_of_hasCompactSupport (hs.fderiv_apply (𝕜 := ℝ) (ee i)).mul_right
    simp only [divE, smul_eq_mul, Finset.mul_sum]
    rw [integral_finset_sum _ fun i _ => i1 i]
    simp only [h1, Fin.sum_univ_three]
    have c0 : ∀ x, curlE a x 0 = pd a 1 2 x - pd a 2 1 x := fun x => rfl
    have c1 : ∀ x, curlE a x 1 = pd a 2 0 x - pd a 0 2 x := fun x => rfl
    have c2 : ∀ x, curlE a x 2 = pd a 0 1 x - pd a 1 0 x := fun x => rfl
    simp only [c0, c1, c2, mul_sub]
    rw [integral_sub (i2 _ _ _) (i2 _ _ _), integral_sub (i2 _ _ _) (i2 _ _ _),
      integral_sub (i2 _ _ _) (i2 _ _ _)]
    simp only [integral_mul_pd ha hφ hs, fderiv_swap hφ _ (ee 1) (ee 0),
      fderiv_swap hφ _ (ee 2) (ee 0), fderiv_swap hφ _ (ee 2) (ee 1)]
    ring
  have hae := ae_eq_zero_of_integral_contDiff_smul_eq_zero (μ := volume)
    hcont.locallyIntegrable hz
  exact congrFun ((Continuous.ae_eq_iff_eq volume hcont continuous_const).1 hae) x

end MathlibExt.KhesinClosed
