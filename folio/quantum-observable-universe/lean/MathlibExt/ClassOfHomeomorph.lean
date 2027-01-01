/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.FundamentalClass
import MathlibExt.LimitSection

/-!
# Two generators of the local homology differ by a unit

Let `e : X' ≃ₜ X` be a homeomorphism, `u'` a cycle that generates the local homology of `X'` at `x'`, and `u` a cycle that
generates that of `X` at `e x'`. Then the class of `u` is a unit times that of the image of `u'`, over any commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.ClassOfHomeomorph

open Finsupp Set CategoryTheory MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.CycleClass MathlibExt.LocalHomology
  MathlibExt.FundamentalClass MathlibExt.LimitSection MathlibExt.SingularAffine MathlibExt.ChainNaturality
  MathlibExt.SingularChainsBridge MathlibExt.SingularSubspace

variable {k : Type} [CommRing k] {X X' : Type} [TopologicalSpace X] [TopologicalSpace X'] {n : ℕ}

/-- The image of a relative cycle is a relative cycle. -/
theorem sing_mem_relCyc (f : C(X, X')) {A : Set X} {B : Set X'} (hAB : MapsTo f A B) {u : SC (singular X) k (n + 1)}
    (hu : u ∈ relCyc (onSetCpx k (inS A)) n) : (sing k f).g (n + 1) u ∈ relCyc (onSetCpx k (inS B)) n := by
  refine Submodule.mem_comap.2 ?_
  rw [(sing k f).comm]
  exact carries_inS k f hAB n hu

theorem exists_unit_smul_relCls (e : X' ≃ₜ X) {x' : X'} (i : relHS k X {e x'}ᶜ (n + 1) ≅ ModuleCat.of k k)
    {u : SC (singular X) k (n + 1)} (hu : u ∈ relCyc (onSetCpx k (inS ({e x'}ᶜ : Set X))) n)
    (hs : Submodule.span k {relCls _ n ⟨u, hu⟩} = ⊤) {u' : SC (singular X') k (n + 1)}
    (hu' : u' ∈ relCyc (onSetCpx k (inS ({x'}ᶜ : Set X'))) n) (hs' : Submodule.span k {relCls _ n ⟨u', hu'⟩} = ⊤) :
    ∃ a : kˣ, ∀ h : (sing k (e : C(X', X))).g (n + 1) u' ∈ relCyc (onSetCpx k (inS ({e x'}ᶜ : Set X))) n,
      relCls _ n ⟨u, hu⟩ = (a : k) • relCls _ n ⟨_, h⟩ := by
  have m1 : MapsTo (e : C(X', X)) {x'}ᶜ {e x'}ᶜ := fun y hy h => hy (e.injective h)
  have m2 : MapsTo (e.symm : C(X, X')) {e x'}ᶜ {x'}ᶜ := fun y hy h => hy ((e.symm_apply_eq).1 h)
  have hw := sing_mem_relCyc (k := k) (e : C(X', X)) m1 hu'
  -- pull `u` back, and compare it there
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.1
    (hs'.ge (Submodule.mem_top (x := relCls _ n ⟨_, sing_mem_relCyc (k := k) (e.symm : C(X, X')) m2 hu⟩)))
  rw [← map_smul, eq_comm, ← sub_eq_zero, ← map_sub, relCls_eq_zero_iff] at ha
  obtain ⟨b, hb⟩ := ha
  have hid : ∀ c : SC (singular X) k (n + 1), (sing k (e : C(X', X))).g (n + 1) ((sing k (e.symm : C(X, X'))).g (n + 1) c) = c :=
    fun c => by
      have h1 : ((compHom (e : C(X', X))).f (n := n + 1)) ∘ ((compHom (e.symm : C(X, X'))).f (n := n + 1)) = id :=
        funext fun σ => ContinuousMap.ext fun t => e.apply_symm_apply _
      show lmapDomain k k _ (lmapDomain k k _ c) = c
      rw [lmapDomain_apply, lmapDomain_apply, ← mapDomain_comp, h1, mapDomain_id]
  have h1 : relCls _ n ⟨u, hu⟩ = a • relCls _ n ⟨_, hw⟩ := by
    rw [← map_smul]
    refine relCls_eq (b := (sing k (e : C(X', X))).g (n + 2) b) ?_
    have h2 := carries_inS k (e : C(X', X)) m1 (n + 1) hb
    rw [Submodule.mem_comap, map_sub, ← (sing k (e : C(X', X))).comm] at h2
    convert h2 using 2
    show _ = (sing k (e : C(X', X))).g (n + 1) ((sing k (e.symm : C(X, X'))).g (n + 1) u - a • u')
    rw [map_sub, hid, map_smul]
    rfl
  obtain ⟨t, ht⟩ := Submodule.mem_span_singleton.1 (hs.ge (Submodule.mem_top (x := relCls _ n ⟨_, hw⟩)))
  have h3 : a * t = 1 := (bijective_smul_of_span i hs).1 (by
    show (a * t) • _ = (1 : k) • _
    rw [mul_smul, ht, ← h1, one_smul])
  exact ⟨⟨a, t, h3, by rw [mul_comm]; exact h3⟩, fun _ => h1⟩

end MathlibExt.ClassOfHomeomorph

end
