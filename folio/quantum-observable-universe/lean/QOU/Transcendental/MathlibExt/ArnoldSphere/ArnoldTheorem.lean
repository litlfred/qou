import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereTrack

/-!
# Arnold's theorem on asymptotic linking, on `S³` with any volume form

`μ` is a volume form on `S³`, `ξ` a field with `i_ξ μ = dα`. The orbits of `ξ` are closed by
straight chords in the stereographic chart, that is, by arcs of circles through the pole. Then the
normalised linking integrals converge in `L¹(S³ × S³)`, and the integral of the limit is the
helicity `∫ α ∧ dα = ∫ α(ξ) dμ` (`arnold_sphere`). The same holds, with the same limit, for every
system of short paths of bounded length (`arnold_sphere_paths`).

Archimedean step: T2 the pair density in the chart
-/

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal RealInnerProductSpace
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {a ξ : Eu4 → Eu4} {ρ : Eu4 → ℝ}

/-- The density of the volume form in the chart. -/
noncomputable def den (ρ : Eu4 → ℝ) (x : E3) : ℝ := 8 * h1 x ^ 3 * ρ (sph x)

lemma den_pos (hρ : ∀ x, 0 < ρ x) (x : E3) : 0 < den ρ x := by
  have := h1_pos x
  have := hρ (sph x)
  unfold den; positivity

lemma measurable_den (hρc : Continuous ρ) : Measurable (den ρ) :=
  ((continuous_const.mul (continuous_h1.pow 3)).mul
    (hρc.comp (contDiff_sph (k := 0)).continuous)).measurable

/-- The volume form in the chart. -/
noncomputable def chartVol (ρ : Eu4 → ℝ) : Measure E3 :=
  volume.withDensity fun x => ENNReal.ofReal (den ρ x)

instance : SFinite (chartVol ρ) := by unfold chartVol; infer_instance

