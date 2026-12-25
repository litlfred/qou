import QOU.Transcendental.MathlibExt.QuotientCovering

/-!
# The quotient by a free action of a finite group is a covering

Let a finite group `G` act freely and continuously on a Hausdorff space `E`. Then the orbit map
`E → E / G` is a covering map (`isCoveringMap_quotient_of_free`).

Given `e`, the points `g • e` for `g ≠ 1` differ from `e`, so a Hausdorff separation of `e` from
each of them, intersected over the finitely many `g`, gives an open `U ∋ e` with `g • U` disjoint
from `U` for every `g ≠ 1`. The orbit map is injective on `U`, continuous and open, so it maps `U`
homeomorphically onto the open set `π(U)`, and `π⁻¹(π(U))` is the disjoint union of the
translates `g • U`. Sending `z` to `(π z, g)`, where `g` is the one element with `g⁻¹ • z ∈ U`,
is then a homeomorphism `π⁻¹(π(U)) ≃ π(U) × G` over `π(U)`.

Archimedean step: T3 isCoveringMap_quotient_of_free
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FreeQuotientCovering

open Set

universe u v

/-- **The orbit map of a free action of a finite group on a Hausdorff space is a covering.** -/
theorem isCoveringMap_quotient_of_free {G : Type v} {E : Type u} [Group G] [Finite G]
    [TopologicalSpace E] [T2Space E] [MulAction G E] [ContinuousConstSMul G E]
    (hfree : ∀ (g : G) (x : E), g • x = x → g = 1) :
    IsCoveringMap (Quotient.mk (MulAction.orbitRel G E)) := by
  refine isCoveringMap_quotient_of_disjoint fun e => ?_
  -- an open `U ∋ e` disjoint from its nontrivial translates
  have sep : ∀ g : G, ∃ V W : Set E, IsOpen V ∧ IsOpen W ∧ e ∈ V ∧ g • e ∈ W ∧
      (g ≠ 1 → Disjoint V W) := by
    intro g
    by_cases hg : g = 1
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, fun h => (h hg).elim⟩
    · have hne : e ≠ g • e := fun h => hg (hfree g e h.symm)
      obtain ⟨V, W, hV, hW, heV, hgW, hd⟩ := t2_separation hne
      exact ⟨V, W, hV, hW, heV, hgW, fun _ => hd⟩
  choose V W hV hW heV hgW hd using sep
  set U : Set E := ⋂ g, V g ∩ (fun y => g • y) ⁻¹' W g with hUdef
  have hU : IsOpen U :=
    isOpen_iInter_of_finite fun g => (hV g).inter ((hW g).preimage (continuous_const_smul g))
  have heU : e ∈ U := mem_iInter.2 fun g => ⟨heV g, hgW g⟩
  have hdisj : ∀ (g : G) (u : E), u ∈ U → g • u ∈ U → g = 1 := by
    intro g u hu hgu
    by_contra hg
    exact Set.disjoint_left.1 (hd g hg) (mem_iInter.1 hgu g).1 (mem_iInter.1 hu g).2
  exact ⟨U, hU, heU, hdisj⟩

end MathlibExt.FreeQuotientCovering
