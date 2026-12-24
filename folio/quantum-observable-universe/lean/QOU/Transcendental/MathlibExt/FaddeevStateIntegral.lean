import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.InversionRay

/-!
# The inversion relation of the Faddeev function

-- Ref: [garoufalidis-wheeler-modular] §3.3, eq. (107) and §5.5; [faddeev-kashaev-volkov].

For `Q = b + b⁻¹`, `extension b w · extension b (Q − w)` is the Gaussian
`gauss b w = exp(πi (w² − Qw + (b² + b⁻² + 3)/6))`.

*Why.* For `Im b > 0` both factors are quotients of `q`-products, and by the Jacobi triple product
their product is a quotient of two theta functions that `τ ↦ −1/τ` exchanges. This gives the
Gaussian up to a constant whose cube is known from the inversion law of `(q; q)_∞³`. On a ray
`w = sQ` the ratio is analytic in `b` on the whole right half plane, and its cube is `1`, so it is
constant; at `b² = i` it is `1`. The identity theorem in `w` gives every `w`.

Archimedean step: T3 extension_mul_extension
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)
open MathlibExt.JacobiTripleProductAnalytic (jacobiTripleProduct)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)


variable {b w : ℂ}

/-- **The inversion relation**: `extension b w · extension b (b + b⁻¹ − w) = gauss b w`, off the
poles of the two factors. -/
theorem extension_mul_extension (hb : 0 < b.re) (h : ∀ m n : ℕ, w * b ≠ -(m + n * (b * b)))
    (h' : ∀ m n : ℕ, (b + b⁻¹ - w) * b ≠ -(m + n * (b * b))) :
    extension b w * extension b (b + b⁻¹ - w) = gauss b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hQ : 0 < (b + b⁻¹).re := by rw [add_re]; positivity
  have hQ0 : b + b⁻¹ ≠ 0 := fun h => by rw [h] at hQ; simp at hQ
  let Z : Set ℂ := range fun p : ℕ × ℕ => -((p.1 : ℂ) + p.2 * (b * b)) / b
  let Z' : Set ℂ := range fun p : ℕ × ℕ => b + b⁻¹ - -((p.1 : ℂ) + p.2 * (b * b)) / b
  have hmem : ∀ v, v ∈ (Z ∪ Z')ᶜ ↔ (∀ m n : ℕ, v * b ≠ -(m + n * (b * b))) ∧
      ∀ m n : ℕ, (b + b⁻¹ - v) * b ≠ -(m + n * (b * b)) := by
    intro v
    simp only [Z, Z', compl_union, mem_inter_iff, mem_compl_iff, mem_range, Prod.exists, not_exists]
    refine and_congr (forall₂_congr fun m n => not_congr ?_) (forall₂_congr fun m n => not_congr ?_)
    · rw [div_eq_iff hb0, eq_comm]
    · rw [sub_eq_iff_eq_add, ← sub_eq_iff_eq_add', eq_div_iff hb0]
  have hcon : IsPreconnected (Z ∪ Z')ᶜ :=
    (((countable_range _).union (countable_range _)).isPathConnected_compl_of_one_lt_rank
      (by rw [rank_real_complex]; norm_num)).isConnected.isPreconnected
  have ha : ∀ v, (∀ m n : ℕ, v * b ≠ -(m + n * (b * b))) → AnalyticAt ℂ (extension b) v :=
    fun v hv => AnalyticAt.comp' (g := fun p : ℂ × ℂ => extension p.2 p.1) (f := fun v => (v, b))
      (analyticAt_extension hb hv) (analyticAt_id.prod analyticAt_const)
  have hF : AnalyticOnNhd ℂ (fun v => extension b v * extension b (b + b⁻¹ - v)) (Z ∪ Z')ᶜ := by
    intro v hv
    obtain ⟨h1, h2⟩ := (hmem v).1 hv
    exact (ha v h1).mul (AnalyticAt.comp' (f := fun v => b + b⁻¹ - v) (ha _ h2)
      (analyticAt_const.sub analyticAt_id))
  have hG : AnalyticOnNhd ℂ (gauss b) (Z ∪ Z')ᶜ := fun v _ => by
    unfold gauss
    exact (analyticAt_const.mul (((analyticAt_id.pow 2).sub (analyticAt_const.mul analyticAt_id)).add
      analyticAt_const)).cexp
  -- `Q/2` is off the poles, and the relation holds on the ray through it
  have half : ∀ m n : ℕ, (((1 / 2 : ℝ) : ℂ) * (b + b⁻¹)) * b ≠ -(m + n * (b * b)) := by
    intro m n h
    have h2 : (((1 / 2 : ℝ) : ℂ) * (b + b⁻¹)) = -(m * b⁻¹ + n * b) := by
      refine mul_right_cancel₀ hb0 (h.trans ?_); field_simp
    have h3 := congrArg re h2
    rw [re_ofReal_mul] at h3
    have h5 : (-(m * b⁻¹ + n * b)).re = -(m * b⁻¹.re + n * b.re) := by simp
    rw [h5] at h3
    have : 0 ≤ m * b⁻¹.re + n * b.re := by positivity
    linarith
  have hz0 : (((1 / 2 : ℝ) : ℂ) * (b + b⁻¹)) ∈ (Z ∪ Z')ᶜ := by
    refine (hmem _).2 ⟨half, ?_⟩
    rw [show b + b⁻¹ - ((1 / 2 : ℝ) : ℂ) * (b + b⁻¹) = ((1 / 2 : ℝ) : ℂ) * (b + b⁻¹) by push_cast; ring]
    exact half
  have hfr : ∃ᶠ v in 𝓝[≠] (((1 / 2 : ℝ) : ℂ) * (b + b⁻¹)),
      extension b v * extension b (b + b⁻¹ - v) = gauss b v := by
    have hc : Tendsto (fun s : ℝ => (s : ℂ) * (b + b⁻¹)) (𝓝[≠] (1 / 2))
        (𝓝[≠] (((1 / 2 : ℝ) : ℂ) * (b + b⁻¹))) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · exact ((continuous_ofReal.mul continuous_const).tendsto (1 / 2 : ℝ)).mono_left
          nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with s hs h
        exact hs (by exact_mod_cast mul_right_cancel₀ hQ0 h)
    refine hc.frequently (Eventually.frequently ?_)
    filter_upwards [nhdsWithin_le_nhds (Ioo_mem_nhds (a := (0 : ℝ)) (b := 1) (by norm_num)
      (by norm_num))] with s hs using inversion_ray hb hs.1 hs.2
  exact hF.eqOn_of_preconnected_of_frequently_eq hG hcon hz0 hfr ((hmem w).2 ⟨h, h'⟩)

end Complex.Faddeev
