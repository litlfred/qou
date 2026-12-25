import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# A holomorphic coordinate at a nondegenerate critical point

Bean qou-vlow. The Morse lemma in one complex variable: `σ z = z √(-u z)`, with the branch of the
square root that is `1/c` at `0`, and its local inverse.

Archimedean step: T3 exists_coordinate
-/

set_option autoImplicit false

namespace GaussianSaddle

open Filter Topology Set Complex

/-- **A holomorphic coordinate at a nondegenerate critical point.** If `u` is analytic at `0` and
`u 0 * c² = -1`, there are a disc and inverse holomorphic maps `σ`, `φ` with `z² u z = -(σ z)²`,
`σ 0 = 0` and `φ' 0 = c`. -/
theorem exists_coordinate {u : ℂ → ℂ} (hu : AnalyticAt ℂ u 0) {c : ℂ} (hc : u 0 * c ^ 2 = -1)
    {W : Set ℂ} (hW : W ∈ 𝓝 0) :
    ∃ (R : ℝ) (Ω : Set ℂ) (σ φ : ℂ → ℂ), 0 < R ∧ IsOpen Ω ∧ (0 : ℂ) ∈ Ω ∧ Ω ⊆ W ∧ σ 0 = 0 ∧ φ 0 = 0 ∧
      deriv φ 0 = c ∧ DifferentiableOn ℂ φ (Metric.ball 0 R) ∧
      (∀ z ∈ Ω, σ z ∈ Metric.ball (0 : ℂ) R ∧ φ (σ z) = z ∧ z ^ 2 * u z = -(σ z) ^ 2 ∧
        HasDerivAt σ (deriv φ (σ z))⁻¹ z ∧ deriv φ (σ z) ≠ 0) ∧
      ∀ w ∈ Metric.ball (0 : ℂ) R, φ w ∈ Ω := by
  have hc0 : c ≠ 0 := by rintro rfl; simp at hc
  have hu0 : u 0 ≠ 0 := by intro h; simp [h] at hc
  set s : ℂ → ℂ := fun z => cexp (Complex.log (u z / u 0) / 2) with hs
  have hsan : AnalyticAt ℂ s 0 := by
    have h1 : AnalyticAt ℂ (fun z => u z / u 0) 0 := hu.div analyticAt_const hu0
    have h2 : AnalyticAt ℂ (fun z => Complex.log (u z / u 0)) 0 :=
      h1.clog (by rw [div_self hu0]; exact one_mem_slitPlane)
    exact (h2.div analyticAt_const two_ne_zero).cexp
  have hs0 : s 0 = 1 := by simp [hs, div_self hu0]
  set σ : ℂ → ℂ := fun z => c⁻¹ * z * s z with hσ
  have hσan : AnalyticAt ℂ σ 0 := (analyticAt_const.mul analyticAt_id).mul hsan
  have hσ0 : σ 0 = 0 := by simp [hσ]
  have hσd : HasDerivAt σ c⁻¹ 0 := by
    have := ((hasDerivAt_id (0 : ℂ)).const_mul c⁻¹).mul hsan.differentiableAt.hasDerivAt
    simpa [hs0, Pi.mul_def] using this
  have hstrict : HasStrictDerivAt σ c⁻¹ 0 := by
    have := hσan.hasStrictFDerivAt.hasStrictDerivAt
    rwa [this.hasDerivAt.unique hσd] at this
  let e := (hstrict.hasStrictFDerivAt_equiv (inv_ne_zero hc0)).toOpenPartialHomeomorph σ
  have he : ∀ z, e z = σ z := fun z => rfl
  have h0s : (0 : ℂ) ∈ e.source :=
    (hstrict.hasStrictFDerivAt_equiv (inv_ne_zero hc0)).mem_toOpenPartialHomeomorph_source
  -- the points near `0` where everything holds
  have hev : ∀ᶠ z in 𝓝 (0 : ℂ), z ^ 2 * u z = -(σ z) ^ 2 ∧ AnalyticAt ℂ σ z ∧ deriv σ z ≠ 0 ∧
      z ∈ W := by
    have h1 : ∀ᶠ z in 𝓝 (0 : ℂ), u z ≠ 0 := hu.continuousAt.eventually_ne hu0
    have h2 : ∀ᶠ z in 𝓝 (0 : ℂ), deriv σ z ≠ 0 :=
      hσan.deriv.continuousAt.eventually_ne (by rw [hσd.deriv]; exact inv_ne_zero hc0)
    filter_upwards [h1, h2, hσan.eventually_analyticAt, hW] with z hz hz2 hz3 hz4
    refine ⟨?_, hz3, hz2, hz4⟩
    have h3 : s z ^ 2 = u z / u 0 := by
      rw [hs, ← Complex.exp_nat_mul]
      push_cast
      rw [mul_div_cancel₀ _ two_ne_zero, Complex.exp_log (div_ne_zero hz hu0)]
    have h4 : c⁻¹ ^ 2 = -u 0 := by
      field_simp; linear_combination hc
    simp only [hσ]
    rw [mul_pow, mul_pow, h3, h4]
    field_simp
  obtain ⟨V, hV, hVo, hV0⟩ := eventually_nhds_iff.1 hev
  have h0t : (0 : ℂ) ∈ e.target := by have := e.map_source h0s; rwa [he, hσ0] at this
  have hsymm0 : e.symm 0 = 0 := by have := e.left_inv h0s; rwa [he, hσ0] at this
  have hpre : e.target ∩ e.symm ⁻¹' V ∈ 𝓝 (0 : ℂ) :=
    inter_mem (e.open_target.mem_nhds h0t)
      ((e.symm.continuousAt h0t).preimage_mem_nhds (by rw [hsymm0]; exact hVo.mem_nhds hV0))
  obtain ⟨R, hR, hball⟩ := Metric.mem_nhds_iff.1 hpre
  have hφd : ∀ w ∈ Metric.ball (0 : ℂ) R, HasDerivAt e.symm (deriv σ (e.symm w))⁻¹ w := by
    intro w hw
    have h1 := hV _ (hball hw).2
    exact e.hasDerivAt_symm (hball hw).1 h1.2.2.1 h1.2.1.differentiableAt.hasDerivAt
  refine ⟨R, e.source ∩ σ ⁻¹' Metric.ball 0 R, σ, e.symm, hR,
    e.isOpen_inter_preimage Metric.isOpen_ball, ⟨h0s, by simpa [hσ0] using hR⟩, ?_, hσ0, hsymm0, ?_,
    fun w hw => (hφd w hw).differentiableAt.differentiableWithinAt, ?_, ?_⟩
  · rintro z ⟨hz, hz'⟩
    have := (hball hz').2
    rw [mem_preimage, show e.symm (σ z) = z from e.left_inv hz] at this
    exact (hV z this).2.2.2
  · rw [(hφd 0 (Metric.mem_ball_self hR)).deriv, hsymm0, hσd.deriv, inv_inv]
  · rintro z ⟨hz, hz'⟩
    have hinv : e.symm (σ z) = z := e.left_inv hz
    have hzV : z ∈ V := by have := (hball hz').2; rwa [mem_preimage, hinv] at this
    have h1 := hV z hzV
    have h2 : deriv e.symm (σ z) = (deriv σ z)⁻¹ := by rw [(hφd _ hz').deriv, hinv]
    refine ⟨hz', hinv, h1.1, ?_, ?_⟩
    · rw [h2, inv_inv]; exact h1.2.1.differentiableAt.hasDerivAt
    · rw [h2]; exact inv_ne_zero h1.2.2.1
  · intro w hw
    have h1 : σ (e.symm w) = w := e.right_inv (hball hw).1
    exact ⟨e.map_target (hball hw).1, by rw [mem_preimage, h1]; exact hw⟩

end GaussianSaddle
