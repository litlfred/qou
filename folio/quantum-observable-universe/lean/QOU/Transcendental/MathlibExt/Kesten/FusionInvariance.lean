import MathlibExt.CompactQuantum.FusionAmenable
import QOU.Transcendental.MathlibExt.Kesten.SpectrumOfCharacter

/-!
# Banica, Proposition 6.1: fusion rules, dimensions and amenability

The statement of the source for compact quantum groups over `ℂ`: amenable means that the counit is
bounded by the norm of the reduced C*-algebra. The proof is over an ordered commutative ring, in
`MathlibExt/CompactQuantum/FusionAmenable.lean`. Only the passage from the reduced C*-algebra to the
bound of the counit, `amenable_iff_mem_spectrum`, is analytic.

Archimedean step: T3 dim_le_and_amenable_iff_of_fusion

-- Ref: [banica1998-quantum-subfactors] Proposition 6.1.
-/

set_option autoImplicit false

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w u' v' w'

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {B : Type u'} [Ring B] [StarRing B] [Bialgebra ℂ B] [StarModule ℂ B]
variable {G : CompactQuantumGroup.{u, v, w} A} {H : CompactQuantumGroup.{u', v', w'} B}

/-- **Banica 1998, Proposition 6.1.** Let `f` be an isomorphism of the fusion semirings of `(A, u)`
and `(B, v)` that takes `u` to `v`, and let `A` be amenable. Then `dim f(r) ≥ dim r` for all `r`,
and the following are equivalent: `f` keeps all dimensions; `dim v = dim u`; `B` is amenable.

Cited result: arxiv-math-9804015v2#proposition:6.1 -/
theorem dim_le_and_amenable_iff_of_fusion (V : G.GNS) (W : H.GNS) (f : G.fusion ≃+* H.fusion)
    (hV : V.Amenable) {ι : Type w} [Fintype ι] [DecidableEq ι] {u : UnitaryCorep ℂ A ι}
    (hu : Generates u) {κ : Type w'} [Fintype κ] [DecidableEq κ] {v : UnitaryCorep ℂ B κ}
    (hv : Generates v)
    (h : (f ⟨u.character, G.character_mem u.toCorep⟩ : B) = v.character) :
    (∀ r : G.fusion, dim ℝ ℂ (r : A) ≤ dim ℝ ℂ (f r : B)) ∧
    ((∀ r : G.fusion, dim ℝ ℂ (f r : B) = dim ℝ ℂ (r : A)) ↔ Fintype.card κ = Fintype.card ι) ∧
    (Fintype.card κ = Fintype.card ι ↔ W.Amenable) := by
  obtain ⟨h1, h2, h3⟩ :=
    banica_proposition_6_1 f ((amenable_iff_mem_spectrum V hu).2.2.1 hV) hu hv h
  exact ⟨h1, h2, h3.trans (amenable_iff_mem_spectrum W hv).2.2.symm⟩

end MathlibExt.CompactQuantumGroup
