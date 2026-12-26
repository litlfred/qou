import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.GaussIntegrand
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# The heat kernel of the quadratic part

The second moment of the steps is written `∑ w e (e·k)(e·l) = 2 ∑ (T k)_j (T l)_j` with `T` invertible, and
`U` is the inverse transpose of `T`.  The Fourier integral of `e^{-t gaussSym}` is
`|det T|⁻¹ (4πt)^{-d/2} e^{-|U v|²/(4t)}`, whatever the shift `η`.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 gauss_transform
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

variable {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} {T U : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)}

omit [DecidableEq ι] in
/-- **The Fourier integral of the quadratic part**, at any shift. -/
theorem gauss_transform (hdet : LinearMap.det T ≠ 0)
    (hT : ∀ k l, ∑ e ∈ S, w e * (dot e k * dot e l) = 2 * ∑ j, T k j * T l j)
    (hU : ∀ v k, ∑ j, U v j * T k j = ∑ j, v j * k j) {t : ℝ} (ht : 0 < t) (v : ι → ℤ)
    (η : ι → ℝ) :
    Integrable (fun k => tilt η v * (chi v k * Complex.exp (-(t * gaussSym S w k η)))) ∧
      ∫ k, tilt η v * (chi v k * Complex.exp (-(t * gaussSym S w k η)))
        = (gaussHeat T U t v : ℂ) := by
  set b : ℂ := ((4 * π ^ 2 * t : ℝ) : ℂ)
  have hb0 : (0 : ℝ) < 4 * π ^ 2 * t := by positivity
  have hb : 0 < b.re := by simpa only [b, Complex.ofReal_re] using hb0
  set c : ι → ℂ := fun j => 2 * π * Complex.I * (U (fun i => (v i : ℝ)) j - 4 * π * t * T η j)
  set A : ℂ := Complex.exp ((4 * π ^ 2 * t * sq (T η) - 2 * π * dot v η : ℝ))
  set F : (ι → ℝ) → ℂ := fun y => Complex.exp (-b * ∑ j, (y j : ℂ) ^ 2 + ∑ j, c j * y j)
  have hFi : Integrable F := GaussianFourier.integrable_cexp_neg_mul_sum_add hb c
  have hmap := Real.map_linearMap_volume_pi_eq_smul_volume_pi hdet
  have hemb : MeasurableEmbedding T := by
    let T' := LinearMap.equivOfDetNeZero T hdet
    exact T'.toContinuousLinearEquiv.toHomeomorph.measurableEmbedding
  have hfun : (fun k => tilt η v * (chi v k * Complex.exp (-(t * gaussSym S w k η))))
      = fun k => A * F (T k) := funext fun k => gauss_integrand hT hU t v k η
  rw [hfun]
  constructor
  · refine Integrable.const_mul ?_ _
    have : Integrable F (Measure.map T volume) := by
      rw [hmap]; exact hFi.smul_measure ENNReal.ofReal_ne_top
    exact (hemb.integrable_map_iff).1 this
  · rw [integral_const_mul, ← hemb.integral_map (g := F), hmap, integral_smul_measure,
      ENNReal.toReal_ofReal (abs_nonneg _), GaussianFourier.integral_cexp_neg_mul_sum_add hb c]
    have hp : ((π : ℂ) / b) ^ (Fintype.card ι / 2 : ℂ)
        = (((4 * π * t) ^ (-(Fintype.card ι / 2 : ℝ)) : ℝ) : ℂ) := by
      have h1 : (π : ℂ) / b = (((4 * π * t)⁻¹ : ℝ) : ℂ) := by
        simp only [b]; push_cast; field_simp
      rw [h1, rpow_neg (by positivity), ← inv_rpow (by positivity),
        Complex.ofReal_cpow (by positivity)]
      push_cast; rfl
    have he : (∑ j, c j ^ 2) / (4 * b)
        = ((-(sq (U fun i => (v i : ℝ)) / (4 * t)) - (4 * π ^ 2 * t * sq (T η) - 2 * π * dot v η)
            : ℝ) : ℂ) := by
      have hv : dot v η = ∑ j, U (fun i => (v i : ℝ)) j * T η j := (hU _ η).symm
      have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast pi_ne_zero
      have ht' : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
      rw [hv, sq, sq]; push_cast
      simp only [b, c]; push_cast
      have h4 : (4 : ℂ) ≠ 0 := by norm_num
      rw [div_eq_iff (mul_ne_zero h4 (mul_ne_zero (mul_ne_zero h4 (pow_ne_zero 2 hπ)) ht'))]
      simp only [sub_mul, neg_mul, Finset.mul_sum, Finset.sum_mul, Finset.sum_div,
        ← Finset.sum_neg_distrib, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      have h := div_mul_cancel₀ ((U (fun i => (v i : ℝ)) j : ℂ) ^ 2)
        (mul_ne_zero h4 ht' : (4 * t : ℂ) ≠ 0)
      linear_combination (4 * (π : ℂ) ^ 2 * (U (fun i => (v i : ℝ)) j - 4 * π * t * T η j) ^ 2)
        * Complex.I_sq + 4 * (π : ℂ) ^ 2 * h
    rw [hp, he, Complex.real_smul, abs_inv, gaussHeat]
    simp only [A]
    push_cast
    rw [show ∀ a x y z : ℂ, a * (x * (y * z)) = x * (y * (a * z)) by intros; ring, ← Complex.exp_add]
    congr 3
    ring

end LatticeGreenDecay
