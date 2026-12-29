import MathlibExt.FibreCoend
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# The algebra of isomorphisms between two fibre functors

For fibre functors `F`, `G` on a monoidal category `C`, the module `Iso F G = ∫^X (F X)^* ⊗ G X` is
spanned by the symbols `t_X(ψ, x)` with `ψ` a functional on `F X` and `x ∈ G X`. The product
`t_X(ψ, x) t_Y(φ, y) = t_{X ⊗ Y}(ψ ⊗ φ, x ⊗ y)` makes it an `R`-algebra. If `C` is braided and `F`, `G`
carry the braiding to the exchange of factors, the algebra is commutative. For `F = G` it is the coend
of `FibreCoend`.

Reference: P. Deligne, *Catégories tannakiennes*, The Grothendieck Festschrift II (1990), §1.
-/

set_option autoImplicit false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory TensorProduct Module FibreCoend

universe w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F G : FibreFunctor.{w, v, u} R C)

/-- The formal symbols. -/
abbrev Sym : Type max u w := Σ X : C, Dual R (F.obj X) × G.obj X

/-- The relations: bilinearity, and `t(ψ ∘ F f, x) = t(ψ, G f x)`. -/
inductive Rel : (Sym F G →₀ R) → Prop
  | add_left (X : C) (ψ φ : Dual R (F.obj X)) (x : G.obj X) :
      Rel (.single ⟨X, ψ + φ, x⟩ 1 - (.single ⟨X, ψ, x⟩ 1 + .single ⟨X, φ, x⟩ 1))
  | smul_left (X : C) (r : R) (ψ : Dual R (F.obj X)) (x : G.obj X) :
      Rel (.single ⟨X, r • ψ, x⟩ 1 - r • .single ⟨X, ψ, x⟩ 1)
  | add_right (X : C) (ψ : Dual R (F.obj X)) (x y : G.obj X) :
      Rel (.single ⟨X, ψ, x + y⟩ 1 - (.single ⟨X, ψ, x⟩ 1 + .single ⟨X, ψ, y⟩ 1))
  | smul_right (X : C) (r : R) (ψ : Dual R (F.obj X)) (x : G.obj X) :
      Rel (.single ⟨X, ψ, r • x⟩ 1 - r • .single ⟨X, ψ, x⟩ 1)
  | dinat {X Y : C} (f : X ⟶ Y) (ψ : Dual R (F.obj Y)) (x : G.obj X) :
      Rel (.single ⟨X, ψ ∘ₗ F.map f, x⟩ 1 - .single ⟨Y, ψ, G.map f x⟩ 1)

/-- The module `∫^X (F X)^* ⊗ G X`. -/
def Iso : Type max u w := (Sym F G →₀ R) ⧸ Submodule.span R {a | Rel F G a}

noncomputable instance : AddCommGroup (Iso F G) := inferInstanceAs (AddCommGroup (_ ⧸ _))
noncomputable instance : Module R (Iso F G) := inferInstanceAs (Module R (_ ⧸ _))

variable {F G}

/-- The class `t_X(ψ, x)`. -/
noncomputable def tc (X : C) : Dual R (F.obj X) →ₗ[R] G.obj X →ₗ[R] Iso F G :=
  LinearMap.mk₂ R (fun ψ x => Submodule.Quotient.mk (.single ⟨X, ψ, x⟩ 1))
    (fun ψ φ x => (Submodule.Quotient.eq _).2 (Submodule.subset_span (.add_left X ψ φ x)))
    (fun r ψ x => (Submodule.Quotient.eq _).2 (Submodule.subset_span (.smul_left X r ψ x)))
    (fun ψ x y => (Submodule.Quotient.eq _).2 (Submodule.subset_span (.add_right X ψ x y)))
    (fun r ψ x => (Submodule.Quotient.eq _).2 (Submodule.subset_span (.smul_right X r ψ x)))

