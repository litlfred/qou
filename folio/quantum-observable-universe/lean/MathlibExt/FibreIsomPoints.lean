import MathlibExt.FibreCoendAntipode
import MathlibExt.FibreIsomFlat
import MathlibExt.TannakaMonoidal

/-!
# Points of the algebra of isomorphisms

An algebra map `Iso F G → B` is the same as a monoidal isomorphism `G ⊗ B ≅ F ⊗ B` over `B`
(`ofAlgHom`, `existsUnique_algHom`). So `Iso F G` represents the isomorphisms between the two fibre
functors, and its identity map is the universal isomorphism.

`isoOver_faithfullyFlat`: two symmetric fibre functors on an abelian category with duals, exact and with
one of them faithful, are isomorphic over a faithfully flat commutative `R`-algebra.
-/

set_option autoImplicit false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory TensorProduct Module FibreCoend

universe t w v u

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  {F G : FibreFunctor.{w, v, u} R C}

section sharp

variable {M N B : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [Ring B]
  [Algebra R B]

/-- The extension `x ⊗ b ↦ l(x) b` of a map `l : M → N ⊗ B` to `M ⊗ B`. -/
noncomputable def sharp (l : M →ₗ[R] N ⊗[R] B) : M ⊗[R] B →ₗ[R] N ⊗[R] B :=
  (LinearMap.mul' R B).lTensor N ∘ₗ (TensorProduct.assoc R N B B).toLinearMap ∘ₗ l.rTensor B

theorem sharp_tmul (l : M →ₗ[R] N ⊗[R] B) (x : M) (b : B) :
    sharp l (x ⊗ₜ b) = (LinearMap.mulRight R b).lTensor N (l x) := by
  change (LinearMap.mul' R B).lTensor N (TensorProduct.assoc R N B B (l x ⊗ₜ b)) = _
  generalize l x = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
  | tmul n c => simp

end sharp

variable (F G) in
/-- A monoidal isomorphism `G ⊗ B ≅ F ⊗ B` over an `R`-algebra `B`: a natural family of maps
`θ : G X → F X ⊗ B` that is compatible with the unit and with tensor products, and whose extension
`G X ⊗ B → F X ⊗ B` is bijective. -/
structure IsoOver (B : Type*) [Ring B] [Algebra R B] where
  θ : ∀ X, G.obj X →ₗ[R] F.obj X ⊗[R] B
  nat : ∀ {X Y : C} (f : X ⟶ Y) (x : G.obj X), θ Y (G.map f x) = (F.map f).rTensor B (θ X x)
  unit : θ (𝟙_ C) (G.unit 1) = F.unit 1 ⊗ₜ 1
  tens : ∀ X Y x y, θ (X ⊗ Y) (G.mu X Y (x ⊗ₜ y)) = (F.mu X Y).toLinearMap.rTensor B
    (FGComodule.mulMap (F.obj X) (F.obj Y) B (θ X x ⊗ₜ θ Y y))
  bij : ∀ X, Function.Bijective (sharp (θ X))

/-! ## From algebra maps to isomorphisms -/

section

variable {B : Type*} [Ring B] [Algebra R B]

/-- `x ↦ Σ_i e_i ⊗ f(t(e^i, x))`. -/
noncomputable def theta (f : Iso F G →ₗ[R] B) (X : C) : G.obj X →ₗ[R] F.obj X ⊗[R] B :=
  ∑ i, TensorProduct.mk R (F.obj X) B (F.e X i) ∘ₗ f ∘ₗ tc X (F.e' X i)

theorem theta_apply (f : Iso F G →ₗ[R] B) (X : C) (x : G.obj X) :
    theta f X x = ∑ i, F.e X i ⊗ₜ[R] f (tc X (F.e' X i) x) := by simp [theta]

theorem dual_theta (f : Iso F G →ₗ[R] B) (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X) :
    TensorProduct.lid R B (ψ.rTensor B (theta f X x)) = f (tc X ψ x) := by
  conv_rhs => rw [← F.sum_e' X ψ]
  simp [theta_apply]

/-- The functionals `ψ ⊗ φ` span the dual of `F (X ⊗ Y)`. -/
theorem dual_eq_sum {X Y : C} (ψ : Dual R (F.obj (X ⊗ Y))) :
    ψ = ∑ i, ∑ j, ψ (F.mu X Y (F.e X i ⊗ₜ F.e Y j)) • dtens X Y (F.e' X i) (F.e' Y j) := by
  refine dual_ext_mu fun a b => ?_
  conv_lhs => rw [← F.sum_e X a, ← F.sum_e Y b]
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum, LinearMap.sum_apply,
    LinearMap.smul_apply, dtens_mu, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, map_smul,
    smul_eq_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => by ring

theorem lid_dtens {X Y : C} (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y)) (t : F.obj X ⊗[R] B)
    (s : F.obj Y ⊗[R] B) :
    TensorProduct.lid R B ((dtens X Y ψ φ).rTensor B ((F.mu X Y).toLinearMap.rTensor B
      (FGComodule.mulMap (F.obj X) (F.obj Y) B (t ⊗ₜ s)))) =
      TensorProduct.lid R B (ψ.rTensor B t) * TensorProduct.lid R B (φ.rTensor B s) := by
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, add_mul, ha, hb]
  | tmul x a =>
    induction s with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, mul_add, ha, hb]
    | tmul y b =>
      simp only [FGComodule.mulMap_tmul, LinearMap.rTensor_tmul, TensorProduct.lid_tmul,
        LinearEquiv.coe_coe, dtens_mu, smul_mul_smul_comm]

theorem tc_unit (r : R) (φ : Dual R (F.obj (𝟙_ C))) :
    tc (F := F) (𝟙_ C) φ (G.unit r) = (r * φ (F.unit 1)) • (1 : Iso F G) := by
  have h : φ = φ (F.unit 1) • F.unit.symm.toLinearMap := LinearMap.ext fun u => by
    obtain ⟨s, rfl⟩ := F.unit.surjective u
    rw [FibreFunctor.unit_eq]; simp [mul_comm]
  rw [FibreFunctor.unit_eq, map_smul]
  conv_lhs => rw [h]
  rw [map_smul, LinearMap.smul_apply, smul_smul, one_def]

variable [RightRigidCategory C]

/-- The coefficients of the inverse isomorphism, `t_{X^*}(y, φ)`. -/
noncomputable def ic (X : C) (φ : Dual R (G.obj X)) (y : F.obj X) : Iso F G :=
  tc Xᘁ ((pair X Xᘁ).flip y) (rep X Xᘁ φ)

theorem sum_ic_mul_tc (X : C) (φ : Dual R (G.obj X)) (x : G.obj X) :
    ∑ i, ic X φ (F.e X i) * tc X (F.e' X i) x = φ x • (1 : Iso F G) := by
  have h : ∑ i, dtens Xᘁ X ((pair X Xᘁ).flip (F.e X i)) (F.e' X i)
      = F.unit.symm.toLinearMap ∘ₗ F.map (ε_ X Xᘁ) := dual_ext_mu fun ξ y => by
    simp only [LinearMap.sum_apply, dtens_mu, LinearMap.flip_apply]
    change _ = pair X Xᘁ ξ y
    conv_rhs => rw [← F.sum_e X y]
    simp [mul_comm]
  simp only [ic, tc_mul_tc]
  simp only [← LinearMap.sum_apply, ← map_sum]
  rw [h, tc_dinat, map_ev, pair_rep, ← FibreFunctor.unit_eq, tc_unit]
  simp

theorem sum_tc_mul_ic (X : C) (ψ : Dual R (F.obj X)) (y : F.obj X) :
    ∑ j, tc X ψ (G.e X j) * ic X (G.e' X j) y = ψ y • (1 : Iso F G) := by
  simp only [ic, tc_mul_tc]
  simp only [← map_sum]
  rw [sum_e_tmul_rep, mu_cop, ← tc_dinat, tc_unit, one_mul]
  congr 1
  have key : ∀ k : F.obj X ⊗[R] F.obj Xᘁ, dtens X Xᘁ ψ ((pair X Xᘁ).flip y) (F.mu _ _ k)
      = ψ (TensorProduct.rid R _ (((pair X Xᘁ).flip y).lTensor (F.obj X) k)) := fun k => by
    induction k with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp [mul_comm]
  rw [LinearMap.comp_apply, ← mu_cop, key, zigzag_left]

/-- `y ↦ Σ_j g_j ⊗ f(t_{X^*}(y, g^j))`, the inverse of `theta`. -/
noncomputable def thetaInv (f : Iso F G →ₗ[R] B) (X : C) : F.obj X →ₗ[R] G.obj X ⊗[R] B :=
  ∑ j, TensorProduct.mk R (G.obj X) B (G.e X j) ∘ₗ f ∘ₗ
    (tc Xᘁ).flip (rep X Xᘁ (G.e' X j)) ∘ₗ (pair X Xᘁ).flip

theorem thetaInv_apply (f : Iso F G →ₗ[R] B) (X : C) (y : F.obj X) :
    thetaInv f X y = ∑ j, G.e X j ⊗ₜ[R] f (ic X (G.e' X j) y) := by
  simp only [thetaInv, LinearMap.sum_apply]
  rfl

theorem sharp_theta_bijective (f : Iso F G →ₐ[R] B) (X : C) :
    Function.Bijective (sharp (theta f.toLinearMap X)) := by
  have h1 : sharp (thetaInv f.toLinearMap X) ∘ₗ sharp (theta f.toLinearMap X) = LinearMap.id :=
    TensorProduct.ext' fun x b => by
      rw [LinearMap.comp_apply, sharp_tmul, theta_apply, LinearMap.id_apply]
      simp only [map_sum, LinearMap.lTensor_tmul, LinearMap.mulRight_apply, sharp_tmul, thetaInv_apply]
      rw [Finset.sum_comm]
      simp only [← TensorProduct.tmul_sum, ← mul_assoc, ← Finset.sum_mul, AlgHom.toLinearMap_apply,
        ← map_mul, ← map_sum, sum_ic_mul_tc, map_smul, map_one, smul_mul_assoc, one_mul,
        TensorProduct.tmul_smul, TensorProduct.smul_tmul']
      rw [← TensorProduct.sum_tmul, G.sum_e]
  have h2 : sharp (theta f.toLinearMap X) ∘ₗ sharp (thetaInv f.toLinearMap X) = LinearMap.id :=
    TensorProduct.ext' fun x b => by
      rw [LinearMap.comp_apply, sharp_tmul, thetaInv_apply, LinearMap.id_apply]
      simp only [map_sum, LinearMap.lTensor_tmul, LinearMap.mulRight_apply, sharp_tmul, theta_apply]
      rw [Finset.sum_comm]
      simp only [← TensorProduct.tmul_sum, ← mul_assoc, ← Finset.sum_mul, AlgHom.toLinearMap_apply,
        ← map_mul, ← map_sum, sum_tc_mul_ic, map_smul, map_one, smul_mul_assoc, one_mul,
        TensorProduct.tmul_smul, TensorProduct.smul_tmul']
      rw [← TensorProduct.sum_tmul, F.sum_e]
  exact Function.bijective_iff_has_inverse.2
    ⟨sharp (thetaInv f.toLinearMap X), fun x => LinearMap.congr_fun h1 x, fun x => LinearMap.congr_fun h2 x⟩

/-- **An algebra map `Iso F G → B` gives a monoidal isomorphism `G ⊗ B ≅ F ⊗ B`.** -/
noncomputable def ofAlgHom (f : Iso F G →ₐ[R] B) : IsoOver F G B where
  θ := theta f.toLinearMap
  nat g x := F.ext_rTensor fun ψ => (TensorProduct.lid R B).injective <| by
    rw [dual_theta, ← LinearMap.comp_apply (ψ.rTensor B), ← LinearMap.rTensor_comp, dual_theta, tc_dinat]
  unit := F.ext_rTensor fun ψ => (TensorProduct.lid R B).injective <| by
    rw [dual_theta, tc_unit]
    simp
  tens X Y x y := F.ext_rTensor fun ψ => (TensorProduct.lid R B).injective <| by
    have h : ∀ (a : Dual R (F.obj X)) (b : Dual R (F.obj Y)),
        TensorProduct.lid R B ((dtens X Y a b).rTensor B
          (theta f.toLinearMap (X ⊗ Y) (G.mu X Y (x ⊗ₜ y)))) =
        TensorProduct.lid R B ((dtens X Y a b).rTensor B ((F.mu X Y).toLinearMap.rTensor B
          (FGComodule.mulMap (F.obj X) (F.obj Y) B
            (theta f.toLinearMap X x ⊗ₜ theta f.toLinearMap Y y)))) := fun a b => by
      rw [lid_dtens, dual_theta, dual_theta, dual_theta, ← tc_mul_tc]
      exact map_mul f _ _
    have h' : ∀ (t : F.obj (X ⊗ Y) ⊗[R] B), TensorProduct.lid R B (ψ.rTensor B t) =
        ∑ i, ∑ j, ψ (F.mu X Y (F.e X i ⊗ₜ F.e Y j)) •
          TensorProduct.lid R B ((dtens X Y (F.e' X i) (F.e' Y j)).rTensor B t) := fun t => by
      conv_lhs => rw [dual_eq_sum ψ]
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, smul_add, Finset.sum_add_distrib, ha, hb]
      | tmul m b =>
        simp only [LinearMap.rTensor_tmul, TensorProduct.lid_tmul, LinearMap.sum_apply,
          LinearMap.smul_apply, Finset.sum_smul, smul_assoc]
    rw [h', h']
    simp only [h]
  bij := sharp_theta_bijective f

end

/-! ## From isomorphisms to algebra maps -/

/-- **`Iso F G` represents the monoidal isomorphisms between the fibre functors**: every isomorphism over
`B` comes from exactly one algebra map `Iso F G → B`. -/
theorem existsUnique_algHom {B : Type*} [Ring B] [Algebra R B] (c : IsoOver F G B) :
    ∃! f : Iso F G →ₐ[R] B, ∀ X, c.θ X = theta f.toLinearMap X := by
  let g : Iso F G →ₗ[R] B :=
    lift (fun X => LinearMap.mk₂ R (fun ψ x => TensorProduct.lid R B (ψ.rTensor B (c.θ X x)))
        (fun _ _ _ => by beta_reduce; rw [LinearMap.rTensor_add, LinearMap.add_apply, map_add])
        (fun _ _ _ => by beta_reduce; rw [LinearMap.rTensor_smul, LinearMap.smul_apply, map_smul])
        (fun _ _ _ => by simp only [map_add])
        (fun _ _ _ => by simp only [map_smul]))
      fun X Y f ψ x => by
        change TensorProduct.lid R B ((ψ ∘ₗ F.map f).rTensor B (c.θ X x)) =
          TensorProduct.lid R B (ψ.rTensor B (c.θ Y (G.map f x)))
        rw [c.nat, LinearMap.rTensor_comp, LinearMap.comp_apply]
  have hg : ∀ X ψ x, g (tc X ψ x) = TensorProduct.lid R B (ψ.rTensor B (c.θ X x)) := fun X ψ x =>
    lift_tc _ _ X ψ x
  have h1 : g 1 = 1 := by rw [one_def, hg, c.unit]; simp
  have hm : ∀ a b, g (a * b) = g a * g b := fun a b => by
    have h : mul.compr₂ g = (LinearMap.mul R B).compl₁₂ g g := ext₂ fun X ψ x Y φ y => by
      simp only [LinearMap.compr₂_apply, LinearMap.compl₁₂_apply, LinearMap.mul_apply', mul_tc, hg,
        c.tens, lid_dtens]
    exact LinearMap.congr_fun₂ h a b
  have hθ : ∀ (f : Iso F G →ₗ[R] B), (∀ X, c.θ X = theta f X) → f = g := fun f hf =>
    ext fun X ψ x => by rw [hg, hf, dual_theta]
  refine ⟨AlgHom.ofLinearMap g h1 hm, fun X => LinearMap.ext fun x => F.ext_rTensor fun ψ =>
    (TensorProduct.lid R B).injective ?_, fun f hf => ?_⟩
  · exact (hg X ψ x).symm.trans (dual_theta g X ψ x).symm
  · exact AlgHom.toLinearMap_injective (hθ f.toLinearMap hf)

/-- **Two fibre functors are locally isomorphic**: over a commutative ring `R`, two exact symmetric fibre
functors on an abelian category with duals, `G` faithful, are isomorphic over a commutative faithfully
flat `R`-algebra. -/
theorem isoOver_faithfullyFlat [Abelian C] [Linear R C] [RightRigidCategory C] [BraidedCategory C]
    (hF : F.IsExact) (hG : G.IsExact)
    (hf : ∀ {X Y : C} (f g : X ⟶ Y), (∀ x, G.map f x = G.map g x) → f = g)
    (sF : IsSymm F) (sG : IsSymm G) :
    ∃ (B : Type max u w) (_ : CommRing B) (_ : Algebra R B), Module.FaithfullyFlat R B ∧
      Nonempty (IsoOver F G B) :=
  ⟨Iso F G, { (inferInstance : Ring (Iso F G)) with mul_comm := mul_comm' sF sG },
    (inferInstance : Algebra R (Iso F G)), faithfullyFlat hF hG hf, ⟨ofAlgHom (AlgHom.id R (Iso F G))⟩⟩

end MathlibExt.FibreIsom
