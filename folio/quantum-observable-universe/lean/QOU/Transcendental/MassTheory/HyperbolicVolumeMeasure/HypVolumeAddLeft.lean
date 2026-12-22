import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypDensityAddLeft
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 10 of 14: `hypVolume_add_left`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypVolume_add_left
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- **H2 (horizontal translation) — `hypVolume` is invariant under `p ↦ v + p`
whenever `v` has zero height.**

The `v 2 = 0` hypothesis is essential and not a technicality: a *vertical*
translation genuinely changes hyperbolic volume (it is not an isometry of `H³`),
so the density's dependence on `z` is exactly what must be protected here. -/
theorem hypVolume_add_left {v : Fin 3 → ℝ} (hv : v 2 = 0) {s : Set (Fin 3 → ℝ)}
    (hs : MeasurableSet s) :
    hypVolume ((fun p : Fin 3 → ℝ => v + p) ⁻¹' s) = hypVolume s := by
  have hT : Measurable (fun p : Fin 3 → ℝ => v + p) := measurable_const_add v
  have hmap : Measure.map (fun p : Fin 3 → ℝ => v + p) volume = volume :=
    (measurePreserving_add_left volume v).map_eq
  have key : ∫⁻ y in s, hypDensity y ∂(Measure.map (fun p : Fin 3 → ℝ => v + p) volume)
      = ∫⁻ x in (fun p : Fin 3 → ℝ => v + p) ⁻¹' s, hypDensity (v + x) ∂volume :=
    setLIntegral_map hs measurable_hypDensity hT
  rw [hmap] at key
  have hdens : ∫⁻ x in (fun p : Fin 3 → ℝ => v + p) ⁻¹' s, hypDensity (v + x) ∂volume
      = ∫⁻ x in (fun p : Fin 3 → ℝ => v + p) ⁻¹' s, hypDensity x ∂volume :=
    lintegral_congr fun x => hypDensity_add_left hv x
  rw [hdens] at key
  rw [hypVolume_apply (hs.preimage hT), hypVolume_apply hs]
  exact key.symm

/-! ### H4 step 1 — the vertical integral

The first step of Milnor's volume computation, and the one that makes the whole
approach work: integrating `dz/z³` up a vertical line CONVERGES, and collapses
the three-dimensional hyperbolic volume to a two-dimensional Euclidean integral
over the base.  See `qou-5gai` H4-1.

This is stated and proved here because it is self-contained -- it needs neither
the ideal-tetrahedron region (H3) nor Fubini.  Assembling it into
`Vol = ∫∫ dA / (2(R² - d²))` is H4-2, which does. -/


end QOU.Archimedean.HyperbolicVolume
