/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.AmenableCollapse.Collapse
import QOU.Transcendental.MathlibExt.Kesten.Group

/-!
# Invariant means on horoballs

If the stabiliser of each cusp is amenable, every cusp carries a mean on its horoball, and the group
permutes these means (`nonempty_cuspMeans`).

**Why.** Choose one cusp `r` in each orbit. The mean of `r` averages over the orbit of a point of the
horoball under the stabiliser of `r`. A cusp `g r` gets the translate by `g`, which does not depend on the
choice of `g`, as the mean on the stabiliser is invariant.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AmenableCollapse

open CuspChains MulAction MathlibExt.WeightedGraph

variable {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MulAction Γ Y]

/-- **Amenable cusp groups give invariant means.** -/
theorem nonempty_cuspMeans (H : Cusps Γ S Y) (hA : ∀ c : S, GroupAmenable (stabilizer Γ c)) :
    Nonempty (CuspMeans H) := by
  choose ν hν using hA
  letI : Setoid S := orbitRel Γ S
  let r : S → S := fun c => (Quotient.mk _ c : Quotient (orbitRel Γ S)).out
  have hr : ∀ c, ∃ g : Γ, g • r c = c := fun c => mem_orbit_iff.1 (orbitRel_apply.1
    (Setoid.symm (Quotient.mk_out c)))
  choose t ht using hr
  have hrs : ∀ (g : Γ) c, r (g • c) = r c := fun g c =>
    congrArg Quotient.out (Quotient.sound (orbitRel_apply.2 (mem_orbit c g)))
  let mean : ∀ a : S, Γ → Mean Y := fun a g =>
    { toFun := fun f => (ν a).toFun fun h => f ((g * h.1) • H.q a)
      add := fun hf hf' => (ν a).add (hf.comp _) (hf'.comp _)
      smul := fun x _ hf => (ν a).smul x (hf.comp _)
      nonneg := fun hf h => (ν a).nonneg (hf.comp _) fun _ => h _
      one := (ν a).one }
  -- the mean does not depend on the choice of `g`
  have key : ∀ a (g g' : Γ), g • a = g' • a → ∀ f, Bdd f → (mean a g).toFun f = (mean a g').toFun f := by
    intro a g g' he f hf
    have hk : g'⁻¹ * g ∈ stabilizer Γ a := by
      rw [mem_stabilizer_iff, mul_smul, he, inv_smul_smul]
    refine Eq.trans ?_ (hν a ⟨_, hk⟩ (fun h => f ((g' * h.1) • H.q a)) (hf.comp _))
    refine congrArg (ν a).toFun (funext fun h => ?_)
    show f _ = f ((g' * (g'⁻¹ * g * h.1)) • _)
    rw [mul_assoc g'⁻¹, mul_inv_cancel_left]
  refine ⟨⟨fun c => mean (r c) (t c), fun g c f hf => ?_, fun c f f' _ _ h => ?_⟩⟩
  · show (mean (r (g • c)) (t (g • c))).toFun f = _
    have h1 := ht (g • c)
    generalize t (g • c) = t' at h1 ⊢
    rw [hrs] at h1 ⊢
    rw [key (r c) t' (g * t c) (by rw [h1, mul_smul, ht]) f hf]
    refine congrArg (ν (r c)).toFun (funext fun h => ?_)
    rw [mul_assoc, mul_smul]
  · refine congrArg (ν (r c)).toFun (funext fun k => h _ ?_)
    have := H.smul_B (t c * k.1) (r c) _ (H.q_mem _)
    rwa [mul_smul, mem_stabilizer_iff.1 k.2, ht] at this

end MathlibExt.AmenableCollapse
