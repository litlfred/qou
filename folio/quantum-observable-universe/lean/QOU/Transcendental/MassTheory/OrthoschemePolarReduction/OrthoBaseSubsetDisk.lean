import QOU.Transcendental.MassTheory.OrthoschemePolarReduction.LintegralOrthoBase

/-!
# `OrthoschemePolarReduction`, step 8 of 9: `orthoBase_subset_disk`

Split from `QOU.Transcendental.MassTheory.OrthoschemePolarReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemePolarReduction.lean`.

Archimedean step: T3 orthoBase_subset_disk
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- The open base triangle lies strictly inside the disk.

Its third vertex `(R cos ψ, R sin ψ)` is ON the circle, but the triangle is open,
so no point of it is: `x² + y² < x²(1 + tan²ψ) = x²/cos²ψ < R²`.  This is the
pointwise disk hypothesis H4-2's corollary wants, so the a.e. form is not needed
for a single orthoscheme — it will be, for the closed triangle H4-5 assembles. -/
theorem orthoBase_subset_disk {R ψ : ℝ} (hR : 0 < R) (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    ∀ w ∈ orthoBase R ψ, w.1 ^ 2 + w.2 ^ 2 < R ^ 2 := by
  rintro w ⟨hx0, hxlt, hy0, hylt⟩
  have hπ : 0 < π := Real.pi_pos
  have hcosψ : 0 < Real.cos ψ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hψ⟩
  have hpyth := Real.sin_sq_add_cos_sq ψ
  have htan : Real.tan ψ = Real.sin ψ / Real.cos ψ := Real.tan_eq_sin_div_cos ψ
  rw [htan] at hylt
  -- `y < x sin ψ / cos ψ`, so `y cos ψ < x sin ψ`
  have hy' : w.2 * Real.cos ψ < w.1 * Real.sin ψ := by
    rw [show w.1 * (Real.sin ψ / Real.cos ψ) = w.1 * Real.sin ψ / Real.cos ψ by ring,
      lt_div_iff₀ hcosψ] at hylt
    exact hylt
  -- then `(x² + y²) cos²ψ < x² (cos²ψ + sin²ψ) = x² < (R cos ψ)²`
  have ha : 0 ≤ w.2 * Real.cos ψ := by positivity
  have hsq : (w.2 * Real.cos ψ) ^ 2 < (w.1 * Real.sin ψ) ^ 2 := by
    have h := mul_self_lt_mul_self ha hy'
    nlinarith [h]
  have hcos2 : 0 < Real.cos ψ ^ 2 := by positivity
  have hx2 : w.1 ^ 2 < R ^ 2 * Real.cos ψ ^ 2 := by nlinarith
  nlinarith [hsq, hx2, hpyth, hcos2]

end QOU.Archimedean.HyperbolicVolume
