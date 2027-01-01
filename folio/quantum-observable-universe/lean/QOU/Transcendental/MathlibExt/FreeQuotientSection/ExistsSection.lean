import QOU.Transcendental.MathlibExt.FreeQuotientSection.ExistsDisjointTranslates
import Mathlib.Topology.Homotopy.Lifting

/-!
# Sections of free finite quotients

Archimedean step: T3 `exists_section`
-/

set_option autoImplicit false

namespace MathlibExt.FreeQuotientSection

open Set Filter Topology

/-- **A free finite quotient over a simply connected base has a section.** -/
theorem exists_section {G : Type*} {E B : Type*} [Group G] [Finite G] [TopologicalSpace E] [T2Space E]
    [MulAction G E] [ContinuousConstSMul G E] [TopologicalSpace B] [SimplyConnectedSpace B]
    [LocallyPathConnectedSpace B] (T : E → B) (hT : IsQuotientMap T)
    (hfib : ∀ a b, T a = T b ↔ ∃ g : G, g • b = a) (hfree : ∀ (g : G) (e : E), g • e = e → g = 1) :
    ∃ s : C(B, E), ∀ b, T (s b) = b := by
  let r := MulAction.orbitRel G E
  have hcov : IsCoveringMap (Quotient.mk r) :=
    MathlibExt.FreeQuotientCovering.isCoveringMap_quotient_of_disjoint (exists_disjoint_translates hfree)
  have hrel : ∀ a b, T a = T b ↔ Quotient.mk r a = Quotient.mk r b := fun a b =>
    (hfib a b).trans (Quotient.eq.trans (MulAction.orbitRel_apply.trans MulAction.mem_orbit_iff)).symm
  -- the inverse of the bijection from the orbit space to the base
  let f : B → Quotient r := fun b => Quotient.mk r (Function.surjInv hT.surjective b)
  have hf : ∀ e, f (T e) = Quotient.mk r e := fun e =>
    (hrel _ _).1 (Function.surjInv_eq hT.surjective (T e))
  have hfc : Continuous f := by
    rw [hT.continuous_iff]
    exact (continuous_quot_mk (r := r.r)).congr fun e => (hf e).symm
  obtain ⟨b₀⟩ := (inferInstance : Nonempty B)
  obtain ⟨F, ⟨-, hF⟩, -⟩ := hcov.existsUnique_continuousMap_lifts ⟨f, hfc⟩ b₀
    (Function.surjInv hT.surjective b₀) rfl
  refine ⟨F, fun b => ?_⟩
  have h1 : Quotient.mk r (F b) = f b := congrFun hF b
  exact ((hrel _ _).2 h1).trans (Function.surjInv_eq hT.surjective b)

end MathlibExt.FreeQuotientSection
