import HeckeTemperleyLieb.TiltingTemperleyLieb
import MathlibExt.TiltingSl2.Summand

/-!
# Tilting modules and tensor powers in one statement

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

universe u

namespace QOU.HeckeTemperleyLieb.TiltingTL

open MathlibExt.TiltingSl2 CategoryTheory RTL QOU.HeckeTemperleyLieb.TLRect
open QOU.HeckeTemperleyLieb.TLRectFibre
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

/-- **Tilting modules are the summands of the tensor powers.** `U q` is the algebra of divided powers of
`U_q(sl₂)` over `A`, at any unit `q`. (1) An extension of a module with a Weyl filtration by a module with a
dual Weyl filtration splits. (2) The tensor powers of the two-dimensional module are tilting, and every
tilting module is a direct summand of a finite direct sum of them. (3) The converse holds when finitely
generated projective `A`-modules are free, so over a field, a local ring or a principal ideal domain. (4) The
Temperley–Lieb diagrams are a basis of the `U q`-linear maps between tensor powers. -/
theorem tilting_modules_tensor_powers {A : Type u} [CommRing A] (q : Aˣ) :
    (∀ (C N Y : Type u) [AddCommGroup C] [Module (U q) C] [AddCommGroup N] [Module (U q) N] [AddCommGroup Y]
      [Module (U q) Y] (i : N →ₗ[U q] Y) (f : Y →ₗ[U q] C), HasDelta q C → HasNabla q N →
      Function.Injective i → Function.Surjective f → LinearMap.range i = LinearMap.ker f →
      ∃ s : C →ₗ[U q] Y, f ∘ₗ s = LinearMap.id) ∧
    ((∀ n, IsTilting q (tpow q n).carrier) ∧
      ∀ (M : Type u) [AddCommGroup M] [Module (U q) M], IsTilting q M →
        ∃ (l : List ℕ) (j : M →ₗ[U q] (tpowSum q l).carrier) (r : (tpowSum q l).carrier →ₗ[U q] M),
          r ∘ₗ j = LinearMap.id) ∧
    (((∀ (P : Type u) [AddCommGroup P] [Module A P], Module.Finite A P → Module.Projective A P →
          Module.Free A P) →
        ∀ (M : Type u) [AddCommGroup M] [Module (U q) M] (l : List ℕ)
          (j : M →ₗ[U q] (tpowSum q l).carrier) (r : (tpowSum q l).carrier →ₗ[U q] M),
          r ∘ₗ j = LinearMap.id → IsTilting q M) ∧
      (IsField A ∨ IsLocalRing A ∨ (IsDomain A ∧ IsPrincipalIdealRing A) →
        ∀ (P : Type u) [AddCommGroup P] [Module A P], Module.Finite A P → Module.Projective A P →
          Module.Free A P)) ∧
    ∀ n m : ℕ, LinearIndependent A (rhoL (q : A) : TLDiagram n m → _) ∧
      ∀ F : ((Fin n → Fin 2) → A) →ₗ[A] ((Fin m → Fin 2) → A),
        (∃ f : (tpow q n).carrier →ₗ[U q] (tpow q m).carrier, ∀ x, wd q m (f x) = F (wd q n x)) ↔
          F ∈ Submodule.span A (Set.range (rhoL (q : A) : TLDiagram n m → _)) := by
  refine ⟨fun C N Y _ _ _ _ _ _ i f hC hN h1 h2 h3 => hC.noExt hN Y i f h1 h2 h3,
    ⟨isTilting_tpow, fun M _ _ h => h.exists_summand⟩,
    ⟨fun hA M _ _ l j r h => (isTilting_iff hA).2 ⟨l, j, r, h⟩, ?_⟩, hom_tpow_basis q⟩
  rintro (h | h | ⟨h, h'⟩)
  · letI := h.toField
    exact fun P _ _ _ _ => projFree_of_isLocalRing A P inferInstance inferInstance
  · exact projFree_of_isLocalRing A
  · exact projFree_of_pid A

end QOU.HeckeTemperleyLieb.TiltingTL
