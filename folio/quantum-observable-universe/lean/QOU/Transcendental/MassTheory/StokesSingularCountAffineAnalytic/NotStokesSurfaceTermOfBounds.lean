import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw
import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.AffineOverAffineNotSurfaceTerm
import QOU.MassTheory.StokesSingularCountAffine
import Mathlib.Tactic

/-!
# `StokesSingularCountAffineAnalytic`, step 1 of 2: `not_stokesSurfaceTerm_of_bounds`

Split from `QOU.Transcendental.MassTheory.StokesSingularCountAffineAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `StokesSingularCountAffineAnalytic.lean`.

Archimedean step: T3 not_stokesSurfaceTerm_of_bounds
-/

namespace QOU.Mass.StokesSingularCountAffine

open Filter QOU.Mass.HyperbolicSurfaceLaw

/-! ## A bounded-below boundary over a bounded-above bulk is not a surface term -/

/-- **The general criterion.** If the singular count is eventually at least an affine function with
positive slope, and the cell count is eventually positive and at most an affine function, then the
ratio does not tend to `0`, so the pair is not a `StokesSurfaceTerm`. -/
theorem not_stokesSurfaceTerm_of_bounds (cells sing : ℝ → ℝ) (αc βc αs βs : ℝ)
    (hαc : 0 < αc) (hαs : 0 < αs)
    (hsing : ∀ᶠ A in atTop, αs * A + βs ≤ sing A)
    (hcells : ∀ᶠ A in atTop, 0 < cells A ∧ cells A ≤ αc * A + βc) :
    ¬ StokesSurfaceTerm cells sing := by
  rintro ⟨-, h0⟩
  -- the comparison ratio tends to αs/αc > 0
  have hnum : Tendsto (fun A : ℝ => αs + βs / A) atTop (nhds (αs + 0)) :=
    tendsto_const_nhds.add (by
      have h := (tendsto_inv_atTop_zero.const_mul βs).congr fun A => (div_eq_mul_inv βs A).symm
      rwa [mul_zero] at h)
  have hden : Tendsto (fun A : ℝ => αc + βc / A) atTop (nhds (αc + 0)) :=
    tendsto_const_nhds.add (by
      have h := (tendsto_inv_atTop_zero.const_mul βc).congr fun A => (div_eq_mul_inv βc A).symm
      rwa [mul_zero] at h)
  have hlim : Tendsto (fun A : ℝ => (αs + βs / A) / (αc + βc / A)) atTop
      (nhds ((αs + 0) / (αc + 0))) := hnum.div hden (by simpa using hαc.ne')
  have hpos : (0 : ℝ) < (αs + 0) / (αc + 0) := by simp; positivity
  -- eventually the comparison ratio exceeds half its limit ...
  have hhalf : (0 : ℝ) < (αs + 0) / (αc + 0) / 2 := by positivity
  have hlt : (αs + 0) / (αc + 0) / 2 < (αs + 0) / (αc + 0) := by linarith
  have h1 := Filter.Tendsto.eventually_const_lt hlt hlim
  -- ... and the true ratio is eventually below that half (since it tends to 0)
  have h2 : ∀ᶠ A in atTop, sing A / cells A < (αs + 0) / (αc + 0) / 2 :=
    Filter.Tendsto.eventually_lt_const hhalf h0
  -- ... but the true ratio dominates the comparison ratio for large A
  have h3 : ∀ᶠ A in atTop, (αs + βs / A) / (αc + βc / A) ≤ sing A / cells A := by
    -- `αs·A + βs ≥ 0` holds only EVENTUALLY (for A ≥ −βs/αs); the first draft asked nlinarith to
    -- prove it for every A > 0, which is false. It gets its own eventual bound here.
    filter_upwards [hsing, hcells, eventually_gt_atTop (0 : ℝ), eventually_ge_atTop (-βs / αs)]
      with A hs ⟨hc0, hc1⟩ hA hA2
    have e1 : (αs + βs / A) / (αc + βc / A) = (αs * A + βs) / (αc * A + βc) := by
      field_simp
    rw [e1]
    have hden0 : 0 < αc * A + βc := lt_of_lt_of_le hc0 hc1
    rw [div_le_div_iff₀ hden0 hc0]
    have hs0 : 0 ≤ αs * A + βs := by
      have := (div_le_iff₀ hαs).mp hA2
      linarith
    nlinarith [mul_le_mul_of_nonneg_left hc1 hs0, mul_le_mul_of_nonneg_right hs hc0.le]
  obtain ⟨A, hA1, hA2, hA3⟩ := (h1.and (h2.and h3)).exists
  linarith

/-! ## The canonical closure -/

end QOU.Mass.StokesSingularCountAffine
