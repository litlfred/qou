import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `sphDeg_sub_of_homotopic`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `sphDeg_sub_of_homotopic`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- If `w G w̄` and `w' G w̄'` are homotopic, then the degrees of `w` and `w'` differ by `2 (a·p)`. -/
theorem sphDeg_sub_of_homotopic {G W W' : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : SphMap G p) (cW : ContDiff ℝ 1 W) (cW' : ContDiff ℝ 1 W')
    (pW : IsPer W) (pW' : IsPer W') (W1 : ∀ x, ‖W x‖ = 1) (W1' : ∀ x, ‖W' x‖ = 1) {K : ℝ × E3 → ℍ[ℝ]} (cK : Continuous K)
    (pK : ∀ t, IsPer fun x => K (t, x)) (k1 : ∀ q, ‖K q‖ = 1) (k2 : ∀ q, K q * K q = -1)
    (K0 : ∀ x, K (0, x) = W' x * G x * star (W' x)) (K1 : ∀ x, K (1, x) = W x * G x * star (W x)) :
    ∃ a : Fin 3 → ℤ, sphDeg W' = sphDeg W + 2 * ∑ i, (a i : ℝ) * p i := by
  have cv : ContDiff ℝ 1 fun x => star (W x) * W' x := (contDiff_star (n := 1) cW).mul cW'
  have pv : IsPer fun x => star (W x) * W' x := fun x i => by simp only [pW x i, pW' x i]
  have v1 : ∀ x, ‖star (W x) * W' x‖ = 1 := fun x => by simp only [norm_mul, norm_star, W1, W1', one_mul]
  obtain ⟨a, ha⟩ := sphDeg_of_homotopic h cv pv v1 (H := fun q => star (W q.2) * K q * W q.2)
    (((cW.continuous.comp continuous_snd).star.mul cK).mul (cW.continuous.comp continuous_snd))
    (fun t x i => by
      have a : K (t, x + Pi.single i 1) = K (t, x) := pK t x i
      simp only [pW x i, a])
    (fun q => by rw [norm_mul, norm_mul, norm_star, W1, k1]; norm_num)
    (fun q => conj_aux3 (star_mul_self_of_norm (W1 _)) (mul_star_self_of_norm (W1 _)) (k2 q))
    (fun x => by simp only [K0]; exact conj_aux1 (mul_star_self_of_norm (W1 x)) (star_mul_self_of_norm (W1' x)) _)
    (fun x => by simp only [K1]; exact conj_aux2 (star_mul_self_of_norm (W1 x)) _)
  have m := sphDeg_mul cW cv pW pv W1 v1
  have e : (fun x => W x * (star (W x) * W' x)) = W' := funext fun x => by rw [← mul_assoc, mul_star_self_of_norm (W1 x), one_mul]
  rw [e, ha] at m
  exact ⟨a, m⟩

end QOU.TripleLinking
