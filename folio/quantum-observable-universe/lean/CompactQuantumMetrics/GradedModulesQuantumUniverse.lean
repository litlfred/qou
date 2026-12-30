import QOU.Core.GroupAlgebraQuantumUniverse
import CompactQuantumMetrics.UniverseModels
import MathlibExt.DualQuasiBialgebra.Balanced
import MathlibExt.DualQuasiBialgebra.Split
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra

/-!
# Graded modules are a quantum universe

`G` is a commutative group and `R` a commutative ring. The `G`-graded `R`-modules are the comodules of the group
algebra `R[G]`: an element `x` of degree `g` has coaction `x ⊗ e_g`. With the flip as braiding and `T = 𝟙`, the aether
is `A = R[G]` in degree `1`, and its frame reads the degree: `x ↦ e_g ⊗ x`.

* `ext_homog`: maps out of a graded module are determined by the homogeneous elements.
* `frame_universal`: the frame is universal.
* `strandUniverse`: the quantum universe. `integral`, the coefficient of the identity, is an invariant integral on its
  aether.
* `exists_strand_universe`: over every commutative ring there is a model, and it is not the trivial one if `R ≠ 0` and
  `G ≠ 1`.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false
set_option linter.unusedSectionVars false

open CategoryTheory MonoidalCategory TensorProduct DualQuasiBialgebra

namespace QOU.GradedModules

open QOU.GroupAlgebraQuantumUniverse QOU.Core.FunctorialModels MathlibExt.UniversalFrame

universe w

variable (R : Type w) [CommRing R] (G : Type) [CommGroup G] [DecidableEq G]

