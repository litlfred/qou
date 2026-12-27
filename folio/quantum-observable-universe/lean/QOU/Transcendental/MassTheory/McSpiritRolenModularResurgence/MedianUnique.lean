import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianUnique.IsBorelLaplaceSumUnique

/-!
# Borel–Laplace sums, median resummation, modular resurgent series: concrete definitions

The definitions of McSpirit–Rolen §2.1 and Fantini–Rella (arXiv:2404.11550v3), Defs. 2.5, 2.7, 3.1
and 3.2, with the continued Borel transform given explicitly.

* `IsBorelLaplaceSum φ θ z s`: the Borel transform of `φ` continues analytically along the ray
  `arg u = θ`, and `s = z⁻¹ ∫ e^{-u/z} B(u) du` along that ray.
* `IsMedianSum φ θ z v`: `v` is the mean of the lateral sums, which do not depend on the direction
  close to `θ` on each side.
* `IsModularResurgent φ`: Gevrey-1; for some shift `κ` the Borel transform continues to the plane
  with a tower of simple poles at `A m`, `m ≠ 0`; the Stokes constants are the coefficients of two
  Dirichlet series with a meromorphic continuation. The Euler product, which Fantini–Rella's word
  "`L`-function" also asks for, is **not** required (owner ruling 2026-12-24, erratum (f) of
  `McSpiritRolenModularResurgence`).

`IsBorelLaplaceSum.unique` and `IsMedianSum.unique` show that the sums are values, not choices.

Archimedean step: T2 IsMedianSum.unique
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set
open scoped Real

/-- The median sum is unique. -/
theorem IsMedianSum.unique {φ : PowerSeries ℂ} {θ : ℝ} {z v v' : ℂ} (h : IsMedianSum φ θ z v)
    (h' : IsMedianSum φ θ z v') : v = v' := by
  obtain ⟨sp, sm, h1, h2, rfl⟩ := h
  obtain ⟨sp', sm', h1', h2', rfl⟩ := h'
  obtain ⟨_, e1, e1'⟩ := (h1.and h1').exists
  obtain ⟨_, e2, e2'⟩ := (h2.and h2').exists
  rw [e1.unique e1', e2.unique e2']

end QOU.MassTheory.McSpiritRolenModularResurgence
