import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.Defs

/-!
# The linking integrals on the 3-sphere: `countable_level`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `countable_level`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

/-- A curve takes a given value with a nonzero velocity only at countably many times. -/
lemma countable_level (x : ℝ → E4) (e : E4) : {s | x s = e ∧ HasDerivAt x (deriv x s) s ∧ deriv x s ≠ 0}.Countable := by
  have h0 := countable_setOf_isolated_right_within (s := {s | x s = e})
  refine h0.mono fun s hs => ?_
  refine ⟨hs.1, ?_⟩
  have h1 : ∀ᶠ z in 𝓝[≠] s, x z ≠ e := hs.2.1.eventually_ne hs.2.2
  rw [← Filter.empty_mem_iff_bot]
  have h2 : {s | x s = e} ∩ Ioi s ⊆ {s}ᶜ := fun z hz => (ne_of_gt hz.2 : z ≠ s)
  filter_upwards [nhdsWithin_mono s h2 h1, self_mem_nhdsWithin] with z hz hz'
  exact hz hz'.1

end QOU.FluidDynamics.S3
