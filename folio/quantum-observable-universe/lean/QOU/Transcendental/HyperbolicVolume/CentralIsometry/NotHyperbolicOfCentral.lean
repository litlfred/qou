import QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfCentral

/-!
# Groups with a common commuting isometry: `not_hyperbolic_of_central`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `not_hyperbolic_of_central`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **A nontrivial centre of the fundamental group excludes finite volume.** Let `P : E → X` be a covering by a simply
connected space whose fibres are the orbits of a free action of a group `G`. If the centre of `G` is not
trivial, then `X` has no complete hyperbolic structure of finite volume. -/
theorem not_hyperbolic_of_central {G E X : Type*} [Group G] [TopologicalSpace E] [TopologicalSpace X] [MulAction G E]
    [ContinuousConstSMul G E] [SimplyConnectedSpace E] [LocallyPathConnectedSpace E] {P : E → X} (hP : IsCoveringMap P)
    (hPs : Function.Surjective P) (hfib : ∀ e e', P e = P e' ↔ ∃ g : G, g • e = e') (hfree : ∀ (g : G) (e : E), g • e = e → g = 1)
    {c : G} (hc : ∀ g, g * c = c * g) (hc1 : c ≠ 1) : ¬ IsHyperbolicOfFiniteVolume X := by
  rintro ⟨q, hq, F, hF, hFX, hv⟩
  obtain ⟨a, hac, ha1, ham, haq, hao, haf⟩ := MathlibExt.DeckGroup.exists_action hP hq.cov hPs hfib hfree
  obtain ⟨T, hTq, hTO⟩ := hq.exists_isometryEquiv (haq c pO).symm
  have hTa : ∀ y, T y = a c y := congrFun (hq.cov.eq_of_comp_eq T.continuous (hac c)
    (funext fun y => by change q (T y) = q (a c y); rw [hTq, haq]) pO hTO)
  refine hv.ne (hq.vol_eq_top_of_central T hTq (fun h1 => hc1 (haf c pO ?_)) (fun f hf => ?_) hF hFX)
  · rw [← hTa, h1]; rfl
  · obtain ⟨g, hg⟩ := hao pO (f pO) (hf pO).symm
    have hfa : ∀ y, f y = a g y := congrFun (hq.cov.eq_of_comp_eq f.continuous (hac g)
      (funext fun y => by change q (f y) = q (a g y); rw [hf, haq]) pO hg.symm)
    refine IsometryEquiv.ext fun y => ?_
    change f (T y) = T (f y)
    rw [hTa, hfa, hfa, hTa, ← ham, ← ham, hc]

end QOU.HyperbolicVolume
