import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtPentagonSumOfReal

/-!
# `FiveTwoComplexPentagon`, step 7 of 43: `eq_zero_of_hasDerivAt_zero`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 eq_zero_of_hasDerivAt_zero
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
/-! ### Continuing the branch conditions

The branch conditions are the delicate input, and the reason is that they are
**not** identities — `log a₃ = log(1−x) − log(1−xy)` compares two sheets and
Route 45 measured the pentagon drifting when they disagree. But the *defect*

    d₃(w) = log a₃(w) − log(1−w) + log(1−wy)

is holomorphic wherever all three logarithms are, and its derivative vanishes
identically: `a₃′/a₃ + 1/(1−w) − y/(1−wy) = 0` as a rational function. So `d₃` is
locally constant, hence constant on any open connected region, hence `0`
throughout a region containing one point where it vanishes.

All five defects behave the same way, so the whole branch bookkeeping reduces to
**one** geometric question: is there an open connected set of `x` on which the
pentagon's arguments stay off both cuts and which reaches a base point? That is
the honest residue of Routes 45–46 — not bookkeeping any more, but a statement
about a region, and for the 5₂ saddle it is exactly where flattening can fail.

⚠ No such region is exhibited here for the 5₂ saddle values. What is proved is
the propagation principle and the base point. -/

/-- **The propagation principle.** A defect that is holomorphic with vanishing
derivative on an open connected set and vanishes somewhere on it vanishes
everywhere on it. This is what turns a branch condition checked at one point into
one that holds on a whole region. -/
theorem eq_zero_of_hasDerivAt_zero {f : ℂ → ℂ} {S : Set ℂ} (hS : IsOpen S)
    (hSc : IsPreconnected S) (hf : ∀ w ∈ S, HasDerivAt f 0 w)
    {x₀ x : ℂ} (hx₀ : x₀ ∈ S) (hx : x ∈ S) (h0 : f x₀ = 0) : f x = 0 := by
  have hd : DifferentiableOn ℂ f S := fun w hw => (hf w hw).differentiableAt.differentiableWithinAt
  have hz : Set.EqOn (deriv f) 0 S := fun w hw => (hf w hw).deriv
  rw [hS.is_const_of_deriv_eq_zero hSc hd hz hx hx₀, h0]

end QOU.QBeta.FiveTwoComplexPentagon
