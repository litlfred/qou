import QOU.Transcendental.MathlibExt.SphereChart.ContinuousDen

/-!
# ℝ³ in the three-sphere: `isEmbedding_chart`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.SphereChart`.

Archimedean step: T3 `isEmbedding_chart`
-/

set_option autoImplicit false

open Metric Set Topology

namespace MathlibExt.SphereChart

/-- **The chart is a homeomorphism onto the complement of one point.** -/
noncomputable def chartHomeo : (Fin 3 → ℝ) ≃ₜ ({pole}ᶜ : Set S3) where
  toFun p := ⟨chart p, fun h => by
    have h1 : (chart p).1.snd.im = 1 := by rw [mem_singleton_iff.1 h]; exact Complex.I_im
    have h2 : (den p - 2) / den p = 1 := h1
    rw [div_eq_one_iff_eq (den_pos p).ne'] at h2
    linarith⟩
  invFun x := ![x.1.1.fst.re / (1 - x.1.1.snd.im), x.1.1.fst.im / (1 - x.1.1.snd.im),
    x.1.1.snd.re / (1 - x.1.1.snd.im)]
  left_inv p := by
    have h := (den_pos p).ne'
    have h1 : 1 - (den p - 2) / den p = 2 / den p := by field_simp; ring
    funext i
    fin_cases i <;> simp only [chart, WithLp.toLp_fst, WithLp.toLp_snd, h1] <;>
      simp <;> field_simp
  right_inv x := by
    have h1 := coord_sq x.1
    have h2 := im_lt_one x.2
    have h3 : 1 - x.1.1.snd.im ≠ 0 := by linarith
    have h4 : den ![x.1.1.fst.re / (1 - x.1.1.snd.im), x.1.1.fst.im / (1 - x.1.1.snd.im),
        x.1.1.snd.re / (1 - x.1.1.snd.im)] = 2 / (1 - x.1.1.snd.im) := by
      show 1 + (x.1.1.fst.re / (1 - x.1.1.snd.im)) ^ 2 + (x.1.1.fst.im / (1 - x.1.1.snd.im)) ^ 2 +
        (x.1.1.snd.re / (1 - x.1.1.snd.im)) ^ 2 = _
      generalize x.1.1.fst.re = a at *
      generalize x.1.1.fst.im = b at *
      generalize x.1.1.snd.re = c at *
      generalize x.1.1.snd.im = e at *
      field_simp
      linear_combination h1
    refine Subtype.ext (Subtype.ext (WithLp.ofLp_injective 2 (Prod.ext (Complex.ext ?_ ?_) (Complex.ext ?_ ?_))))
    · show 2 * (x.1.1.fst.re / (1 - x.1.1.snd.im)) / den _ = x.1.1.fst.re
      rw [h4]; field_simp
    · show 2 * (x.1.1.fst.im / (1 - x.1.1.snd.im)) / den _ = x.1.1.fst.im
      rw [h4]; field_simp
    · show 2 * (x.1.1.snd.re / (1 - x.1.1.snd.im)) / den _ = x.1.1.snd.re
      rw [h4]; field_simp
    · show (den _ - 2) / den _ = x.1.1.snd.im
      rw [h4]; field_simp; ring
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ((WithLp.prod_continuous_toLp 2 ℂ ℂ).comp ?_) _) _
    have h : ∀ p : Fin 3 → ℝ, den p ≠ 0 := fun p => (den_pos p).ne'
    have hd := continuous_den
    have key : ∀ f g : (Fin 3 → ℝ) → ℝ, Continuous f → Continuous g → Continuous fun p => (⟨f p, g p⟩ : ℂ) :=
      fun f g hf hg => Complex.equivRealProdCLM.symm.continuous.comp (hf.prodMk hg)
    refine (key _ _ ?_ ?_).prodMk (key _ _ ?_ ?_)
    · exact Continuous.div (by fun_prop) hd h
    · exact Continuous.div (by fun_prop) hd h
    · exact Continuous.div (by fun_prop) hd h
    · exact Continuous.div (by fun_prop) hd h
  continuous_invFun := by
    have h2 : Continuous fun x : ({pole}ᶜ : Set S3) => (x.1.1 : WithLp 2 (ℂ × ℂ)).ofLp :=
      (WithLp.prod_continuous_ofLp 2 ℂ ℂ).comp (continuous_subtype_val.comp continuous_subtype_val)
    have a1 : Continuous fun x : ({pole}ᶜ : Set S3) => x.1.1.fst.re := Complex.continuous_re.comp (continuous_fst.comp h2)
    have a2 : Continuous fun x : ({pole}ᶜ : Set S3) => x.1.1.fst.im := Complex.continuous_im.comp (continuous_fst.comp h2)
    have a3 : Continuous fun x : ({pole}ᶜ : Set S3) => x.1.1.snd.re := Complex.continuous_re.comp (continuous_snd.comp h2)
    have a4 : Continuous fun x : ({pole}ᶜ : Set S3) => 1 - x.1.1.snd.im :=
      continuous_const.sub (Complex.continuous_im.comp (continuous_snd.comp h2))
    have h0 : ∀ x : ({pole}ᶜ : Set S3), 1 - x.1.1.snd.im ≠ 0 := fun x => by have := im_lt_one x.2; linarith
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact a1.div a4 h0
    · exact a2.div a4 h0
    · exact a3.div a4 h0

theorem isEmbedding_chart : IsEmbedding chart := IsEmbedding.subtypeVal.comp chartHomeo.isEmbedding

end MathlibExt.SphereChart
