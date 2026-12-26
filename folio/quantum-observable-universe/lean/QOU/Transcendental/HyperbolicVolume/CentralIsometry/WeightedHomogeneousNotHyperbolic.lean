import QOU.Transcendental.HyperbolicVolume.CentralIsometry.NotHyperbolicOfCircleFlow
import QOU.Transcendental.HyperbolicVolume.Unknot.IsUnknotNotHyperbolic

/-!
# Groups with a common commuting isometry: `not_hyperbolic_of_weighted_homogeneous`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `not_hyperbolic_of_weighted_homogeneous`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **Links of weighted homogeneous functions are not hyperbolic.** Let `f : ℂ² → ℂ` be continuous with
`f (λᵃ z, λᵇ w) = λᵈ f (z, w)` for `|λ| = 1`, where `a`, `b`, `d` are integers and `d ≠ 0`. The complement in `S³` of the
zero set of `f` has no complete hyperbolic structure of finite volume. -/
theorem not_hyperbolic_of_weighted_homogeneous {f : ℂ × ℂ → ℂ} (hf : Continuous f) {a b d : ℤ} (hd : d ≠ 0)
    (hw : ∀ (l : Circle) (z w : ℂ), f ((l ^ a : Circle) * z, (l ^ b : Circle) * w) = (l ^ d : Circle) * f (z, w)) :
    ¬ IsHyperbolicOfFiniteVolume (({x : S3 | f (WithLp.ofLp x.1) = 0})ᶜ : Set S3) := by
  have hpow : ∀ (t : ℝ) (k : ℤ), (Circle.exp t) ^ k = Circle.exp (k * t) := fun t k => by
    rw [← zsmul_eq_mul]; exact (map_zsmul Circle.expHom k t).symm
  have hnorm : ∀ x : WithLp 2 (ℂ × ℂ), ‖x‖ ^ 2 = ‖(WithLp.ofLp x).1‖ ^ 2 + ‖(WithLp.ofLp x).2‖ ^ 2 :=
    fun x => WithLp.prod_norm_sq_eq_of_L2 x
  let R : ℝ → WithLp 2 (ℂ × ℂ) → WithLp 2 (ℂ × ℂ) := fun t x => WithLp.toLp 2
    ((Circle.exp (a * t) : ℂ) * (WithLp.ofLp x).1, (Circle.exp (b * t) : ℂ) * (WithLp.ofLp x).2)
  have hR : ∀ t x, f (WithLp.ofLp (R t x)) = (Circle.exp (d * t) : ℂ) * f (WithLp.ofLp x) := fun t x => by
    have h := hw (Circle.exp t) (WithLp.ofLp x).1 (WithLp.ofLp x).2
    rw [hpow, hpow, hpow] at h; exact h
  have hRn : ∀ t x, ‖R t x‖ = ‖x‖ := fun t x => by
    refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 ?_
    rw [hnorm, hnorm]
    change ‖(Circle.exp (a * t) : ℂ) * _‖ ^ 2 + ‖(Circle.exp (b * t) : ℂ) * _‖ ^ 2 = _
    rw [norm_mul, norm_mul, Circle.norm_coe, Circle.norm_coe, one_mul, one_mul]
  have hofLp : Continuous (WithLp.ofLp : WithLp 2 (ℂ × ℂ) → ℂ × ℂ) := WithLp.prod_continuous_ofLp 2 ℂ ℂ
  have hRc : Continuous fun p : ℝ × WithLp 2 (ℂ × ℂ) => R p.1 p.2 := by
    have he : ∀ k : ℤ, Continuous fun p : ℝ × WithLp 2 (ℂ × ℂ) => (Circle.exp (k * p.1) : ℂ) := fun k =>
      continuous_subtype_val.comp (Circle.exp.continuous.comp (continuous_const.mul continuous_fst))
    exact (WithLp.prod_continuous_toLp 2 ℂ ℂ).comp
      (((he a).mul (continuous_fst.comp (hofLp.comp continuous_snd))).prodMk
        ((he b).mul (continuous_snd.comp (hofLp.comp continuous_snd))))
  set L : Set S3 := {x : S3 | f (WithLp.ofLp x.1) = 0} with hL
  have hne : ∀ x : (Lᶜ : Set S3), f (WithLp.ofLp x.1.1) ≠ 0 := fun x => x.2
  have hfull : ∀ k : ℤ, Circle.exp (k * (2 * Real.pi)) = 1 := fun k => by
    rw [← hpow, Circle.exp_two_pi, one_zpow]
  let Φ : ℝ → (Lᶜ : Set S3) → (Lᶜ : Set S3) := fun t x =>
    ⟨⟨R t x.1.1, by rw [mem_sphere_zero_iff_norm, hRn]; exact mem_sphere_zero_iff_norm.1 x.1.2⟩, by
      change f (WithLp.ofLp (R t x.1.1)) ≠ 0
      rw [hR]; exact mul_ne_zero (Circle.coe_ne_zero _) (hne x)⟩
  have hval : Continuous fun x : (Lᶜ : Set S3) => x.1.1 := continuous_subtype_val.comp continuous_subtype_val
  have hΦ : Continuous fun p : ℝ × (Lᶜ : Set S3) => Φ p.1 p.2 :=
    ((hRc.comp (continuous_fst.prodMk (hval.comp continuous_snd))).subtype_mk _).subtype_mk _
  let u : (Lᶜ : Set S3) → Circle := fun x =>
    ⟨f (WithLp.ofLp x.1.1) / ‖f (WithLp.ofLp x.1.1)‖, mem_sphere_zero_iff_norm.2 (by
      rw [norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 (hne x))])⟩
  have hfv := hf.comp (hofLp.comp hval)
  have hu : Continuous u := (hfv.div (Complex.continuous_ofReal.comp hfv.norm) fun x =>
    Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 (hne x))).subtype_mk _
  refine not_hyperbolic_of_circle_flow hΦ (fun x => ?_) (fun x => ?_) hu (n := d) (by exact_mod_cast hd) fun t x => ?_
  · refine Subtype.ext (Subtype.ext ?_)
    change WithLp.toLp 2 ((Circle.exp (a * 0) : ℂ) * _, (Circle.exp (b * 0) : ℂ) * _) = _
    rw [mul_zero, mul_zero, Circle.exp_zero, Circle.coe_one, one_mul, one_mul]
    rfl
  · refine Subtype.ext (Subtype.ext ?_)
    change WithLp.toLp 2 ((Circle.exp (a * (2 * Real.pi)) : ℂ) * _, (Circle.exp (b * (2 * Real.pi)) : ℂ) * _) = _
    rw [hfull, hfull, Circle.coe_one, one_mul, one_mul]
    rfl
  · refine Circle.ext ?_
    change f (WithLp.ofLp (R t x.1.1)) / ‖f (WithLp.ofLp (R t x.1.1))‖ = (Circle.exp (d * t) : ℂ) * (_ / _)
    rw [hR, norm_mul, Circle.norm_coe, one_mul, mul_div_assoc]

end QOU.HyperbolicVolume
