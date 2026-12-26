import MathlibExt.FibreCoendAntipode
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.RingTheory.Coalgebra.TensorProduct

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The universal form of the coend of a fibre functor on a braided category

For a braided category `C` the form `r(t_X(ψ, x), t_Y(φ, y)) = (φ ⊗ ψ)(c_{X,Y}(x ⊗ y))` makes the
coend dual quasitriangular:

* `br_tmul`: `c_{X,Y}(x ⊗ y) = Σ y₀ ⊗ x₀ r(x₁, y₁)`,
* `rForm_conv_rInv`, `rInv_conv_rForm`: `r` is invertible for convolution,
* `rForm_mul_left`, `rForm_mul_right`: `r(ab, c) = r(a, c₁) r(b, c₂)`, `r(a, bc) = r(a₁, c) r(a₂, b)`,
* `rForm_comm`: `r(a₁, b₁) a₂ b₂ = b₁ a₁ r(a₂, b₂)`.

`balancing_iff`: a functional `φ` acts on tensor products by the double braiding times its actions
on the factors exactly when `φ(ab) = r(b₁, a₁) r(a₂, b₂) φ(a₃) φ(b₃)`.

The method: a functional on `A ⊗ A` is determined by its action on all `F X ⊗ F Y` (`act₂`), and
convolution is composition there (`act₂_conv`).
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory TensorProduct Module

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {F : FibreFunctor.{w, v, u} R C}

/-! ## Functionals on `A ⊗ A` act on `F X ⊗ F Y` -/

/-- `Σ_{i,j} Φ(t(e^i, x) ⊗ t(f^j, y)) e_i ⊗ f_j`. -/
noncomputable def act₂ (Φ : Dual R (Coend F ⊗[R] Coend F)) (X Y : C) :
    F.obj X ⊗[R] F.obj Y →ₗ[R] F.obj X ⊗[R] F.obj Y :=
  ∑ i, ∑ j, (Φ ∘ₗ TensorProduct.map (coeff X (F.e' X i)) (coeff Y (F.e' Y j))).smulRight
    (F.e X i ⊗ₜ F.e Y j)

theorem act₂_tmul (Φ : Dual R (Coend F ⊗[R] Coend F)) (X Y : C) (x : F.obj X) (y : F.obj Y) :
    act₂ Φ X Y (x ⊗ₜ y)
      = ∑ i, ∑ j, Φ (coeff X (F.e' X i) x ⊗ₜ coeff Y (F.e' Y j) y) • (F.e X i ⊗ₜ[R] F.e Y j) := by
  simp [act₂, LinearMap.sum_apply]

/-- The functional `ψ ⊗ φ` on `F X ⊗ F Y`. -/
noncomputable def dt {X Y : C} (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y)) :
    Dual R (F.obj X ⊗[R] F.obj Y) := LinearMap.mul' R R ∘ₗ TensorProduct.map ψ φ

@[simp] theorem dt_tmul {X Y : C} (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y)) (x : F.obj X)
    (y : F.obj Y) : dt ψ φ (x ⊗ₜ y) = ψ x * φ y := rfl

theorem dtens_eq {X Y : C} (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y))
    (u : F.obj X ⊗[R] F.obj Y) : dtens X Y ψ φ (F.mu X Y u) = dt ψ φ u := by
  induction u with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp

/-- `F X ⊗ F Y` is separated by the functionals `ψ ⊗ φ`. -/
theorem ext_dt {X Y : C} {u v : F.obj X ⊗[R] F.obj Y} (h : ∀ ψ φ, dt ψ φ u = dt ψ φ v) :
    u = v := by
  have key : ∀ (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y)) (u : F.obj X ⊗[R] F.obj Y),
      dt ψ φ u = φ (TensorProduct.lid R _ (ψ.rTensor (F.obj Y) u)) := fun ψ φ u => by
    induction u with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp
  refine F.ext_rTensor fun ψ => (TensorProduct.lid R (F.obj Y)).injective (F.ext_dual fun φ => ?_)
  rw [← key, ← key, h]

