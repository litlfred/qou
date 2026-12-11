import QOU.Transcendental.MassTheory.OrthoschemePolarReduction.LintegralRadial

/-!
# `OrthoschemePolarReduction`, step 7 of 9: `lintegral_orthoBase`

Split from `QOU.Transcendental.MassTheory.OrthoschemePolarReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemePolarReduction.lean`.

Archimedean step: T3 lintegral_orthoBase
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **H4-3 — the base integral over one orthoscheme triangle collapses to
Milnor's angular integral.**

    ∫∫_{orthoBase R ψ} dA / (2(R² − x² − y²))
        =  ∫₀^ψ −¼ log((cos²φ − cos²ψ)/cos²φ) dφ   ( = ½Λ(ψ), by H4-4 )

Three things happen here, and each is where the corresponding hypothesis is used:

* the polar change of variables (`lintegral_comp_polarCoord_symm`), whose
  Jacobian `r` is what makes the radial primitive a logarithm;
* Tonelli with the ANGLE outermost, so the inner integral is the radial one —
  the order Milnor computes in;
* the radial evaluation, whose upper limit `R cos ψ / cos φ` is `< R` exactly
  because `φ < ψ` (the chord stays inside the circle).

The right-hand side carries no `R`: the radial value depends on `r₀/R`, and
`r₀/R = cos ψ / cos φ`.  That is H2's dilation invariance visible in the base
integral. -/
theorem lintegral_orthoBase {R ψ : ℝ} (hR : 0 < R) (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    ∫⁻ w in orthoBase R ψ, ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2)))
      = ENNReal.ofReal (Lob ψ / 2) := by
  classical
  have hπ : 0 < π := Real.pi_pos
  have hcosψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  set g : ℝ × ℝ → ENNReal :=
    fun w => ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) with hgdef
  have hgm : Measurable g := by
    refine ENNReal.measurable_ofReal.comp ?_
    fun_prop
  set f : ℝ × ℝ → ENNReal := (orthoBase R ψ).indicator g with hfdef
  have hfm : Measurable f := hgm.indicator (measurableSet_orthoBase R ψ)
  have hFm : Measurable fun p : ℝ × ℝ => ENNReal.ofReal p.1 * f (polarCoord.symm p) :=
    (ENNReal.measurable_ofReal.comp measurable_fst).mul
      (hfm.comp continuous_polarCoord_symm.measurable)
  -- (1) the set integral is an indicator integral, and (2) polar coordinates
  have step12 : ∫⁻ w in orthoBase R ψ, g w
      = ∫⁻ p in polarCoord.target, ENNReal.ofReal p.1 * f (polarCoord.symm p) := by
    rw [← lintegral_indicator (measurableSet_orthoBase R ψ) g, ← hfdef]
    simpa [smul_eq_mul] using (lintegral_comp_polarCoord_symm f).symm
  -- (3) Tonelli, ANGLE outermost
  have step3 : ∫⁻ p in polarCoord.target, ENNReal.ofReal p.1 * f (polarCoord.symm p)
      = ∫⁻ φ in Set.Ioo (-π) π, ∫⁻ r in Set.Ioi (0:ℝ),
          ENNReal.ofReal r * f (polarCoord.symm (r, φ)) := by
    rw [polarCoord_target,
      show (volume : Measure (ℝ × ℝ)).restrict (Set.Ioi 0 ×ˢ Set.Ioo (-π) π)
          = ((volume : Measure ℝ).restrict (Set.Ioi 0)).prod
              ((volume : Measure ℝ).restrict (Set.Ioo (-π) π)) by
        rw [Measure.prod_restrict, ← Measure.volume_eq_prod]]
    exact lintegral_prod_symm _ hFm.aemeasurable
  -- (4) the inner (radial) integral, angle by angle
  have hinner : Set.EqOn
      (fun φ => ∫⁻ r in Set.Ioi (0:ℝ), ENNReal.ofReal r * f (polarCoord.symm (r, φ)))
      ((Set.Ioo 0 ψ).indicator (fun φ => ENNReal.ofReal ((-(1/4 : ℝ)) *
        Real.log ((Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2))))
      (Set.Ioo (-π) π) := by
    intro φ hφ
    obtain ⟨hφ₁, hφ₂⟩ := hφ
    show ∫⁻ r in Set.Ioi (0:ℝ), ENNReal.ofReal r * f (polarCoord.symm (r, φ))
        = (Set.Ioo 0 ψ).indicator (fun φ => ENNReal.ofReal ((-(1/4 : ℝ)) *
            Real.log ((Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2))) φ
    by_cases hmem : φ ∈ Set.Ioo 0 ψ
    · obtain ⟨hφ0, hφψ⟩ := hmem
      have hcosφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
      set r₀ : ℝ := R * Real.cos ψ / Real.cos φ with hr₀def
      have hr₀0 : 0 < r₀ := div_pos (mul_pos hR hcosψ) hcosφ
      have hcoslt : Real.cos ψ < Real.cos φ :=
        Real.cos_lt_cos_of_nonneg_of_le_pi hφ0.le (by linarith) hφψ
      have hr₀R : r₀ < R := by
        rw [hr₀def, div_lt_iff₀ hcosφ]
        nlinarith
      -- the radial integrand, off the region and on it
      have hcongr : ∀ r ∈ Set.Ioi (0:ℝ), ENNReal.ofReal r * f (polarCoord.symm (r, φ))
          = (Set.Ioo 0 r₀).indicator
              (fun r => ENNReal.ofReal (r / (2 * (R ^ 2 - r ^ 2)))) r := by
        intro r hr
        have hr0 : 0 < r := hr
        have hpolar : polarCoord.symm (r, φ) = (r * Real.cos φ, r * Real.sin φ) :=
          polarCoord_symm_apply (r, φ)
        by_cases hlt : r < r₀
        · have hin : polarCoord.symm (r, φ) ∈ orthoBase R ψ := by
            rw [hpolar]
            exact (mem_orthoBase_polar hψ0 hψ hr0 (by linarith) (by linarith)).mpr
              ⟨hφ0, hφψ, by rw [← hr₀def]; exact hlt⟩
          rw [hfdef, Set.indicator_of_mem hin, Set.indicator_of_mem (Set.mem_Ioo.mpr ⟨hr0, hlt⟩),
            hgdef, hpolar]
          have hsq : R ^ 2 - (r * Real.cos φ) ^ 2 - (r * Real.sin φ) ^ 2 = R ^ 2 - r ^ 2 := by
            have := Real.sin_sq_add_cos_sq φ
            nlinarith [this]
          simp only [hsq]
          rw [← ENNReal.ofReal_mul hr0.le]
          congr 1
          field_simp
        · have hnotin : polarCoord.symm (r, φ) ∉ orthoBase R ψ := by
            rw [hpolar]
            intro hcon
            have := (mem_orthoBase_polar hψ0 hψ hr0 (by linarith) (by linarith)).mp hcon
            rw [← hr₀def] at this
            exact hlt this.2.2
          rw [hfdef, Set.indicator_of_notMem hnotin,
            Set.indicator_of_notMem (by simp [Set.mem_Ioo, hlt]), mul_zero]
      rw [setLIntegral_congr_fun measurableSet_Ioi hcongr,
        setLIntegral_indicator measurableSet_Ioo,
        Set.inter_eq_self_of_subset_left (Set.Ioo_subset_Ioi_self),
        lintegral_radial hR hr₀0.le hr₀R,
        Set.indicator_of_mem (Set.mem_Ioo.mpr ⟨hφ0, hφψ⟩)]
      congr 2
      rw [hr₀def]
      field_simp
    · -- outside `(0, ψ)` nothing of the region lies over `φ`
      have hzero : ∀ r ∈ Set.Ioi (0:ℝ), ENNReal.ofReal r * f (polarCoord.symm (r, φ)) = 0 := by
        intro r hr
        have hr0 : 0 < r := hr
        have hnotin : polarCoord.symm (r, φ) ∉ orthoBase R ψ := by
          rw [polarCoord_symm_apply (r, φ)]
          intro hcon
          have := (mem_orthoBase_polar hψ0 hψ hr0 (by linarith) (by linarith)).mp hcon
          exact hmem (Set.mem_Ioo.mpr ⟨this.1, this.2.1⟩)
        rw [hfdef, Set.indicator_of_notMem hnotin, mul_zero]
      rw [setLIntegral_congr_fun measurableSet_Ioi hzero, lintegral_zero,
        Set.indicator_of_notMem hmem]
  -- (5) the outer (angular) integral
  rw [step12, step3, setLIntegral_congr_fun measurableSet_Ioo hinner,
    setLIntegral_indicator measurableSet_Ioo,
    Set.inter_eq_self_of_subset_left
      (Set.Ioo_subset_Ioo (by linarith) (by linarith))]
  -- the `∫⁻`/Bochner bridge, then H4-4
  have hnn : (0 : ℝ → ℝ) ≤ᵐ[volume.restrict (Set.Ioo 0 ψ)]
      fun φ => (-(1/4 : ℝ)) * Real.log ((Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with φ hφ
    obtain ⟨hφ0, hφψ⟩ := hφ
    have hcosφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have hcoslt : Real.cos ψ < Real.cos φ :=
      Real.cos_lt_cos_of_nonneg_of_le_pi hφ0.le (by linarith) hφψ
    have hu0 : 0 < (Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2 := by
      apply div_pos (by nlinarith) (by positivity)
    have hu1 : (Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2 ≤ 1 := by
      rw [div_le_one (by positivity)]
      nlinarith
    have hlog := Real.log_nonpos hu0.le hu1
    have hgoal : (0:ℝ) ≤ (-(1/4 : ℝ)) *
        Real.log ((Real.cos φ ^ 2 - Real.cos ψ ^ 2) / Real.cos φ ^ 2) := by nlinarith
    exact hgoal
  rw [← ofReal_integral_eq_lintegral_ofReal (integrableOn_orthoscheme hψ0 hψ) hnn,
    ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hψ0.le,
    integral_orthoscheme hψ0 hψ]

/-! ### 5. The chimney over one orthoscheme base

Composing with H4-2 gives the first statement in this chain relating a
THREE-dimensional hyperbolic volume to `Λ`. -/

end QOU.Archimedean.HyperbolicVolume
