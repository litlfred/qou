import MathlibExt.FibreCoendFunctional
import MathlibExt.FibreIsomFlat

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# When a matrix coefficient vanishes

Let `C` be an abelian `R`-linear monoidal category and `F` an exact linear fibre functor
(`FibreFunctor.IsExact`). A matrix coefficient `t_X(ψ, x)` of the coend vanishes only for the evident
reason: there is a morphism `p : Z ⟶ X` such that `x` comes from `F Z` and `ψ` is zero on the image
of `F Z` (`coeff_eq_zero_iff`). It follows that the coend is a flat module (`flat`).

The coend is the module `Iso F F` (`toIso`), so these are the case `G = F` of `FibreIsomFlat`.
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory Limits TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {F : FibreFunctor.{w, v, u} R C}

/-- The coend is the module of isomorphisms of `F` with itself. -/
noncomputable def toIso : Coend F ≃ₗ[R] FibreIsom.Iso F F :=
  LinearEquiv.ofLinear (lift FibreIsom.tc fun _ _ f ψ x => FibreIsom.tc_dinat f ψ x)
    (FibreIsom.lift coeff fun _ _ f ψ x => coeff_dinat f ψ x)
    (FibreIsom.ext fun X ψ x => by simp) (coend_ext fun X ψ x => by simp)

@[simp] theorem toIso_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    toIso (coeff X ψ x) = FibreIsom.tc X ψ x := by simp [toIso]

variable [Abelian C] [Linear R C] (hF : F.IsExact)

include hF

/-- **A matrix coefficient vanishes exactly when `x` comes from an object on which `ψ` is zero.** -/
theorem coeff_eq_zero_iff {X : C} {ψ : Dual R (F.obj X)} {x : F.obj X} :
    coeff X ψ x = 0 ↔ ∃ (Z : C) (p : Z ⟶ X) (z : F.obj Z), F.map p z = x ∧ ψ ∘ₗ F.map p = 0 := by
  rw [← FibreIsom.tc_eq_zero_iff hF hF, ← toIso_coeff, LinearEquiv.map_eq_zero_iff]

/-- Finitely many functionals at once. -/
theorem exists_of_forall_coeff_eq_zero {X : C} {ι : Type*} (S : Finset ι) (ψ : ι → Dual R (F.obj X))
    {x : F.obj X} (h : ∀ i ∈ S, coeff X (ψ i) x = 0) :
    ∃ (Z : C) (p : Z ⟶ X) (z : F.obj Z), F.map p z = x ∧ ∀ i ∈ S, ψ i ∘ₗ F.map p = 0 :=
  FibreIsom.exists_of_forall_tc_eq_zero hF hF S ψ fun i hi => by
    rw [← toIso_coeff, h i hi, map_zero]

/-- Finitely many elements of the coend are matrix coefficients of one vector. -/
theorem exists_coeff_family {n : ℕ} (a : Fin n → Coend F) :
    ∃ (X : C) (ψ : Fin n → Dual R (F.obj X)) (x : F.obj X), ∀ i, coeff X (ψ i) x = a i := by
  obtain ⟨X, ψ, x, h⟩ := FibreIsom.exists_tc_family (F := F) hF fun i => toIso (a i)
  exact ⟨X, ψ, x, fun i => toIso.injective (by rw [toIso_coeff, h])⟩

/-- Every finite matrix over the coend consists of the coefficients of finitely many functionals and
vectors of one object. -/
theorem exists_coeff_matrix {n m : ℕ} (a : Fin n → Fin m → Coend F) :
    ∃ (X : C) (ψ : Fin n → Dual R (F.obj X)) (x : Fin m → F.obj X),
      ∀ i j, coeff X (ψ i) (x j) = a i j := by
  induction m with
  | zero => exact ⟨𝟙_ C, fun _ => 0, fun _ => 0, fun _ j => j.elim0⟩
  | succ m ih =>
    obtain ⟨X, ψ, x, h⟩ := ih fun i j => a i j.castSucc
    obtain ⟨Y, φ, y, hy⟩ := exists_coeff_family hF fun i => a i (Fin.last m)
    refine ⟨X ⊞ Y, fun i => ψ i ∘ₗ F.map biprod.fst + φ i ∘ₗ F.map biprod.snd,
      Fin.lastCases (F.map biprod.inr y) fun j => F.map biprod.inl (x j), fun i j => ?_⟩
    beta_reduce
    rw [map_add, LinearMap.add_apply, coeff_dinat, coeff_dinat]
    induction j using Fin.lastCases with
    | last => simp [← F.map_comp, F.map_id, hF.map_zero, hy]
    | cast j => simp [← F.map_comp, F.map_id, hF.map_zero, h]

/-- **The coend of an exact fibre functor is a flat module**, over every commutative ring. -/
theorem flat : Module.Flat R (Coend F) :=
  haveI := FibreIsom.flat hF hF
  Module.Flat.of_linearEquiv toIso

end MathlibExt.FibreCoend
