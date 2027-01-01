import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# A family with a subsequence that does not tend to zero is not summable

The abstract step behind the divergence of a state sum whose terms do not tend to zero along a
sequence of colourings.

* `not_summable_of_subseq_ge`: if `c ≤ f (g n)` for all `n`, with `c > 0` and `g` injective, then
  `f` is not summable.
* `not_summable_of_subseq_tendsto`: if `f ∘ g` tends to `L ≠ 0` along an injective `g`, then `f` is
  not summable.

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

/-- If `f` is bounded below by `c > 0` along an injective sequence `g`, then `f` is not summable. -/
theorem not_summable_of_subseq_ge (hg : Function.Injective g) {c : ℝ} (hc : 0 < c)
    (h : ∀ n, c ≤ f (g n)) : ¬ Summable f := by
  intro hs
  have h0 : Tendsto (fun n => f (g n)) atTop (𝓝 0) := (hs.comp_injective hg).tendsto_atTop_zero
  have hev : ∀ᶠ n in atTop, f (g n) < c := h0.eventually (gt_mem_nhds hc)
  obtain ⟨n, hn⟩ := hev.exists
  exact absurd (h n) (not_le.mpr hn)

/-- The diagonal of a family on `ℕ × ℕ`: if `T (2 m, 2 m)` tends to `L ≠ 0`, then `T` is not
summable.  This is the shape in which the step is used for a two-colour state sum. -/
theorem not_summable_of_diagonal_tendsto {T : ℕ × ℕ → ℝ} {L : ℝ} (hL : L ≠ 0)
    (h : Tendsto (fun m : ℕ => T (2 * m, 2 * m)) atTop (𝓝 L)) : ¬ Summable T :=
  not_summable_of_subseq_tendsto (g := fun m : ℕ => (2 * m, 2 * m))
    (fun a b hab => by simpa using congrArg Prod.fst hab) hL h

end QOU.StateSum
