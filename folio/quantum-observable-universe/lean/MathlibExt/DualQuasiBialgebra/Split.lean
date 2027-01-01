import MathlibExt.DualQuasiBialgebra.OfBialgebra
import Mathlib.CategoryTheory.Limits.Shapes.Kernels

set_option backward.isDefEq.respectTransparency false

/-!
# Idempotents of comodules split

Let `i : V → Y` and `p : Y → V` be linear maps with `p ∘ i = 1` and `i ∘ p` a map of comodules. Then `V` is a
comodule and `i`, `p` are maps of comodules (`Comod.retract`). In particular a map of comodules
with a section has a kernel (`Comod.kernelFork`), without any flatness of the coalgebra.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

universe u w
variable {R : Type u} {H : Type w} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

section Coaction

variable {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W] (Y : Coaction R H W)
  (i : V →ₗ[R] W) (p : W →ₗ[R] V)

theorem retract_incl (hp : p ∘ₗ i = .id) (he : ∀ y, Y.ρ (i (p y)) = TensorProduct.map (i ∘ₗ p) .id (Y.ρ y)) (v : V) :
    TensorProduct.map i .id (TensorProduct.map p .id (Y.ρ (i v))) = Y.ρ (i v) := by
  have h := he (i v)
  rw [show p (i v) = v from LinearMap.congr_fun hp v] at h
  rw [map_map_apply, LinearMap.id_comp]
  exact h.symm

