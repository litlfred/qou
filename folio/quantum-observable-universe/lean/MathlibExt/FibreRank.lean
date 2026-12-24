import MathlibExt.FibreAlternating
import MathlibExt.FibreIsomPoints
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite

/-!
# Ranks are detected by morphisms

Let `q : X ⊗ Y ⟶ Q` be a morphism of a symmetric category, `H` a symmetric fibre functor and `x ∈ H X`.
The rank of the linear map `y ↦ H q (x ⊗ y)` is less than `m` exactly when the vector `x ⊗ ⋯ ⊗ x` of the
fibre of `X^m` is killed by a morphism `rk q m` that depends only on `q` and `m`
(`map_rk_eq_zero_iff`). The morphism is the `m`-fold alternating product of `q`, read as a map out of
`X^m`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory Limits TensorProduct Module FibreCoend

universe w v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {R : Type w} [CommRing R]
  {H : FibreFunctor.{w, v, u} R C}

/-! ## Moving a factor to the other side -/

section mate

variable [RightRigidCategory C] {S T P : C}

/-- The map `S ⟶ P ⊗ T^*` that corresponds to `S ⊗ T ⟶ P`. -/
def mate (A : S ⊗ T ⟶ P) : S ⟶ P ⊗ Tᘁ :=
  (ρ_ S).inv ≫ S ◁ η_ T Tᘁ ≫ (α_ S T Tᘁ).inv ≫ A ▷ Tᘁ

theorem map_mate (A : S ⊗ T ⟶ P) (s : H.obj S) :
    H.map (mate A) s = H.mu _ _ ((H.map A ∘ₗ mu₂ S T s).rTensor _ (cop T Tᘁ)) := by
  have key : ∀ k : H.obj T ⊗[R] H.obj Tᘁ,
      H.map (A ▷ Tᘁ) (H.map (α_ S T Tᘁ).inv (H.mu _ _ (s ⊗ₜ H.mu _ _ k))) =
        H.mu _ _ ((H.map A ∘ₗ mu₂ S T s).rTensor _ k) := fun k => by
    induction k with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul a b =>
      rw [FibreFunctor.map_iso_inv (α_ S T Tᘁ) (H.assoc S T Tᘁ s a b), FibreFunctor.map_whiskerRight]
      rfl
  rw [mate, H.map_comp, H.map_comp, H.map_comp, FibreFunctor.map_iso_inv (ρ_ S) (H.right_unit S s),
    FibreFunctor.map_whiskerLeft, ← mu_cop, key]

theorem map_mate_eq_zero_iff (A : S ⊗ T ⟶ P) (s : H.obj S) :
    H.map (mate A) s = 0 ↔ ∀ t, H.map A (H.mu _ _ (s ⊗ₜ t)) = 0 := by
  rw [map_mate]
  constructor
  · intro h t
    have h0 := (H.mu _ _).injective (h.trans (map_zero _).symm)
    have h1 : ∀ (l : H.obj T →ₗ[R] H.obj P) (k : H.obj T ⊗[R] H.obj Tᘁ),
        TensorProduct.rid R _ (((FibreCoend.pair T Tᘁ).flip t).lTensor _ (l.rTensor _ k)) =
          l (TensorProduct.rid R _ (((FibreCoend.pair T Tᘁ).flip t).lTensor _ k)) := fun l k => by
      induction k with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul a b => simp
    have h2 := h1 (H.map A ∘ₗ mu₂ S T s) (cop T Tᘁ)
    rw [h0, map_zero, map_zero, zigzag_left] at h2
    exact h2.symm
  · intro h
    have h0 : H.map A ∘ₗ mu₂ S T s = 0 := LinearMap.ext h
    rw [h0, LinearMap.rTensor_zero, LinearMap.zero_apply, map_zero]

end mate

/-! ## Powers of vectors -/

variable (H) in
/-- The vector `v 0 ⊗ ⋯ ⊗ v (m-1)` of the fibre of `X^m`. -/
noncomputable def pv (X : C) : ∀ m, (Fin m → H.obj X) → H.obj (pow X m)
  | 0, _ => H.unit 1
  | m + 1, v => H.mu X (pow X m) (v 0 ⊗ₜ pv X m (Fin.tail v))

theorem pv_succ (X : C) (m : ℕ) (v : Fin (m + 1) → H.obj X) :
    pv H X (m + 1) v = H.mu X (pow X m) (v 0 ⊗ₜ pv H X m (Fin.tail v)) := rfl

/-- The vectors `v 0 ⊗ ⋯ ⊗ v (m-1)` span the fibre of `X^m`. -/
theorem eq_zero_of_pv {X : C} {m : ℕ} {M : Type*} [AddCommGroup M] [Module R M]
    {f : H.obj (pow X m) →ₗ[R] M} (h : ∀ v, f (pv H X m v) = 0) : f = 0 := by
  induction m generalizing M with
  | zero =>
    refine LinearMap.ext fun t => ?_
    obtain ⟨r, rfl⟩ := H.unit.surjective t
    have h1 : f (H.unit 1) = 0 := h Fin.elim0
    rw [FibreFunctor.unit_eq, map_smul, h1, smul_zero, LinearMap.zero_apply]
  | succ m ih =>
    refine dual_ext_mu (F := H) (X := X) (Y := pow X m) fun a s => ?_
    have h1 : f ∘ₗ mu₂ X (pow X m) a = 0 := ih fun v => by
      have h2 := h (Fin.cons a v)
      rwa [pv_succ, Fin.cons_zero, Fin.tail_cons] at h2
    exact LinearMap.congr_fun h1 s

