/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrdPull

set_option autoImplicit false

/-!
# Biholomorphic maps and automorphisms of the field

`biholo_equiv`: for a projective curve `X`, the group of biholomorphic maps is the group of automorphisms of the field of meromorphic
functions.

*Proof.* An isomorphism `e` of the fields moves the valuations, so it gives a bijection `φ` of the points (`exists_point_map`). The
map `φ` is continuous (`continuousAt_of_ord`): along an ultrafilter that converges to `p`, the points `φ x` converge to some `y`, and the
values of the quotients of coordinates, which are continuous near `p`, show that `y` and `φ p` have the same coordinates. Then `φ` is
holomorphic (`mdifferentiable_of_ord`), because a local coordinate at `φ p` composed with `φ` is the value of a meromorphic
function. ∎

Archimedean step: T3 `biholo_equiv`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section aut

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **The group of biholomorphic maps of `X` to itself.** -/
def biholo : Subgroup (Equiv.Perm X) where
  carrier := {φ | MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ ∧ MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm}
  one_mem' := ⟨mdifferentiable_id, mdifferentiable_id⟩
  mul_mem' ha hb := ⟨ha.1.comp hb.1, hb.2.comp ha.2⟩
  inv_mem' ha := ⟨ha.2, ha.1⟩

variable {X}

/-- A biholomorphic map as a homeomorphism. -/
def biholoHomeo (φ : biholo X) : X ≃ₜ X := ⟨φ.1, φ.2.1.continuous, φ.2.2.continuous⟩

variable [T1Space X] [ConnectedSpace X] [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X] {m : ℕ} {F : X → X → Fin m → ℂ}

/-- **The automorphisms of the curve are the automorphisms of its function field:** `φ` corresponds to `f ↦ f ∘ φ⁻¹`. The point
`φ p` corresponds to the order `ord_p` moved by the automorphism of the field. -/
theorem biholo_equiv (hF : IsEmbedding F) : ∃ Ψ : biholo X ≃* (MeroFun X ≃ₐ[ℂ] MeroFun X),
    (∀ φ f, Ψ φ f = MeroFun.pull (biholoHomeo φ).symm φ.2.2 f) ∧
      ∀ φ p f, MeroFun.ordAt (φ • p) (Ψ φ f) = MeroFun.ordAt p f := by
  let T : biholo X → (MeroFun X ≃ₐ[ℂ] MeroFun X) := fun φ => MeroFun.pullEquiv (biholoHomeo φ).symm φ.2.2 φ.2.1
  have hT : ∀ (φ : biholo X) p f, MeroFun.ordAt (φ • p) (T φ f) = MeroFun.ordAt p f := fun φ p f => by
    refine (ord_pull hF hF (biholoHomeo φ).symm φ.2.2 φ.2.1 (φ • p) f).trans ?_
    exact congrArg (fun q => MeroFun.ordAt q f) (φ.1.symm_apply_apply p)
  have hinj := hF.field_and_points.2.1
  let T' : biholo X →* (MeroFun X ≃ₐ[ℂ] MeroFun X) :=
    { toFun := T
      map_one' := AlgEquiv.ext fun g => by
        obtain ⟨f, hf, rfl⟩ := g.exists_ofMap
        rfl
      map_mul' := fun a b => AlgEquiv.ext fun g => by
        obtain ⟨f, hf, rfl⟩ := g.exists_ofMap
        rfl }
  refine ⟨MulEquiv.ofBijective T' ⟨fun a b hab => ?_, fun σ => ?_⟩, fun _ _ => rfl, hT⟩
  · refine Subtype.ext (Equiv.ext fun p => hinj (funext fun f => ?_))
    have h1 := hT a p ((T a).symm f)
    have h2 := hT b p ((T a).symm f)
    rw [show T b = T a from hab.symm] at h2
    rw [AlgEquiv.apply_symm_apply] at h1 h2
    exact h1.trans h2.symm
  · obtain ⟨φ, d1, d2, hφ⟩ := exists_biholo hF hF σ.symm
    refine ⟨⟨φ.toEquiv, d1, d2⟩, AlgEquiv.ext fun f => ?_⟩
    refine eq_of_hasValue fun q c hc => ?_
    have h1 := (hasValue_pull φ.symm d2).1 hc
    have h2 := (hasValue_map (e := (σ.symm : MeroFun X →ₐ[ℂ] MeroFun X)) hφ (f := σ f) (c := c) (p := φ.symm q)).1 (by
      change HasValue _ (σ.symm (σ f)) c
      rw [σ.symm_apply_apply]
      exact h1)
    rwa [φ.apply_symm_apply] at h2

end aut

end RiemannSurfaceField
