import QOU.Transcendental.StandardModel.NeutronOuterRadiativeCorrection
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The outer dressing of neutron decay near the electron endpoint

Bean `qou-lpih` (`OuterRadiativeDressingClass`). The conjecture says that at every electron energy
the photon dressing equals `(α/2π)·g(E, E_m)`, `g` Sirlin's first-order function.

* `class_inhabited`: the class has an instance for every `α > 0` and `E_m > 1`, with the dressing
  defined to be the formula. The class fixes no dressing produced by the model.
* `sirlinG_tendsto_atBot`: `g(E, E_m) → −∞` as `E → E_m` from below, at every `M`.
* `dressed_rate_negative`: hence for every `α > 0` the factor `1 + dressing` is negative at some
  energy of the spectrum. `no_nonneg_dressing`: a rate factor that is non-negative everywhere
  cannot equal the formula at every energy. The conjecture, read as an identity at every energy,
  is false; it can hold to first order in `α` only.
* `emission_integral`: the coefficient `4(artanh β/β − 1)` of the endpoint logarithm is the angular
  integral `∫₋₁¹ β²(1−c²)/(1−βc)² dc` of the radiation of a charge that starts to move with speed
  `β`. This piece needs emitted photons only.
* `emission_unbounded`: emission alone is not a finite correction, because its integral over
  photon energies grows without bound as the lower cutoff goes to `0`.
* `softFactor_pos`, `softFactor_hasDerivAt`: the exponentiated factor is positive at every energy
  and has the endpoint logarithm of `(α/2π)·g` as its first-order term.
* `outer_inner_split_free`: a constant can be moved from the outer to the inner factor without
  changing the rate, so the rate does not define `δ_out` by itself.
* `axial_photon_factor_absorbed`: a photon factor on `g_A` enters the rate only through the product
  `g_A·(1 + δ)`, and changes the rate by a multiple of `δ(2 + δ)`.

No measured value enters.

-- Ref: [sirlin1967] A. Sirlin, Phys. Rev. 164 (1967) 1767–1775.
-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.StandardModel.NeutronOuterDressingEndpoint

open QOU.StandardModel.NeutronOuterRadiativeCorrection Filter Topology Set

/-- **The class holds for a dressing defined by the formula**, at any `α > 0`, `M`, `E_m > 1`. -/
theorem class_inhabited (α M Em : ℝ) (hα : 0 < α) (hEm : 1 < Em) :
    ∃ i : OuterRadiativeDressingClass, i.alpha = α ∧ i.M = M ∧ i.Em = Em :=
  ⟨⟨α, M, Em, fun E => α / (2 * Real.pi) * sirlinG M Em E, fun _ _ _ => rfl, hα, hEm⟩,
    rfl, rfl, rfl⟩

/-- The electron speed at total energy `E` (units of `m_e`). -/
noncomputable def speed (E : ℝ) : ℝ := Real.sqrt (E ^ 2 - 1) / E

theorem speed_pos {E : ℝ} (hE : 1 < E) : 0 < speed E :=
  div_pos (Real.sqrt_pos.2 (by nlinarith)) (by linarith)

