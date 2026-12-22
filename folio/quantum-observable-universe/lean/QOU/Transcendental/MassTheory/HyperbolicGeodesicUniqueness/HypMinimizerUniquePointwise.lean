import QOU.Transcendental.MassTheory.HyperbolicGeodesicUniqueness
import QOU.Transcendental.MassTheory.HyperbolicNormalization
import QOU.Transcendental.MassTheory.HyperbolicNormalization.ExistsNormalization
import QOU.Transcendental.MassTheory.HyperbolicGeodesic
import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxisUniqueness

/-!
# `HyperbolicGeodesicUniqueness`, step 2 of 2: `hyp_minimizer_unique_pointwise`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicUniqueness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hyp_minimizer_unique_pointwise
-/


namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric
open scoped ENNReal


/-- **WALL-5 — geodesic uniqueness in `H³` (DERIVED, sorry-free).**  Between any two
points of `H³`, two constant-speed length-minimisers agree pointwise on `[0,1]`.
The reduction: normalise both endpoints onto the z-axis by an invertible
`dH`-isometry `Φ` (WALL-2), where the two images `Φ∘γ`, `Φ∘δ` are minimisers
between z-axis points, hence both equal the vertical segment (WALL-4); injectivity
of `Φ` then transfers the equality back.

This is exactly the content of the open `HypMinimizerUnique.unique` field. -/
theorem hyp_minimizer_unique_pointwise {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH)
    {γ δ : ℝ → E} (hγ : IsHypMinimizer γ x y) (hδ : IsHypMinimizer δ x y)
    {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) : γ t = δ t := by
  obtain ⟨Φ, Ψ, hΦ, hΨ, hLI, hΦx, hΦy⟩ := exists_normalization_isom hx hy
  have ha0 : 0 < (Φ x) 2 := hΦx.2.2
  have hb0 : 0 < (Φ y) 2 := hΦy.2.2
  have hΦxeq : Φ x = zpt ((Φ x) 2) := zAxisPt_eq hΦx
  have hΦyeq : Φ y = zpt ((Φ y) 2) := zAxisPt_eq hΦy
  -- `Φ` preserves `dH` exactly (it has a `dH`-isometry left inverse)
  have hdH : dH (Φ x) (Φ y) = dH x y := dH_eq_of_leftInverse hΦ hΨ hLI x y
  -- the two images are minimisers between the z-axis points `zpt a`, `zpt b`
  have hmγ : IsHypMinimizer (Φ ∘ γ) (zpt ((Φ x) 2)) (zpt ((Φ y) 2)) := by
    have hm := minimizer_comp hΦ hγ hdH; rwa [hΦxeq, hΦyeq] at hm
  have hmδ : IsHypMinimizer (Φ ∘ δ) (zpt ((Φ x) 2)) (zpt ((Φ y) 2)) := by
    have hm := minimizer_comp hΦ hδ hdH; rwa [hΦxeq, hΦyeq] at hm
  -- WALL-4: both equal the vertical segment, hence each other, at `t`
  have e1 := zaxis_minimizer_eq_vseg ha0 hb0 hmγ t ht
  have e2 := zaxis_minimizer_eq_vseg ha0 hb0 hmδ t ht
  have hΦeq : Φ (γ t) = Φ (δ t) := by
    have h : (Φ ∘ γ) t = (Φ ∘ δ) t := by rw [e1, e2]
    simpa only [Function.comp_apply] using h
  exact hLI.injective hΦeq

/-- **`HypMinimizerUnique` is DERIVABLE** — the derived witness of the T2
geodesic-uniqueness conjecture, assembled from WALL-2 (`exists_normalization_isom`)
and WALL-4 (`zaxis_minimizer_eq_vseg`) via `hyp_minimizer_unique_pointwise`.

Deliberately a `def`, NOT a global `instance`: it does not auto-activate the
`[HypMinimizerUnique]`-conditional theorems across the corpus.  Promotion to a
global `instance` is the owner's call after reviewing the two supporting walls.
`HyperbolicGeodesic` is left untouched (no fabricated instance there). -/
def hypMinimizerUnique_derived : HypMinimizerUnique where
  unique := fun _x hx _y hy _γ _δ hγ hδ _t ht =>
    hyp_minimizer_unique_pointwise hx hy hγ hδ ht


end QOU.Archimedean
