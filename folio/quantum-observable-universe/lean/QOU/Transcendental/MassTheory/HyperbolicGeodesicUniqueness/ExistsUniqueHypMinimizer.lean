import QOU.Transcendental.MassTheory.HyperbolicGeodesicUniqueness.HypMinimizerUniquePointwise
import QOU.Transcendental.MassTheory.HyperbolicGeodesicUniqueness.VsegIsHypMinimizer

/-!
# Geodesics of `H³` exist and are unique

Existence comes from the vertical segment. A `dH`-isometry `Φ` moves the two
given points onto the z-axis, where `vseg` joins them minimally; the left
inverse `Ψ` of `Φ` is again a `dH`-isometry, and it carries that segment back to
a minimiser between the original points. Uniqueness is
`hyp_minimizer_unique_pointwise`.

Paths are functions on all of `ℝ`, so uniqueness is stated on `[0,1]`, where the
path is constrained.

Archimedean step: T3 exists_unique_hypMinimizer

  -- Ref: [thurston1978] Ch. 2 §2.4 (reduction to the vertical geodesic)
  -- Ref: [ratcliffe] §4.6 (geodesics of `H³`)
  -- Ref: [leitner2026] bean qou-r111 (existence and uniqueness)
-/

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric

/-- **Existence and uniqueness of geodesic segments in `H³`.** Any two points of
the upper half-space are joined by a constant-speed length-minimiser, and every
other such minimiser agrees with it on `[0,1]`. -/
theorem exists_unique_hypMinimizer {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH) :
    ∃ γ : ℝ → E, IsHypMinimizer γ x y ∧
      ∀ δ : ℝ → E, IsHypMinimizer δ x y → ∀ t ∈ Set.Icc (0 : ℝ) 1, δ t = γ t := by
  obtain ⟨Φ, Ψ, hΦ, hΨ, hLI, hΦx, hΦy⟩ := exists_normalization_isom hx hy
  have hv := vseg_isHypMinimizer (hΦx.2.2 : 0 < (Φ x) 2) (hΦy.2.2 : 0 < (Φ y) 2)
  rw [← zAxisPt_eq hΦx, ← zAxisPt_eq hΦy] at hv
  have hback : dH (Ψ (Φ x)) (Ψ (Φ y)) = dH (Φ x) (Φ y) := by
    rw [hLI x, hLI y, dH_eq_of_leftInverse hΦ hΨ hLI x y]
  have hγ := minimizer_comp hΨ hv hback
  rw [hLI x, hLI y] at hγ
  exact ⟨_, hγ, fun δ hδ t ht => hyp_minimizer_unique_pointwise hx hy hδ hγ ht⟩

end QOU.Archimedean