theorem speed_lt_one {E : ℝ} (hE : 1 < E) : speed E < 1 := by
  rw [speed, div_lt_one (by linarith), Real.sqrt_lt' (by linarith)]
  linarith

/-- `spenceL x ≤ 0` for `0 ≤ x ≤ 1`. -/
theorem spenceL_nonpos {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) : spenceL x ≤ 0 := by
  unfold spenceL
  rw [intervalIntegral.integral_of_le h0]
  refine MeasureTheory.setIntegral_nonpos measurableSet_Ioc fun t ht => ?_
  exact div_nonpos_of_nonpos_of_nonneg
    (Real.log_nonpos (by linarith [ht.2]) (by linarith [ht.1])) ht.1.le

/-- `artanh β > β` for `0 < β < 1`. -/
theorem lt_artanh {b : ℝ} (h0 : 0 < b) (h1 : b < 1) : b < artanh b := by
  have hs := Real.hasSum_log_sub_log_of_abs_lt_one (x := b) (by rw [abs_of_pos h0]; exact h1)
  have hl : artanh b = (Real.log (1 + b) - Real.log (1 - b)) / 2 := by
    rw [artanh, Real.log_div (by linarith) (by linarith)]
  have h2 := sum_le_hasSum (Finset.range 2) (fun i _ => by positivity) hs
  norm_num [Finset.sum_range_succ] at h2
  rw [hl]
  nlinarith [pow_pos h0 3]

/-- The coefficient of the endpoint logarithm. -/
noncomputable def logCoeff (E : ℝ) : ℝ := 4 * (artanh (speed E) / speed E - 1)

theorem logCoeff_pos {E : ℝ} (hE : 1 < E) : 0 < logCoeff E := by
  have h0 := speed_pos hE
  have := (one_lt_div h0).2 (lt_artanh h0 (speed_lt_one hE))
  unfold logCoeff; linarith

/-- The part of `g` other than the logarithm and the Spence term. -/
noncomputable def regular (M Em E : ℝ) : ℝ :=
  3 * Real.log M - 3 / 4 + logCoeff E * ((Em - E) / (3 * E) - 3 / 2)
    + artanh (speed E) / speed E *
      (2 * (1 + speed E ^ 2) + (Em - E) ^ 2 / (6 * E ^ 2) - 4 * artanh (speed E))

theorem sirlinG_eq (M Em E : ℝ) :
    sirlinG M Em E = regular M Em E + 4 / speed E * spenceL (2 * speed E / (1 + speed E))
      + logCoeff E * Real.log (2 * (Em - E)) := by
  simp only [sirlinG, regular, logCoeff, speed]; ring

theorem speed_continuousAt {E : ℝ} (hE : 1 < E) : ContinuousAt speed E := by
  unfold speed
  exact (Real.continuous_sqrt.continuousAt.comp (by fun_prop)).div continuousAt_id (by linarith)

theorem artanh_speed_continuousAt {E : ℝ} (hE : 1 < E) :
    ContinuousAt (fun x => artanh (speed x)) E := by
  have h0 := speed_pos hE
  have h1 := speed_lt_one hE
  have hc := speed_continuousAt hE
  unfold artanh
  refine ContinuousAt.div_const (ContinuousAt.log ?_ ?_) 2
  · exact (continuousAt_const.add hc).div (continuousAt_const.sub hc) (by linarith)
  · exact (div_pos (by linarith) (by linarith)).ne'

theorem logCoeff_continuousAt {E : ℝ} (hE : 1 < E) : ContinuousAt logCoeff E := by
  unfold logCoeff
  exact continuousAt_const.mul (((artanh_speed_continuousAt hE).div (speed_continuousAt hE)
    (speed_pos hE).ne').sub continuousAt_const)

theorem regular_continuousAt (M : ℝ) {Em : ℝ} (hEm : 1 < Em) :
    ContinuousAt (regular M Em) Em := by
  have hE0 : Em ≠ 0 := by linarith
  have ha := artanh_speed_continuousAt hEm
  have hs := speed_continuousAt hEm
  unfold regular
  refine (continuousAt_const.add ((logCoeff_continuousAt hEm).mul ?_)).add
    ((ha.div hs (speed_pos hEm).ne').mul ?_)
  · exact ((continuousAt_const.sub continuousAt_id).div (by fun_prop) (by simpa using hE0)).sub
      continuousAt_const
  · refine ((continuousAt_const.mul (continuousAt_const.add (hs.pow 2))).add ?_).sub
      (continuousAt_const.mul ha)
    exact ((continuousAt_const.sub continuousAt_id).pow 2).div (by fun_prop) (by simpa using hE0)

/-- **`g(E, E_m) → −∞` at the endpoint.** -/
theorem sirlinG_tendsto_atBot (M : ℝ) {Em : ℝ} (hEm : 1 < Em) :
    Tendsto (sirlinG M Em) (𝓝[<] Em) atBot := by
  have hlog : Tendsto (fun E => Real.log (2 * (Em - E))) (𝓝[<] Em) atBot := by
    refine Real.tendsto_log_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
    · have : Tendsto (fun E : ℝ => 2 * (Em - E)) (𝓝 Em) (𝓝 (2 * (Em - Em))) :=
        (by fun_prop : Continuous fun E : ℝ => 2 * (Em - E)).tendsto Em
      rw [sub_self, mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with E hE
      have : E < Em := hE
      simp only [mem_Ioi]; linarith
  have h1 : Tendsto (fun E => logCoeff E * Real.log (2 * (Em - E))) (𝓝[<] Em) atBot :=
    ((logCoeff_continuousAt hEm).tendsto.mono_left nhdsWithin_le_nhds).pos_mul_atBot
      (logCoeff_pos hEm) hlog
  have h2 := ((regular_continuousAt M hEm).tendsto.mono_left
    (nhdsWithin_le_nhds (s := Iio Em))).add_atBot h1
  refine tendsto_atBot_mono' _ ?_ h2
  filter_upwards [Ioo_mem_nhdsLT hEm] with E hE
  have h0 := speed_pos hE.1
  have hl := speed_lt_one hE.1
  have hsp : 4 / speed E * spenceL (2 * speed E / (1 + speed E)) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity)
      (spenceL_nonpos (by positivity) ((div_le_one (by linarith)).2 (by linarith)))
  rw [sirlinG_eq]; linarith

/-- **The dressed rate factor is negative near the endpoint**, for every `α > 0`. -/
theorem dressed_rate_negative (M : ℝ) {α Em : ℝ} (hα : 0 < α) (hEm : 1 < Em) :
    ∃ E, 1 < E ∧ E < Em ∧ 1 + α / (2 * Real.pi) * sirlinG M Em E < 0 := by
  have hc : 0 < α / (2 * Real.pi) := by positivity
  have h := (sirlinG_tendsto_atBot M hEm).const_mul_atBot hc
  obtain ⟨E, h1, h2⟩ := ((h.eventually_lt_atBot (-1)).and (Ioo_mem_nhdsLT hEm)).exists
  exact ⟨E, h2.1, h2.2, by linarith⟩

/-- **The conjecture as an identity at every energy is false for a rate.** Under the class the
factor `1 + dressing` cannot be non-negative on the whole spectrum. -/
theorem no_nonneg_dressing [i : OuterRadiativeDressingClass] :
    ¬ ∀ E, 1 < E → E < i.Em → 0 ≤ 1 + i.dressing E := by
  intro h
  obtain ⟨E, h1, h2, h3⟩ := dressed_rate_negative i.M i.alpha_pos i.endpoint_gt_one
  have := h E h1 h2
  rw [i.dressing_eq E h1 h2] at this
  linarith

/-- **The endpoint coefficient is an emission integral.** -/
theorem emission_integral {b : ℝ} (h0 : 0 < b) (h1 : b < 1) :
    ∫ c in (-1 : ℝ)..1, b ^ 2 * (1 - c ^ 2) / (1 - b * c) ^ 2 = 4 * (artanh b / b - 1) := by
  have hpos : ∀ c ∈ uIcc (-1 : ℝ) 1, 0 < 1 - b * c := by
    intro c hc
    rw [uIcc_of_le (by norm_num)] at hc
    nlinarith [hc.1, hc.2]
  have hd : ∀ c ∈ uIcc (-1 : ℝ) 1,
      HasDerivAt (fun c => (b ^ 2 - 1) / b * (1 - b * c)⁻¹ - 2 / b * Real.log (1 - b * c) - c)
        (b ^ 2 * (1 - c ^ 2) / (1 - b * c) ^ 2) c := by
    intro c hc
    have hp := (hpos c hc).ne'
    have hu : HasDerivAt (fun c : ℝ => 1 - b * c) (-b) c := by
      simpa using ((hasDerivAt_id c).const_mul b).const_sub 1
    convert (((hu.inv hp).const_mul ((b ^ 2 - 1) / b)).sub
      ((hu.log hp).const_mul (2 / b))).sub (hasDerivAt_id c) using 1
    field_simp
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd]
  · have e1 : (1 : ℝ) - b ≠ 0 := by linarith
    have e2 : (1 : ℝ) + b ≠ 0 := by linarith
    rw [artanh, Real.log_div e2 e1]
    have e3 : (1 : ℝ) - b * -1 = 1 + b := by ring
    rw [e3, mul_one]
    field_simp
    ring
  · refine ContinuousOn.intervalIntegrable fun c hc => ContinuousAt.continuousWithinAt ?_
    have := pow_ne_zero 2 (hpos c hc).ne'
    fun_prop (disch := assumption)

/-- **Emission alone is unbounded.** With coefficient `A > 0` and photon energies between a cutoff
`l` and `Δ`, the emission probability `A·∫ dω/ω` exceeds every bound as `l → 0`. -/
theorem emission_unbounded {A Δ : ℝ} (hA : 0 < A) (hΔ : 0 < Δ) :
    Tendsto (fun l => A * ∫ ω in l..Δ, ω⁻¹) (𝓝[>] 0) atTop := by
  have h : Tendsto (fun l => A * (Real.log Δ - Real.log l)) (𝓝[>] 0) atTop :=
    (tendsto_atTop_add_const_left _ (Real.log Δ)
      (tendsto_neg_atBot_atTop.comp Real.tendsto_log_nhdsGT_zero)).const_mul_atTop hA
  refine h.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with l hl
  have hl0 : (0 : ℝ) < l := hl
  rw [integral_inv_of_pos hl0 hΔ, Real.log_div hΔ.ne' hl0.ne']

/-- The exponentiated endpoint factor. -/
noncomputable def softFactor (Em E α : ℝ) : ℝ :=
  Real.exp (α / (2 * Real.pi) * (logCoeff E * Real.log (2 * (Em - E))))

theorem softFactor_pos (Em E α : ℝ) : 0 < softFactor Em E α := Real.exp_pos _

/-- The first-order term of the exponentiated factor is the endpoint logarithm of
`(α/2π)·g`. -/
theorem softFactor_hasDerivAt (Em E : ℝ) :
    HasDerivAt (softFactor Em E) (1 / (2 * Real.pi) * (logCoeff E * Real.log (2 * (Em - E)))) 0 := by
  have h := ((((hasDerivAt_id (0 : ℝ)).div_const (2 * Real.pi)).mul_const
    (logCoeff E * Real.log (2 * (Em - E)))).exp)
  simpa [softFactor] using h

/-- **The outer/inner split is free.** For every constant `c` with `1 + dOut + c ≠ 0` there is an
inner factor that gives the same rate. -/
theorem outer_inner_split_free {F : Type*} [Field F] (K fn dOut dIn V2 g c : F)
    (h : 1 + (dOut + c) ≠ 0) :
    ∃ dIn', neutronRate K fn (dOut + c) dIn' V2 g = neutronRate K fn dOut dIn V2 g := by
  refine ⟨(1 + dOut) * (1 + dIn) / (1 + (dOut + c)) - 1, ?_⟩
  unfold neutronRate
  field_simp
  ring

/-- **Only the product `g·(1 + δ)` enters the rate.** A photon factor `1 + δ` on the axial coupling
is the same rate as an undressed coupling `g·(1 + δ)`, so no rate separates the two. -/
theorem axial_photon_factor_absorbed {F : Type*} [Field F] (K fn dOut dIn V2 g δ : F) :
    ∃ g', neutronRate K fn dOut dIn V2 g' = neutronRate K fn dOut dIn V2 (g * (1 + δ)) ∧
      neutronRate K fn dOut dIn V2 g' - neutronRate K fn dOut dIn V2 g =
        3 * (K * fn * (1 + dOut) * (1 + dIn) * V2) * g ^ 2 * (δ * (2 + δ)) :=
  ⟨g * (1 + δ), rfl, by unfold neutronRate; ring⟩

end QOU.StandardModel.NeutronOuterDressingEndpoint