/-- The coaction on a submodule that it preserves. The submodule is given as a split injection `i`, and it is
preserved when `(i p ⊗ 1)` fixes the coaction on its elements. -/
noncomputable def Coaction.restrict (hp : p ∘ₗ i = .id)
    (hr : ∀ v, TensorProduct.map i .id (TensorProduct.map p .id (Y.ρ (i v))) = Y.ρ (i v)) : Coaction R H V where
  ρ := TensorProduct.map p .id ∘ₗ Y.ρ ∘ₗ i
  coassoc v := by
    have h1 : TensorProduct.assoc R V H H (TensorProduct.map (TensorProduct.map p .id ∘ₗ Y.ρ ∘ₗ i) .id
        (TensorProduct.map p .id (Y.ρ (i v)))) = TensorProduct.map p .id (TensorProduct.assoc R W H H
          (TensorProduct.map Y.ρ .id (TensorProduct.map i .id (TensorProduct.map p .id (Y.ρ (i v)))))) := by
      generalize TensorProduct.map p .id (Y.ρ (i v)) = t
      refine LinearMap.congr_fun (f := (TensorProduct.assoc R V H H).toLinearMap ∘ₗ
        TensorProduct.map (TensorProduct.map p .id ∘ₗ Y.ρ ∘ₗ i) .id) (g := TensorProduct.map p .id ∘ₗ
          (TensorProduct.assoc R W H H).toLinearMap ∘ₗ TensorProduct.map Y.ρ .id ∘ₗ TensorProduct.map i .id)
        (TensorProduct.ext' fun v h => ?_) t
      change TensorProduct.assoc R V H H (TensorProduct.map p .id (Y.ρ (i v)) ⊗ₜ h) =
        TensorProduct.map p .id (TensorProduct.assoc R W H H (Y.ρ (i v) ⊗ₜ h))
      generalize Y.ρ (i v) = x
      exact LinearMap.congr_fun (f := (TensorProduct.assoc R V H H).toLinearMap ∘ₗ
        (TensorProduct.mk R (V ⊗[R] H) H).flip h ∘ₗ TensorProduct.map p .id) (g := TensorProduct.map p .id ∘ₗ
          (TensorProduct.assoc R W H H).toLinearMap ∘ₗ (TensorProduct.mk R (W ⊗[R] H) H).flip h)
        (TensorProduct.ext' fun _ _ => rfl) x
    refine h1.trans ?_
    rw [hr, Y.coassoc, LinearMap.comp_apply, LinearMap.comp_apply, map_map_apply, map_map_apply]
    rfl
  rid_counit v := by
    have h1 : TensorProduct.rid R V (TensorProduct.map .id counit (TensorProduct.map p .id (Y.ρ (i v)))) =
        p (TensorProduct.rid R W (TensorProduct.map .id counit (Y.ρ (i v)))) := by
      generalize Y.ρ (i v) = x
      exact LinearMap.congr_fun (f := (TensorProduct.rid R V).toLinearMap ∘ₗ TensorProduct.map .id counit ∘ₗ
        TensorProduct.map p .id) (g := p ∘ₗ (TensorProduct.rid R W).toLinearMap ∘ₗ TensorProduct.map .id counit)
        (TensorProduct.ext' fun w h => (map_smul p (counit (R := R) h) w).symm) x
    refine h1.trans ?_
    rw [Y.rid_counit]
    exact LinearMap.congr_fun hp v

/-- The coaction on a retract. -/
noncomputable def Coaction.retract (hp : p ∘ₗ i = .id)
    (he : ∀ y, Y.ρ (i (p y)) = TensorProduct.map (i ∘ₗ p) .id (Y.ρ y)) : Coaction R H V :=
  Y.restrict i p hp (retract_incl Y i p hp he)

end Coaction

namespace Comod

variable {Q : DualQuasiBialgebra R H}

section Restrict

variable {V : Type u} [AddCommGroup V] [Module R V] {Y : Comod Q} (i : V →ₗ[R] Y.carrier) (p : Y.carrier →ₗ[R] V)
  (hp : p ∘ₗ i = .id)
  (hr : ∀ v, TensorProduct.map i .id (TensorProduct.map p .id (Y.coaction.ρ (i v))) = Y.coaction.ρ (i v))

/-- A submodule that the coaction preserves, as a comodule. -/
noncomputable def restrict : Comod Q := ⟨V, Y.coaction.restrict i p hp hr⟩

/-- Its inclusion. -/
noncomputable def restrictIncl : restrict i p hp hr ⟶ Y := homMk i (LinearMap.ext fun v => (hr v).symm)

/-- A map with image in the submodule factors through it. -/
noncomputable def restrictLift {X : Comod Q} (f : X ⟶ Y) (hf : ∀ x, i (p (f.lin x)) = f.lin x) :
    X ⟶ restrict i p hp hr :=
  homMk (p ∘ₗ f.lin) (LinearMap.ext fun x => by
    change TensorProduct.map p .id (Y.coaction.ρ (i (p (f.lin x)))) = TensorProduct.map (p ∘ₗ f.lin) .id (X.coaction.ρ x)
    have h : Y.coaction.ρ (f.lin x) = TensorProduct.map f.lin .id (X.coaction.ρ x) :=
      LinearMap.congr_fun (hom_comm f) x
    rw [hf, h, map_map_apply, LinearMap.id_comp])

theorem restrictLift_incl {X : Comod Q} (f : X ⟶ Y) (hf : ∀ x, i (p (f.lin x)) = f.lin x) :
    restrictLift i p hp hr f hf ≫ restrictIncl i p hp hr = f := Hom.ext (LinearMap.ext hf)

theorem restrictIncl_injective : Function.Injective (restrictIncl i p hp hr).lin :=
  Function.LeftInverse.injective (g := p) (LinearMap.congr_fun hp)

end Restrict

section Retract

variable {V : Type u} [AddCommGroup V] [Module R V] {Y : Comod Q} (i : V →ₗ[R] Y.carrier) (p : Y.carrier →ₗ[R] V)
  (hp : p ∘ₗ i = .id) (e : Y ⟶ Y) (he : e.lin = i ∘ₗ p)

theorem retract_aux (he : e.lin = i ∘ₗ p) (y : Y.carrier) : Y.coaction.ρ (i (p y)) =
    TensorProduct.map (i ∘ₗ p) .id (Y.coaction.ρ y) := by
  have h := LinearMap.congr_fun (hom_comm e) y
  rw [he] at h
  exact h

/-- A retract of a comodule. -/
noncomputable def retract : Comod Q := ⟨V, Y.coaction.retract i p hp (retract_aux i p e he)⟩

/-- The inclusion of a retract. -/
noncomputable def retractIncl : retract i p hp e he ⟶ Y :=
  homMk i (LinearMap.ext fun v => (retract_incl Y.coaction i p hp (retract_aux i p e he) v).symm)

/-- The projection onto a retract. -/
noncomputable def retractProj : Y ⟶ retract i p hp e he :=
  homMk p (LinearMap.ext fun y => by
    change TensorProduct.map p .id (Y.coaction.ρ (i (p y))) = TensorProduct.map p .id (Y.coaction.ρ y)
    rw [retract_aux i p e he, map_map_apply, ← LinearMap.comp_assoc, hp]; rfl)

theorem retractIncl_proj : retractIncl i p hp e he ≫ retractProj i p hp e he = 𝟙 _ := Hom.ext hp
theorem retractProj_incl : retractProj i p hp e he ≫ retractIncl i p hp e he = e := Hom.ext he.symm

end Retract

section Kernel

variable {X Y : Comod Q} (f : X ⟶ Y) (g : Y ⟶ X) (hg : g ≫ f = 𝟙 Y)

theorem kerProj_mem (hg : g ≫ f = 𝟙 Y) (x : X.carrier) : f.lin ((𝟙 X - f ≫ g).lin x) = 0 := by
  have h : f.lin (g.lin (f.lin x)) = f.lin x := congrArg (fun k => Hom.lin k (f.lin x)) hg
  rw [sub_lin]
  change f.lin (x - g.lin (f.lin x)) = 0
  rw [map_sub, h, sub_self]

/-- The linear projection onto the kernel of a map with a section. -/
noncomputable def kerProj : X.carrier →ₗ[R] LinearMap.ker f.lin :=
  (𝟙 X - f ≫ g).lin.codRestrict _ (kerProj_mem f g hg)

theorem kerProj_incl : kerProj f g hg ∘ₗ (LinearMap.ker f.lin).subtype = .id := LinearMap.ext fun x => Subtype.ext <| by
  change (𝟙 X - f ≫ g).lin x.1 = x.1
  rw [sub_lin]
  change x.1 - g.lin (f.lin x.1) = x.1
  rw [LinearMap.mem_ker.1 x.2, map_zero, sub_zero]

/-- The kernel of a map of comodules with a section. -/
noncomputable def ker : Comod Q :=
  retract (LinearMap.ker f.lin).subtype (kerProj f g hg) (kerProj_incl f g hg) (𝟙 X - f ≫ g) rfl

/-- The inclusion of the kernel. -/
noncomputable def kerIncl : ker f g hg ⟶ X := retractIncl _ _ _ _ rfl

theorem kerIncl_comp : kerIncl f g hg ≫ f = 0 := hom_ext fun x => LinearMap.mem_ker.1 x.2

/-- The kernel fork of a map with a section. -/
noncomputable def kernelFork : Limits.KernelFork f := Limits.KernelFork.ofι (kerIncl f g hg) (kerIncl_comp f g hg)

/-- It is a kernel. -/
noncomputable def kernelForkIsLimit : Limits.IsLimit (kernelFork f g hg) :=
  Limits.KernelFork.IsLimit.ofι (kerIncl f g hg) (kerIncl_comp f g hg) (fun k _ => k ≫ retractProj _ _ (kerProj_incl f g hg) (𝟙 X - f ≫ g) rfl)
    (fun k hk => by
      rw [Category.assoc]
      refine (congrArg (k ≫ ·) (retractProj_incl _ _ (kerProj_incl f g hg) (𝟙 X - f ≫ g) rfl)).trans ?_
      rw [Preadditive.comp_sub, Category.comp_id, reassoc_of% hk, Limits.zero_comp, sub_zero])
    (fun k _ m hm => by
      subst hm
      change m = (m ≫ kerIncl f g hg) ≫ _
      rw [Category.assoc]
      exact (congrArg (m ≫ ·) (retractIncl_proj _ _ (kerProj_incl f g hg) (𝟙 X - f ≫ g) rfl)).symm)

end Kernel

end Comod

end DualQuasiBialgebra
