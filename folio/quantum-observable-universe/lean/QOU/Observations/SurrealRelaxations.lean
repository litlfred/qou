import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic

/-!
# A size bounded by one is never invertible

If a size function scales by `|c|` and takes only values below `1`, then no element has an
invertible size (`not_isUnit_size_of_bounded`). Over an ordered field every nonzero size is
invertible, so a nonzero vector of infinitesimal size has a multiple of size `1`. This is the
observability axiom of `prop:infinitesimal-relaxations-collapse`, part 2.

Part 1, the Frobenius axiom, is `IsLocalRing.isUnit_one_add_of_range_le` in
`MathlibExt/LocalRingPerturbation.lean`.
-/

namespace QOU.Observations.SurrealRelaxations

/-- If `size (c • x) = |c| * size x` and every size is below `1`, no size is a unit. -/
theorem not_isUnit_size_of_bounded {K V : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [SMul K V] (size : V → K)
    (hs : ∀ (c : K) (x : V), size (c • x) = |c| * size x) (h0 : ∀ x, 0 ≤ size x)
    (hb : ∀ x, size x < 1) (x : V) : ¬ IsUnit (size x) := by
  rintro ⟨u, hu⟩
  have h := hb ((↑u⁻¹ : K) • x)
  have h1 : (↑u⁻¹ : K) * size x = 1 := by rw [← hu]; exact u.inv_mul
  rw [hs, ← abs_of_nonneg (h0 x), ← abs_mul, h1, abs_one] at h
  exact lt_irrefl _ h

end QOU.Observations.SurrealRelaxations