/-- The trivial quasitriangular structure: the braiding is the flip. -/
noncomputable def flipStr : Quasitriangular (ofBialgebra R (MonoidAlgebra R G)) where
  r := 1
  hexagon_left := by
    change pullUnits _ 1 = pullUnits _ 1 * pullUnits _ 1 * (pullUnits _ 1)⁻¹ * pullUnits _ 1 * 1
    simp only [map_one, inv_one, _root_.mul_one]
  hexagon_right := by
    change pullUnits _ 1 = (pullUnits _ 1)⁻¹ * pullUnits _ 1 * pullUnits _ 1 * pullUnits _ 1 * 1⁻¹
    simp only [map_one, inv_one, _root_.mul_one]
  quasi_comm t := by
    rw [Units.val_one, actR_one, actL_one]
    refine LinearMap.congr_fun (f := LinearMap.mul' R (MonoidAlgebra R G) ∘ₗ
      (TensorProduct.comm R (MonoidAlgebra R G) (MonoidAlgebra R G)).toLinearMap) (g := LinearMap.mul' R (MonoidAlgebra R G))
      (TensorProduct.ext' fun a b => mul_comm b a) t

/-- The `G`-graded `R`-modules. -/
abbrev Cat := Comod (ofBialgebra R (MonoidAlgebra R G))

noncomputable instance : SymmetricCategory (Cat R G) := Comod.symmetric (flipStr R G) (by
  change pullUnits _ 1 * 1 = 1
  rw [map_one, _root_.mul_one])

noncomputable instance : MathlibExt.BalancedCategory (Cat R G) := MathlibExt.BalancedCategory.ofSymmetric (Cat R G)

variable {R G}

omit [DecidableEq G] in
theorem assoc_lin (X Y Z : Cat R G) (t : (X.carrier ⊗[R] Y.carrier) ⊗[R] Z.carrier) :
    (α_ X Y Z).hom.lin t = TensorProduct.assoc R X.carrier Y.carrier Z.carrier t :=
  Comod.assocEquiv_ofBialgebra X.coaction Y.coaction Z.coaction t

omit [DecidableEq G] in
theorem assoc_inv_lin (X Y Z : Cat R G) (t : X.carrier ⊗[R] (Y.carrier ⊗[R] Z.carrier)) :
    (α_ X Y Z).inv.lin t = (TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t := by
  have h := congrArg (fun f => Comod.Hom.lin f ((TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t))
    (α_ X Y Z).hom_inv_id
  change (α_ X Y Z).inv.lin ((α_ X Y Z).hom.lin _) = _ at h
  rw [assoc_lin, LinearEquiv.apply_symm_apply] at h
  exact h

theorem braid_lin (X Y : Cat R G) (x : X.carrier) (y : Y.carrier) :
    (β_ X Y).hom.lin (x ⊗ₜ[R] y) = y ⊗ₜ[R] x := by
  change TensorProduct.comm R _ _ ((X.coaction.tensor Y.coaction).act 1 (x ⊗ₜ[R] y)) = _
  rw [Coaction.act_one]; rfl

theorem tensorμ_lin (W X Y Z : Cat R G) (x₁ : W.carrier) (x₂ : X.carrier) (y : Y.carrier) (z : Z.carrier) :
    (tensorμ W X Y Z).lin ((x₁ ⊗ₜ[R] x₂) ⊗ₜ[R] (y ⊗ₜ[R] z)) = (x₁ ⊗ₜ[R] y) ⊗ₜ[R] (x₂ ⊗ₜ[R] z) := by
  have h1 : (α_ W X (Y ⊗ Z)).hom.lin ((x₁ ⊗ₜ[R] x₂) ⊗ₜ[R] (y ⊗ₜ[R] z)) = x₁ ⊗ₜ[R] (x₂ ⊗ₜ[R] (y ⊗ₜ[R] z)) := assoc_lin _ _ _ _
  have h2 : (α_ X Y Z).inv.lin (x₂ ⊗ₜ[R] (y ⊗ₜ[R] z)) = (x₂ ⊗ₜ[R] y) ⊗ₜ[R] z := assoc_inv_lin _ _ _ _
  have h3 : (α_ Y X Z).hom.lin ((y ⊗ₜ[R] x₂) ⊗ₜ[R] z) = y ⊗ₜ[R] (x₂ ⊗ₜ[R] z) := assoc_lin _ _ _ _
  have h4 : (α_ W Y (X ⊗ Z)).inv.lin (x₁ ⊗ₜ[R] (y ⊗ₜ[R] (x₂ ⊗ₜ[R] z))) = (x₁ ⊗ₜ[R] y) ⊗ₜ[R] (x₂ ⊗ₜ[R] z) :=
    assoc_inv_lin _ _ _ _
  change (α_ W Y (X ⊗ Z)).inv.lin (TensorProduct.map .id (α_ Y X Z).hom.lin (TensorProduct.map .id
    (TensorProduct.map (β_ X Y).hom.lin .id) (TensorProduct.map .id (α_ X Y Z).inv.lin
      ((α_ W X (Y ⊗ Z)).hom.lin ((x₁ ⊗ₜ[R] x₂) ⊗ₜ[R] (y ⊗ₜ[R] z)))))) = _
  rw [h1, TensorProduct.map_tmul, h2, TensorProduct.map_tmul, TensorProduct.map_tmul, TensorProduct.map_tmul, braid_lin]
  exact (congrArg (fun u => (α_ W Y (X ⊗ Z)).inv.lin (x₁ ⊗ₜ[R] u)) h3).trans h4

/-! ### Homogeneous elements -/

/-- `x` has degree `g`. -/
def Deg (X : Cat R G) (g : G) (x : X.carrier) : Prop := X.coaction.ρ x = x ⊗ₜ[R] (e g : A R G)

/-- The coefficient of `g`. -/
noncomputable def coef (g : G) : A R G →ₗ[R] R := lift R G fun k => if k = g then 1 else 0

omit [CommGroup G] in
theorem coef_e (g k : G) : coef g (e k : A R G) = if k = g then 1 else 0 := by
  refine (lift_e (fun k : G => _) k).trans ?_
  split_ifs <;> rfl

/-- The part of degree `g`. -/
noncomputable def part (X : Cat R G) (g : G) : X.carrier →ₗ[R] X.carrier :=
  (TensorProduct.rid R X.carrier).toLinearMap ∘ₗ TensorProduct.map .id (coef g) ∘ₗ X.coaction.ρ

theorem comul_e (k : G) : Coalgebra.comul (R := R) (e k : A R G) = e k ⊗ₜ[R] e k := by
  simp [e]

theorem counit_e (k : G) : Coalgebra.counit (R := R) (e k : A R G) = 1 := by
  simp [e]

theorem deg_part (X : Cat R G) (g : G) (x : X.carrier) : Deg X g (part X g x) := by
  let K : X.carrier ⊗[R] (A R G ⊗[R] A R G) →ₗ[R] X.carrier ⊗[R] A R G :=
    TensorProduct.map .id ((TensorProduct.rid R (A R G)).toLinearMap ∘ₗ TensorProduct.map .id (coef g))
  have h1 : ∀ t : X.carrier ⊗[R] A R G, K (TensorProduct.assoc R X.carrier (A R G) (A R G)
      (TensorProduct.map X.coaction.ρ .id t)) =
        X.coaction.ρ (TensorProduct.rid R X.carrier (TensorProduct.map .id (coef g) t)) := fun t => by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul y a =>
      change K (TensorProduct.assoc R X.carrier (A R G) (A R G) (X.coaction.ρ y ⊗ₜ[R] a)) = X.coaction.ρ (coef g a • y)
      rw [map_smul]
      generalize X.coaction.ρ y = z
      induction z with
      | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb, smul_add]
      | tmul y' c =>
        change y' ⊗ₜ[R] (coef g a • c) = coef g a • (y' ⊗ₜ[R] c)
        exact TensorProduct.tmul_smul _ _ _
  have h2 : ∀ t : X.carrier ⊗[R] A R G, K (TensorProduct.map .id Coalgebra.comul t) =
      TensorProduct.rid R X.carrier (TensorProduct.map .id (coef g) t) ⊗ₜ[R] (e g : A R G) := by
    refine LinearMap.congr_fun (f := K ∘ₗ TensorProduct.map .id Coalgebra.comul)
      (g := (TensorProduct.mk R X.carrier (A R G)).flip (e g) ∘ₗ (TensorProduct.rid R X.carrier).toLinearMap ∘ₗ
        TensorProduct.map .id (coef g)) (TensorProduct.ext (LinearMap.ext fun y => hom_ext₁ fun k => ?_))
    change K (y ⊗ₜ[R] Coalgebra.comul (R := R) (e k : A R G)) = (coef g (e k : A R G) • y) ⊗ₜ[R] (e g : A R G)
    rw [comul_e]
    change y ⊗ₜ[R] (coef g (e k : A R G) • (e k : A R G)) = _
    rw [coef_e]
    split_ifs with hk
    · rw [hk, one_smul, one_smul]
    · rw [zero_smul, zero_smul, TensorProduct.tmul_zero, TensorProduct.zero_tmul]
  exact (h1 (X.coaction.ρ x)).symm.trans ((congrArg K (X.coaction.coassoc x)).trans (h2 _))

theorem mem_span_parts (X : Cat R G) (x : X.carrier) :
    x ∈ Submodule.span R {y : X.carrier | ∃ g, Deg X g y} := by
  have h : ∀ t : X.carrier ⊗[R] A R G, ∃ s₀ : Finset G, ∀ s, s₀ ⊆ s →
      TensorProduct.rid R X.carrier (TensorProduct.map .id Coalgebra.counit t) =
        ∑ g ∈ s, TensorProduct.rid R X.carrier (TensorProduct.map .id (coef g) t) := by
    let N : Submodule R (X.carrier ⊗[R] A R G) :=
      { carrier := {t | ∃ s₀ : Finset G, ∀ s, s₀ ⊆ s → TensorProduct.rid R X.carrier (TensorProduct.map .id Coalgebra.counit t) =
          ∑ g ∈ s, TensorProduct.rid R X.carrier (TensorProduct.map .id (coef g) t)}
        zero_mem' := ⟨∅, fun s _ => by simp⟩
        add_mem' := by
          rintro a b ⟨s₁, h₁⟩ ⟨s₂, h₂⟩
          refine ⟨s₁ ∪ s₂, fun s hs => ?_⟩
          simp only [map_add, Finset.sum_add_distrib]
          rw [h₁ s (Finset.union_subset_left hs), h₂ s (Finset.union_subset_right hs)]
        smul_mem' := by
          rintro c a ⟨s₁, h₁⟩
          refine ⟨s₁, fun s hs => ?_⟩
          simp only [map_smul, ← Finset.smul_sum]
          rw [h₁ s hs] }
    have hN : N.mkQ = 0 := TensorProduct.ext (LinearMap.ext fun y => hom_ext₁ fun k => by
      refine (Submodule.Quotient.mk_eq_zero N).2 ⟨{k}, fun s hs => ?_⟩
      change Coalgebra.counit (R := R) (e k : A R G) • y = ∑ g ∈ s, coef g (e k : A R G) • y
      simp only [counit_e, coef_e, ite_smul, one_smul, zero_smul]
      rw [Finset.sum_ite_eq, ite_eq_left (hs (Finset.mem_singleton_self k))])
    exact fun t => (Submodule.Quotient.mk_eq_zero N).1 (LinearMap.congr_fun hN t)
  obtain ⟨s, hs⟩ := h (X.coaction.ρ x)
  have h1 := (X.coaction.rid_counit x).symm.trans (hs s subset_rfl)
  rw [h1]
  exact Submodule.sum_mem _ fun g _ => Submodule.subset_span ⟨g, deg_part X g x⟩

/-- **Maps out of a graded module are determined by the homogeneous elements.** -/
theorem ext_homog {X : Cat R G} {M : Type*} [AddCommMonoid M] [Module R M] {f f' : X.carrier →ₗ[R] M}
    (h : ∀ g x, Deg X g x → f x = f' x) : f = f' :=
  LinearMap.ext_on_range (v := fun y : {y : X.carrier | ∃ g, Deg X g y} => y.1)
    (by rw [Subtype.range_coe]; exact eq_top_iff.2 fun x _ => mem_span_parts X x) fun y => h _ _ y.2.choose_spec

theorem ext_homog₂ {X Y : Cat R G} {M : Type*} [AddCommMonoid M] [Module R M]
    {f f' : X.carrier ⊗[R] Y.carrier →ₗ[R] M}
    (h : ∀ g x k y, Deg X g x → Deg Y k y → f (x ⊗ₜ y) = f' (x ⊗ₜ y)) : f = f' :=
  TensorProduct.ext (ext_homog fun g x hx => ext_homog fun k y hy => h g x k y hx hy)

theorem deg_tmul {X Y : Cat R G} {g k : G} {x : X.carrier} {y : Y.carrier} (hx : Deg X g x) (hy : Deg Y k y) :
    Deg (X ⊗ Y) (g * k) (x ⊗ₜ[R] y) := by
  change TensorProduct.map .id (LinearMap.mul' R (A R G)) (TensorProduct.tensorTensorTensorComm R _ _ _ _
    (X.coaction.ρ x ⊗ₜ[R] Y.coaction.ρ y)) = _
  rw [hx, hy]
  change (x ⊗ₜ[R] y) ⊗ₜ[R] ((e g : A R G) * e k) = _
  rw [e_mul]

theorem Deg.map {X Y : Cat R G} (f : X ⟶ Y) {g : G} {x : X.carrier} (hx : Deg X g x) : Deg Y g (f.lin x) := by
  have h := LinearMap.congr_fun (Comod.hom_comm f) x
  change Y.coaction.ρ (f.lin x) = TensorProduct.map f.lin .id (X.coaction.ρ x) at h
  rw [hx] at h
  exact h

/-- A linear map that keeps degrees is a map of graded modules. -/
noncomputable def homOf {X Y : Cat R G} (f : X.carrier →ₗ[R] Y.carrier) (h : ∀ g x, Deg X g x → Deg Y g (f x)) : X ⟶ Y :=
  Comod.homMk f (ext_homog fun g x hx => by
    change Y.coaction.ρ (f x) = TensorProduct.map f .id (X.coaction.ρ x)
    rw [hx, h g x hx]; rfl)

/-! ### The aether -/

variable (R G) in
/-- A module `M`, all of it in degree `g`. -/
noncomputable def inDeg (M : Type w) [AddCommGroup M] [Module R M] (g : G) : Cat R G := ⟨M, {
  ρ := (TensorProduct.mk R M (A R G)).flip (e g)
  coassoc := fun v => by
    change v ⊗ₜ[R] ((e g : A R G) ⊗ₜ[R] (e g : A R G)) = v ⊗ₜ[R] Coalgebra.comul (R := R) (e g : A R G)
    rw [comul_e]
  rid_counit := fun v => by
    change Coalgebra.counit (R := R) (e g : A R G) • v = v
    rw [counit_e, one_smul] }⟩

theorem deg_inDeg (M : Type w) [AddCommGroup M] [Module R M] (g : G) (m : M) : Deg (inDeg R G M g) g m := rfl

theorem deg_unit (r : R) : Deg (𝟙_ (Cat R G)) 1 r := rfl

variable (R G) in
/-- The aether: the group algebra, in degree `1`. -/
noncomputable abbrev aether : Cat R G := inDeg R G (A R G) 1

/-- A linear map between modules in degree `1`. -/
noncomputable def ofAether {Y : Cat R G} (f : A R G →ₗ[R] Y.carrier) (h : ∀ a, Deg Y 1 (f a)) : aether R G ⟶ Y :=
  Comod.homMk f (LinearMap.ext fun a => h a)

theorem deg_aether₂ (t : A R G ⊗[R] A R G) : Deg (aether R G ⊗ aether R G) 1 t := by
  refine LinearMap.congr_fun (f := (aether R G ⊗ aether R G).coaction.ρ)
    (g := (TensorProduct.mk R (A R G ⊗[R] A R G) (A R G)).flip (e 1)) (TensorProduct.ext' fun a b => ?_) t
  have := deg_tmul (deg_inDeg (R := R) (A R G) (1 : G) a) (deg_inDeg (R := R) (A R G) (1 : G) b)
  rw [_root_.mul_one] at this
  exact this

noncomputable def mulC : aether R G ⊗ aether R G ⟶ aether R G :=
  Comod.homMk (mulM R G).hom (LinearMap.ext fun t => by
    change (mulM R G).hom t ⊗ₜ[R] (e 1 : A R G) = TensorProduct.map (mulM R G).hom .id
      ((aether R G ⊗ aether R G).coaction.ρ t)
    rw [deg_aether₂ t]; rfl)

noncomputable instance hopfObj : HopfObj (aether R G) where
  one := Comod.homMk (unitM R G).hom rfl
  mul := mulC
  one_mul := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfHaar (R := R) (G := G)).one_mul)
  mul_one := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfHaar (R := R) (G := G)).mul_one)
  mul_assoc := Comod.Hom.ext (hom_ext₃ fun g k l => by
    change (mulM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k) ⊗ₜ[R] e l) = (mulM R G).hom (TensorProduct.map .id (mulM R G).hom
      ((α_ (aether R G) (aether R G) (aether R G)).hom.lin ((e g ⊗ₜ[R] e k) ⊗ₜ[R] e l)))
    rw [assoc_lin]
    change _ = (mulM R G).hom (e g ⊗ₜ[R] (mulM R G).hom (e k ⊗ₜ[R] e l))
    rw [mulM_e, mulM_e, mulM_e, mulM_e, mul_assoc])
  counit := Comod.homMk (counitM R G).hom rfl
  comul := ofAether (comulM R G).hom fun a => deg_aether₂ _
  counit_comul := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfHaar (R := R) (G := G)).counit_comul)
  comul_counit := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfHaar (R := R) (G := G)).comul_counit)
  comul_assoc := Comod.Hom.ext (hom_ext₁ fun g => by
    change TensorProduct.map .id (comulM R G).hom ((comulM R G).hom (e g)) =
      (α_ (aether R G) (aether R G) (aether R G)).hom.lin (TensorProduct.map (comulM R G).hom .id ((comulM R G).hom (e g)))
    rw [assoc_lin, comulM_e]
    change e g ⊗ₜ[R] (comulM R G).hom (e g) = TensorProduct.assoc R _ _ _ ((comulM R G).hom (e g) ⊗ₜ[R] e g)
    rw [comulM_e]; rfl)
  mul_comul := Comod.Hom.ext (hom_ext₂ fun g k => by
    change (comulM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k)) = TensorProduct.map (mulM R G).hom (mulM R G).hom
      ((tensorμ (aether R G) (aether R G) (aether R G) (aether R G)).lin
        ((comulM R G).hom (e g) ⊗ₜ[R] (comulM R G).hom (e k)))
    rw [mulM_e, comulM_e, comulM_e, comulM_e]
    refine Eq.trans ?_ (congrArg _ (tensorμ_lin (aether R G) (aether R G) (aether R G) (aether R G) _ _ _ _).symm)
    change _ = (mulM R G).hom (e g ⊗ₜ[R] e k) ⊗ₜ[R] (mulM R G).hom (e g ⊗ₜ[R] e k)
    rw [mulM_e])
  one_comul := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfObjGroupAlgebra R G).one_comul)
  mul_counit := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfObjGroupAlgebra R G).mul_counit)
  one_counit := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfObjGroupAlgebra R G).one_counit)
  antipode := ofAether (antipodeM R G).hom fun a => rfl
  antipode_left := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfObjGroupAlgebra R G).antipode_left)
  antipode_right := Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfObjGroupAlgebra R G).antipode_right)

