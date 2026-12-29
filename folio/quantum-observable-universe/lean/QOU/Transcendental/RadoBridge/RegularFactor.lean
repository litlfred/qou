import QOU.Transcendental.RadoBridge.RegularInclusionOpen

/-!
# A map that misses the branch points factors through the regular quotient

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).
The quotient of the regular locus is an open subset of `M / G` whose points are exactly the
non-branch points (`isOpenEmbedding_regularInclusion`, `range_regularInclusion`), so a
continuous map into `M / G` that misses the branch points is a continuous map into it.

Archimedean step: T3 MathlibExt.SingularSet.exists_lift_regularInclusion

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.SingularSet

open Set

variable (G M : Type*) [Group G] [MulAction G M] [TopologicalSpace M]

/-- **A map that misses the branch points factors through the regular quotient.** -/
theorem exists_lift_regularInclusion [ContinuousConstSMul G M] (hS : IsClosed (singularSet G M))
    {A : Type*} [TopologicalSpace A] (f : C(A, Quotient (MulAction.orbitRel G M)))
    (hf : ∀ a, f a ∉ branchSet G M) :
    letI := regularAction G M
    ∃ f' : C(A, Quotient (MulAction.orbitRel G ↥(singularSet G M)ᶜ)),
      regularInclusion G M ∘ f' = f := by
  letI := regularAction G M
  have hι := isOpenEmbedding_regularInclusion G M hS
  have hmem : ∀ a, f a ∈ range (regularInclusion G M) := fun a => by
    rw [range_regularInclusion]; exact hf a
  let e := Equiv.ofInjective _ hι.injective
  let g : A → _ := fun a => e.symm ⟨f a, hmem a⟩
  have hg : regularInclusion G M ∘ g = f := by
    funext a; exact congrArg Subtype.val (e.apply_symm_apply ⟨f a, hmem a⟩)
  exact ⟨⟨g, hι.isEmbedding.continuous_iff.2 (hg ▸ f.continuous)⟩, hg⟩

end MathlibExt.SingularSet
