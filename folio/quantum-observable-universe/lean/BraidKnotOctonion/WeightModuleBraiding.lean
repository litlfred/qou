import BraidKnotOctonion.QuantumSl2FiniteDimBraiding

/-!
# The braiding of weight modules of `U_q(sl₂)`

For weight modules `ρ, σ` over a commutative ring, `Rc ρ σ : M ⊗ N ≃ N ⊗ M` is the R-matrix braiding `Ř = P R`. It is natural
(`Rc_natural`) and satisfies both hexagons (`Rc_tensor_right`, `Rc_tensor_left`).

The base ring is any commutative ring in which the `s^{2n} - 1`, `n > 0`, are units, `s²` being the parameter `q`
(`UnitGeneric`); this makes the quantum factorials in the R-matrix invertible.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VIII, XIV
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}
  {M N P M' N' P' : Type u} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup P] [Module R P]
  [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N'] [AddCommGroup P'] [Module R P']

/-- The tensor product of two weight modules. -/
noncomputable def WtRep.ot (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) :
    WtRep hsi (Module.End R (M ⊗[R] N)) := (ρ.tensor σ).map (endTensor M N)

section Braiding

variable (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) (τ : WtRep hsi (Module.End R P))

/-- A bound for the nilpotency of `E` and `F`. -/
noncomputable def WtRep.nk : ℕ := ρ.exists_nil.choose

theorem WtRep.nk_nil : ρ.Nil ρ.nk := ρ.exists_nil.choose_spec

theorem isUnit_rOp {k : ℕ} (hE : ρ.E ^ (k + 1) = 0) : IsUnit (rOp ρ σ k) :=
  (isUnit_rmat ρ σ hE).map (endTensor (K := R) M N).toMonoidHom

theorem rOp_eq {k l : ℕ} (h : ρ.E ^ (k + 1) = 0) (h' : ρ.E ^ (l + 1) = 0) : rOp ρ σ k = rOp ρ σ l := by
  rw [rOp, rOp, ← rmat_eq_of_le ρ σ (le_max_left k l) (Or.inl h), ← rmat_eq_of_le ρ σ (le_max_right k l) (Or.inl h')]

/-- The operator of `R` on `M ⊗ N`, as an equivalence. -/
noncomputable def rEquiv : (M ⊗[R] N) ≃ₗ[R] (M ⊗[R] N) :=
  LinearMap.GeneralLinearGroup.generalLinearEquiv R _ (isUnit_rOp ρ σ ρ.nk_nil.1).unit

/-- **The braiding `Ř = P R : M ⊗ N ≃ N ⊗ M`.** -/
noncomputable def Rc : (M ⊗[R] N) ≃ₗ[R] (N ⊗[R] M) := (rEquiv ρ σ).trans (TensorProduct.comm R M N)

theorem Rc_eq {k : ℕ} (hE : ρ.E ^ (k + 1) = 0) : (Rc ρ σ).toLinearMap = rCheckWt ρ σ k := by
  rw [rCheckWt, rOp_eq ρ σ hE ρ.nk_nil.1]; rfl

variable {ρ σ τ} {ρ' : WtRep hsi (Module.End R M')} {σ' : WtRep hsi (Module.End R N')} {τ' : WtRep hsi (Module.End R P')}

theorem Rc_natural {f : M →ₗ[R] M'} {g : N →ₗ[R] N'} (hf : IsWtHom ρ ρ' f) (hg : IsWtHom σ σ' g) (x : M ⊗[R] N) :
    TensorProduct.map g f (Rc ρ σ x) = Rc ρ' σ' (TensorProduct.map f g x) := by
  let k := max ρ.nk ρ'.nk
  have e1 := Rc_eq ρ σ (ρ.nk_nil.mono (le_max_left _ _) : ρ.Nil k).1
  have e2 := Rc_eq ρ' σ' (ρ'.nk_nil.mono (le_max_right _ _) : ρ'.Nil k).1
  have h := LinearMap.congr_fun (rOp_natural hf hg k) x
  have h1 : Rc ρ σ x = TensorProduct.comm R M N (rOp ρ σ k x) := LinearMap.congr_fun e1 x
  have h2 : ∀ y, Rc ρ' σ' y = TensorProduct.comm R M' N' (rOp ρ' σ' k y) := fun y => LinearMap.congr_fun e2 y
  rw [h1, h2, ← show _ = rOp ρ' σ' k (TensorProduct.map f g x) from h]
  exact LinearMap.congr_fun (TensorProduct.map_comp_comm_eq g f) _

theorem Rc_symm_natural {f : M →ₗ[R] M'} {g : N →ₗ[R] N'} (hf : IsWtHom ρ ρ' f) (hg : IsWtHom σ σ' g) (x : N ⊗[R] M) :
    TensorProduct.map f g ((Rc ρ σ).symm x) = (Rc ρ' σ').symm (TensorProduct.map g f x) := by
  rw [LinearEquiv.eq_symm_apply, ← Rc_natural hf hg, LinearEquiv.apply_symm_apply]

end Braiding

section Hexagon

variable (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) (τ : WtRep hsi (Module.End R P))

theorem ext_right {Q : Type u} [AddCommGroup Q] [Module R Q] {f g : M ⊗[R] (N ⊗[R] P) →ₗ[R] Q}
    (h : ∀ x y z, f (x ⊗ₜ (y ⊗ₜ z)) = g (x ⊗ₜ (y ⊗ₜ z))) : f = g :=
  TensorProduct.ext (LinearMap.ext fun x => TensorProduct.ext' fun y z => h x y z)

section Act

/-- Two actions with the same operators agree. -/
theorem RepIn.ext' {q qi : R} {A : Type u} [Ring A] [Algebra R A] {ρ σ : RepIn q qi A} (h1 : ρ.E = σ.E) (h2 : ρ.F = σ.F)
    (h3 : ρ.Kp = σ.Kp) (h4 : ρ.Km = σ.Km) : ρ = σ := by
  cases ρ; cases σ; subst h1 h2 h3 h4; rfl

/-- Two weight modules with the same data agree. -/
theorem WtRep.ext' {A : Type u} [Ring A] [Algebra R A] {ρ σ : WtRep hsi A} (h : ρ.toRepIn = σ.toRepIn) (hS : ρ.S = σ.S)
    (hP : ρ.P = σ.P) : ρ = σ := by
  cases ρ; cases σ; subst h hS hP; rfl

variable {A B C : Type u} [Ring A] [Algebra R A] [Ring B] [Algebra R B] [Ring C] [Algebra R C]

/-- `A ⊗ B ⊗ C` acting on `M ⊗ (N ⊗ P)`. -/
noncomputable def actR (f : A →ₐ[R] Module.End R M) (g : B →ₐ[R] Module.End R N) (h : C →ₐ[R] Module.End R P) :
    (A ⊗[R] B) ⊗[R] C →ₐ[R] Module.End R (M ⊗[R] (N ⊗[R] P)) :=
  ((endTensor M (N ⊗[R] P)).comp (Algebra.TensorProduct.map f ((endTensor N P).comp (Algebra.TensorProduct.map g h)))).comp
    (asc R A B C).toAlgHom

/-- `A ⊗ B ⊗ C` acting on `(M ⊗ N) ⊗ P`. -/
noncomputable def actL (f : A →ₐ[R] Module.End R M) (g : B →ₐ[R] Module.End R N) (h : C →ₐ[R] Module.End R P) :
    (A ⊗[R] B) ⊗[R] C →ₐ[R] Module.End R ((M ⊗[R] N) ⊗[R] P) :=
  (endTensor (M ⊗[R] N) P).comp (Algebra.TensorProduct.map ((endTensor M N).comp (Algebra.TensorProduct.map f g)) h)

variable (f : A →ₐ[R] Module.End R M) (g : B →ₐ[R] Module.End R N) (h : C →ₐ[R] Module.End R P)

theorem actR_l12 (Y : A ⊗[R] B) : actR f g h (l12 Y) =
    (TensorProduct.assoc R M N P).toLinearMap ∘ₗ LinearMap.rTensor P (endTensor M N (Algebra.TensorProduct.map f g Y)) ∘ₗ
      (TensorProduct.assoc R M N P).symm.toLinearMap := by
  induction Y using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.rTensor_zero, LinearMap.zero_comp, LinearMap.comp_zero]
  | add X Y hX hY => simp only [map_add, hX, hY, LinearMap.rTensor_add, LinearMap.add_comp, LinearMap.comp_add]
  | tmul a b => exact ext_right fun x y z => congrArg (fun w => f a x ⊗ₜ[R] (g b y ⊗ₜ[R] w)) (LinearMap.congr_fun (map_one h) z)

theorem actL_l23 (Y : B ⊗[R] C) : actL f g h (l23 Y) =
    (TensorProduct.assoc R M N P).symm.toLinearMap ∘ₗ LinearMap.lTensor M (endTensor N P (Algebra.TensorProduct.map g h Y)) ∘ₗ
      (TensorProduct.assoc R M N P).toLinearMap := by
  induction Y using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.lTensor_zero, LinearMap.zero_comp, LinearMap.comp_zero]
  | add X Y hX hY => simp only [map_add, hX, hY, LinearMap.lTensor_add, LinearMap.add_comp, LinearMap.comp_add]
  | tmul a b => exact TensorProduct.ext_threefold fun x y z => congrArg (fun w => (w ⊗ₜ[R] g a y) ⊗ₜ[R] h b z) (LinearMap.congr_fun (map_one f) x)

theorem comm_actR_l13 (X : A ⊗[R] C) :
    (TensorProduct.comm R M (N ⊗[R] P)).toLinearMap ∘ₗ actR f g h (l13 X) =
      (TensorProduct.assoc R N P M).symm.toLinearMap ∘ₗ LinearMap.lTensor N ((TensorProduct.comm R M P).toLinearMap ∘ₗ endTensor M P (Algebra.TensorProduct.map f h X)) ∘ₗ
        (TensorProduct.assoc R N M P).toLinearMap ∘ₗ LinearMap.rTensor P (TensorProduct.comm R M N).toLinearMap ∘ₗ
          (TensorProduct.assoc R M N P).symm.toLinearMap := by
  induction X using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.lTensor_zero, LinearMap.zero_comp, LinearMap.comp_zero]
  | add X Y hX hY => simp only [map_add, LinearMap.comp_add, hX, hY, LinearMap.lTensor_add, LinearMap.add_comp]
  | tmul a b => exact ext_right fun x y z => congrArg (fun w => (w ⊗ₜ[R] h b z) ⊗ₜ[R] f a x) (LinearMap.congr_fun (map_one g) y)

