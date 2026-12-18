/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Local sheets of a fixed size give a global bijection

This is the covering theorem behind the global step of Poincaré's polyhedron theorem
(milestone P4). The same theorem is used twice: once for the developed cusp link (`X = ℂ`)
and once for the developed tetrahedra (`X = ℍ³`).

Let `p : E → X` be a local homeomorphism that is a separated map (two lifts that agree at one
point of a preconnected set agree on all of it). Fix, for every `x : X`, an open neighbourhood
`N x`, where `y ∈ N x ↔ x ∈ N y` and each `N x ∩ N y` is preconnected. Suppose every point
`e : E` has a continuous section through it over the whole of `N (p e)`. The size of `N`
does not depend on `e`; this is the completeness hypothesis.

Then:

* every `x` is evenly covered over `N x`. The sheets over `N x` are the sections through the
  points of the fibre, so `p` is a covering map;
* if `X` is simply connected and `E` is connected and nonempty, the identity of `X` lifts to
  a continuous inverse of `p`, so `p` is a bijection.

For a tiling, `E` is the developed space (tiles glued along the face pairings) and `p` is
the developing map. Bijectivity says that the developed tiles cover `X` and do not overlap.

Archimedean step: T3 bijective_of_uniform_sections

-- Ref: [ratcliffe] §8.5 (a local isometry from a complete space is a covering), §11.2;
-- [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology

/-- **Covering theorem.** A separated local homeomorphism `p : E → X` that has a continuous
section through every point, over the fixed neighbourhood `N (p e)`, is a covering map. Here
`N` is symmetric and `N x ∩ N y` is preconnected. If in addition `X` is simply connected and
`E` is connected, `p` is a bijection. -/
theorem bijective_of_uniform_sections {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
    [SimplyConnectedSpace X] [LocallyPathConnectedSpace X] [PreconnectedSpace E] [Nonempty E]
    {p : E → X} (hp : IsLocalHomeomorph p) (hsep : IsSeparatedMap p)
    (N : X → Set X) (hNo : ∀ x, IsOpen (N x)) (hNx : ∀ x, x ∈ N x)
    (hNsymm : ∀ x y, y ∈ N x → x ∈ N y) (hNconn : ∀ x y, IsPreconnected (N x ∩ N y))
    (hsec : ∀ e : E, ∃ s : X → E, ContinuousOn s (N (p e)) ∧ s (p e) = e ∧
      ∀ y ∈ N (p e), p (s y) = y) :
    Function.Bijective p := by
  choose s hs_cont hs_e hs_p using hsec
  have hpc : Continuous p := hp.continuous
  -- Two sections that agree at one point of `N (p e) ∩ N (p e')` agree on all of it.
  have agree : ∀ e e' : E, p e' ∈ N (p e) → s e (p e') = e' →
      ∀ y ∈ N (p e) ∩ N (p e'), s e y = s e' y := by
    intro e e' hmem hval
    refine hsep.eqOn_of_comp_eqOn hp.isLocallyInjective (hNconn _ _)
      ((hs_cont e).mono Set.inter_subset_left) ((hs_cont e').mono Set.inter_subset_right)
      (fun y hy => ?_) (a := p e') ⟨hmem, hNx _⟩ (by rw [hval, hs_e])
    simp only [Function.comp_apply]
    rw [hs_p e y hy.1, hs_p e' y hy.2]
  -- Over `N x`, the section through `e` (with `p e = x`) sends `p z` back to `z` exactly when
  -- `z` lies on that sheet; each point over `N x` lies on the sheet through `s z x`.
  have back : ∀ x : X, ∀ z : E, p z ∈ N x → s (s z x) (p z) = z := by
    intro x z hz
    have hx : x ∈ N (p z) := hNsymm _ _ hz
    have hpe : p (s z x) = x := hs_p z x hx
    have h := agree z (s z x) (by rw [hpe]; exact hx) (by rw [hpe])
      (p z) ⟨hNx _, by rw [hpe]; exact hz⟩
    rw [← h, hs_e]
  have fwd : ∀ x : X, ∀ e : E, p e = x → ∀ y ∈ N x, s (s e y) x = e := by
    intro x e he y hy
    have hy' : y ∈ N (p e) := he ▸ hy
    have hpy : p (s e y) = y := hs_p e y hy'
    have h := agree e (s e y) (by rw [hpy]; exact hy') (by rw [hpy])
      x ⟨he ▸ hNx _, by rw [hpy]; exact hNsymm _ _ hy⟩
    rw [← h, ← he, hs_e]
  -- The sheet through `e` is open.
  have sheet_open : ∀ e : E, IsOpen {z : E | p z ∈ N (p e) ∧ s e (p z) = z} := by
    intro e
    rw [isOpen_iff_forall_mem_open]
    rintro z ⟨hz, hze⟩
    obtain ⟨φ, hzφ, hφ⟩ := hp z
    have hV : IsOpen (p ⁻¹' N (p e) ∩ (s e ∘ p) ⁻¹' φ.source) :=
      ((hs_cont e).comp hpc.continuousOn (fun w hw => hw)).isOpen_inter_preimage
        (hpc.isOpen_preimage _ (hNo _)) φ.open_source
    refine ⟨φ.source ∩ (p ⁻¹' N (p e) ∩ (s e ∘ p) ⁻¹' φ.source), ?_,
      φ.open_source.inter hV, hzφ, hz, show s e (p z) ∈ φ.source by rw [hze]; exact hzφ⟩
    rintro w ⟨hwφ, hw, hsw⟩
    refine ⟨hw, φ.injOn hsw hwφ ?_⟩
    have h := hs_p e (p w) hw
    rw [hφ] at h ⊢
    exact h
  have cov : IsCoveringMap p := by
    intro x
    let F := p ⁻¹' {x}
    have hFx : ∀ e : F, N (p e.1) = N x := fun e => by rw [e.2]
    have hdisc : DiscreteTopology F := by
      rw [discreteTopology_iff_isOpen_singleton]
      intro e
      have he : p e.1 = x := e.2
      refine ⟨{z : E | p z ∈ N (p e.1) ∧ s e.1 (p z) = z}, sheet_open e.1, ?_⟩
      ext f
      simp only [Set.mem_preimage, Set.mem_setOf_eq, Set.mem_singleton_iff]
      have hf : p f.1 = x := f.2
      constructor
      · rintro ⟨-, hfe⟩
        apply Subtype.ext
        rw [← hfe, hf, ← he, hs_e]
      · rintro rfl
        exact ⟨hNx _, hs_e _⟩
    have hσ : ∀ z : p ⁻¹' N x, p (s z.1 x) = x := fun z => hs_p z.1 x (hNsymm _ _ z.2)
    have hinv : ∀ yi : N x × F, p (s yi.2.1 yi.1.1) ∈ N x := fun yi => by
      rw [hs_p _ _ (by rw [hFx]; exact yi.1.2)]
      exact yi.1.2
    let H : p ⁻¹' N x ≃ₜ N x × F :=
      { toFun := fun z => (⟨p z.1, z.2⟩, ⟨s z.1 x, hσ z⟩)
        invFun := fun yi => ⟨s yi.2.1 yi.1.1, hinv yi⟩
        left_inv := fun z => Subtype.ext (back x z.1 z.2)
        right_inv := fun yi => by
          have hy : yi.1.1 ∈ N (p yi.2.1) := by rw [hFx]; exact yi.1.2
          refine Prod.ext (Subtype.ext (hs_p _ _ hy)) (Subtype.ext ?_)
          exact fwd x yi.2.1 yi.2.2 yi.1.1 yi.1.2
        continuous_toFun := by
          refine Continuous.prodMk (by fun_prop) ?_
          rw [continuous_discrete_rng]
          intro e
          have he : p e.1 = x := e.2
          refine ⟨{z : E | p z ∈ N (p e.1) ∧ s e.1 (p z) = z}, sheet_open e.1, ?_⟩
          ext z
          simp only [Set.mem_preimage, Set.mem_setOf_eq, Set.mem_singleton_iff]
          constructor
          · rintro ⟨-, hze⟩
            apply Subtype.ext
            change s z.1 x = e.1
            have := fwd x e.1 he (p z.1) z.2
            rwa [hze] at this
          · intro hze
            have hze' : s z.1 x = e.1 := congrArg Subtype.val hze
            refine ⟨by rw [he]; exact z.2, ?_⟩
            rw [← hze']
            exact back x z.1 z.2
        continuous_invFun := by
          rw [continuous_prod_of_discrete_right]
          intro e
          refine Continuous.subtype_mk ?_ _
          exact (hs_cont e.1).comp_continuous continuous_subtype_val
            (fun y => by rw [hFx]; exact y.2) }
    exact ⟨hdisc, N x, hNx x, hNo x, hpc.isOpen_preimage _ (hNo x), H, fun z => rfl⟩
  -- The identity of `X` lifts through `p`; the lift is a two-sided inverse.
  obtain ⟨e₀⟩ := ‹Nonempty E›
  obtain ⟨F, ⟨hF0, hFp⟩, -⟩ :=
    cov.existsUnique_continuousMap_lifts (ContinuousMap.id X) (p e₀) e₀ rfl
  have hpF : ∀ x, p (F x) = x := fun x => congrFun hFp x
  have hFpE : F ∘ p = id :=
    cov.eq_of_comp_eq (F.continuous.comp hpc) continuous_id
      (by ext z; simp [hpF]) e₀ (by simp [hF0])
  refine ⟨fun a b hab => ?_, fun x => ⟨F x, hpF x⟩⟩
  have ha := congrFun hFpE a
  have hb := congrFun hFpE b
  simp only [Function.comp_apply, id] at ha hb
  rw [← ha, ← hb, hab]

end QOU.Archimedean.IdealPoincareGlobalStep