/-! ### The frame reads the degree -/

theorem frame_deg {X : Cat R G} {g : G} {x : X.carrier} (hx : Deg X g x) :
    TensorProduct.comm R X.carrier (A R G) (X.coaction.ρ x) = (e g : A R G) ⊗ₜ[R] x := by
  rw [hx]; rfl

variable (R G) in
/-- The frame `x ↦ e_g ⊗ x` for `x` of degree `g`. -/
noncomputable def frame : Frame (aether R G) where
  app X := homOf ((TensorProduct.comm R X.carrier (A R G)).toLinearMap ∘ₗ X.coaction.ρ) fun g x hx => by
    change Deg (aether R G ⊗ X) g (TensorProduct.comm R X.carrier (A R G) (X.coaction.ρ x))
    rw [frame_deg hx]
    have := deg_tmul (deg_inDeg (R := R) (A R G) (1 : G) (e g)) hx
    rwa [_root_.one_mul] at this
  nat {X Y} f := Comod.Hom.ext (ext_homog fun g x hx => by
    change TensorProduct.comm R Y.carrier (A R G) (Y.coaction.ρ (f.lin x)) =
      TensorProduct.map .id f.lin (TensorProduct.comm R X.carrier (A R G) (X.coaction.ρ x))
    rw [frame_deg hx, frame_deg (hx.map f)]; rfl)

