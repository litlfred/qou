import QOU.Transcendental.Observations.FormResolution.ExistsSolution

/-!
# Resolution of a vector over the energies of a closed form

`V` is the form space of a symmetric operator `H` bounded below, with norm `‖v‖² = ⟨v, (H + c) v⟩`,
and `j : V → W` is its injective map to the Hilbert space `W`. The operator `K = j* j` on `V` is
bounded and symmetric, and `K = (H + c)⁻¹` in the weak sense, so the point `s` of the spectrum of `K`
is the energy `s⁻¹ − c` of `H`.

`exists_resolution` gives, for each `x` in the form space, one measure `μ` on the energies with

* total mass `‖j x‖²` and first moment `∫ (E + c) dμ = ‖x‖²`;
* `∫ (E + k)⁻¹ dμ = ⟨j x, (H + k)⁻¹ j x⟩` for every `k` with `H + k ≥ δ > 0`;
* `μ {E} = ‖j e‖²`, where `e` is the part of `x` in the eigenspace of `E`.

The operator `H` itself is not used: an eigenvector is a solution of the weak equation.

Archimedean step: T3 exists_resolution
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.FormResolution

open MeasureTheory Filter Topology Set InnerProductSpace
open QOU.Transcendental.Observations.SpectralMeasure

variable {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [NormedAddCommGroup W] [InnerProductSpace ℂ W] [CompleteSpace W]

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (j : V →L[ℂ] W)

variable {j}

/-- **Resolution over the energies.** -/
theorem exists_resolution (hj : ∀ v, j v = 0 → v = 0) (c : ℝ) (x : V) :
    ∃ μ : Measure ℝ, IsResolution j c x μ := by
  have hK := green_selfAdjoint j
  obtain ⟨ν, hν⟩ := exists_isSpectral hK x
  haveI := hν.finite
  have h0 : ∀ᵐ s ∂ν, 0 ≤ s := by
    have := ae_nonneg hK hν (a := 0) (b := 1) fun v => by
      rw [green_re]; nlinarith [sq_nonneg ‖j v‖]
    simpa using this
  have hz : ∀ᵐ s ∂ν, s ≠ 0 := by
    have h1 := atom_eq_zero hK (t := 0) (fun e he => hj e (by
      have := green_re j e
      rw [he, zero_smul, inner_zero_right, Complex.zero_re] at this
      exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this.symm))) hν
    rw [ae_iff]; simpa [Measure.real, ENNReal.toReal_eq_zero_iff] using h1
  have hs : ∀ᵐ s ∂ν, 0 < s := by
    filter_upwards [h0, hz] with s a b using lt_of_le_of_ne a (Ne.symm b)
  let d : ℝ → NNReal := fun s => Real.toNNReal s
  have hd : Measurable d := measurable_real_toNNReal
  let φ : ℝ → ℝ := fun s => s⁻¹ - c
  have hφ : Measurable φ := by fun_prop
  let ρ : Measure ℝ := ν.withDensity fun s => (d s : ENNReal)
  have hac : ρ ≪ ν := withDensity_absolutelyContinuous _ _
  have hint : ∀ g : ℝ → ℝ, Measurable g → ∫ E, g E ∂(ρ.map φ) = ∫ s, s * g (φ s) ∂ν := by
    intro g hg
    rw [integral_map hφ.aemeasurable hg.aestronglyMeasurable,
      integral_withDensity_eq_integral_smul hd]
    refine integral_congr_ae ?_
    filter_upwards [hs] with s hs
    simp [d, NNReal.smul_def, Real.coe_toNNReal _ hs.le]
  have hble : ∀ g : ℝ → ℝ, Measurable g → Integrable (fun s => s * g (φ s)) ν →
      Integrable g (ρ.map φ) := by
    intro g hg h
    rw [integrable_map_measure hg.aestronglyMeasurable hφ.aemeasurable,
      integrable_withDensity_iff_integrable_smul hd]
    refine h.congr ?_
    filter_upwards [hs] with s hs
    simp [d, NNReal.smul_def, Real.coe_toNNReal _ hs.le]
  have hae : ∀ P : ℝ → Prop, MeasurableSet {E | P E} → (∀ᵐ s ∂ν, P (φ s)) →
      ∀ᵐ E ∂(ρ.map φ), P E := fun P hP h =>
    (ae_map_iff hφ.aemeasurable hP).2 (hac.ae_le h)
  have hfin : IsFiniteMeasure (ρ.map φ) := by
    have h1 := hble (fun _ => 1) measurable_const (by simpa using hν.integrable continuous_id')
    exact (integrable_const_iff_isFiniteMeasure one_ne_zero).1 h1
  have hone : ∀ s : ℝ, 0 < s → φ s + c = s⁻¹ := fun s _ => by simp [φ]
  have hE : ∀ᵐ s ∂ν, s * (φ s + c) = 1 := by
    filter_upwards [hs] with s hs
    rw [hone s hs, mul_inv_cancel₀ hs.ne']
  refine ⟨ρ.map φ, hfin, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine hae _ (measurableSet_lt measurable_const (by fun_prop)) ?_
    filter_upwards [hs] with s hs
    rw [hone s hs]; positivity
  · have h1 := hint (fun _ => 1) measurable_const
    simp only [mul_one, integral_const, smul_eq_mul] at h1
    rw [h1, first_moment hK hν, green_re]
  · refine hble _ (by fun_prop) ((integrable_const (1 : ℝ)).congr ?_)
    filter_upwards [hE] with s hs using hs.symm
  · rw [hint _ (by fun_prop), integral_congr_ae hE, ← mass hK hν]; simp
  · intro k hk
    refine hae _ (measurableSet_le measurable_const (by fun_prop)) ?_
    have := ae_nonneg hK hν (a := 1) (b := k - c) fun v => by rw [green_re, one_mul]; exact hk v
    filter_upwards [this, hs] with s h1 hs
    have : φ s + k = (1 + (k - c) * s) * s⁻¹ := by simp only [φ]; field_simp; ring
    rw [this]; positivity
  · intro k δ hδ hk w hw
    let h : ℝ → ℝ := fun s => (max δ (1 + (k - c) * s))⁻¹
    have hh : Continuous h :=
      Continuous.inv₀ (by fun_prop) fun s => (lt_max_of_lt_left hδ).ne'
    have hl : Continuous fun s : ℝ => 1 + (k - c) * s := by fun_prop
    have hge : ∀ (y : V) (τ : Measure ℝ), IsSpectral (green j) y τ →
        ∀ᵐ s ∂τ, h s * (1 + (k - c) * s) = 1 := by
      intro y τ hτ
      have := ae_nonneg hK hτ (a := 1 - δ) (b := k - c) fun v => by
        rw [green_re]; have := hk v; linarith
      filter_upwards [this] with s hs
      have h2 : max δ (1 + (k - c) * s) = 1 + (k - c) * s := max_eq_right (by linarith)
      simp only [h, h2]
      exact inv_mul_cancel₀ (by linarith)
    have hw1 : (1 : ℝ) • w + (k - c) • green j w = green j x := by
      refine ext_inner_left ℂ fun v => ?_
      rw [one_smul, inner_add_right, ← Complex.coe_smul, inner_smul_right, green_inner, green_inner]
      exact hw v
    have hw2 : w = cfc h (green j) (green j x) := by
      rw [← hw1, ← cfc_linear hK, cfc_mul_apply hh hl]
      obtain ⟨τ, hτ⟩ := exists_isSpectral hK w
      have h3 := cfc_eq_zero hτ (f := fun s => -1 + 1 * (h s * (1 + (k - c) * s))) (by fun_prop)
        ((hge w τ hτ).mono fun s hs => by simp only [hs]; ring)
      rw [cfc_const_add (-1 : ℝ) (fun s => 1 * (h s * (1 + (k - c) * s))) (green j)
        (by fun_prop)] at h3
      simp only [one_mul, Algebra.algebraMap_eq_smul_one, ContinuousLinearMap.add_apply,
        neg_smul, one_smul] at h3
      exact (neg_add_eq_zero.1 h3)
    have hid : ∀ v, green j v = cfc (fun s : ℝ => s) (green j) v := fun v => by
      rw [cfc_id' ℝ (green j)]
    have h4 : (⟪j x, j w⟫).re = ∫ s, s * (h s * s) ∂ν := by
      rw [← green_inner, hν.integral_eq _ (by fun_prop), hid w, hw2, hid x,
        cfc_mul_apply hh continuous_id', cfc_mul_apply continuous_id' (by fun_prop)]
    rw [h4, hint (fun E => 1 / (E + k)) (by fun_prop)]
    refine integral_congr_ae ?_
    filter_upwards [hs, hge x ν hν] with s hs h5
    have h6 : 1 + (k - c) * s ≠ 0 := right_ne_zero_of_mul (h5.trans_ne one_ne_zero)
    have h7 : φ s + k = (1 + (k - c) * s) * s⁻¹ := by simp only [φ]; field_simp; ring
    have h8 : h s = (1 + (k - c) * s)⁻¹ := eq_inv_of_mul_eq_one_left h5
    rw [h7, h8, one_div, mul_inv, inv_inv]
  · intro E hE' e he hx
    have hpre : φ ⁻¹' {E} = {(E + c)⁻¹} := by
      ext s
      simp only [mem_preimage, mem_singleton_iff, φ]
      constructor
      · intro h; rw [← h]; simp
      · intro h; rw [h]; simp
    have ht : 0 < (E + c)⁻¹ := inv_pos.2 hE'
    have hy := mem_closure_range hK hx
    have h9 := SpectralMeasure.atom hK he hy (ν := ν) (by simpa using hν)
    have h10 : (ρ.map φ).real {E} = (E + c)⁻¹ * ν.real {(E + c)⁻¹} := by
      rw [Measure.real, Measure.map_apply hφ (measurableSet_singleton E), hpre,
        withDensity_apply _ (measurableSet_singleton _), Measure.restrict_singleton,
        lintegral_smul_measure, lintegral_dirac]
      simp [Measure.real, d, ENNReal.toReal_mul, mul_comm, Real.coe_toNNReal _ ht.le]
    rw [h10, h9, ← green_re, he, ← Complex.coe_smul, inner_smul_right, Complex.re_ofReal_mul]
    congr 1
    exact (inner_self_eq_norm_sq (𝕜 := ℂ) e).symm
  · intro t r hr
    refine hae _ (measurableSet_le measurable_const (by fun_prop)) ?_
    filter_upwards [SpectralMeasure.gap hK hν hr] with s hs
    simpa [φ] using hs

end QOU.Transcendental.Observations.FormResolution
