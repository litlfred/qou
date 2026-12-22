import Mathlib.Tactic

/-!
# Weighting contact cells cannot leave the hull of the per-type fractions (bean `qou-8d6i`, lead 2)

Audit `docs/audits/2026-12-19-weighted-surface-fraction.md`; probe
`computations/probes/weighted_surface_fraction/`. A surface fraction compares present cell incidences `P k`
with possible ones `T k`, for cell types `k` (contact, triangle, tetrahedron). Give every cell of type `k`
the weight `w k ≥ 0` (for example a `q`-dimension). Stated without division, over an ordered commutative
ring:

* `weighted_eq_of_uniform` (one type): if `P * T' = P' * T`, the weighted pair `(w P, w T)` stands in the
  same proportion. A uniform weight, `q`-dimension or not, cancels from a single-type fraction.
* `weighted_ge_of_each_ge` / `weighted_le_of_each_le` (several types): if every type satisfies
  `a * T k ≤ P k` (resp. `P k ≤ b * T k`), so does the weighted total. The weighted fraction is a mediant
  and never leaves the interval spanned by the per-type fractions, whatever the weights.

No measured value enters; these are statements about weighted sums.
-/

namespace QOU.Nuclear.WeightedSurfaceFraction

variable {R : Type*}

/-- A uniform weight leaves a single-type proportion unchanged: `P : T = P' : T'` gives
`w P : w T = P' : T'`. -/
theorem weighted_eq_of_uniform [CommRing R] (w P T P' T' : R) (h : P * T' = P' * T) :
    (w * P) * T' = P' * (w * T) := by
  linear_combination w * h

/-- Lower mediant bound: if every cell type has fraction at least `a` (`a * T k ≤ P k`) and the weights
are nonnegative, the weighted totals keep the bound. -/
theorem weighted_ge_of_each_ge [CommRing R] [PartialOrder R] [IsOrderedRing R] {ι : Type*} (s : Finset ι)
    (w P T : ι → R) (a : R) (hw : ∀ k ∈ s, 0 ≤ w k) (h : ∀ k ∈ s, a * T k ≤ P k) :
    a * ∑ k ∈ s, w k * T k ≤ ∑ k ∈ s, w k * P k := by
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun k hk => ?_
  have := mul_le_mul_of_nonneg_left (h k hk) (hw k hk)
  calc a * (w k * T k) = w k * (a * T k) := by ring
    _ ≤ w k * P k := this

/-- Upper mediant bound: if every cell type has fraction at most `b` (`P k ≤ b * T k`), so do the
weighted totals. -/
theorem weighted_le_of_each_le [CommRing R] [PartialOrder R] [IsOrderedRing R] {ι : Type*} (s : Finset ι)
    (w P T : ι → R) (b : R) (hw : ∀ k ∈ s, 0 ≤ w k) (h : ∀ k ∈ s, P k ≤ b * T k) :
    ∑ k ∈ s, w k * P k ≤ b * ∑ k ∈ s, w k * T k := by
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun k hk => ?_
  have := mul_le_mul_of_nonneg_left (h k hk) (hw k hk)
  calc w k * P k ≤ w k * (b * T k) := this
    _ = b * (w k * T k) := by ring

end QOU.Nuclear.WeightedSurfaceFraction
