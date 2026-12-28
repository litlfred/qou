import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.LinearAlgebra.Projection

/-!
# Endomorphisms of an object and of a retract of it

Let `ℓ : X ⟶ Y` have a left inverse `r` in an `R`-linear category. Lifting `φ ↦ r ≫ φ ≫ ℓ` embeds
`End X` in `End Y`, and descent `ψ ↦ ℓ ≫ ψ ≫ r` undoes it. The composite `End Y → End X → End Y`
is an idempotent (`descentProjection`). It splits `End Y` into the lifted endomorphisms and the
endomorphisms that descent kills (`descentProjection_split`).
-/

set_option autoImplicit false

open CategoryTheory

namespace MathlibExt.RetractEndomorphisms

universe w v u

variable (R : Type w) [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  {X Y : C}

/-- Descend an endomorphism of `Y` to `X`, and lift the result back to `Y`. -/
def descentProjection (l : X ⟶ Y) (r : Y ⟶ X) : (Y ⟶ Y) →ₗ[R] (Y ⟶ Y) where
  toFun ψ := r ≫ (l ≫ ψ ≫ r) ≫ l
  map_add' f g := by simp only [Preadditive.comp_add, Preadditive.add_comp]
  map_smul' a f := by simp only [Linear.comp_smul, Linear.smul_comp, RingHom.id_apply]

omit [Preadditive C] in
theorem descent_lift {l : X ⟶ Y} {r : Y ⟶ X} (h : l ≫ r = 𝟙 X) (φ : X ⟶ X) :
    l ≫ (r ≫ φ ≫ l) ≫ r = φ := by
  rw [Category.assoc, Category.assoc, reassoc_of% h, h, Category.comp_id]

omit [Preadditive C] in
theorem lift_comp_lift {l : X ⟶ Y} {r : Y ⟶ X} (h : l ≫ r = 𝟙 X) (φ φ' : X ⟶ X) :
    (r ≫ φ ≫ l) ≫ (r ≫ φ' ≫ l) = r ≫ (φ ≫ φ') ≫ l := by
  simp only [Category.assoc]
  rw [reassoc_of% h]

/-- **`prop:descent-eigenspaces`.** The descent projection is idempotent and splits the
endomorphisms of `Y` into its image and its kernel. The image consists of the lifted
endomorphisms: it is closed under composition, a lifted endomorphism descends to the one it came
from, and two lifted endomorphisms commute exactly when the original ones do. The kernel
consists of the endomorphisms that descend to zero. Every `ψ` has the lift of its descent as its
part in the image, and the kernel is zero exactly when `l` and `r` are inverse isomorphisms. -/
theorem descentProjection_split {l : X ⟶ Y} {r : Y ⟶ X} (h : l ≫ r = 𝟙 X) :
    (descentProjection R l r) ∘ₗ (descentProjection R l r) = descentProjection R l r ∧
    IsCompl (LinearMap.range (descentProjection R l r))
      (LinearMap.ker (descentProjection R l r)) ∧
    (∀ ψ : Y ⟶ Y, ψ ∈ LinearMap.range (descentProjection R l r) ↔ ∃ φ : X ⟶ X, ψ = r ≫ φ ≫ l) ∧
    (∀ φ φ' : X ⟶ X, (r ≫ φ ≫ l) ≫ (r ≫ φ' ≫ l) = r ≫ (φ ≫ φ') ≫ l) ∧
    (∀ φ : X ⟶ X, l ≫ (r ≫ φ ≫ l) ≫ r = φ ∧
      descentProjection R l r (r ≫ φ ≫ l) = r ≫ φ ≫ l) ∧
    (∀ φ F : X ⟶ X, (r ≫ φ ≫ l) ≫ (r ≫ F ≫ l) = (r ≫ F ≫ l) ≫ (r ≫ φ ≫ l) ↔
      φ ≫ F = F ≫ φ) ∧
    (∀ ψ : Y ⟶ Y, ψ ∈ LinearMap.ker (descentProjection R l r) ↔ l ≫ ψ ≫ r = 0) ∧
    (∀ ψ : Y ⟶ Y, ψ - r ≫ (l ≫ ψ ≫ r) ≫ l ∈ LinearMap.ker (descentProjection R l r)) ∧
    (LinearMap.ker (descentProjection R l r) = ⊥ ↔ r ≫ l = 𝟙 Y) := by
  have hinj : ∀ {φ φ' : X ⟶ X}, r ≫ φ ≫ l = r ≫ φ' ≫ l → φ = φ' := fun {φ φ'} e => by
    rw [← descent_lift h φ, e, descent_lift h]
  have hlift : ∀ φ : X ⟶ X, descentProjection R l r (r ≫ φ ≫ l) = r ≫ φ ≫ l := fun φ => by
    change r ≫ (l ≫ (r ≫ φ ≫ l) ≫ r) ≫ l = _
    rw [descent_lift h]
  have hidem : (descentProjection R l r) ∘ₗ (descentProjection R l r)
      = descentProjection R l r := LinearMap.ext fun ψ => hlift _
  have hker : ∀ ψ : Y ⟶ Y, ψ ∈ LinearMap.ker (descentProjection R l r) ↔ l ≫ ψ ≫ r = 0 :=
    fun ψ => by
      rw [LinearMap.mem_ker]
      refine ⟨fun e => hinj (e.trans ?_), fun e => ?_⟩
      · rw [Limits.zero_comp, Limits.comp_zero]
      · change r ≫ (l ≫ ψ ≫ r) ≫ l = 0
        rw [e, Limits.zero_comp, Limits.comp_zero]
  have hsub : ∀ ψ : Y ⟶ Y, ψ - r ≫ (l ≫ ψ ≫ r) ≫ l ∈
      LinearMap.ker (descentProjection R l r) := fun ψ => by
    rw [LinearMap.mem_ker, map_sub, hlift]
    exact sub_self _
  refine ⟨hidem, ⟨?_, ?_⟩, fun ψ => ⟨?_, ?_⟩, lift_comp_lift h,
    fun φ => ⟨descent_lift h φ, hlift φ⟩, fun φ F => ?_, hker, hsub, fun e => ?_, fun e => ?_⟩
  · rw [Submodule.disjoint_def]
    rintro _ ⟨ψ, rfl⟩ hψ
    rw [LinearMap.mem_ker] at hψ
    exact (LinearMap.congr_fun hidem ψ).symm.trans hψ
  · rw [codisjoint_iff, eq_top_iff]
    intro ψ _
    exact Submodule.mem_sup.2 ⟨_, ⟨ψ, rfl⟩, _, hsub ψ, add_sub_cancel _ _⟩
  · rintro ⟨ψ', rfl⟩
    exact ⟨_, rfl⟩
  · rintro ⟨φ, rfl⟩
    exact ⟨_, hlift φ⟩
  · rw [lift_comp_lift h, lift_comp_lift h]
    exact ⟨hinj, fun e => by rw [e]⟩
  · have h1 := hsub (𝟙 Y)
    rw [e, Submodule.mem_bot, Category.id_comp, h, Category.id_comp] at h1
    exact (sub_eq_zero.1 h1).symm
  · rw [Submodule.eq_bot_iff]
    intro ψ hψ
    have h1 : r ≫ (l ≫ ψ ≫ r) ≫ l = 0 := by
      rw [(hker ψ).1 hψ, Limits.zero_comp, Limits.comp_zero]
    simp only [Category.assoc] at h1
    rwa [reassoc_of% e, e, Category.comp_id] at h1

end MathlibExt.RetractEndomorphisms