theorem frame_app {X : Cat R G} {g : G} {x : X.carrier} (hx : Deg X g x) :
    ((frame R G).app X).lin x = (e g : A R G) ⊗ₜ[R] x := frame_deg hx

theorem see_lin {B D : Cat R G} (m : B ⊗ aether R G ⟶ D) {X : Cat R G} {g : G} {x : X.carrier} (hx : Deg X g x)
    (b : B.carrier) : (see (frame R G) m X).lin (b ⊗ₜ[R] x) = m.lin (b ⊗ₜ[R] (e g : A R G)) ⊗ₜ[R] x := by
  change TensorProduct.map m.lin .id ((α_ B (aether R G) X).inv.lin (b ⊗ₜ[R] ((frame R G).app X).lin x)) = _
  rw [frame_app hx, assoc_inv_lin]; rfl

/-- `r ↦ r x`, from the ring in degree `g`. -/
noncomputable def pick {X : Cat R G} {g : G} {x : X.carrier} (hx : Deg X g x) : inDeg R G R g ⟶ X :=
  Comod.homMk (LinearMap.toSpanSingleton R X.carrier x) (LinearMap.ext fun r : R => by
    change X.coaction.ρ (r • x) = (r • x) ⊗ₜ[R] (e g : A R G)
    rw [map_smul, hx]; rfl)

