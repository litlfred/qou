import QOU.Transcendental.MassTheory.HyperbolicNormalization.InvImageHorizCollapse

/-!
# `HyperbolicNormalization`, step 4 of 8: `exists_normalization_general_isom`

Split from `QOU.Transcendental.MassTheory.HyperbolicNormalization` so that each module carries one archimedean step.
The file's overview is in `HyperbolicNormalization.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_normalization_general_isom
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

set_option maxHeartbeats 800000 in
/-- **WALL-2 — general (distinct-horizontal) normalization, INVERTIBLE form
(DERIVED, sorry-free).**  Strengthens `exists_normalization_general` by also
producing a `dH`-isometry LEFT INVERSE `Ψ` of the normalising map `Φ`
(`Ψ = T₁⁻¹ ∘ T₂ ∘ T₃⁻¹`, using that the boundary inversion `T₂` is involutive).
`Ψ` witnesses that `Φ` is injective and preserves `dH` exactly
(`dH_eq_of_leftInverse`), which is what the WALL-5 minimiser-uniqueness reduction
needs. -/
theorem exists_normalization_general_isom {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH)
    (hne : 0 < (y 0 - x 0) ^ 2 + (y 1 - x 1) ^ 2) :
    ∃ (Φ Ψ : E → E), ∃ (_ : IsDHIsometry Φ) (_ : IsDHIsometry Ψ),
      Function.LeftInverse Ψ Φ ∧ Φ x ∈ zAxis ∧ Φ y ∈ zAxis := by
  have hapos : (0:ℝ) < x 2 := hx
  have hbpos : (0:ℝ) < y 2 := hy
  -- scalars
  set dsq := (y 0 - x 0) ^ 2 + (y 1 - x 1) ^ 2 with hdsq
  have hdsqpos : 0 < dsq := hne
  set d := Real.sqrt dsq with hddef
  have hdpos : 0 < d := Real.sqrt_pos.mpr hdsqpos
  have hdne : d ≠ 0 := ne_of_gt hdpos
  have hd2 : d ^ 2 = dsq := Real.sq_sqrt (le_of_lt hdsqpos)
  set c := (dsq + (y 2) ^ 2 - (x 2) ^ 2) / (2 * d) with hcdef
  have h2dc : 2 * d * c = dsq + (y 2) ^ 2 - (x 2) ^ 2 := by
    rw [hcdef]; field_simp
  set Rsq := c ^ 2 + (x 2) ^ 2 with hRsqdef
  have hRsqpos : 0 < Rsq := by
    have : 0 < (x 2) ^ 2 := pow_pos hapos 2
    have := sq_nonneg c; rw [hRsqdef]; linarith
  set R := Real.sqrt Rsq with hRdef
  have hRpos : 0 < R := Real.sqrt_pos.mpr hRsqpos
  have hR2 : R ^ 2 = Rsq := Real.sq_sqrt (le_of_lt hRsqpos)
  -- horizontal unit direction `u = w / d`
  set hw : E := (y - x) - zpt ((y - x) 2) with hhwdef
  have hhw0 : hw 0 = y 0 - x 0 := by
    rw [hhwdef, PiLp.sub_apply, zpt_coord0, sub_zero, PiLp.sub_apply]
  have hhw1 : hw 1 = y 1 - x 1 := by
    rw [hhwdef, PiLp.sub_apply, zpt_coord1, sub_zero, PiLp.sub_apply]
  have hhw2 : hw 2 = 0 := by
    rw [hhwdef, PiLp.sub_apply, zpt_height, PiLp.sub_apply, sub_self]
  set u : E := d⁻¹ • hw with hudef
  have hu0 : u 0 = (y 0 - x 0) / d := by
    rw [hudef, PiLp.smul_apply, smul_eq_mul, hhw0, div_eq_inv_mul]
  have hu1 : u 1 = (y 1 - x 1) / d := by
    rw [hudef, PiLp.smul_apply, smul_eq_mul, hhw1, div_eq_inv_mul]
  have hu2 : u 2 = 0 := by
    rw [hudef, PiLp.smul_apply, smul_eq_mul, hhw2, mul_zero]
  have hu01 : (u 0) ^ 2 + (u 1) ^ 2 = 1 := by
    rw [hu0, hu1, div_pow, div_pow, ← add_div, hd2]
    exact div_self (ne_of_gt hdsqpos)
  -- the images `A' = T1 x` and `B' = T1 y`, K, and the two translations
  set b1 : E := zpt (x 2) - x with hb1def
  have hb1h : b1 2 = 0 := zAxisShift_height x
  set K := (c - R) + (1:ℝ) ^ 2 / (2 * R) with hKdef
  set b3 : E := (-K) • u with hb3def
  have hb3h : b3 2 = 0 := by rw [hb3def, PiLp.smul_apply, smul_eq_mul, hu2, mul_zero]
  -- ξ 2 = 0 (inversion centre is on the boundary)
  have hξ2 : ((c - R) • u) 2 = 0 := by rw [PiLp.smul_apply, smul_eq_mul, hu2, mul_zero]
  -- `A' = T1 x = zpt x₂`
  have hAeq : x + b1 = zpt (x 2) := by rw [hb1def, add_sub_cancel]
  -- `B' = T1 y` coordinates
  have hBeq0 : (y + b1) 0 = y 0 - x 0 := by
    rw [hb1def, PiLp.add_apply, PiLp.sub_apply, zpt_coord0, zero_sub]; ring
  have hBeq1 : (y + b1) 1 = y 1 - x 1 := by
    rw [hb1def, PiLp.add_apply, PiLp.sub_apply, zpt_coord1, zero_sub]; ring
  have hBeq2 : (y + b1) 2 = y 2 := by
    rw [hb1def, PiLp.add_apply, PiLp.sub_apply, zpt_height]; ring
  -- collapse on A' (α = 0)
  have hAcirc : dist (zpt (x 2)) (c • u) ^ 2 = R ^ 2 := by
    rw [distSq_coords, zpt_coord0, zpt_coord1, zpt_height,
      show (c • u) 0 = c * u 0 from by rw [PiLp.smul_apply, smul_eq_mul],
      show (c • u) 1 = c * u 1 from by rw [PiLp.smul_apply, smul_eq_mul],
      show (c • u) 2 = 0 from by rw [PiLp.smul_apply, smul_eq_mul, hu2, mul_zero],
      hR2, hRsqdef]
    linear_combination c ^ 2 * hu01
  have hAne : zpt (x 2) ≠ (c - R) • u := by
    intro h; have : (zpt (x 2)) 2 = ((c - R) • u) 2 := by rw [h]
    rw [zpt_height, hξ2] at this; exact (ne_of_gt hapos) this
  have hAcol := invImage_horiz_collapse u hu2 hu01 c R 1 0 (x 2) hRpos one_pos
    (zpt (x 2)) (by rw [zpt_coord0]; ring) (by rw [zpt_coord1]; ring) (zpt_height _)
    hAcirc hAne
  -- collapse on B' (α = d)
  have hBcirc : dist (y + b1) (c • u) ^ 2 = R ^ 2 := by
    rw [distSq_coords, hBeq0, hBeq1, hBeq2,
      show (c • u) 0 = c * u 0 from by rw [PiLp.smul_apply, smul_eq_mul],
      show (c • u) 1 = c * u 1 from by rw [PiLp.smul_apply, smul_eq_mul],
      show (c • u) 2 = 0 from by rw [PiLp.smul_apply, smul_eq_mul, hu2, mul_zero],
      hR2, hRsqdef]
    have e0 : y 0 - x 0 = d * u 0 := by rw [hu0, mul_div_cancel₀ _ hdne]
    have e1 : y 1 - x 1 = d * u 1 := by rw [hu1, mul_div_cancel₀ _ hdne]
    rw [e0, e1]
    linear_combination (d - c) ^ 2 * hu01 + hd2 - h2dc
  have hBne : y + b1 ≠ (c - R) • u := by
    intro h; have : (y + b1) 2 = ((c - R) • u) 2 := by rw [h]
    rw [hBeq2, hξ2] at this; exact (ne_of_gt hbpos) this
  have hBcol := invImage_horiz_collapse u hu2 hu01 c R 1 d (y 2) hRpos one_pos
    (y + b1) (by rw [hBeq0, hu0]; field_simp) (by rw [hBeq1, hu1]; field_simp)
    hBeq2 hBcirc hBne
  -- assemble Φ = T3 ∘ T2 ∘ T1
  have hb30 : b3 0 = (-K) * u 0 := by rw [hb3def, PiLp.smul_apply, smul_eq_mul]
  have hb31 : b3 1 = (-K) * u 1 := by rw [hb3def, PiLp.smul_apply, smul_eq_mul]
  have hΦ : IsDHIsometry
      ((fun p => p + b3) ∘ (inversion ((c - R) • u) 1) ∘ (fun p => p + b1)) :=
    ((horizTranslationIsom hb3h).comp (boundaryInversionIsom hξ2 one_pos)).comp
      (horizTranslationIsom hb1h)
  -- the left inverse `Ψ = T₁⁻¹ ∘ T₂ ∘ T₃⁻¹`
  have hΨ : IsDHIsometry
      ((fun p => p + (-b1)) ∘ (inversion ((c - R) • u) 1) ∘ (fun p => p + (-b3))) :=
    ((horizTranslationIsom (horiz_neg hb1h)).comp (boundaryInversionIsom hξ2 one_pos)).comp
      (horizTranslationIsom (horiz_neg hb3h))
  have hLI : Function.LeftInverse
      ((fun p => p + (-b1)) ∘ (inversion ((c - R) • u) 1) ∘ (fun p => p + (-b3)))
      ((fun p => p + b3) ∘ (inversion ((c - R) • u) 1) ∘ (fun p => p + b1)) := by
    intro p
    simp only [Function.comp_apply, add_neg_cancel_right,
      inversion_involutive ((c - R) • u) (one_ne_zero) (p + b1)]
  refine ⟨_, _, hΦ, hΨ, hLI, ?_, ?_⟩
  · -- Φ x ∈ zAxis
    refine ⟨?_, ?_, hΦ.maps hx⟩
    · simp only [Function.comp_apply, hAeq, PiLp.add_apply, hAcol.1, hb30, hKdef]; ring
    · simp only [Function.comp_apply, hAeq, PiLp.add_apply, hAcol.2, hb31, hKdef]; ring
  · -- Φ y ∈ zAxis
    refine ⟨?_, ?_, hΦ.maps hy⟩
    · simp only [Function.comp_apply, PiLp.add_apply, hBcol.1, hb30, hKdef]; ring
    · simp only [Function.comp_apply, PiLp.add_apply, hBcol.2, hb31, hKdef]; ring

end QOU.Archimedean