theorem comm_actL_l13 (X : A ⊗[R] C) :
    (TensorProduct.comm R (M ⊗[R] N) P).toLinearMap ∘ₗ actL f g h (l13 X) =
      (TensorProduct.assoc R P M N).toLinearMap ∘ₗ LinearMap.rTensor N ((TensorProduct.comm R M P).toLinearMap ∘ₗ endTensor M P (Algebra.TensorProduct.map f h X)) ∘ₗ
        (TensorProduct.assoc R M P N).symm.toLinearMap ∘ₗ LinearMap.lTensor M (TensorProduct.comm R N P).toLinearMap ∘ₗ
          (TensorProduct.assoc R M N P).toLinearMap := by
  induction X using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.rTensor_zero, LinearMap.zero_comp, LinearMap.comp_zero]
  | add X Y hX hY => simp only [map_add, LinearMap.comp_add, hX, hY, LinearMap.rTensor_add, LinearMap.add_comp]
  | tmul a b => exact TensorProduct.ext_threefold fun x y z => congrArg (fun w => h b z ⊗ₜ[R] (f a x ⊗ₜ[R] w)) (LinearMap.congr_fun (map_one g) y)

variable (ρ : WtRep hsi A) (σ : WtRep hsi B) (τ : WtRep hsi C)