theorem tc_dinat {X Y : C} (f : X ⟶ Y) (ψ : Dual R (F.obj Y)) (x : G.obj X) :
    tc (F := F) X (ψ ∘ₗ F.map f) x = tc Y ψ (G.map f x) :=
  (Submodule.Quotient.eq _).2 (Submodule.subset_span (.dinat f ψ x))

variable {W : Type*} [AddCommGroup W] [Module R W]

theorem ext {f g : Iso F G →ₗ[R] W} (h : ∀ X ψ x, f (tc X ψ x) = g (tc X ψ x)) : f = g := by
  refine Submodule.linearMap_qext _ (Finsupp.lhom_ext' fun s => LinearMap.ext_ring ?_)
  exact h s.1 s.2.1 s.2.2

/-- A family of bilinear maps that respects the relations gives a linear map. -/
noncomputable def lift (b : ∀ X, Dual R (F.obj X) →ₗ[R] G.obj X →ₗ[R] W)
    (hb : ∀ (X Y : C) (f : X ⟶ Y) (ψ : Dual R (F.obj Y)) (x : G.obj X),
      b X (ψ ∘ₗ F.map f) x = b Y ψ (G.map f x)) : Iso F G →ₗ[R] W :=
  Submodule.liftQ _ (Finsupp.linearCombination R fun s : Sym F G => b s.1 s.2.1 s.2.2) <| by
    rw [Submodule.span_le]
    intro a ha
    rw [SetLike.mem_coe, LinearMap.mem_ker]
    cases ha <;> simp [hb _ _ _ _ _]

@[simp] theorem lift_tc (b : ∀ X, Dual R (F.obj X) →ₗ[R] G.obj X →ₗ[R] W)
    (hb : ∀ (X Y : C) (f : X ⟶ Y) (ψ : Dual R (F.obj Y)) (x : G.obj X),
      b X (ψ ∘ₗ F.map f) x = b Y ψ (G.map f x))
    (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X) : lift b hb (tc X ψ x) = b X ψ x := by
  change Finsupp.linearCombination R (fun s : Sym F G => b s.1 s.2.1 s.2.2) (.single ⟨X, ψ, x⟩ 1) = _
  simp

theorem ext₂ {f g : Iso F G →ₗ[R] Iso F G →ₗ[R] W}
    (h : ∀ X ψ x Y φ y, f (tc X ψ x) (tc Y φ y) = g (tc X ψ x) (tc Y φ y)) : f = g :=
  ext fun X ψ x => ext fun Y φ y => h X ψ x Y φ y

theorem induction {p : Iso F G → Prop} (h0 : p 0) (h : ∀ X ψ x, p (tc X ψ x))
    (ha : ∀ a b, p a → p b → p (a + b)) (a : Iso F G) : p a := by
  obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ a
  induction a using Finsupp.induction_linear with
  | zero => exact h0
  | add a b h1 h2 => exact ha _ _ h1 h2
  | single s r =>
    have h1 : (Submodule.Quotient.mk (.single s r) : Iso F G) = tc s.1 (r • s.2.1) s.2.2 := by
      rw [map_smul, LinearMap.smul_apply]
      change _ = r • Submodule.Quotient.mk (Finsupp.single s (1 : R))
      rw [show Finsupp.single s r = r • Finsupp.single s (1 : R) by rw [Finsupp.smul_single, smul_eq_mul, mul_one]]; rfl
    exact h1 ▸ h _ _ _

/-! ## The product -/

/-- Left multiplication by `t_X(ψ, x)`. -/
noncomputable def mulTc (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X) : Iso F G →ₗ[R] Iso F G :=
  lift (fun Y => LinearMap.mk₂ R (fun φ y => tc (X ⊗ Y) (dtens X Y ψ φ) (mu₂ X Y x y))
      (fun _ _ _ => by simp only [map_add, LinearMap.add_apply])
      (fun _ _ _ => by simp only [map_smul, LinearMap.smul_apply])
      (fun _ _ _ => by simp only [map_add])
      (fun _ _ _ => by simp only [map_smul]))
    fun Y Y' f φ y => by
      change tc _ (dtens X Y ψ (φ ∘ₗ F.map f)) (G.mu X Y (x ⊗ₜ y))
        = tc _ (dtens X Y' ψ φ) (G.mu X Y' (x ⊗ₜ G.map f y))
      conv_lhs => rw [← comp_map_id ψ, ← dtens_map, tc_dinat, G.mu_nat, G.map_id]

theorem mulTc_tc (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X) (Y : C)
    (φ : Dual R (F.obj Y)) (y : G.obj Y) :
    mulTc X ψ x (tc Y φ y) = tc (X ⊗ Y) (dtens X Y ψ φ) (G.mu X Y (x ⊗ₜ y)) :=
  lift_tc _ _ Y φ y

/-- The product. -/
noncomputable def mul : Iso F G →ₗ[R] Iso F G →ₗ[R] Iso F G :=
  lift (fun X => LinearMap.mk₂ R (mulTc X)
      (fun _ _ _ => ext fun _ _ _ => by simp only [mulTc_tc, map_add, LinearMap.add_apply])
      (fun _ _ _ => ext fun _ _ _ => by simp only [mulTc_tc, map_smul, LinearMap.smul_apply])
      (fun _ _ _ => ext fun _ _ _ => by
        simp only [mulTc_tc, map_add, LinearMap.add_apply, TensorProduct.add_tmul])
      (fun _ _ _ => ext fun _ _ _ => by
        simp only [mulTc_tc, map_smul, LinearMap.smul_apply, ← TensorProduct.smul_tmul']))
    fun X X' f ψ x => ext fun Y φ y => by
      change mulTc X (ψ ∘ₗ F.map f) x _ = mulTc X' ψ (G.map f x) _
      rw [mulTc_tc, mulTc_tc]
      conv_lhs => rw [← comp_map_id φ, ← dtens_map, tc_dinat, G.mu_nat, G.map_id]

theorem mul_tc (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X) (Y : C) (φ : Dual R (F.obj Y))
    (y : G.obj Y) : mul (tc X ψ x) (tc Y φ y) = tc (X ⊗ Y) (dtens X Y ψ φ) (G.mu X Y (x ⊗ₜ y)) := by
  rw [mul, lift_tc]
  exact mulTc_tc X ψ x Y φ y

/-- The unit `t_𝟙(1, 1)`. -/
noncomputable def one : Iso F G := tc (𝟙_ C) F.unit.symm.toLinearMap (G.unit 1)

theorem mul_assoc' (a b c : Iso F G) : mul (mul a b) c = mul a (mul b c) := by
  have h : (LinearMap.compr₂ mul mul : Iso F G →ₗ[R] Iso F G →ₗ[R] Iso F G →ₗ[R] Iso F G)
      = (LinearMap.llcomp R (Iso F G) (Iso F G) (Iso F G) ∘ₗ mul).compl₂ mul := by
    refine ext₂ fun X ψ x Y φ y => ext fun Z χ z => ?_
    simp only [LinearMap.compr₂_apply, LinearMap.comp_apply, LinearMap.compl₂_apply,
      LinearMap.llcomp_apply, mul_tc]
    rw [← G.assoc X Y Z, ← tc_dinat]
    congr 2
    refine dual_ext_mu fun u z => ?_
    obtain ⟨u, rfl⟩ := (F.mu X Y).surjective u
    induction u with
    | add u v hu hv => simp only [map_add, TensorProduct.add_tmul, hu, hv]
    | tmul x y => simp [F.assoc, _root_.mul_assoc]
  exact LinearMap.congr_fun (LinearMap.congr_fun₂ h a b) c

theorem one_mul' (a : Iso F G) : mul one a = a := by
  have h : mul one = (LinearMap.id : Iso F G →ₗ[R] Iso F G) := ext fun X ψ x => by
    rw [one, mul_tc, LinearMap.id_apply]
    conv_rhs => rw [← G.left_unit X x, ← tc_dinat]
    congr 2
    refine dual_ext_mu fun u x => ?_
    obtain ⟨r, rfl⟩ := F.unit.surjective u
    have h1 : F.unit r = r • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
    simp only [LinearMap.comp_apply, dtens_mu, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply]
    rw [h1, ← TensorProduct.smul_tmul', map_smul, map_smul, map_smul, F.left_unit, smul_eq_mul]
  exact LinearMap.congr_fun h a

theorem mul_one' (a : Iso F G) : mul a one = a := by
  have h : mul.flip one = (LinearMap.id : Iso F G →ₗ[R] Iso F G) := ext fun X ψ x => by
    rw [LinearMap.flip_apply, one, mul_tc, LinearMap.id_apply]
    conv_rhs => rw [← G.right_unit X x, ← tc_dinat]
    congr 2
    refine dual_ext_mu fun x u => ?_
    obtain ⟨r, rfl⟩ := F.unit.surjective u
    have h1 : F.unit r = r • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
    simp only [LinearMap.comp_apply, dtens_mu, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply]
    rw [h1, TensorProduct.tmul_smul, map_smul, map_smul, map_smul, F.right_unit, smul_eq_mul, mul_comm]
  exact LinearMap.congr_fun h a

noncomputable instance : Mul (Iso F G) := ⟨fun a b => mul a b⟩
noncomputable instance : One (Iso F G) := ⟨one⟩

theorem mul_def (a b : Iso F G) : a * b = mul a b := rfl

theorem one_def : (1 : Iso F G) = tc (𝟙_ C) F.unit.symm.toLinearMap (G.unit 1) := rfl

theorem tc_mul_tc (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X) (Y : C) (φ : Dual R (F.obj Y))
    (y : G.obj Y) : tc X ψ x * tc Y φ y = tc (X ⊗ Y) (dtens X Y ψ φ) (G.mu X Y (x ⊗ₜ y)) :=
  mul_tc X ψ x Y φ y

noncomputable instance : Ring (Iso F G) :=
  { (inferInstance : AddCommGroup (Iso F G)) with
    mul := (· * ·)
    one := 1
    mul_assoc := mul_assoc'
    one_mul := one_mul'
    mul_one := mul_one'
    left_distrib := fun a b c => map_add (mul a) b c
    right_distrib := fun a b c => LinearMap.map_add₂ mul a b c
    zero_mul := fun a => LinearMap.map_zero₂ mul a
    mul_zero := fun a => map_zero (mul a) }

noncomputable instance : Algebra R (Iso F G) :=
  Algebra.ofModule (fun r a b => LinearMap.map_smul₂ mul r a b) fun r a b => map_smul (mul a) r b

/-! ## Commutativity -/

/-- A fibre functor on a braided category is symmetric if it carries the braiding to the exchange of
factors. -/
def IsSymm [BraidedCategory C] (F : FibreFunctor.{w, v, u} R C) : Prop :=
  ∀ (X Y : C) (x : F.obj X) (y : F.obj Y), F.map (β_ X Y).hom (F.mu X Y (x ⊗ₜ y)) = F.mu Y X (y ⊗ₜ x)

theorem mul_comm' [BraidedCategory C] (hF : IsSymm F) (hG : IsSymm G) (a b : Iso F G) :
    a * b = b * a := by
  have h : (mul : Iso F G →ₗ[R] Iso F G →ₗ[R] Iso F G) = mul.flip := ext₂ fun X ψ x Y φ y => by
    rw [LinearMap.flip_apply, mul_tc, mul_tc, ← hG X Y x y, ← tc_dinat]
    congr 2
    exact dual_ext_mu fun a b => by
      rw [LinearMap.comp_apply, hF X Y a b, dtens_mu, dtens_mu, mul_comm]
  exact LinearMap.congr_fun₂ h a b

end MathlibExt.FibreIsom
