import QOU.Transcendental.MathlibExt.FreeQuotientCovering
import Mathlib.Topology.Separation.Hausdorff

/-!
# Free actions of finite groups move small neighbourhoods off themselves

Archimedean step: T3 `exists_disjoint_translates`
-/

set_option autoImplicit false

namespace MathlibExt.FreeQuotientSection

open Set Filter Topology

/-- A finite group that acts freely on a Hausdorff space moves some neighbourhood of each point off
itself. -/
theorem exists_disjoint_translates {G E : Type*} [Group G] [Finite G] [TopologicalSpace E]
    [T2Space E] [MulAction G E] [ContinuousConstSMul G E] (hfree : ∀ (g : G) (e : E), g • e = e → g = 1)
    (e : E) : ∃ U : Set E, IsOpen U ∧ e ∈ U ∧ ∀ (g : G) (u : E), u ∈ U → g • u ∈ U → g = 1 := by
  have h : ∀ g : G, ∃ U : Set E, IsOpen U ∧ e ∈ U ∧ ∀ u ∈ U, g • u ∈ U → g = 1 := by
    intro g
    by_cases hg : g = 1
    · exact ⟨univ, isOpen_univ, trivial, fun _ _ _ => hg⟩
    obtain ⟨V, W, hV, hW, heV, heW, hVW⟩ := t2_separation (fun h => hg (hfree g e h))
    refine ⟨W ∩ (fun x => g • x) ⁻¹' V, hW.inter (hV.preimage (continuous_const_smul g)),
      ⟨heW, heV⟩, fun u hu hgu => ?_⟩
    exact absurd hgu.1 (Set.disjoint_left.1 hVW hu.2)
  choose U hU heU hsep using h
  exact ⟨⋂ g, U g, isOpen_iInter_of_finite hU, mem_iInter.2 heU,
    fun g u hu hgu => hsep g u (mem_iInter.1 hu g) (mem_iInter.1 hgu g)⟩

end MathlibExt.FreeQuotientSection