/-- Tensor product commutes with change of the target algebra. -/
theorem map_ot_map : (σ.map g).ot (τ.map h) = (σ.tensor τ).map ((endTensor N P).comp (Algebra.TensorProduct.map g h)) := by
  refine WtRep.ext' ?_ rfl (funext fun a => ?_)
  · refine RepIn.ext' ?_ ?_ ?_ ?_
    · change endTensor N P ((g σ.E) ⊗ₜ[R] (h τ.Kp) + (1 : Module.End R N) ⊗ₜ[R] (h τ.E)) =
        endTensor N P (Algebra.TensorProduct.map g h (σ.E ⊗ₜ[R] τ.Kp + (1 : B) ⊗ₜ[R] τ.E))
      rw [map_add (Algebra.TensorProduct.map g h), Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, map_one]
    · change endTensor N P ((g σ.F) ⊗ₜ[R] (1 : Module.End R P) + (g σ.Km) ⊗ₜ[R] (h τ.F)) =
        endTensor N P (Algebra.TensorProduct.map g h (σ.F ⊗ₜ[R] (1 : C) + σ.Km ⊗ₜ[R] τ.F))
      rw [map_add (Algebra.TensorProduct.map g h), Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, map_one]
    · rfl
    · rfl
  · change endTensor N P (tensorP _ _ a) = endTensor N P (Algebra.TensorProduct.map g h (tensorP _ _ a))
    rw [tensorP, tensorP, map_sum (Algebra.TensorProduct.map g h)]
    rfl

theorem rOp_ot_right {k : ℕ} (hE : ρ.E ^ (k + 1) = 0) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * k))) :
    rOp (ρ.map f) ((σ.map g).ot (τ.map h)) k = actR f g h (l13 (rmat ρ τ k)) * actR f g h (l12 (rmat ρ σ k)) := by
  rw [← map_mul, ← hexagon_right ρ σ τ hE hfact]
  have h1 := rmat_map f ((endTensor N P).comp (Algebra.TensorProduct.map g h)) ρ (σ.tensor τ) k
  have h2 : (σ.map g).ot (τ.map h) = (σ.tensor τ).map ((endTensor N P).comp (Algebra.TensorProduct.map g h)) := by
    exact map_ot_map _ _ _ _
  rw [rOp, h2, ← h1]
  exact congrArg _ (congrArg _ ((asc R A B C).apply_symm_apply _).symm)

