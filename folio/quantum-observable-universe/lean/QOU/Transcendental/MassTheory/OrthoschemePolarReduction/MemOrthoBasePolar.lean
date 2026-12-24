import QOU.Transcendental.MassTheory.OrthoschemePolarReduction.MeasurableSetOrthoBase

/-!
# `OrthoschemePolarReduction`, step 5 of 9: `mem_orthoBase_polar`

Split from `QOU.Transcendental.MassTheory.OrthoschemePolarReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemePolarReduction.lean`.

Archimedean step: T3 mem_orthoBase_polar
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The polar description of the base triangle** — proved, not assumed.

For `r > 0` and `φ ∈ (−π, π)`, the point `(r cos φ, r sin φ)` lies in the
triangle exactly when `0 < φ < ψ` and `r < R cos ψ / cos φ`.  This is the step
that would have been smuggled in by defining the region in polar coordinates. -/
theorem mem_orthoBase_polar {R ψ r φ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2)
    (hr : 0 < r) (hφ₁ : -π < φ) (hφ₂ : φ < π) :
    ((r * Real.cos φ, r * Real.sin φ) ∈ orthoBase R ψ)
      ↔ (0 < φ ∧ φ < ψ ∧ r < R * Real.cos ψ / Real.cos φ) := by
  have hπ : 0 < π := Real.pi_pos
  have hcosψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  have hsinψ : 0 < Real.sin ψ := Real.sin_pos_of_pos_of_lt_pi hψ0 (by linarith)
  -- The angular comparison used in both directions:
  -- `sin x cos ψ < cos x sin ψ ↔ x < ψ`, from strict monotonicity of `sin` on
  -- `[-π/2, π/2]` applied to `sin (x - ψ)` against `sin 0`.  The hypothesis
  -- `0 ≤ x` is what keeps `x - ψ` inside that interval.
  have hangle : ∀ {x : ℝ}, 0 ≤ x → x ≤ π / 2 →
      (Real.sin x * Real.cos ψ < Real.cos x * Real.sin ψ ↔ x < ψ) := by
    intro x hx₁ hx₂
    have hmem₁ : x - ψ ∈ Set.Icc (-(π / 2)) (π / 2) := ⟨by linarith, by linarith⟩
    have hmem₀ : (0 : ℝ) ∈ Set.Icc (-(π / 2)) (π / 2) := ⟨by linarith, by linarith⟩
    have hsub : Real.sin (x - ψ) = Real.sin x * Real.cos ψ - Real.cos x * Real.sin ψ :=
      Real.sin_sub x ψ
    have hiff := Real.strictMonoOn_sin.lt_iff_lt hmem₁ hmem₀
    rw [hsub, Real.sin_zero] at hiff
    constructor
    · intro h; have := hiff.mp (by linarith); linarith
    · intro h; have := hiff.mpr (by linarith); linarith
  constructor
  · rintro ⟨hx0, hxlt, hy0, hylt⟩
    -- restate the four defining inequalities without the `Prod` projections
    have hx0' : 0 < r * Real.cos φ := hx0
    have hxlt' : r * Real.cos φ < R * Real.cos ψ := hxlt
    have hy0' : 0 < r * Real.sin φ := hy0
    have hylt' : r * Real.sin φ < r * Real.cos φ * Real.tan ψ := hylt
    -- `r cos φ > 0` and `r sin φ > 0` place `φ` in the open first quadrant
    have hcosφ : 0 < Real.cos φ := by nlinarith
    have hsinφ : 0 < Real.sin φ := by nlinarith
    have hφpos : 0 < φ := by
      by_contra hle
      push_neg at hle
      exact absurd (Real.sin_nonpos_of_nonpos_of_neg_pi_le hle (by linarith)) (by linarith)
    have hφhalf : φ < π / 2 := by
      by_contra hle
      push_neg at hle
      exact absurd (Real.cos_nonpos_of_pi_div_two_le_of_le hle (by linarith)) (by linarith)
    refine ⟨hφpos, ?_, ?_⟩
    · -- `y < x tan ψ` IS the angular comparison, once `cos ψ` is cleared
      rw [Real.tan_eq_sin_div_cos,
        show r * Real.cos φ * (Real.sin ψ / Real.cos ψ)
          = r * Real.cos φ * Real.sin ψ / Real.cos ψ by ring,
        lt_div_iff₀ hcosψ] at hylt'
      exact (hangle hφpos.le hφhalf.le).mp (by nlinarith)
    · rw [lt_div_iff₀ hcosφ]
      linarith
  · rintro ⟨hφpos, hφψ, hrlt⟩
    have hcosφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have hsinφ : 0 < Real.sin φ := Real.sin_pos_of_pos_of_lt_pi hφpos (by linarith)
    have hxlt : r * Real.cos φ < R * Real.cos ψ := by
      rw [lt_div_iff₀ hcosφ] at hrlt
      linarith
    have hcmp : Real.sin φ * Real.cos ψ < Real.cos φ * Real.sin ψ :=
      (hangle hφpos.le (by linarith)).mpr hφψ
    refine ⟨by positivity, hxlt, by positivity, ?_⟩
    show r * Real.sin φ < r * Real.cos φ * Real.tan ψ
    rw [Real.tan_eq_sin_div_cos,
      show r * Real.cos φ * (Real.sin ψ / Real.cos ψ)
        = r * Real.cos φ * Real.sin ψ / Real.cos ψ by ring,
      lt_div_iff₀ hcosψ]
    nlinarith

/-! ### 3. The radial mass in `ℝ≥0∞`

`hypVolume` integrates in `ℝ≥0∞`; the radial computation is Bochner.  This is the
same bridge H4-2 needed for the vertical fibre, now for the radial one — and, as
there, it is the integrand's honest integrability that licenses it. -/

end QOU.Archimedean.HyperbolicVolume
