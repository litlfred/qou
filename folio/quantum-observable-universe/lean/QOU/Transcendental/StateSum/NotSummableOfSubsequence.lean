import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# A family with a subsequence that does not tend to zero is not summable

The abstract step behind the divergence of a state sum whose terms do not tend to zero along a
sequence of colourings.

* `not_summable_of_subseq_tendsto`: if `f ∘ g` tends to `L ≠ 0` along an injective `g`, then `f` is
  not summable.  This is the one analytic statement of the module.

For a family `T` on `ℕ × ℕ` whose diagonal values `T (2 m, 2 m)` tend to `L ≠ 0`, apply it with
`g m = (2 m, 2 m)`, which is injective.  A family bounded below by `c > 0` along `g` is covered by
the same argument (a summable family tends to `0` along every injective sequence).

Summability in `ℝ` is unconditional, so no sign hypothesis on `f` is needed.  For a family of
non-negative terms this says that the partial sums over any exhaustion are unbounded.
-/

set_option autoImplicit false

namespace QOU.StateSum

open Filter Topology

variable {ι : Type*} {f : ι → ℝ} {g : ℕ → ι}

/-- If `f ∘ g` tends to a non-zero limit along an injective sequence `g`, then `f` is not summable. -/
theorem not_summable_of_subseq_tendsto (hg : Function.Injective g) {L : ℝ} (hL : L ≠ 0)
    (h : Tendsto (fun n => f (g n)) atTop (𝓝 L)) : ¬ Summable f := by
  intro hs
  have h0 : Tendsto (fun n => f (g n)) atTop (𝓝 0) := (hs.comp_injective hg).tendsto_atTop_zero
  exact hL (tendsto_nhds_unique h h0)

end QOU.StateSum