theorem rOp_ot_left {k : ℕ} (hF : τ.F ^ (k + 1) = 0) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * k))) :
    rOp ((ρ.map f).ot (σ.map g)) (τ.map h) k = actL f g h (l13 (rmat ρ τ k)) * actL f g h (l23 (rmat σ τ k)) := by
  rw [← map_mul, ← hexagon_left ρ σ τ hF hfact]
  have h1 := rmat_map ((endTensor M N).comp (Algebra.TensorProduct.map f g)) h (ρ.tensor σ) τ k
  have h2 : (ρ.map f).ot (σ.map g) = (ρ.tensor σ).map ((endTensor M N).comp (Algebra.TensorProduct.map f g)) := by
    exact map_ot_map _ _ _ _
  rw [rOp, h2, ← h1]
  rfl

end Act

variable {ρ σ τ} in
/-- **Second hexagon** for `Ř`. -/
theorem Rc_tensor_right (hs : UnitGeneric s) (x : M ⊗[R] (N ⊗[R] P)) : Rc ρ (σ.ot τ) x =
    (TensorProduct.assoc R N P M).symm (LinearMap.lTensor N (Rc ρ τ).toLinearMap (TensorProduct.assoc R N M P
      (LinearMap.rTensor P (Rc ρ σ).toLinearMap ((TensorProduct.assoc R M N P).symm x)))) := by
  set k := ρ.nk
  have hE : ρ.E ^ (k + 1) = 0 := ρ.nk_nil.1
  rw [Rc_eq ρ σ hE, Rc_eq ρ τ hE]
  refine (LinearMap.congr_fun (Rc_eq ρ (σ.ot τ) hE) x).trans ?_
  have h5 : rOp ρ (σ.ot τ) k = _ := rOp_ot_right (AlgHom.id R _) (AlgHom.id R _) (AlgHom.id R _) ρ σ τ hE (hs.qfactOf hsi _)
  rw [rCheckWt, h5, LinearMap.comp_apply, Module.End.mul_apply]
  refine (LinearMap.congr_fun (comm_actR_l13 _ _ _ (rmat ρ τ k)) _).trans ?_
  rw [actR_l12]
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, rCheckWt, rOp, Algebra.TensorProduct.map_id, AlgHom.coe_id, id_eq, LinearMap.rTensor_comp]

variable {ρ σ τ} in
/-- **First hexagon** for `Ř`. -/
theorem Rc_tensor_left (hs : UnitGeneric s) (x : (M ⊗[R] N) ⊗[R] P) : Rc (ρ.ot σ) τ x =
    TensorProduct.assoc R P M N (LinearMap.rTensor N (Rc ρ τ).toLinearMap ((TensorProduct.assoc R M P N).symm
      (LinearMap.lTensor M (Rc σ τ).toLinearMap (TensorProduct.assoc R M N P x)))) := by
  let k := max (max ρ.nk σ.nk) (max (ρ.ot σ).nk τ.nk)
  have h1 := (ρ.nk_nil.mono ((le_max_left _ _).trans (le_max_left _ _)) : ρ.Nil k).1
  have h2 := (σ.nk_nil.mono ((le_max_right _ _).trans (le_max_left _ _)) : σ.Nil k).1
  have h3 := ((ρ.ot σ).nk_nil.mono ((le_max_left _ _).trans (le_max_right _ _)) : (ρ.ot σ).Nil k).1
  have h4 := (τ.nk_nil.mono ((le_max_right _ _).trans (le_max_right _ _)) : τ.Nil k).2
  rw [Rc_eq ρ τ h1, Rc_eq σ τ h2]
  refine (LinearMap.congr_fun (Rc_eq (ρ.ot σ) τ h3) x).trans ?_
  have h5 : rOp (ρ.ot σ) τ k = _ := rOp_ot_left (AlgHom.id R _) (AlgHom.id R _) (AlgHom.id R _) ρ σ τ h4 (hs.qfactOf hsi _)
  rw [rCheckWt, h5, LinearMap.comp_apply, Module.End.mul_apply]
  refine (LinearMap.congr_fun (comm_actL_l13 _ _ _ (rmat ρ τ k)) _).trans ?_
  rw [actL_l23]
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply, rCheckWt, rOp, Algebra.TensorProduct.map_id, AlgHom.coe_id, id_eq, LinearMap.lTensor_comp]

end Hexagon

end QOU.Mass.QuantumSl2.Alg
