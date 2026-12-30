import MathlibContrib.RingTheory.JetModuleSplitting

/-!
# `MathlibExt.JetModuleSplitting` (import shim)

This module moved to `MathlibContrib.RingTheory.JetModuleSplitting` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import MathlibExt.JetModuleSplitting` lines keep working.
-/

set_option backward.isDefEq.respectTransparency false
namespace JetModuleSplitting
open TensorProduct
section Naive
variable (R : Type*) [CommRing R]
end Naive
section Standard
variable (R S : Type*) [CommRing R] [CommRing S] [Algebra R S]
end Standard
/-- **`prop:jet-prolongation-categorical-jet`, every item.** `ℓ(a) = [a ⊗ 1]` and `r[x] = m(x)` are
`R`-algebra maps with `r ∘ ℓ = id`; the kernel of `r` is the image `I/I²` of `I = ker m`, which is the
module of differentials `Ω[S⁄R]`; and `J¹(S)` is the direct sum of `ℓ(S)` and `ker r`, so that every
jet is `ℓ(a) + ω` for exactly one `a ∈ S` and `ω ∈ ker r`. -/
theorem jet_every_item (R S : Type*) [CommRing R] [CommRing S] [Algebra R S] :
    ((∀ a : S, jetSection R S a = Ideal.Quotient.mk _ (a ⊗ₜ[R] 1)) ∧
      ∀ x : S ⊗[R] S, jetRetract R S (Ideal.Quotient.mk _ x) = Algebra.TensorProduct.lmul' R x) ∧
    (jetRetract R S).comp (jetSection R S) = AlgHom.id R S ∧
    RingHom.ker (jetRetract R S) = (KaehlerDifferential.ideal R S).cotangentIdeal ∧
    Nonempty (Ω[S⁄R] ≃ₗ[S ⊗[R] S] (KaehlerDifferential.ideal R S).cotangentIdeal) ∧
    IsCompl (LinearMap.range (jetSection R S).toLinearMap) (LinearMap.ker (jetRetract R S).toLinearMap) ∧
    (∀ j : jetModule R S, ∃! p : S × jetModule R S,
      jetRetract R S p.2 = 0 ∧ j = jetSection R S p.1 + p.2) ∧
    ∃ e : jetModule R S ≃ₗ[R] S × LinearMap.ker (jetRetract R S).toLinearMap,
      ∀ a, e (jetSection R S a) = (a, 0) := by
  have hr : ∀ a, jetRetract R S (jetSection R S a) = a := fun a =>
    congrArg (fun f : S →ₐ[R] S => f a) (jetRetract_comp_jetSection R S)
  refine ⟨⟨fun a => rfl, fun x => rfl⟩, jetRetract_comp_jetSection R S,
    ker_jetRetract_eq_cotangentIdeal R S, ⟨kaehlerEquivKerJetRetract R S⟩, ?_, fun j => ?_, ?_⟩
  · refine IsCompl.of_eq ?_ ?_
    · refine (Submodule.eq_bot_iff _).2 fun x hx => ?_
      obtain ⟨⟨a, rfl⟩, h⟩ := hx
      have : a = 0 := (hr a).symm.trans h
      rw [this, map_zero]
    · refine (Submodule.eq_top_iff').2 fun j => ?_
      have := Submodule.add_mem_sup (LinearMap.mem_range_self (jetSection R S).toLinearMap (jetRetract R S j))
        (show j - jetSection R S (jetRetract R S j) ∈ LinearMap.ker (jetRetract R S).toLinearMap from
          jet_split R S j)
      exact (add_sub_cancel _ _ : jetSection R S (jetRetract R S j) + _ = j) ▸ this
  · refine ⟨(jetRetract R S j, j - jetSection R S (jetRetract R S j)),
      ⟨jet_split R S j, (add_sub_cancel _ _).symm⟩, ?_⟩
    rintro ⟨a, ω⟩ ⟨h1, h2⟩
    have ha : a = jetRetract R S j := by rw [h2, map_add, hr]; exact (by rw [h1, add_zero])
    subst ha
    exact Prod.ext rfl (eq_sub_of_add_eq' h2.symm)
  · refine ⟨LinearEquiv.ofLinear
      ((jetRetract R S).toLinearMap.prod
        ((LinearMap.id - (jetSection R S).toLinearMap ∘ₗ (jetRetract R S).toLinearMap).codRestrict _
          fun j => jet_split R S j))
      ((jetSection R S).toLinearMap.coprod (Submodule.subtype _)) ?_ ?_, fun a => ?_⟩
    · refine LinearMap.ext fun ⟨a, ω⟩ => ?_
      have hω : jetRetract R S ω.1 = 0 := ω.2
      refine Prod.ext ?_ (Subtype.ext ?_)
      · show jetRetract R S (jetSection R S a + ω.1) = a
        rw [map_add, hr, hω, add_zero]
      · show jetSection R S a + ω.1 - jetSection R S (jetRetract R S (jetSection R S a + ω.1)) = ω.1
        rw [map_add, hr, hω, add_zero, add_sub_cancel_left]
    · refine LinearMap.ext fun j => ?_
      show jetSection R S (jetRetract R S j) + (j - jetSection R S (jetRetract R S j)) = j
      exact add_sub_cancel _ _
    · refine Prod.ext (hr a) (Subtype.ext ?_)
      show jetSection R S a - jetSection R S (jetRetract R S (jetSection R S a)) = 0
      rw [hr, sub_self]

end JetModuleSplitting