section Family

variable {B D : Cat R G} (φ : ∀ X : Cat R G, B ⊗ X ⟶ D ⊗ X)

/-- The value of a family on the ring in degree `g`. -/
noncomputable def val (g : G) : B.carrier →ₗ[R] D.carrier :=
  (TensorProduct.rid R D.carrier).toLinearMap ∘ₗ (φ (inDeg R G R g)).lin ∘ₗ (TensorProduct.mk R B.carrier R).flip 1

theorem val_spec (g : G) (b : B.carrier) :
    (φ (inDeg R G R g)).lin (b ⊗ₜ[R] (1 : R)) = val φ g b ⊗ₜ[R] (1 : R) :=
  ((TensorProduct.rid R D.carrier).symm_apply_apply _).symm

variable {φ}

theorem fam_eq (hφ : ∀ {X Y : Cat R G} (f : X ⟶ Y), B ◁ f ≫ φ Y = φ X ≫ D ◁ f) {X : Cat R G} {g : G} {x : X.carrier}
    (hx : Deg X g x) (b : B.carrier) : (φ X).lin (b ⊗ₜ[R] x) = val φ g b ⊗ₜ[R] x := by
  have h := congrArg (fun f => Comod.Hom.lin f (b ⊗ₜ[R] (1 : R))) (hφ (pick hx))
  change (φ X).lin (b ⊗ₜ[R] ((1 : R) • x)) = TensorProduct.map .id (LinearMap.toSpanSingleton R X.carrier x)
    ((φ (inDeg R G R g)).lin (b ⊗ₜ[R] (1 : R))) at h
  rw [val_spec, one_smul] at h
  exact h.trans (congrArg (val φ g b ⊗ₜ[R] ·) (one_smul R x))