@[simp] theorem dt_act₂ (Φ : Dual R (Coend F ⊗[R] Coend F)) {X Y : C} (ψ : Dual R (F.obj X))
    (φ : Dual R (F.obj Y)) (x : F.obj X) (y : F.obj Y) :
    dt ψ φ (act₂ Φ X Y (x ⊗ₜ y)) = Φ (coeff X ψ x ⊗ₜ coeff Y φ y) := by
  conv_rhs => rw [← F.sum_e' X ψ, ← F.sum_e' Y φ]
  simp only [act₂_tmul, map_sum, map_smul, dt_tmul, LinearMap.sum_apply, LinearMap.smul_apply,
    TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.smul_tmul_smul, smul_eq_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => mul_comm _ _

/-- Functionals on `A ⊗ A` are determined by their actions. -/
theorem act₂_injective {Φ Φ' : Dual R (Coend F ⊗[R] Coend F)}
    (h : ∀ X Y x y, act₂ Φ X Y (x ⊗ₜ y) = act₂ Φ' X Y (x ⊗ₜ y)) : Φ = Φ' :=
  TensorProduct.ext (coend_ext₂ fun X ψ x Y φ y => by
    change Φ (_ ⊗ₜ _) = Φ' (_ ⊗ₜ _)
    rw [← dt_act₂, h, dt_act₂])

theorem act₂_iff {Φ Φ' : Dual R (Coend F ⊗[R] Coend F)} :
    Φ = Φ' ↔ ∀ X Y x y, act₂ Φ X Y (x ⊗ₜ y) = act₂ Φ' X Y (x ⊗ₜ y) :=
  ⟨fun h X Y x y => by rw [h], act₂_injective⟩

theorem comul_coeff_tmul (X Y : C) (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y)) (x : F.obj X)
    (y : F.obj Y) :
    Coalgebra.comul (R := R) (coeff X ψ x ⊗ₜ[R] coeff Y φ y)
      = ∑ i, ∑ j, (coeff X ψ (F.e X i) ⊗ₜ[R] coeff Y φ (F.e Y j))
          ⊗ₜ[R] (coeff X (F.e' X i) x ⊗ₜ[R] coeff Y (F.e' Y j) y) := by
  rw [TensorProduct.comul_tmul, comul_coeff, comul_coeff]
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum,
    TensorProduct.AlgebraTensorModule.tensorTensorTensorComm_tmul]
  try exact Finset.sum_comm

/-- Convolution on `A ⊗ A` is composition. -/
theorem act₂_conv (Φ Φ' : Dual R (Coend F ⊗[R] Coend F)) (X Y : C) (u : F.obj X ⊗[R] F.obj Y) :
    act₂ (conv Φ Φ') X Y u = act₂ Φ X Y (act₂ Φ' X Y u) := by
  induction u with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y =>
    refine ext_dt fun ψ φ => ?_
    rw [dt_act₂, act₂_tmul Φ']
    simp only [conv, LinearMap.comp_apply, comul_coeff_tmul, map_sum, map_smul, dt_act₂,
      TensorProduct.map_tmul, LinearMap.mul'_apply, smul_eq_mul]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => mul_comm _ _

theorem act₂_counit (X Y : C) (u : F.obj X ⊗[R] F.obj Y) :
    act₂ (Coalgebra.counit (R := R) (A := Coend F ⊗[R] Coend F)) X Y u = u := by
  induction u with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y =>
    refine ext_dt fun ψ φ => ?_
    rw [dt_act₂, TensorProduct.counit_tmul, counit_coeff, counit_coeff, dt_tmul, smul_eq_mul,
      mul_comm]

theorem FibreFunctor.assoc_inv (X Y Z : C) (x : F.obj X) (y : F.obj Y) (z : F.obj Z) :
    F.map (α_ X Y Z).inv (F.mu _ _ (x ⊗ₜ F.mu _ _ (y ⊗ₜ z))) = F.mu _ _ (F.mu _ _ (x ⊗ₜ y) ⊗ₜ z) :=
  FibreFunctor.map_iso_inv _ (F.assoc X Y Z x y z)

theorem comm_comm' {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (u : M ⊗[R] N) : TensorProduct.comm R N M (TensorProduct.comm R M N u) = u :=
  (TensorProduct.comm R M N).symm_apply_apply u

theorem act₂_comp_mul (φ : Dual R (Coend F)) (X Y : C) (u : F.obj X ⊗[R] F.obj Y) :
    F.mu X Y (act₂ (φ ∘ₗ LinearMap.mul' R (Coend F)) X Y u) = act φ (X ⊗ Y) (F.mu X Y u) := by
  induction u with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y =>
    rw [← (F.mu X Y).apply_symm_apply (act φ (X ⊗ Y) _)]
    congr 1
    refine ext_dt fun ψ χ => ?_
    rw [dt_act₂, ← dtens_eq, LinearEquiv.apply_symm_apply, dual_act, LinearMap.comp_apply,
      LinearMap.mul'_apply, coeff_mul_coeff]

theorem act₂_map (φ φ' : Dual R (Coend F)) (X Y : C) (x : F.obj X) (y : F.obj Y) :
    act₂ (LinearMap.mul' R R ∘ₗ TensorProduct.map φ φ') X Y (x ⊗ₜ y) = act φ X x ⊗ₜ act φ' Y y := by
  refine ext_dt fun ψ χ => ?_
  rw [dt_act₂, dt_tmul, dual_act, dual_act]; rfl

theorem dt_assoc {X Y Z : C} (χ : Dual R (F.obj Z)) (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y))
    (u : F.obj Z ⊗[R] F.obj X) (y : F.obj Y) :
    dtens Z (X ⊗ Y) χ (dtens X Y ψ φ) (F.map (α_ Z X Y).hom (F.mu _ _ (F.mu _ _ u ⊗ₜ y)))
      = dt χ ψ u * φ y := by
  induction u with
  | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb, add_mul]
  | tmul a b => rw [F.assoc]; simp [mul_assoc]

theorem dt_assoc_inv {X Y Z : C} (χ : Dual R (F.obj Z)) (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y))
    (y : F.obj Y) (u : F.obj Z ⊗[R] F.obj X) :
    dtens (Y ⊗ Z) X (dtens Y Z φ χ) ψ (F.map (α_ Y Z X).inv (F.mu _ _ (y ⊗ₜ F.mu _ _ u)))
      = φ y * dt χ ψ u := by
  induction u with
  | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb, mul_add]
  | tmul a b => rw [FibreFunctor.assoc_inv]; simp [mul_assoc]

theorem dt_map {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (ψ : Dual R (F.obj X'))
    (φ : Dual R (F.obj Y')) (u : F.obj X ⊗[R] F.obj Y) :
    dt ψ φ (TensorProduct.map (F.map f) (F.map g) u) = dt (ψ ∘ₗ F.map f) (φ ∘ₗ F.map g) u := by
  induction u with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp

theorem map_comm' {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (u : F.obj Y ⊗[R] F.obj X) :
    TensorProduct.comm R _ _ (TensorProduct.map (F.map g) (F.map f) u)
      = TensorProduct.map (F.map f) (F.map g) (TensorProduct.comm R _ _ u) :=
  (TensorProduct.map_comm (F.map f) (F.map g) u).symm

/-- The functional on `A ⊗ A` of a natural family of endomorphisms of `F X ⊗ F Y`. -/
noncomputable def ofNat₂ (b : ∀ X Y : C, F.obj X ⊗[R] F.obj Y →ₗ[R] F.obj X ⊗[R] F.obj Y)
    (hb : ∀ {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : F.obj X) (y : F.obj Y),
      b X' Y' (F.map f x ⊗ₜ F.map g y) = TensorProduct.map (F.map f) (F.map g) (b X Y (x ⊗ₜ y))) :
    Dual R (Coend F ⊗[R] Coend F) := by
  refine TensorProduct.lift (lift (fun X => LinearMap.mk₂ R
    (fun ψ x => lift (fun Y => LinearMap.mk₂ R (fun φ y => dt ψ φ (b X Y (x ⊗ₜ y))) ?_ ?_ ?_ ?_) ?_)
    ?_ ?_ ?_ ?_) ?_)
  · intro φ φ' y
    simp only [dt, TensorProduct.map_add_right, LinearMap.comp_add, LinearMap.add_apply]
  · intro r φ y
    simp only [dt, TensorProduct.map_smul_right, LinearMap.comp_smul, LinearMap.smul_apply]
  · intro φ y y'
    simp only [TensorProduct.tmul_add, map_add]
  · intro r φ y
    simp only [TensorProduct.tmul_smul, map_smul]
  · intro Y Y' g φ y
    change dt ψ (φ ∘ₗ F.map g) (b X Y (x ⊗ₜ y)) = dt ψ φ (b X Y' (x ⊗ₜ F.map g y))
    conv_rhs => rw [← F.map_id X x, hb, dt_map, comp_map_id]
  · intro ψ ψ' x
    refine coend_ext fun Y φ y => ?_
    simp only [lift_coeff, LinearMap.add_apply, LinearMap.mk₂_apply, dt, TensorProduct.map_add_left,
      LinearMap.comp_add]
  · intro r ψ x
    refine coend_ext fun Y φ y => ?_
    simp only [lift_coeff, LinearMap.smul_apply, LinearMap.mk₂_apply, dt,
      TensorProduct.map_smul_left, LinearMap.comp_smul]
  · intro ψ x x'
    refine coend_ext fun Y φ y => ?_
    simp only [lift_coeff, LinearMap.add_apply, LinearMap.mk₂_apply, TensorProduct.add_tmul, map_add]
    try (erw [lift_coeff, lift_coeff]; simp only [LinearMap.mk₂_apply])
    try rfl
  · intro r ψ x
    refine coend_ext fun Y φ y => ?_
    simp only [lift_coeff, LinearMap.smul_apply, LinearMap.mk₂_apply, ← TensorProduct.smul_tmul',
      map_smul]
  · intro X X' f ψ x
    refine coend_ext fun Y φ y => ?_
    simp only [lift_coeff, LinearMap.mk₂_apply]
    conv_rhs => rw [← F.map_id Y y, hb, dt_map, comp_map_id]

theorem act₂_ofNat₂ (b : ∀ X Y : C, F.obj X ⊗[R] F.obj Y →ₗ[R] F.obj X ⊗[R] F.obj Y)
    (hb : ∀ {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : F.obj X) (y : F.obj Y),
      b X' Y' (F.map f x ⊗ₜ F.map g y) = TensorProduct.map (F.map f) (F.map g) (b X Y (x ⊗ₜ y)))
    (X Y : C) (u : F.obj X ⊗[R] F.obj Y) : act₂ (ofNat₂ b hb) X Y u = b X Y u := by
  induction u with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y =>
    refine ext_dt fun ψ φ => ?_
    rw [dt_act₂, ofNat₂, TensorProduct.lift.tmul, lift_coeff, LinearMap.mk₂_apply, lift_coeff,
      LinearMap.mk₂_apply]

/-! ## The braiding form -/

variable [BraidedCategory C]

/-- The braiding on fibres, `F X ⊗ F Y → F Y ⊗ F X`. -/
noncomputable def br (X Y : C) : F.obj X ⊗[R] F.obj Y →ₗ[R] F.obj Y ⊗[R] F.obj X :=
  (F.mu Y X).symm.toLinearMap ∘ₗ F.map (β_ X Y).hom ∘ₗ (F.mu X Y).toLinearMap

/-- The inverse braiding on fibres. -/
noncomputable def brInv (X Y : C) : F.obj Y ⊗[R] F.obj X →ₗ[R] F.obj X ⊗[R] F.obj Y :=
  (F.mu X Y).symm.toLinearMap ∘ₗ F.map (β_ X Y).inv ∘ₗ (F.mu Y X).toLinearMap

theorem mu_br (X Y : C) (u : F.obj X ⊗[R] F.obj Y) :
    F.mu Y X (br X Y u) = F.map (β_ X Y).hom (F.mu X Y u) := LinearEquiv.apply_symm_apply _ _

theorem mu_brInv (X Y : C) (u : F.obj Y ⊗[R] F.obj X) :
    F.mu X Y (brInv X Y u) = F.map (β_ X Y).inv (F.mu Y X u) := LinearEquiv.apply_symm_apply _ _

theorem brInv_br (X Y : C) (u : F.obj X ⊗[R] F.obj Y) : brInv X Y (br X Y u) = u :=
  (F.mu X Y).injective <| by rw [mu_brInv, mu_br, ← F.map_comp, Iso.hom_inv_id, F.map_id]

theorem br_brInv (X Y : C) (u : F.obj Y ⊗[R] F.obj X) : br X Y (brInv X Y u) = u :=
  (F.mu Y X).injective <| by rw [mu_br, mu_brInv, ← F.map_comp, Iso.inv_hom_id, F.map_id]

theorem br_nat {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : F.obj X) (y : F.obj Y) :
    br X' Y' (F.map f x ⊗ₜ F.map g y) = TensorProduct.map (F.map g) (F.map f) (br X Y (x ⊗ₜ y)) := by
  have h : ∀ u : F.obj Y ⊗[R] F.obj X,
      F.mu Y' X' (TensorProduct.map (F.map g) (F.map f) u) = F.map (g ⊗ₘ f) (F.mu Y X u) :=
    fun u => by
      induction u with
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul a b => rw [F.mu_nat, TensorProduct.map_tmul]
  refine (F.mu Y' X').injective ?_
  rw [h, mu_br, mu_br, ← F.mu_nat, ← F.map_comp, ← F.map_comp, BraidedCategory.braiding_naturality]

theorem brInv_nat {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : F.obj X) (y : F.obj Y) :
    brInv X' Y' (F.map g y ⊗ₜ F.map f x)
      = TensorProduct.map (F.map f) (F.map g) (brInv X Y (y ⊗ₜ x)) := by
  have h : ∀ u : F.obj X ⊗[R] F.obj Y,
      br X' Y' (TensorProduct.map (F.map f) (F.map g) u)
        = TensorProduct.map (F.map g) (F.map f) (br X Y u) := fun u => by
      induction u with
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul a b => rw [TensorProduct.map_tmul, br_nat]
  rw [← brInv_br X' Y' (TensorProduct.map (F.map f) (F.map g) (brInv X Y (y ⊗ₜ x))), h, br_brInv,
    TensorProduct.map_tmul]

theorem comm_br_nat {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : F.obj X) (y : F.obj Y) :
    ((TensorProduct.comm R _ _).toLinearMap ∘ₗ br X' Y') (F.map f x ⊗ₜ F.map g y)
      = TensorProduct.map (F.map f) (F.map g)
        (((TensorProduct.comm R _ _).toLinearMap ∘ₗ br X Y) (x ⊗ₜ y)) := by
  change TensorProduct.comm R _ _ (br _ _ _) = _
  rw [br_nat, map_comm']; rfl

theorem brInv_comm_nat {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : F.obj X) (y : F.obj Y) :
    (brInv X' Y' ∘ₗ (TensorProduct.comm R _ _).toLinearMap) (F.map f x ⊗ₜ F.map g y)
      = TensorProduct.map (F.map f) (F.map g)
        ((brInv X Y ∘ₗ (TensorProduct.comm R _ _).toLinearMap) (x ⊗ₜ y)) := by
  change brInv _ _ (_ ⊗ₜ _) = _
  rw [brInv_nat]; rfl

/-- **The universal form** `r(t_X(ψ, x), t_Y(φ, y)) = (φ ⊗ ψ)(c_{X,Y}(x ⊗ y))`. -/
noncomputable def rForm : Dual R (Coend F ⊗[R] Coend F) := ofNat₂ _ comm_br_nat

/-- Its convolution inverse, from the inverse braiding. -/
noncomputable def rInv : Dual R (Coend F ⊗[R] Coend F) := ofNat₂ _ brInv_comm_nat

theorem act₂_rForm (X Y : C) (u : F.obj X ⊗[R] F.obj Y) :
    act₂ rForm X Y u = TensorProduct.comm R _ _ (br X Y u) := act₂_ofNat₂ _ comm_br_nat X Y u

theorem act₂_rInv (X Y : C) (u : F.obj X ⊗[R] F.obj Y) :
    act₂ rInv X Y u = brInv X Y (TensorProduct.comm R _ _ u) := act₂_ofNat₂ _ brInv_comm_nat X Y u

/-- `c_{X,Y}(x ⊗ y) = Σ y₍₀₎ ⊗ x₍₀₎ r(x₍₁₎, y₍₁₎)`. -/
theorem br_tmul (X Y : C) (x : F.obj X) (y : F.obj Y) :
    br X Y (x ⊗ₜ y) = ∑ i, ∑ j, rForm (coeff X (F.e' X i) x ⊗ₜ coeff Y (F.e' Y j) y) •
      (F.e Y j ⊗ₜ[R] F.e X i) := by
  refine (TensorProduct.comm R _ _).injective ?_
  rw [← act₂_rForm, act₂_tmul]
  simp

theorem rForm_coeff (X Y : C) (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y)) (x : F.obj X)
    (y : F.obj Y) : rForm (coeff X ψ x ⊗ₜ coeff Y φ y) = dt φ ψ (br X Y (x ⊗ₜ y)) := by
  rw [← dt_act₂, act₂_rForm]
  generalize br X Y (x ⊗ₜ[R] y) = u
  induction u with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp [mul_comm]

/-- `r` is invertible for convolution. -/
theorem rForm_conv_rInv :
    conv rForm rInv = Coalgebra.counit (R := R) (A := Coend F ⊗[R] Coend F) :=
  act₂_injective fun X Y x y => by
    rw [act₂_conv, act₂_rInv, act₂_rForm, br_brInv, act₂_counit]; rfl

theorem rInv_conv_rForm :
    conv rInv rForm = Coalgebra.counit (R := R) (A := Coend F ⊗[R] Coend F) :=
  act₂_injective fun X Y x y => by
    rw [act₂_conv, act₂_rForm, act₂_rInv, comm_comm', act₂_counit, brInv_br]

/-- The form `r₂₁(a, b) = r(b, a)`, that is, the form with its arguments exchanged. -/
noncomputable def rFlip : Dual R (Coend F ⊗[R] Coend F) :=
  rForm ∘ₗ (TensorProduct.comm R _ _).toLinearMap

theorem act₂_rFlip (X Y : C) (u : F.obj X ⊗[R] F.obj Y) :
    act₂ rFlip X Y u = br Y X (TensorProduct.comm R _ _ u) := by
  induction u with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y =>
    refine ext_dt fun ψ φ => ?_
    rw [dt_act₂]
    exact rForm_coeff Y X φ ψ y x

/-! ## Balancing -/

/-- **The balancing criterion.** -/
theorem balancing_iff (φ : Dual R (Coend F)) :
    φ ∘ₗ LinearMap.mul' R (Coend F)
        = conv rFlip (conv rForm (LinearMap.mul' R R ∘ₗ TensorProduct.map φ φ)) ↔
      ∀ (X Y : C) (x : F.obj X) (y : F.obj Y), act φ (X ⊗ Y) (F.mu X Y (x ⊗ₜ y))
        = F.map ((β_ X Y).hom ≫ (β_ Y X).hom) (F.mu X Y (act φ X x ⊗ₜ act φ Y y)) := by
  have h : ∀ X Y x y, F.mu X Y (act₂ (conv rFlip (conv rForm
      (LinearMap.mul' R R ∘ₗ TensorProduct.map φ φ))) X Y (x ⊗ₜ y))
        = F.map ((β_ X Y).hom ≫ (β_ Y X).hom) (F.mu X Y (act φ X x ⊗ₜ act φ Y y)) :=
    fun X Y x y => by
      rw [act₂_conv, act₂_conv, act₂_map, act₂_rForm, act₂_rFlip]
      rw [comm_comm', mu_br, mu_br, F.map_comp]
  rw [act₂_iff]
  refine forall₂_congr fun X Y => forall₂_congr fun x y => ?_
  rw [← h, ← act₂_comp_mul]
  exact (F.mu X Y).injective.eq_iff.symm

/-! ## The axioms of a dual quasitriangular structure -/

theorem rForm_mul_left_coeff (X Y Z : C) (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y))
    (χ : Dual R (F.obj Z)) (x : F.obj X) (y : F.obj Y) (z : F.obj Z) :
    rForm ((coeff X ψ x * coeff Y φ y) ⊗ₜ coeff Z χ z)
      = ∑ k, rForm (coeff X ψ x ⊗ₜ coeff Z χ (F.e Z k))
          * rForm (coeff Y φ y ⊗ₜ coeff Z (F.e' Z k) z) := by
  have h : ∀ k, rForm (coeff Y φ y ⊗ₜ coeff Z (F.e' Z k) z)
      = ∑ j, rForm (coeff Y (F.e' Y j) y ⊗ₜ coeff Z (F.e' Z k) z) * φ (F.e Y j) := fun k => by
    conv_lhs => rw [← F.sum_e' Y φ]
    simp [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', mul_comm]
  rw [coeff_mul_coeff, rForm_coeff, ← dtens_eq, mu_br, BraidedCategory.braiding_tensor_left_hom]
  simp only [F.map_comp]
  rw [F.assoc, FibreFunctor.map_whiskerLeft, ← mu_br, br_tmul]
  simp only [map_sum, map_smul, TensorProduct.tmul_sum, TensorProduct.tmul_smul]
  simp only [FibreFunctor.assoc_inv, FibreFunctor.map_whiskerRight,
    ← mu_br, dt_assoc, ← rForm_coeff, h, Finset.mul_sum, smul_eq_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring

theorem rForm_mul_right_coeff (X Y Z : C) (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y))
    (χ : Dual R (F.obj Z)) (x : F.obj X) (y : F.obj Y) (z : F.obj Z) :
    rForm (coeff X ψ x ⊗ₜ (coeff Y φ y * coeff Z χ z))
      = ∑ i, rForm (coeff X ψ (F.e X i) ⊗ₜ coeff Z χ z)
          * rForm (coeff X (F.e' X i) x ⊗ₜ coeff Y φ y) := by
  have h : ∀ i, rForm (coeff X (F.e' X i) x ⊗ₜ coeff Y φ y)
      = ∑ j, rForm (coeff X (F.e' X i) x ⊗ₜ coeff Y (F.e' Y j) y) * φ (F.e Y j) := fun i => by
    conv_lhs => rw [← F.sum_e' Y φ]
    simp [TensorProduct.tmul_sum, TensorProduct.tmul_smul, mul_comm]
  rw [coeff_mul_coeff, rForm_coeff, ← dtens_eq, mu_br, BraidedCategory.braiding_tensor_right_hom]
  simp only [F.map_comp]
  rw [FibreFunctor.assoc_inv, FibreFunctor.map_whiskerRight, ← mu_br,
    br_tmul]
  simp only [map_sum, map_smul, TensorProduct.sum_tmul, ← TensorProduct.smul_tmul']
  simp only [F.assoc, FibreFunctor.map_whiskerLeft, ← mu_br, dt_assoc_inv, ← rForm_coeff, h,
    Finset.mul_sum, smul_eq_mul]
  exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring

theorem rForm_comm_coeff (X Y : C) (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y))
    (x : F.obj X) (y : F.obj Y) :
    ∑ i, ∑ j, rForm (coeff X ψ (F.e X i) ⊗ₜ coeff Y φ (F.e Y j))
        • (coeff X (F.e' X i) x * coeff Y (F.e' Y j) y)
      = ∑ i, ∑ j, rForm (coeff X (F.e' X i) x ⊗ₜ coeff Y (F.e' Y j) y)
        • (coeff Y φ (F.e Y j) * coeff X ψ (F.e X i)) := by
  have h : ∑ i, ∑ j, rForm (coeff X ψ (F.e X i) ⊗ₜ coeff Y φ (F.e Y j))
        • dtens X Y (F.e' X i) (F.e' Y j) = dtens Y X φ ψ ∘ₗ F.map (β_ X Y).hom :=
    dual_ext_mu fun x y => by
      rw [LinearMap.comp_apply, ← mu_br, dtens_eq, ← rForm_coeff]
      conv_rhs => rw [← F.sum_e X x, ← F.sum_e Y y]
      simp only [LinearMap.sum_apply, LinearMap.smul_apply, dtens_mu, map_sum, map_smul,
        TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.smul_tmul_smul, smul_eq_mul]
      first
        | exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring
        | (rw [Finset.sum_comm]
           exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring)
  simp only [coeff_mul_coeff]
  have h1 := congrArg (fun ω => coeff (X ⊗ Y) ω (F.mu X Y (x ⊗ₜ y))) h
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply] at h1
  rw [h1, coeff_dinat, ← mu_br, br_tmul]
  simp only [map_sum, map_smul]

/-- `r(ab, c) = r(a, c₍₁₎) r(b, c₍₂₎)`. -/
theorem rForm_mul_left (a b c : Coend F) :
    rForm ((a * b) ⊗ₜ c) = LinearMap.mul' R R (TensorProduct.map
      (TensorProduct.curry rForm a) (TensorProduct.curry rForm b) (Coalgebra.comul (R := R) c)) := by
  refine coend_induction (p := fun a => rForm ((a * b) ⊗ₜ c) = LinearMap.mul' R R
    (TensorProduct.map (TensorProduct.curry rForm a) (TensorProduct.curry rForm b)
      (Coalgebra.comul (R := R) c))) (by simp) (fun X ψ x => ?_) (fun a a' h h' => by
      simp only [add_mul, TensorProduct.add_tmul, map_add, h, h', TensorProduct.map_add_left,
        LinearMap.add_apply]) a
  refine coend_induction (p := fun b => rForm ((coeff X ψ x * b) ⊗ₜ c) = LinearMap.mul' R R
    (TensorProduct.map (TensorProduct.curry rForm (coeff X ψ x)) (TensorProduct.curry rForm b)
      (Coalgebra.comul (R := R) c))) (by simp) (fun Y φ y => ?_) (fun a a' h h' => by
      simp only [mul_add, TensorProduct.add_tmul, map_add, h, h', TensorProduct.map_add_right,
        LinearMap.add_apply]) b
  refine coend_induction (p := fun c => rForm ((coeff X ψ x * coeff Y φ y) ⊗ₜ c)
    = LinearMap.mul' R R (TensorProduct.map (TensorProduct.curry rForm (coeff X ψ x))
      (TensorProduct.curry rForm (coeff Y φ y)) (Coalgebra.comul (R := R) c))) (by simp)
    (fun Z χ z => ?_) (fun a a' h h' => by simp only [TensorProduct.tmul_add, map_add, h, h']) c
  beta_reduce
  rw [rForm_mul_left_coeff, comul_coeff]
  simp

/-- `r(a, bc) = r(a₍₁₎, c) r(a₍₂₎, b)`. -/
theorem rForm_mul_right (a b c : Coend F) :
    rForm (a ⊗ₜ (b * c)) = LinearMap.mul' R R (TensorProduct.map
      ((TensorProduct.curry rForm).flip c) ((TensorProduct.curry rForm).flip b)
      (Coalgebra.comul (R := R) a)) := by
  refine coend_induction (p := fun b => rForm (a ⊗ₜ (b * c)) = LinearMap.mul' R R
    (TensorProduct.map ((TensorProduct.curry rForm).flip c) ((TensorProduct.curry rForm).flip b)
      (Coalgebra.comul (R := R) a))) (by simp) (fun Y φ y => ?_) (fun a a' h h' => by
      simp only [add_mul, TensorProduct.tmul_add, map_add, h, h', TensorProduct.map_add_right,
        LinearMap.add_apply]) b
  refine coend_induction (p := fun c => rForm (a ⊗ₜ (coeff Y φ y * c)) = LinearMap.mul' R R
    (TensorProduct.map ((TensorProduct.curry rForm).flip c)
      ((TensorProduct.curry rForm).flip (coeff Y φ y)) (Coalgebra.comul (R := R) a))) (by simp)
      (fun Z χ z => ?_) (fun a a' h h' => by
      simp only [mul_add, TensorProduct.tmul_add, map_add, h, h', TensorProduct.map_add_left,
        LinearMap.add_apply]) c
  refine coend_induction (p := fun a => rForm (a ⊗ₜ (coeff Y φ y * coeff Z χ z))
    = LinearMap.mul' R R (TensorProduct.map ((TensorProduct.curry rForm).flip (coeff Z χ z))
      ((TensorProduct.curry rForm).flip (coeff Y φ y)) (Coalgebra.comul (R := R) a))) (by simp)
    (fun X ψ x => ?_) (fun a a' h h' => by simp only [TensorProduct.add_tmul, map_add, h, h']) a
  beta_reduce
  rw [rForm_mul_right_coeff, comul_coeff]
  simp

/-- `r(a₍₁₎, b₍₁₎) a₍₂₎ b₍₂₎ = b₍₁₎ a₍₁₎ r(a₍₂₎, b₍₂₎)`. -/
theorem rForm_comm (t : Coend F ⊗[R] Coend F) :
    TensorProduct.lid R _ (TensorProduct.map rForm (LinearMap.mul' R (Coend F))
        (Coalgebra.comul (R := R) t))
      = TensorProduct.rid R _ (TensorProduct.map
        (LinearMap.mul' R (Coend F) ∘ₗ (TensorProduct.comm R _ _).toLinearMap) rForm
        (Coalgebra.comul (R := R) t)) := by
  refine LinearMap.congr_fun (f := (TensorProduct.lid R _).toLinearMap ∘ₗ
    TensorProduct.map rForm (LinearMap.mul' R (Coend F)) ∘ₗ Coalgebra.comul (R := R))
    (g := (TensorProduct.rid R _).toLinearMap ∘ₗ TensorProduct.map
      (LinearMap.mul' R (Coend F) ∘ₗ (TensorProduct.comm R _ _).toLinearMap) rForm ∘ₗ
      Coalgebra.comul (R := R)) (TensorProduct.ext (coend_ext₂ fun X ψ x Y φ y => ?_)) t
  simp only [LinearMap.compr₂_apply, LinearMap.compr₂ₛₗ_apply, TensorProduct.mk_apply, LinearMap.comp_apply,
    comul_coeff_tmul, map_sum, TensorProduct.map_tmul, LinearEquiv.coe_coe,
    TensorProduct.lid_tmul, TensorProduct.rid_tmul, TensorProduct.comm_tmul, LinearMap.mul'_apply]
  exact rForm_comm_coeff X Y ψ φ x y

end MathlibExt.FibreCoend