/-! ## The alternating power of a morphism -/

variable [Abelian C] [Linear R C] [BraidedCategory C]

theorem map_tensorμ (sH : IsSymm H) {X X' Y Y' : C} (x : H.obj X) (x' : H.obj X') (y : H.obj Y)
    (y' : H.obj Y') :
    H.map (tensorμ X X' Y Y') (H.mu _ _ (H.mu _ _ (x ⊗ₜ x') ⊗ₜ H.mu _ _ (y ⊗ₜ y'))) =
      H.mu _ _ (H.mu _ _ (x ⊗ₜ y) ⊗ₜ H.mu _ _ (x' ⊗ₜ y')) := by
  have h := map_swap sH X' Y Y' x' y y'
  have e1 : tensorμ X X' Y Y' = (α_ X X' (Y ⊗ Y')).hom ≫
      X ◁ ((α_ X' Y Y').inv ≫ (β_ X' Y).hom ▷ Y' ≫ (α_ Y X' Y').hom) ≫
      (α_ X Y (X' ⊗ Y')).inv := by simp [tensorμ]
  rw [e1, H.map_comp, H.map_comp, H.assoc, FibreFunctor.map_whiskerLeft, h]
  exact FibreFunctor.map_iso_inv _ (H.assoc _ _ _ _ _ _)

/-- The alternating power `X^m ⊗ Y^m ⟶ Q^m` of a morphism `X ⊗ Y ⟶ Q`. -/
noncomputable def altPow {X Y Q : C} (q : X ⊗ Y ⟶ Q) : ∀ m, pow X m ⊗ pow Y m ⟶ pow Q m
  | 0 => (λ_ (𝟙_ C)).hom
  | m + 1 => tensorμ X (pow X m) Y (pow Y m) ≫ (q ⊗ₘ altPow q m) ≫ ins Q m

theorem map_altPow (sH : IsSymm H) {X Y Q : C} (q : X ⊗ Y ⟶ Q) (m : ℕ)
    (x : Fin m → H.obj X) (y : Fin m → H.obj Y) :
    H.map (altPow q m) (H.mu _ _ (pv H X m x ⊗ₜ pv H Y m y)) =
      alt H Q m fun i => H.map q (H.mu X Y (x i ⊗ₜ y i)) := by
  induction m with
  | zero => exact H.left_unit _ _
  | succ m ih =>
    have h := ih (Fin.tail x) (Fin.tail y)
    rw [altPow, H.map_comp, H.map_comp]
    refine (congrArg (fun t => H.map (ins Q m) (H.map (q ⊗ₘ altPow q m) t))
      (map_tensorμ sH (x 0) (pv H X m (Fin.tail x)) (y 0) (pv H Y m (Fin.tail y)))).trans ?_
    beta_reduce
    rw [H.mu_nat, h]
    rfl

variable [RightRigidCategory C]

/-- The morphism out of `X^m` that detects `rank < m`. -/
noncomputable def rk {X Y Q : C} (q : X ⊗ Y ⟶ Q) (m : ℕ) : pow X m ⟶ pow Q m ⊗ (pow Y m)ᘁ :=
  mate (altPow q m)

/-- **The rank of `y ↦ H q (x ⊗ y)` is less than `m` exactly when `rk q m` kills `x ⊗ ⋯ ⊗ x`.** -/
theorem map_rk_eq_zero_iff (hR : IsField R) (hH : H.IsExact) (sH : IsSymm H) {X Y Q : C}
    (q : X ⊗ Y ⟶ Q) (m : ℕ) (x : H.obj X) :
    H.map (rk q m) (pv H X m fun _ => x) = 0 ↔
      finrank R (LinearMap.range (H.map q ∘ₗ mu₂ X Y x)) < m := by
  letI := hR.toField
  haveI : Module.Finite R (H.obj Q) := (fibreComodule H Q).finite
  rw [rk, map_mate_eq_zero_iff]
  have h1 : (∀ t, H.map (altPow q m) (H.mu _ _ (pv H X m (fun _ => x) ⊗ₜ t)) = 0) ↔
      ∀ y : Fin m → H.obj Y, ¬ LinearIndependent R fun i => (H.map q ∘ₗ mu₂ X Y x) (y i) := by
    constructor
    · intro h y hy
      refine (alt_ne_zero_iff hR hH sH Q m _).2 hy ?_
      exact (map_altPow sH q m (fun _ => x) y).symm.trans (h _)
    · intro h
      have h2 : H.map (altPow q m) ∘ₗ mu₂ _ _ (pv H X m fun _ => x) = 0 := eq_zero_of_pv fun y => by
        have h3 := (alt_ne_zero_iff hR hH sH Q m _).not.2 (h y)
        exact (map_altPow sH q m (fun _ => x) y).trans (not_not.1 h3)
      exact LinearMap.congr_fun h2
  rw [h1, ← not_le]
  constructor
  · intro h hm
    obtain ⟨f, hf⟩ := exists_linearIndependent_of_le_finrank hm
    choose y hy using fun i => (f i).2
    refine h y ?_
    have h4 := hf.map' (Submodule.subtype _) (Submodule.ker_subtype _)
    convert h4 using 1
    exact funext hy
  · intro h y hy
    refine h ?_
    have h5 : LinearIndependent R fun i => (⟨(H.map q ∘ₗ mu₂ X Y x) (y i), ⟨y i, rfl⟩⟩ :
        LinearMap.range (H.map q ∘ₗ mu₂ X Y x)) :=
      LinearIndependent.of_comp (Submodule.subtype _) hy
    simpa using h5.fintype_card_le_finrank

end MathlibExt.FibreIsom