theorem val_deg (g : G) {k : G} {b : B.carrier} (hb : Deg B k b) : Deg D k (val φ g b) := by
  have h : Deg (D ⊗ inDeg R G R g) (k * g) (val φ g b ⊗ₜ[R] (1 : R)) := by
    rw [← val_spec]
    exact (deg_tmul hb (deg_inDeg (R := R) R g (1 : R))).map _
  let K : (D.carrier ⊗[R] R) ⊗[R] A R G →ₗ[R] D.carrier ⊗[R] A R G :=
    TensorProduct.map (TensorProduct.rid R D.carrier).toLinearMap (LinearMap.mulRight R (e g⁻¹))
  have h1 : ∀ z : D.carrier ⊗[R] A R G, K (TensorProduct.map .id (LinearMap.mul' R (A R G))
      (TensorProduct.tensorTensorTensorComm R _ _ _ _ (z ⊗ₜ[R] ((1 : R) ⊗ₜ[R] (e g : A R G))))) = z := by
    intro z
    induction z with
    | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb]
    | tmul d a =>
      change ((1 : R) • d) ⊗ₜ[R] (a * e g * e g⁻¹) = _
      rw [one_smul, mul_assoc, e_mul, mul_inv_cancel]
      exact congrArg (d ⊗ₜ[R] ·) (_root_.mul_one a)
  have h2 := congrArg K h
  refine (h1 _).symm.trans (h2.trans ?_)
  change ((1 : R) • val φ g b) ⊗ₜ[R] ((e (k * g) : A R G) * e g⁻¹) = _
  rw [one_smul, e_mul, mul_inv_cancel_right]

end Family

/-- **The frame of graded modules is universal.** -/
theorem frame_universal : Universal (frame R G) := fun {B D} φ hφ => by
  let m : B.carrier ⊗[R] A R G →ₗ[R] D.carrier := TensorProduct.lift (LinearMap.flip (lift R G (val φ)))
  have hm : ∀ b g, m (b ⊗ₜ[R] (e g : A R G)) = val φ g b := fun b g =>
    congrArg (fun f : B.carrier →ₗ[R] D.carrier => f b) (lift_e (val φ) g)
  let m' : B ⊗ aether R G ⟶ D := Comod.homMk m (TensorProduct.ext (ext_homog fun k b hb => hom_ext₁ fun g => by
    change D.coaction.ρ (m (b ⊗ₜ[R] e g)) = TensorProduct.map m .id ((B ⊗ aether R G).coaction.ρ (b ⊗ₜ[R] e g))
    have h := deg_tmul hb (deg_inDeg (R := R) (A R G) (1 : G) (e g))
    rw [_root_.mul_one] at h
    rw [h, hm, val_deg g hb]
    exact congrArg (· ⊗ₜ[R] (e k : A R G)) (hm b g).symm))
  refine ⟨m', fun X => Comod.Hom.ext (TensorProduct.ext (LinearMap.ext fun b => ext_homog fun g x hx => ?_)),
    fun n hn => Comod.Hom.ext (TensorProduct.ext (LinearMap.ext fun b => hom_ext₁ fun g => ?_))⟩
  · exact (see_lin m' hx b).trans ((congrArg (· ⊗ₜ[R] x) (hm b g)).trans (fam_eq hφ hx b).symm)
  · have h := congrArg (fun f => Comod.Hom.lin f (b ⊗ₜ[R] (1 : R))) (hn (inDeg R G R g))
    have h1 := (see_lin n (deg_inDeg (R := R) R g (1 : R)) b).symm.trans (h.trans (val_spec φ g b))
    have h2 := congrArg (TensorProduct.rid R D.carrier) h1
    rw [TensorProduct.rid_tmul, TensorProduct.rid_tmul, one_smul, one_smul] at h2
    exact h2.trans (hm b g).symm

theorem frame_comul (X : Cat R G) : (frame R G).app X ≫ aether R G ◁ (frame R G).app X =
    (frame R G).app X ≫ ComonObj.comul (X := aether R G) ▷ X ≫ (α_ (aether R G) (aether R G) X).hom :=
  Comod.Hom.ext (ext_homog fun g x hx => by
    change TensorProduct.map .id ((frame R G).app X).lin (((frame R G).app X).lin x) =
      (α_ (aether R G) (aether R G) X).hom.lin (TensorProduct.map (comulM R G).hom .id (((frame R G).app X).lin x))
    rw [assoc_lin, frame_app hx]
    change (e g : A R G) ⊗ₜ[R] ((frame R G).app X).lin x = TensorProduct.assoc R _ _ _ ((comulM R G).hom (e g) ⊗ₜ[R] x)
    rw [frame_app hx, comulM_e]; rfl)

theorem frame_counit (X : Cat R G) :
    (frame R G).app X ≫ ComonObj.counit (X := aether R G) ▷ X ≫ (λ_ X).hom = 𝟙 X :=
  Comod.Hom.ext (ext_homog fun g x hx => by
    change TensorProduct.lid R X.carrier (TensorProduct.map (counitM R G).hom .id (((frame R G).app X).lin x)) = x
    rw [frame_app hx]
    change ((counitM R G).hom (e g) : R) • x = x
    rw [counitM_e, one_smul])

theorem frame_mul (X Y : Cat R G) : (frame R G).app (X ⊗ Y) = ((frame R G).app X ⊗ₘ (frame R G).app Y) ≫
    tensorμ (aether R G) X (aether R G) Y ≫ MonObj.mul (X := aether R G) ▷ (X ⊗ Y) :=
  Comod.Hom.ext (ext_homog₂ fun g x k y hx hy => by
    change ((frame R G).app (X ⊗ Y)).lin (x ⊗ₜ[R] y) = TensorProduct.map (mulM R G).hom .id
      ((tensorμ (aether R G) X (aether R G) Y).lin (((frame R G).app X).lin x ⊗ₜ[R] ((frame R G).app Y).lin y))
    rw [frame_app (deg_tmul hx hy), frame_app hx, frame_app hy]
    refine Eq.trans ?_ (congrArg _ (tensorμ_lin (aether R G) X (aether R G) Y _ _ _ _).symm)
    change _ = (mulM R G).hom (e g ⊗ₜ[R] e k) ⊗ₜ[R] (x ⊗ₜ[R] y)
    rw [mulM_e])

/-! ### The integral, the quantum universe and its model -/

/-- The integral: the coefficient of the identity. -/
noncomputable def integral : aether R G ⟶ 𝟙_ (Cat R G) := Comod.homMk (haarM R G).hom rfl

theorem integral_one : MonObj.one (X := aether R G) ≫ integral = 𝟙 (𝟙_ (Cat R G)) :=
  Comod.Hom.ext (LinearMap.ext_ring (by
    change (haarM R G).hom ((unitM R G).hom (1 : R)) = (1 : R)
    rw [unitM_one, haarM_e, ite_eq_left rfl]))

variable (R G) in
/-- **Graded modules are a quantum universe**, with `T = 𝟙`. -/
noncomputable def strandUniverse : StrandUniverse.{w + 1, w} where
  C := Cat R G
  A := aether R G
  frame := frame R G
  frame_universal := frame_universal
  frame_comul := frame_comul
  frame_counit := frame_counit
  frame_mul := frame_mul

/-- Time stands still, so it moves across every pairing. -/
theorem time_moves : TimeMoves (Cat R G) := fun _ => rfl

/-- The integral is left-invariant. -/
theorem integral_left : MathlibExt.TimeSymmetric.LeftInvariant (integral (R := R) (G := G)) :=
  Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfHaar (R := R) (G := G)).haar_left_invariant)

