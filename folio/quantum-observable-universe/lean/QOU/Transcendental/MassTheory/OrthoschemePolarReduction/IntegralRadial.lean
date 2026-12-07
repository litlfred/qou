import QOU.Transcendental.MassTheory.OrthoschemePolarReduction.IntervalIntegrableRadial

/-!
# `OrthoschemePolarReduction`, step 2 of 9: `integral_radial`

Split from `QOU.Transcendental.MassTheory.OrthoschemePolarReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemePolarReduction.lean`.

Archimedean step: T3 integral_radial
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **`∫₀^{r₀} r dr / (2(R² − r²)) = −¼ log((R² − r₀²)/R²)`** for `0 ≤ r₀ < R`.

The polar Jacobian `r` against the density `1/(2(R²−r²))` integrates to a log —
which is why the angular integrand of the orthoscheme is a `log`, and hence why
`Λ` (the primitive of `−log(2 sin)`) is the answer at all. -/
theorem integral_radial {R r₀ : ℝ} (hR : 0 < R) (h0 : 0 ≤ r₀) (hlt : r₀ < R) :
    ∫ r in (0:ℝ)..r₀, r / (2 * (R ^ 2 - r ^ 2))
      = -(1/4 : ℝ) * Real.log ((R ^ 2 - r₀ ^ 2) / R ^ 2) := by
  have hpos : ∀ r ∈ Set.uIcc (0:ℝ) r₀, 0 < R ^ 2 - r ^ 2 := by
    intro r hr
    rw [Set.uIcc_of_le h0] at hr
    obtain ⟨hr0, hrr⟩ := hr
    nlinarith
  -- the primitive
  have hderiv : ∀ r ∈ Set.uIcc (0:ℝ) r₀,
      HasDerivAt (fun s : ℝ => -(1/4 : ℝ) * Real.log (R ^ 2 - s ^ 2))
        (r / (2 * (R ^ 2 - r ^ 2))) r := by
    intro r hr
    have hne : R ^ 2 - r ^ 2 ≠ 0 := ne_of_gt (hpos r hr)
    have hbase : HasDerivAt (fun s : ℝ => R ^ 2 - s ^ 2) (-(2 * r)) r := by
      simpa using ((hasDerivAt_pow 2 r).const_sub (R ^ 2))
    have hlog := (hbase.log hne).const_mul (-(1/4 : ℝ))
    have hval : -(1/4 : ℝ) * (-(2 * r) / (R ^ 2 - r ^ 2)) = r / (2 * (R ^ 2 - r ^ 2)) := by
      field_simp
      ring
    rw [hval] at hlog
    exact hlog
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv
    (intervalIntegrable_radial hR h0 hlt)]
  have hR2 : (0:ℝ) < R ^ 2 := by positivity
  rw [Real.log_div (ne_of_gt (by nlinarith : (0:ℝ) < R ^ 2 - r₀ ^ 2)) (ne_of_gt hR2)]
  simp
  ring

/-! ### 2. The base triangle, and its polar description

The definition is Cartesian; the polar description is proved. -/

end QOU.Archimedean.HyperbolicVolume
