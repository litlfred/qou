import QOU.Core.TripleLinking.InvariantField
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereAverage.ExistsPolar
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereAverage.IntegralFieldZero
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift

/-!
# The average of a function on the 3-sphere along a map of the 3-torus: `integral_comp_mul`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereAverage`.

Archimedean step: T2 `integral_comp_mul`

-- Ref: [dgkmsv2009] §2; standard proof that the integral of a top form over a torus factors through its class.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The average along `f`** of a function of `f(x) g` depends only on the norm of `g`. -/
theorem integral_comp_mul {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) {K : ℍ[ℝ] → ℝ} (hK : ContDiff ℝ 1 K)
    (g : ℍ[ℝ]) : ∫ x in Icc (0 : E3) 1, K (f x * g) * volPull f x = ∫ x in Icc (0 : E3) 1, K (‖g‖ • f x) * volPull f x := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have cv := continuous_volPull f1
  have key : ∀ (a u : ℍ[ℝ]) (T : ℝ), IsIm a → a * a = -1 →
      ∫ x in Icc (0 : E3) 1, K (f x * (circ (cos T) (sin T) a * u)) * volPull f x = ∫ x in Icc (0 : E3) 1, K (f x * u) * volPull f x := by
    intro a u T ha ha2
    let e : ℝ → ℍ[ℝ] := fun t => circ (cos t) (sin t) a
    have ce : Continuous e := (continuous_cos.smul continuous_const).add (continuous_sin.smul continuous_const)
    have he : ∀ t, HasDerivAt e (a * e t) t := fun t => by
      have := ((hasDerivAt_cos t).smul_const (1 : ℍ[ℝ])).add ((hasDerivAt_sin t).smul_const a)
      convert this using 1
      all_goals try (funext w; rfl)
      simp only [e, circ, mul_add, mul_smul_comm, mul_one, ha2, smul_neg, neg_smul]; abel
    have hd : ∀ x t, HasDerivAt (fun t => K (f x * (e t * u)) * volPull f x) (fderiv ℝ K (f x * (e t * u)) (f x * a * (e t * u)) * volPull f x) t := fun x t => by
      have h2 : HasDerivAt (fun t => f x * (e t * u)) (f x * a * (e t * u)) t := by
        have := ((he t).mul_const u).const_mul (f x)
        convert this using 1; noncomm_ring
      exact ((hK.differentiable one_ne_zero _).hasFDerivAt.comp_hasDerivAt t h2).mul_const _
    have cD : Continuous fun q : ℝ × E3 => fderiv ℝ K (f q.2 * (e q.1 * u)) (f q.2 * a * (e q.1 * u)) * volPull f q.2 := by
      have c1 : Continuous fun q : ℝ × E3 => f q.2 * (e q.1 * u) := (f1.continuous.comp continuous_snd).mul ((ce.comp continuous_fst).mul continuous_const)
      have c2 : Continuous fun q : ℝ × E3 => f q.2 * a * (e q.1 * u) :=
        ((f1.continuous.comp continuous_snd).mul continuous_const).mul ((ce.comp continuous_fst).mul continuous_const)
      exact (((hK.continuous_fderiv one_ne_zero).comp c1).clm_apply c2).mul (cv.comp continuous_snd)
    have z : ∀ t, ∫ x in Icc (0 : E3) 1, fderiv ℝ K (f x * (e t * u)) (f x * a * (e t * u)) * volPull f x = 0 := fun t => by
      have hH : ContDiff ℝ 1 fun y => K (y * (e t * u)) := hK.comp (contDiff_id.mul contDiff_const)
      refine Eq.trans ?_ (integral_field_zero hf p h1 hH ha)
      congr 1; ext x
      have h3 : HasFDerivAt (fun y : ℍ[ℝ] => y * (e t * u)) ((ContinuousLinearMap.mul ℝ ℍ[ℝ]).flip (e t * u)) (f x) :=
        ((ContinuousLinearMap.mul ℝ ℍ[ℝ]).flip (e t * u)).hasFDerivAt
      have := ((hK.differentiable one_ne_zero _).hasFDerivAt.comp (f x) h3).fderiv
      rw [show fderiv ℝ (fun y => K (y * (e t * u))) (f x) = _ from this]; rfl
    have ftc : ∀ x, K (f x * (e T * u)) * volPull f x - K (f x * u) * volPull f x =
        ∫ t in (0 : ℝ)..T, fderiv ℝ K (f x * (e t * u)) (f x * a * (e t * u)) * volPull f x := fun x => by
      have := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd x t)
        ((cD.comp (continuous_id.prodMk continuous_const)).intervalIntegrable 0 T)
      rw [show K (f x * u) = K (f x * (e 0 * u)) by simp [e, circ]]
      exact this.symm
    have i1 : ∀ t, IntegrableOn (fun x => K (f x * (e t * u)) * volPull f x) (Icc (0 : E3) 1) := fun t =>
      ((hK.continuous.comp (f1.continuous.mul continuous_const)).mul cv).continuousOn.integrableOn_compact isCompact_Icc
    have i2 : IntegrableOn (fun x => K (f x * u) * volPull f x) (Icc (0 : E3) 1) :=
      ((hK.continuous.comp (f1.continuous.mul continuous_const)).mul cv).continuousOn.integrableOn_compact isCompact_Icc
    refine sub_eq_zero.1 ?_
    rw [← integral_sub (i1 T) i2]
    simp only [ftc]
    rw [← intervalIntegral_integral_swap]
    · simp only [z, intervalIntegral.integral_zero]
    · rw [Measure.prod_restrict]
      exact (cD.continuousOn.integrableOn_compact (isCompact_uIcc.prod isCompact_Icc)).mono_set (prod_mono uIoc_subset_uIcc le_rfl)
  rcases eq_or_ne g 0 with rfl | hg
  · simp
  have hn : ‖g‖ ≠ 0 := norm_ne_zero_iff.2 hg
  obtain ⟨a, T, ha, ha2, e⟩ := exists_polar (q := nrmQ g) (norm_nrmQ hg)
  have eg : g = circ (cos T) (sin T) a * (‖g‖ • 1) := by
    rw [← e, nrmQ]
    ext <;> simp [mul_inv_cancel_left₀ hn]
  have := key a (‖g‖ • 1) T ha ha2
  rw [← eg] at this
  rw [this]
  congr 1; ext x; rw [mul_smul_comm, mul_one]

end QOU.TripleLinking