theorem mul_section : ((λ_ (aether R G)).inv ≫ MonObj.one ▷ aether R G) ≫ MonObj.mul = 𝟙 (aether R G) := by
  rw [Category.assoc, MonObj.one_mul, Iso.inv_hom_id]

variable (R G) in
/-- The scalars are the endomorphisms of the unit object. -/
noncomputable def unitEnd : R ≃+* End (𝟙_ (Cat R G)) where
  toFun c := End.of (c • 𝟙 (𝟙_ (Cat R G)))
  invFun f := f.asHom.lin (1 : R)
  left_inv c := _root_.mul_one c
  right_inv f := congrArg End.of (Comod.Hom.ext (LinearMap.ext_ring (_root_.mul_one _)))
  map_mul' a b := by
    refine congrArg End.of (?_ : (a * b) • 𝟙 (𝟙_ (Cat R G)) = (b • 𝟙 (𝟙_ (Cat R G))) ≫ (a • 𝟙 (𝟙_ (Cat R G))))
    rw [Linear.smul_comp, Category.id_comp, smul_smul, mul_comm]
  map_add' a b := congrArg End.of (add_smul a b (𝟙 (𝟙_ (Cat R G))))

/-- The integral is right-invariant. -/
theorem integral_right : MathlibExt.TimeSymmetric.RightInvariant (integral (R := R) (G := G)) :=
  Comod.Hom.ext (congrArg ModuleCat.Hom.hom (hopfHaar (R := R) (G := G)).haar_right_invariant)

theorem mul_section' : ((λ_ (aether R G)).inv ≫ @MonObj.one _ _ _ (aether R G) _ ▷ aether R G) ≫
    aetherMul (𝟭 (Cat R G)) (aether R G) = 𝟙 (aether R G) := by
  have h : aetherMul (𝟭 (Cat R G)) (aether R G) = @MonObj.mul _ _ _ (aether R G) _ := Category.id_comp _
  rw [h]; exact mul_section

variable (R G) in
/-- The model over `R` whose transcription functor forgets the degree. -/
noncomputable def model : UniverseModel.{w + 1, w, w + 1, w, w} R where
  base := strandUniverse R G
  D := Cat R G
  transcribe := 𝟭 (Cat R G)
  transcribeMonoidal := letI i : (𝟭 (Cat R G)).Monoidal := inferInstance; i
  fibre := Comod.forget (ofBialgebra R (MonoidAlgebra R G))
  unitEndEquiv := unitEnd R G
  unitEndEquiv_apply _ := rfl
  differentialForms := Comod.kernelFork _ _ mul_section'
  differentialForms_isLimit := Comod.kernelForkIsLimit _ _ mul_section'