lemma volS_eq_map (hρc : Continuous ρ) : volS ρ = Measure.map sphS (chartVol ρ) := by
  have hm : Measurable fun p : Sph 4 => ENNReal.ofReal (ρ p) :=
    (hρc.comp continuous_subtype_val).measurable.ennreal_ofReal
  ext s hs
  have hT := hs.preimage continuous_sphS.measurable
  rw [Measure.map_apply continuous_sphS.measurable hs, volS, chartVol, withDensity_apply _ hs,
    withDensity_apply _ hT, ← lintegral_indicator hs, lintegral_area (hm.indicator hs),
    ← lintegral_indicator hT]
  refine lintegral_congr fun x => ?_
  have h := h1_pos x
  by_cases hx : sphS x ∈ s
  · rw [indicator_of_mem hx, indicator_of_mem (show x ∈ sphS ⁻¹' s from hx),
      ← ENNReal.ofReal_mul (by positivity)]
    rfl
  · rw [indicator_of_notMem hx, indicator_of_notMem (show x ∉ sphS ⁻¹' s from hx), mul_zero]

lemma integral_chartVol (hρc : Continuous ρ) (hρ : ∀ x, 0 < ρ x) (f : E3 → ℝ) :
    ∫ x, f x ∂chartVol ρ = ∫ x, den ρ x * f x := by
  have hm : Measurable fun x => Real.toNNReal (den ρ x) := (measurable_den hρc).real_toNNReal
  rw [chartVol]
  simp only [ENNReal.ofReal]
  rw [integral_withDensity_eq_integral_smul hm]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  change (Real.toNNReal (den ρ x) : ℝ) • f x = _
  rw [Real.coe_toNNReal _ (den_pos hρ x).le, smul_eq_mul]

lemma integral_chartVol_prod (hρc : Continuous ρ) (hρ : ∀ x, 0 < ρ x) (f : E3 × E3 → ℝ) :
    ∫ z, f z ∂(chartVol ρ).prod (chartVol ρ) = ∫ z : E3 × E3, den ρ z.1 * den ρ z.2 * f z := by
  have hd := measurable_den hρc
  have h1 : (chartVol ρ).prod (chartVol ρ) =
      volume.withDensity fun z : E3 × E3 => ((Real.toNNReal (den ρ z.1 * den ρ z.2) : ℝ≥0) : ℝ≥0∞) := by
    rw [chartVol, prod_withDensity hd.ennreal_ofReal hd.ennreal_ofReal, ← Measure.volume_eq_prod]
    congr 1; funext z
    rw [← ENNReal.ofReal_mul (den_pos hρ _).le]; rfl
  have hm : Measurable fun z : E3 × E3 => Real.toNNReal (den ρ z.1 * den ρ z.2) :=
    ((hd.comp measurable_fst).mul (hd.comp measurable_snd)).real_toNNReal
  rw [h1, integral_withDensity_eq_integral_smul hm]
  refine integral_congr_ae (Eventually.of_forall fun z => ?_)
  change (Real.toNNReal (den ρ z.1 * den ρ z.2) : ℝ) • f z = _
  rw [Real.coe_toNNReal _ (mul_pos (den_pos hρ _) (den_pos hρ _)).le, smul_eq_mul]

lemma gauss_smul (x y u v : E3) (c d : ℝ) : gauss x y (c • u) (d • v) = c * d * gauss x y u v := by
  simp only [gauss, map_smul, LinearMap.smul_apply, dotProduct_smul, smul_eq_mul]
  ring

/-- The orbit for the time `S` in the chart, closed by a short path in unit time. -/
noncomputable def closedOrbit (P : ShortPaths) (g : ℝ → Sph 4 → Sph 4) (S : ℝ) (p : Sph 4)
    (s : ℝ) : E3 :=
  if s ≤ S then ster (g s p) else P.c (ster (g S p)) (ster p) (s - S)

/-- The orbit for the time `S` in the chart, closed by the chord in unit time. -/
noncomputable def chartOrbit (g : ℝ → Sph 4 → Sph 4) (S : ℝ) (p : Sph 4) (s : ℝ) : E3 :=
  if s ≤ S then ster (g s p) else ster (g S p) + (s - S) • (ster p - ster (g S p))

section Flow

variable (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x)
  (h : IsPotential ρ a ξ) {g : ℝ → Sph 4 → Sph 4} (hg : IsSphereFlow ξ g)

lemma pos_sphS {P : Set (Sph 4)} {x : E3} (hx : sphS x ∉ P) : pos P (sphS x) = x := by
  rw [pos, indicator_of_mem (show sphS x ∈ Pᶜ from hx)]
  exact ster_sph x

lemma velS_sphS {P : Set (Sph 4)} {x : E3} (hx : sphS x ∉ P) : velS P ξ (sphS x) = vel ξ x := by
  rw [velS, indicator_of_mem (show sphS x ∈ Pᶜ from hx)]; rfl

include hρc hρ in
lemma ae_notMem {P : Set (Sph 4)} (hPm : MeasurableSet P) (hP : volS ρ P = 0) :
    ∀ᵐ x : E3, sphS x ∉ P := by
  rw [volS_eq_map hρc.continuous, Measure.map_apply continuous_sphS.measurable hPm] at hP
  have hac : (volume : Measure E3) ≪ chartVol ρ :=
    withDensity_absolutelyContinuous' (measurable_den hρc.continuous).ennreal_ofReal.aemeasurable
      (Eventually.of_forall fun x => (ENNReal.ofReal_pos.2 (den_pos hρ x)).ne')
  exact measure_eq_zero_iff_ae_notMem.1 (hac hP)

include hρ in
lemma exists_bounds (hac : Continuous a) (hρc : Continuous ρ) (hξ : ∃ M, ∀ x, ‖x‖ = 1 → ‖ξ x‖ ≤ M) :
    ∃ M : ℝ, 0 ≤ M ∧ (∀ x, ‖x‖ = 1 → ‖a x‖ ≤ M) ∧ (∀ x, ‖x‖ = 1 → ρ x ≤ M) ∧
      ∀ x, ‖x‖ = 1 → ‖ξ x‖ ≤ M := by
  have hS := isCompact_sphere (0 : Eu4) 1
  obtain ⟨M1, h1⟩ := hS.exists_bound_of_continuousOn hac.continuousOn
  obtain ⟨M2, h2⟩ := hS.exists_bound_of_continuousOn hρc.continuousOn
  obtain ⟨M3, h3⟩ := hξ
  refine ⟨max 0 (max M1 (max M2 M3)), le_max_left _ _, fun x hx => ?_, fun x hx => ?_, fun x hx => ?_⟩
  · exact (h1 x (mem_sphere_zero_iff_norm.2 hx)).trans (by simp)
  · refine ((le_abs_self _).trans (h2 x (mem_sphere_zero_iff_norm.2 hx))).trans (by simp)
  · exact (h3 x hx).trans (by simp)

include ha hρc hρ h

lemma exists_chart_bounds : ∃ C : ℝ, 0 ≤ C ∧ (∀ x, ‖pull a x‖ ≤ C * h1 x) ∧
    ∀ x, ‖curl (pull a) x‖ ≤ C * h1 x ^ 2 := by
  have hf := contDiff_fld ha hρc hρ
  obtain ⟨Ξ, hΞ⟩ := (compact_fld (ρ := ρ) (a := a)).exists_bound_of_continuous hf.continuous
  obtain ⟨M, hM0, b1, b2, b3⟩ := exists_bounds (ξ := ξ) hρ ha.continuous hρc.continuous
    ⟨Ξ, fun x hx => by rw [h.eq_fld hρ hx]; exact hΞ x⟩
  refine ⟨2 * M + 4 * M * M, by positivity, fun x => ?_, fun x => ?_⟩
  · have := h1_pos x
    refine (norm_pull_le b1 x).trans (mul_le_mul_of_nonneg_right ?_ this.le)
    nlinarith
  · refine (norm_curl_pull_le h ha hρ b2 b3 x).trans (mul_le_mul_of_nonneg_right ?_ (sq_nonneg _))
    linarith

omit hρc hρ in
lemma curl_pull_eq (x : E3) : curl (pull a) x = den ρ x • vel ξ x := curl_pull h ha x

/-- The helicity `∫ α(ξ) dμ` in the chart. -/
lemma helicity_chart : helicity (curl (pull a)) (pull a) = ∫ p, ⟪a p, ξ p⟫ ∂volS ρ := by
  have hm : AEStronglyMeasurable (fun p : Sph 4 => ⟪a p, ξ p⟫) (Measure.map sphS (chartVol ρ)) := by
    have h1 : Measurable fun p : Sph 4 => a p :=
      (ha.continuous.comp continuous_subtype_val).measurable
    exact ((continuous_inner (𝕜 := ℝ)).measurable.comp
      (h1.prodMk (measurable_field ha hρc hρ h))).aestronglyMeasurable
  rw [volS_eq_map hρc.continuous, integral_map continuous_sphS.measurable.aemeasurable hm,
    integral_chartVol hρc.continuous hρ, helicity]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  simp only
  rw [curl_pull_eq ha h, smul_dotProduct, dotProduct_comm, pull_dot_vel h, smul_eq_mul]
  rfl

omit ha hρc hρ h in
lemma measurable_gauss_pair {X v : Sph 4 → E3} (hX : Measurable X) (hv : Measurable v) :
    Measurable fun p : Sph 4 × Sph 4 => gauss (X p.1) (X p.2) (v p.1) (v p.2) := by
  have hq : Measurable fun p : Sph 4 × Sph 4 => ((X p.1, X p.2), (v p.1, v p.2)) :=
    ((hX.comp measurable_fst).prodMk (hX.comp measurable_snd)).prodMk
      ((hv.comp measurable_fst).prodMk (hv.comp measurable_snd))
  have h2 := measurable_gauss.comp hq
  exact h2

omit ha h in
lemma integral_volS_prod {F : Sph 4 × Sph 4 → ℝ} (hF : Measurable F) :
    ∫ p, F p ∂(volS ρ).prod (volS ρ) =
      ∫ z : E3 × E3, den ρ z.1 * den ρ z.2 * F (sphS z.1, sphS z.2) := by
  have hs := continuous_sphS.measurable
  have hmap : (volS ρ).prod (volS ρ) =
      Measure.map (Prod.map sphS sphS) ((chartVol ρ).prod (chartVol ρ)) := by
    haveI : SFinite (Measure.map sphS (chartVol ρ)) := inferInstance
    rw [volS_eq_map hρc.continuous, Measure.map_prod_map _ _ hs hs]
  rw [hmap, integral_map (hs.prodMap hs).aemeasurable hF.aestronglyMeasurable,
    integral_chartVol_prod hρc.continuous hρ]
  rfl

/-- The pair density has the integral `∫ α(ξ) dμ`. -/
lemma integral_pair {P : Set (Sph 4)} (hPm : MeasurableSet P) (hP : volS ρ P = 0) :
    ∫ p, gauss (pos P p.1) (pos P p.2) (velS P ξ p.1) (velS P ξ p.2) ∂(volS ρ).prod (volS ρ) =
      ∫ p, ⟪a p, ξ p⟫ ∂volS ρ := by
  obtain ⟨C, hC, b1, b2⟩ := exists_chart_bounds ha hρc hρ h
  have hX : Measurable (pos P) :=
    (measurable_ster.comp measurable_subtype_coe).indicator hPm.compl
  have hv : Measurable (velS P ξ) :=
    (measurable_Dster measurable_subtype_coe (measurable_field ha hρc hρ h)).indicator hPm.compl
  rw [integral_volS_prod hρc hρ (measurable_gauss_pair hX hv), ← helicity_chart ha hρc hρ h,
    helicity_decay (contDiff_pull ha) hC b1 b2]
  have hN := ae_notMem hρc hρ hPm hP
  have hN1 : ∀ᵐ z : E3 × E3, sphS z.1 ∉ P := Measure.quasiMeasurePreserving_fst.ae hN
  have hN2 : ∀ᵐ z : E3 × E3, sphS z.2 ∉ P := Measure.quasiMeasurePreserving_snd.ae hN
  refine integral_congr_ae ?_
  filter_upwards [hN1, hN2] with z z1 z2
  rw [curl_pull_eq ha h, curl_pull_eq ha h, gauss_smul]
  rw [pos_sphS z1, pos_sphS z2, velS_sphS z1, velS_sphS z2]

include hg

lemma dominated : ∃ C : ℝ≥0∞, C < ⊤ ∧ Dominated (sphereTrack ha hρc hρ h hg) C := by
  obtain ⟨C, hC, -, b2⟩ := exists_chart_bounds ha hρc hρ h
  refine ⟨ENNReal.ofReal C, ENNReal.ofReal_lt_top, fun f hf => ?_⟩
  have hs := continuous_sphS.measurable
  have hX := (sphereTrack ha hρc hρ h hg).measX
  have hv := (sphereTrack ha hρc hρ h hg).measV
  have hm : Measurable fun x => ENNReal.ofReal (den ρ x) :=
    (measurable_den hρc.continuous).ennreal_ofReal
  have hF : Measurable fun p => f (pos (poleOrbit g) p) * ‖velS (poleOrbit g) ξ p‖ₑ :=
    (hf.comp hX).mul hv.enorm
  have hF2 : Measurable fun x => f (pos (poleOrbit g) (sphS x)) * ‖velS (poleOrbit g) ξ (sphS x)‖ₑ :=
    hF.comp hs
  change ∫⁻ p, f (pos (poleOrbit g) p) * ‖velS (poleOrbit g) ξ p‖ₑ ∂volS ρ ≤ _
  rw [volS_eq_map hρc.continuous, lintegral_map hF hs, chartVol,
    lintegral_withDensity_eq_lintegral_mul _ hm hF2,
    ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_mono fun x => ?_
  simp only [Pi.mul_apply]
  by_cases hx : sphS x ∈ poleOrbit g
  · have : velS (poleOrbit g) ξ (sphS x) = 0 := by
      rw [velS, indicator_of_notMem (not_not.2 hx)]
    rw [this, enorm_zero, mul_zero, mul_zero]
    exact zero_le _
  · rw [pos_sphS hx, velS_sphS hx]
    have h0 := den_pos hρ x
    have e1 : ENNReal.ofReal (den ρ x) * ‖vel ξ x‖ₑ = ‖curl (pull a) x‖ₑ := by
      rw [curl_pull_eq ha h, enorm_smul, Real.enorm_eq_ofReal h0.le]
    have e2 : ‖curl (pull a) x‖ₑ ≤ ENNReal.ofReal C * ENNReal.ofReal (h1 x ^ 2) := by
      rw [← ofReal_norm, ← ENNReal.ofReal_mul hC]
      exact ENNReal.ofReal_le_ofReal (b2 x)
    calc ENNReal.ofReal (den ρ x) * (f x * ‖vel ξ x‖ₑ)
        = f x * (ENNReal.ofReal (den ρ x) * ‖vel ξ x‖ₑ) := by ring
      _ ≤ f x * (ENNReal.ofReal C * ENNReal.ofReal (h1 x ^ 2)) := by rw [e1]; gcongr
      _ = _ := by ring

lemma linking_eq_chart (P : ShortPaths) {p : Sph 4 × Sph 4} (h1 : p.1 ∉ poleOrbit g)
    (h2 : p.2 ∉ poleOrbit g) (S T : ℝ) : (sphereTrack ha hρc hρ h hg).linking P S T p =
      gaussInt (S + 1) (T + 1) (closedOrbit P g S p.1) (closedOrbit P g T p.2) := by
  have key : ∀ (S : ℝ) (p : Sph 4), p ∉ poleOrbit g →
      (sphereTrack ha hρc hρ h hg).loop P S p = closedOrbit P g S p := by
    intro S p hp
    have e : ∀ s, pos (poleOrbit g) (g s p) = ster (g s p) := fun s => by
      rw [pos, indicator_of_mem]
      exact fun h' => hp ((flow_mem_poleOrbit ha hρc hρ h hg).1 h')
    have e0 : pos (poleOrbit g) p = ster p := by rw [pos, indicator_of_mem]; exact hp
    funext s
    change (if s ≤ S then pos (poleOrbit g) (g s p) else
      P.c (pos (poleOrbit g) (g S p)) (pos (poleOrbit g) p) (s - S)) = _
    rw [e, e, e0]; rfl
  rw [Track.linking, key S _ h1, key T _ h2]

end Flow

/-- **Arnold's theorem on `S³`, with any volume form and any system of short paths.**

`ρ > 0` is of class `C¹`, `μ = ρ det(x, ·, ·, ·)` the volume form on `S³`, `α = a(x) · dx` a
`1`-form of class `C²`, and `ξ` the tangent field with `i_ξ μ = dα`. Then `ξ` has a flow. For every
flow `g` of `ξ` almost no orbit passes through the pole. There is one function `lam` on `S³ × S³`
whose integral is the helicity `∫ β ∧ dβ = ∫ β(ξ) dμ`, for every potential `β` of class `C²`, and
to which the normalised linking integrals converge in `L¹(S³ × S³)`, as `S, T → ∞` independently,
for every system of short paths of bounded length on `S³` that closes the orbits. (The weight
`h1` is half the length element of `S³` in the chart.) -/
theorem arnold_sphere_paths (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x)
    (h : IsPotential ρ a ξ) :
    (∃ g, IsSphereFlow ξ g) ∧ ∀ g, IsSphereFlow ξ g →
      volS ρ {p | ∃ t, g t p = pole} = 0 ∧
      let lk : ShortPaths → ℝ × ℝ → Sph 4 × Sph 4 → ℝ := fun P T p =>
        gaussInt (T.1 + 1) (T.2 + 1) (closedOrbit P g T.1 p.1) (closedOrbit P g T.2 p.2)
      let ν := (volS ρ).prod (volS ρ)
      ∃ lam : Sph 4 × Sph 4 → ℝ, Integrable lam ν ∧
        (∀ b : Eu4 → Eu4, ContDiff ℝ 2 b → IsPotential ρ b ξ →
          ∫ p, lam p ∂ν = ∫ p, ⟪b p, ξ p⟫ ∂volS ρ) ∧
        ∀ (P : ShortPaths) (L : ℝ≥0∞), L ≠ ⊤ →
          (∀ x y, ∫⁻ t in Ioc (0 : ℝ) 1, ENNReal.ofReal (nrm (P.w x y t) * h1 (P.c x y t)) ≤ L) →
          (∀ᶠ T in atTop ×ˢ atTop, Integrable (fun p => lk P T p / (T.1 * T.2)) ν) ∧
          Tendsto (fun T : ℝ × ℝ => ∫ p, |lk P T p / (T.1 * T.2) - lam p| ∂ν)
            (atTop ×ˢ atTop) (𝓝 0) := by
  refine ⟨exists_sphere_flow ha hρc hρ h, fun g hg => ⟨volS_poleOrbit ha hρc hρ h hg, ?_⟩⟩
  intro lk ν
  haveI := isFiniteMeasure_volS hρc.continuous
  have hPm := measurableSet_poleOrbit ha hρc hρ h hg
  have hP := volS_poleOrbit ha hρc hρ h hg
  obtain ⟨C, hC, hdom⟩ := dominated ha hρc hρ h hg
  obtain ⟨M, hM, hseg⟩ := hdom.lintegral_seg_le hC
  obtain ⟨lam, l1, l4, l5⟩ := (sphereTrack ha hρc hρ h hg).asymptotic_linking
    (hdom.integrable_pair hC)
  refine ⟨lam, l1, fun b hb hbp => ?_, fun P L hL hlen => ?_⟩
  · rw [l4]
    exact integral_pair hb hρc hρ hbp hPm hP
  obtain ⟨l2, l3⟩ := l5 P (M * L) (ENNReal.mul_lt_top hM hL.lt_top).ne
    fun x y => hseg P L x y (hlen x y)
  have hN : ∀ᵐ p ∂volS ρ, p ∉ poleOrbit g := measure_eq_zero_iff_ae_notMem.1 hP
  have hN1 : ∀ᵐ p ∂ν, p.1 ∉ poleOrbit g := Measure.quasiMeasurePreserving_fst.ae hN
  have hN2 : ∀ᵐ p ∂ν, p.2 ∉ poleOrbit g := Measure.quasiMeasurePreserving_snd.ae hN
  have hae : ∀ T : ℝ × ℝ,
      (fun p => (sphereTrack ha hρc hρ h hg).linking P T.1 T.2 p) =ᵐ[ν] lk P T := by
    intro T
    filter_upwards [hN1, hN2] with p p1 p2
    exact linking_eq_chart ha hρc hρ h hg P p1 p2 T.1 T.2
  refine ⟨?_, ?_⟩
  · filter_upwards [l2] with T hT
    refine hT.congr ?_
    filter_upwards [hae T] with p hp
    rw [hp]
  · refine l3.congr fun T => integral_congr_ae ?_
    filter_upwards [hae T] with p hp
    rw [hp]

/-- **Arnold's theorem on `S³`, with any volume form**, for the orbits closed by straight chords in
the chart, that is, by arcs of circles through the pole. -/
theorem arnold_sphere (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x)
    (h : IsPotential ρ a ξ) :
    (∃ g, IsSphereFlow ξ g) ∧ ∀ g, IsSphereFlow ξ g →
      volS ρ {p | ∃ t, g t p = pole} = 0 ∧
      let lk : ℝ × ℝ → Sph 4 × Sph 4 → ℝ := fun T p =>
        gaussInt (T.1 + 1) (T.2 + 1) (chartOrbit g T.1 p.1) (chartOrbit g T.2 p.2)
      let ν := (volS ρ).prod (volS ρ)
      ∃ lam : Sph 4 × Sph 4 → ℝ, Integrable lam ν ∧
        (∀ᶠ T in atTop ×ˢ atTop, Integrable (fun p => lk T p / (T.1 * T.2)) ν) ∧
        Tendsto (fun T : ℝ × ℝ => ∫ p, |lk T p / (T.1 * T.2) - lam p| ∂ν)
          (atTop ×ˢ atTop) (𝓝 0) ∧
        ∀ b : Eu4 → Eu4, ContDiff ℝ 2 b → IsPotential ρ b ξ →
          ∫ p, lam p ∂ν = ∫ p, ⟪b p, ξ p⟫ ∂volS ρ := by
  obtain ⟨h1, h2⟩ := arnold_sphere_paths ha hρc hρ h
  refine ⟨h1, fun g hg => ⟨(h2 g hg).1, ?_⟩⟩
  obtain ⟨lam, l1, l2, l3⟩ := (h2 g hg).2
  obtain ⟨l4, l5⟩ := l3 chords _ ENNReal.ofReal_ne_top chords_length_le
  exact ⟨lam, l1, l4, l5, l2⟩

end MathlibExt.ArnoldSphere
