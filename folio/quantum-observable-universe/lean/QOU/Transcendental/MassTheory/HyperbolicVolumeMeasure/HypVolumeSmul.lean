import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypDensitySmul
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 8 of 14: `hypVolume_smul`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypVolume_smul
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- **H2 (dilation) — `hypVolume` is invariant under `p ↦ r • p` for `r > 0`.**

The `λ³` from Lebesgue and the `1/λ³` from the density cancel. Proved by
transporting the integral along `Measure.map_addHaar_smul`, which is available
only because the carrier is `Fin 3 → ℝ`. -/
theorem hypVolume_smul {r : ℝ} (hr : 0 < r) {s : Set (Fin 3 → ℝ)}
    (hs : MeasurableSet s) : hypVolume (r • s) = hypVolume s := by
  have hr0 : r ≠ 0 := ne_of_gt hr
  have hD : Measurable (fun p : Fin 3 → ℝ => r • p) := measurable_id.const_smul r
  have hrs : MeasurableSet (r • s) := by
    rw [show r • s = (fun p : Fin 3 → ℝ => r⁻¹ • p) ⁻¹' s by
      ext p
      simp only [Set.mem_smul_set, Set.mem_preimage]
      constructor
      · rintro ⟨y, hy, rfl⟩; rwa [inv_smul_smul₀ hr0]
      · exact fun h => ⟨r⁻¹ • p, h, by rw [smul_inv_smul₀ hr0]⟩]
    exact hs.preimage (measurable_id.const_smul r⁻¹)
  -- the constant Lebesgue contributes under scaling
  set c : ENNReal := ENNReal.ofReal |((r : ℝ) ^ Module.finrank ℝ (Fin 3 → ℝ))⁻¹| with hc
  have hmap : Measure.map (fun p : Fin 3 → ℝ => r • p) volume = c • volume :=
    Measure.map_addHaar_smul volume hr0
  -- transport the integral along the map
  have key : ∫⁻ y in r • s, hypDensity y ∂(Measure.map (fun p : Fin 3 → ℝ => r • p) volume)
      = ∫⁻ x in (fun p : Fin 3 → ℝ => r • p) ⁻¹' (r • s), hypDensity (r • x) ∂volume :=
    setLIntegral_map hrs measurable_hypDensity hD
  have hpre : (fun p : Fin 3 → ℝ => r • p) ⁻¹' (r • s) = s := by
    ext p
    simp only [Set.mem_preimage, Set.mem_smul_set]
    constructor
    · rintro ⟨q, hq, hqe⟩
      rwa [smul_right_injective _ hr0 hqe] at hq
    · exact fun hp => ⟨p, hp, rfl⟩
  rw [hpre, hmap] at key
  -- left side: pull the constant out of the scaled measure
  rw [Measure.restrict_smul, lintegral_smul_measure] at key
  -- right side: pull the constant out of the density
  have hrhs : ∫⁻ x in s, hypDensity (r • x) ∂volume
      = ENNReal.ofReal (1 / r ^ 3) * ∫⁻ x in s, hypDensity x ∂volume := by
    rw [← lintegral_const_mul _ measurable_hypDensity]
    exact lintegral_congr fun x => hypDensity_smul hr x
  rw [hrhs] at key
  -- the two constants are equal, and finite-nonzero, so they cancel
  have hceq : c = ENNReal.ofReal (1 / r ^ 3) := by
    rw [hc]
    congr 1
    rw [show Module.finrank ℝ (Fin 3 → ℝ) = 3 by simp, abs_of_pos (by positivity)]
    field_simp
  rw [hceq, smul_eq_mul] at key
  have hne : ENNReal.ofReal (1 / r ^ 3) ≠ 0 := by
    simp [ENNReal.ofReal_eq_zero]; positivity
  have htop : ENNReal.ofReal (1 / r ^ 3) ≠ ⊤ := ENNReal.ofReal_ne_top
  rw [hypVolume_apply hrs, hypVolume_apply hs]
  exact (ENNReal.mul_right_inj hne htop).mp key

/-! ### H2 — horizontal translation invariance

The other generator of the boundary's similarity group, and the easier one: a
translation `(x,y,z) ↦ (x+a, y+b, z)` leaves `z` alone, so the density does not
see it at all, and Lebesgue is translation-invariant.  Note this is `H³`'s
horizontal translation only -- moving the whole picture VERTICALLY is not an
isometry and is not claimed. -/


end QOU.Archimedean.HyperbolicVolume