/-- The augmentation ideal is not zero: there is a map from the unit to the aether that the counit kills and that is
not zero. -/
theorem hasAugmentation [Nontrivial R] [Nontrivial G] :
    ∃ d : 𝟙_ (Cat R G) ⟶ aether R G, d ≠ 0 ∧ d ≫ ComonObj.counit = 0 := by
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  let d : 𝟙_ (Cat R G) ⟶ aether R G := Comod.homMk (LinearMap.toSpanSingleton R (A R G) (e g - e 1)) rfl
  have hd : d.lin (1 : R) = (e g - e 1 : A R G) := one_smul R _
  refine ⟨d, fun h => ?_, ?_⟩
  · have h1 : (haarM R G).hom (d.lin (1 : R)) = (0 : R) := by rw [h]; exact map_zero _
    rw [hd, map_sub, haarM_e, haarM_e, ite_eq_right hg, ite_eq_left rfl] at h1
    exact one_ne_zero (neg_eq_zero.1 ((zero_sub (1 : R)).symm.trans h1))
  · refine Comod.Hom.ext (LinearMap.ext_ring ?_)
    change (counitM R G).hom (d.lin (1 : R)) = (0 : R)
    rw [hd, map_sub, counitM_e, counitM_e]
    exact sub_self (1 : R)

/-- The aether is not the unit object. -/
theorem not_iso_unit [Nontrivial R] [Nontrivial G] : IsEmpty (aether R G ≅ 𝟙_ (Cat R G)) := by
  obtain ⟨d, hd, h0⟩ := hasAugmentation (R := R) (G := G)
  refine ⟨fun i => hd ?_⟩
  -- `ε ∘ i⁻¹` has the right inverse `i ∘ η`, and the endomorphisms of the unit object commute
  let x : 𝟙_ (Cat R G) ⟶ 𝟙_ (Cat R G) := i.inv ≫ ComonObj.counit
  let y : 𝟙_ (Cat R G) ⟶ 𝟙_ (Cat R G) := MonObj.one ≫ i.hom
  have hyx : y ≫ x = 𝟙 _ := by
    change (MonObj.one ≫ i.hom) ≫ i.inv ≫ ComonObj.counit = _
    rw [Category.assoc, Iso.hom_inv_id_assoc, BimonObj.one_counit]
  have hxy : x ≫ y = y ≫ x := by
    have h := congrArg End.asHom ((unitEnd R G).symm.injective (a₁ := End.of x * End.of y) (a₂ := End.of y * End.of x) (by
      rw [map_mul, map_mul, mul_comm]))
    exact h.symm
  rw [hyx] at hxy
  have h1 : d ≫ i.hom ≫ x = 0 := by
    change d ≫ i.hom ≫ i.inv ≫ ComonObj.counit = 0
    rw [Iso.hom_inv_id_assoc, h0]
  have h2 : d ≫ i.hom = 0 := by
    rw [← Category.comp_id (d ≫ i.hom), ← hxy, Category.assoc, reassoc_of% h1, Limits.zero_comp]
  rw [← Category.comp_id d, ← i.hom_inv_id, reassoc_of% h2, Limits.zero_comp]

/-- **Quantum universes exist, with a model over every commutative ring.** The modules graded by a commutative group
`G` are a quantum universe with aether `R[G]`, under the model `model R G`. The coefficient of the identity is an
invariant integral with value `1` on the unit, and time moves across every pairing. If `R ≠ 0` and `G ≠ 1`, the aether
has non-zero augmentation ideal and is not the unit. The causal condition on the model holds. -/
theorem exists_strand_universe (R : Type w) [CommRing R] (G : Type) [CommGroup G] [DecidableEq G] :
    (model R G).base = strandUniverse R G ∧ TimeMoves (Cat R G) ∧
      (∃ I : aether R G ⟶ 𝟙_ (Cat R G), MathlibExt.TimeSymmetric.LeftInvariant I ∧
        MathlibExt.TimeSymmetric.RightInvariant I ∧
        MonObj.one (X := aether R G) ≫ I = 𝟙 (𝟙_ (Cat R G))) ∧
      (Nontrivial R → Nontrivial G → (∃ d : 𝟙_ (Cat R G) ⟶ aether R G, d ≠ 0 ∧ d ≫ ComonObj.counit = 0) ∧
        IsEmpty (aether R G ≅ 𝟙_ (Cat R G))) ∧
      ∀ (α : Type) [DistribLattice α] [OrderBot α], Nonempty (CausalDescent.{0, w} α) :=
  ⟨rfl, time_moves, ⟨integral, integral_left, integral_right, integral_one⟩, fun _ _ => ⟨hasAugmentation, not_iso_unit⟩,
    fun α _ _ => ⟨.ofRingGluing (constVacuum R α 0) fun _ _ _ _ xa _ hab =>
      ⟨xa, ⟨rfl, hab⟩, fun _ hy => hy.1⟩⟩⟩

end QOU.GradedModules
