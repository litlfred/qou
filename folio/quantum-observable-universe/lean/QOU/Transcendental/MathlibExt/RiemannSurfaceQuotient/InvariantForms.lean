/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.BiholoEquiv
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsDescentForm
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.NotConst
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.PullbackInjective
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.PullbackMem

set_option autoImplicit false

/-!
# The holomorphic forms of a quotient surface are the invariant forms

Let a finite group `H` of biholomorphic maps act on a compact Riemann surface `X`, and let `q : X → Y` be a holomorphic map onto a
compact Riemann surface whose fibres are the orbits of `H`. The pullback along `q` is a linear bijection from the holomorphic forms of
`Y` to the holomorphic forms of `X` that `H` leaves invariant. So the space of invariant forms has the genus of `Y` as its dimension.
This is the formula of Chevalley and Weil for the trivial character. A map `q` with these properties exists for every `H`
(`riemann_hurwitz_quotient`).

Cited result: chevalley-weil1934 (the multiplicity of the trivial character in the holomorphic differentials)

Archimedean step: T3 `invariant_forms`
-/

open Filter Topology RiemannSurfaceQuotient MulAction

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace RiemannSurfaceField

theorem invariant_forms {X Y : CompactRiemannSurface} (H : Subgroup (biholo X.X)) [Finite H] {q : X.X → Y.X}
    (hq : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q) (hsurj : Function.Surjective q) (hfib : ∀ p p', q p = q p' ↔ p ∈ orbit H p') :
    ∃ L : holomorphicForms Y →ₗ[ℂ] holomorphicForms X, (∀ η, (L η).1 = pullback q η.1) ∧ Function.Injective L ∧
      (∀ ω, ω ∈ LinearMap.range L ↔ ∀ h ∈ H, pullback (h : Equiv.Perm X.X) ω.1 = ω.1) ∧
      Module.finrank ℂ (LinearMap.range L) = QOU.BringsSurface.ReyesCaroccaCorrected.genus Y := by
  -- the fibres are finite, so `q` is not constant near any point
  have hc : ∀ p, ¬ ∀ᶠ z in 𝓝 (chartAt ℂ p p), chartMap q p z = chartMap q p (chartAt ℂ p p) := fun p => by
    refine not_const hq (tendsto_nhdsWithin_iff.2 ⟨(hq p).continuousAt.tendsto.mono_left nhdsWithin_le_nhds, ?_⟩)
    have h1 : (orbit H p \ {p}).Finite := (Set.finite_range fun h : H => h • p).subset Set.diff_subset
    have h2 : (orbit H p \ {p})ᶜ ∈ 𝓝 p := h1.isClosed.isOpen_compl.mem_nhds fun h => h.2 rfl
    filter_upwards [nhdsWithin_le_nhds h2, self_mem_nhdsWithin] with x hx hxp h3
    exact hx ⟨(hfib x p).1 h3, hxp⟩
  let L : holomorphicForms Y →ₗ[ℂ] holomorphicForms X :=
    { toFun := fun η => ⟨pullback q η.1, pullback_mem hq η.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hinj : Function.Injective L := fun η η' h => by
    have h1 : pullback q η.1 = pullback q η'.1 := congrArg Subtype.val h
    have h2 : pullback q (η.1 - η'.1) = pullback q η.1 - pullback q η'.1 := rfl
    exact Subtype.ext (sub_eq_zero.1 (pullback_injective hq hsurj hc ((holomorphicForms Y).sub_mem η.2 η'.2) (by rw [h2, h1, sub_self])))
  refine ⟨L, fun _ => rfl, hinj, fun ω => ⟨?_, fun h => ?_⟩, LinearMap.finrank_range_of_inj hinj⟩
  · rintro ⟨η, rfl⟩ h hh
    have h1 : q ∘ (h : Equiv.Perm X.X) = q := funext fun p => (hfib _ _).2 ⟨⟨h, hh⟩, rfl⟩
    funext p
    have h2 : mfderiv 𝓘(ℂ) 𝓘(ℂ) (q ∘ (h : Equiv.Perm X.X)) p =
        (mfderiv 𝓘(ℂ) 𝓘(ℂ) q ((h : Equiv.Perm X.X) p)).comp (mfderiv 𝓘(ℂ) 𝓘(ℂ) (h : Equiv.Perm X.X) p) := mfderiv_comp p (hq _) (h.2.1 p)
    rw [h1] at h2
    let N : Y.X → ℂ →L[ℂ] ℂ := η.1
    let A : ℂ →L[ℂ] ℂ := mfderiv 𝓘(ℂ) 𝓘(ℂ) q ((h : Equiv.Perm X.X) p)
    let B : ℂ →L[ℂ] ℂ := mfderiv 𝓘(ℂ) 𝓘(ℂ) (h : Equiv.Perm X.X) p
    let D : ℂ →L[ℂ] ℂ := mfderiv 𝓘(ℂ) 𝓘(ℂ) q p
    have h3 : D = A.comp B := h2
    show ((N (q ((h : Equiv.Perm X.X) p))).comp A).comp B = (N (q p)).comp D
    rw [h3, show q ((h : Equiv.Perm X.X) p) = q p from congrFun h1 p]
    rfl
  · obtain ⟨η, h1, h2⟩ := exists_descent_form hq hsurj hc ω.2 fun p p' hpp => by
      obtain ⟨g, hg⟩ := (hfib p' p).1 hpp.symm
      exact ⟨g.1.1, g.1.2.1, funext fun x => (hfib _ _).2 ⟨g, rfl⟩, hg, h g.1 g.2⟩
    exact ⟨⟨η, h1⟩, Subtype.ext h2⟩

end RiemannSurfaceField
