import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Congr
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Refl
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom.Symm

/-!
# Additive functions of paths: `exists_pathHom`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathHom`.

Archimedean step: T2 `exists_pathHom`

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

/-- **A homomorphism of the loops at one point extends to all paths.** -/
theorem exists_pathHom {U A : Type*} [TopologicalSpace U] [AddCommGroup A] [PathConnectedSpace U] {b : U} {χ : Path b b → A}
    (h : ∀ c c' : Path b b, χ (c.trans c') = χ c + χ c') (h' : ∀ {c c' : Path b b}, c.Homotopic c' → χ c = χ c') :
    ∃ F : PathHom U A, ∀ c : Path b b, F.val c = χ c := by
  let β : ∀ x : U, Path b x := fun x => PathConnectedSpace.somePath b x
  let χ' : ((⟨b⟩ : FundamentalGroupoid U) ⟶ ⟨b⟩) → A := Quotient.lift χ fun _ _ h => h' h
  let e : ∀ {x y : U}, Path x y → ((⟨x⟩ : FundamentalGroupoid U) ⟶ ⟨y⟩) := fun γ => ⟦γ⟧
  have eh : ∀ {x y : U} {γ γ' : Path x y}, γ.Homotopic γ' → e γ = e γ' := fun h => Quotient.sound h
  have m : ∀ p q, χ' (CategoryTheory.CategoryStruct.comp p q) = χ' p + χ' q := by
    rintro ⟨p⟩ ⟨q⟩; exact h p q
  have es : ∀ {x y : U} (γ : Path x y), CategoryTheory.CategoryStruct.comp (e γ.symm) (e γ) = CategoryTheory.CategoryStruct.id _ := fun γ =>
    (Quotient.sound (Path.Homotopic.symm ⟨Path.Homotopy.reflSymmTrans γ⟩) : _ = ⟦Path.refl _⟧)
  have es' : ∀ {x y : U} (γ : Path x y), CategoryTheory.CategoryStruct.comp (e γ) (e γ.symm) = CategoryTheory.CategoryStruct.id _ := fun γ =>
    (Quotient.sound (Path.Homotopic.symm ⟨Path.Homotopy.reflTransSymm γ⟩) : _ = ⟦Path.refl _⟧)
  let v : ∀ {x y : U}, ((⟨x⟩ : FundamentalGroupoid U) ⟶ ⟨y⟩) → A := fun {x y} p =>
    χ' (CategoryTheory.CategoryStruct.comp (e (β x)) (CategoryTheory.CategoryStruct.comp p (e (β y).symm)))
  refine ⟨⟨fun γ => v (e γ), fun {x y z} γ γ' => ?_, fun h => congrArg v (eh h)⟩, fun c => ?_⟩
  · show χ' _ = χ' _ + χ' _
    rw [← m]; congr 1
    show CategoryTheory.CategoryStruct.comp (e (β x)) (CategoryTheory.CategoryStruct.comp (CategoryTheory.CategoryStruct.comp (e γ) (e γ')) (e (β z).symm)) = _
    simp only [CategoryTheory.Category.assoc]
    rw [← CategoryTheory.Category.assoc (e (β y).symm), es, CategoryTheory.Category.id_comp]
  · show χ' (CategoryTheory.CategoryStruct.comp (e (β b)) (CategoryTheory.CategoryStruct.comp (e c) (e (β b).symm))) = χ' (e c)
    have h0 : χ' (e (β b)) + χ' (e (β b).symm) = 0 := by
      rw [← m, es']
      have := m (CategoryTheory.CategoryStruct.id _) (CategoryTheory.CategoryStruct.id _)
      rw [CategoryTheory.Category.id_comp] at this
      exact left_eq_add.1 this
    rw [m, m]
    linear_combination (norm := module) h0

end QOU.TripleLinking
