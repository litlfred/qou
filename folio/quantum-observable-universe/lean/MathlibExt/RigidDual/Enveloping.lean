import MathlibExt.RigidDual.Dualizing

/-!
# The outer centre as a module of homomorphisms over the enveloping algebra

`A ⊗ Aᵐᵒᵖ` acts on a bimodule `M` by `(x ⊗ y) m = x m y` (`Env R A M`), and on `W ⊗ W` by the outer action
`(x ⊗ y) (u ⊗ v) = x u ⊗ v y` (`Outer R A W`).

* `homOuter`: `Hom (A, W ⊗ W)` over `A ⊗ Aᵐᵒᵖ` is the outer centre of `W ⊗ W`, by `φ ↦ φ 1`.
* `exists_outerOmega`: for `A` finite and projective over `R`, the module `Omega ⊗ Omega` with the outer action
  is the dual of the algebra `A ⊗ Aᵐᵒᵖ`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite

noncomputable section

namespace MathlibExt.RigidDual

variable (R A : Type*) [CommRing R] [Ring A] [Algebra R A]

/-- `zero_smul` for the module instance as given. -/
theorem mzero_smul {S N : Type*} [Semiring S] [AddCommGroup N] [Module S N] (n : N) : (0 : S) • n = 0 :=
  zero_smul S n

/-- A bimodule, as a module over the enveloping algebra. -/
def Env (_R _A M : Type*) : Type _ := M

section Env

variable (M : Type*) [AddCommGroup M] [Module R M] [Module A M] [Module Aᵐᵒᵖ M] [IsScalarTower R A M]
  [IsScalarTower R Aᵐᵒᵖ M] [SMulCommClass A Aᵐᵒᵖ M]

instance : AddCommGroup (Env R A M) := inferInstanceAs (AddCommGroup M)
instance : Module R (Env R A M) := inferInstanceAs (Module R M)
instance : Module (A ⊗[R] Aᵐᵒᵖ) (Env R A M) :=
  letI : Module (A ⊗[R] Aᵐᵒᵖ) M := TensorProduct.Algebra.module
  inferInstanceAs (Module (A ⊗[R] Aᵐᵒᵖ) M)

variable {R A M}

theorem env_smul (x : A) (y : Aᵐᵒᵖ) (m : M) :
    (x ⊗ₜ[R] y : A ⊗[R] Aᵐᵒᵖ) • (show Env R A M from m) = (show Env R A M from x • y • m) := rfl

instance : IsScalarTower R (A ⊗[R] Aᵐᵒᵖ) (Env R A M) := ⟨fun r z m => by
  induction z with
  | zero =>
    have h : (0 : A ⊗[R] Aᵐᵒᵖ) • m = 0 := mzero_smul m
    exact (congrArg (· • m) (smul_zero r)).trans (h.trans ((congrArg (r • ·) h).trans (smul_zero r)).symm)
  | tmul x y =>
    rw [smul_tmul']
    exact smul_assoc r x (show M from y • (show M from m))
  | add z z' h h' => rw [smul_add, add_smul, h, h', add_smul, smul_add]⟩

end Env

/-- `W ⊗ W` with the outer action. -/
def Outer (W : Type*) [AddCommGroup W] [Module R W] (_A : Type*) : Type _ := W ⊗[R] W

section Outer

variable (W : Type*) [AddCommGroup W] [Module R W] [Module A W] [Module Aᵐᵒᵖ W] [IsScalarTower R A W]
  [IsScalarTower R Aᵐᵒᵖ W]

instance : AddCommGroup (Outer R W A) := inferInstanceAs (AddCommGroup (W ⊗[R] W))
instance : Module R (Outer R W A) := inferInstanceAs (Module R (W ⊗[R] W))

/-- The outer action as a homomorphism of algebras. -/
def outerHom : A ⊗[R] Aᵐᵒᵖ →ₐ[R] Module.End R (W ⊗[R] W) :=
  (Module.endTensorEndAlgHom (R := R) (S := R) (A := R) (M := W) (N := W)).comp
    (Algebra.TensorProduct.map (Algebra.lsmul R R W) (Algebra.lsmul R R W))

instance : Module (A ⊗[R] Aᵐᵒᵖ) (Outer R W A) :=
  letI : Module (A ⊗[R] Aᵐᵒᵖ) (W ⊗[R] W) := Module.compHom _ (outerHom R A W).toRingHom
  inferInstanceAs (Module (A ⊗[R] Aᵐᵒᵖ) (W ⊗[R] W))

variable {R A W}

theorem outer_smul (x y : A) (z : W ⊗[R] W) : (x ⊗ₜ[R] op y : A ⊗[R] Aᵐᵒᵖ) • (show Outer R W A from z) =
    (show Outer R W A from (lact R W x).rTensor W ((ract R W y).lTensor W z)) := by
  change outerHom R A W (x ⊗ₜ op y) z = _
  rw [← LinearMap.comp_apply, LinearMap.rTensor_comp_lTensor]
  rfl

instance : IsScalarTower R (A ⊗[R] Aᵐᵒᵖ) (Outer R W A) := ⟨fun r s z => by
  change outerHom R A W (r • s) z = r • outerHom R A W s z
  rw [map_smul, LinearMap.smul_apply]⟩

variable (R A W) in
/-- **The outer centre is `Hom (A, W ⊗ W)` over the enveloping algebra.** -/
def homOuter : (Env R A A →ₗ[A ⊗[R] Aᵐᵒᵖ] Outer R W A) ≃+ outerCentre R A W where
  toFun φ := ⟨φ (show Env R A A from (1 : A)), fun a => by
    have h1 : (a ⊗ₜ[R] op 1 : A ⊗[R] Aᵐᵒᵖ) • (show Env R A A from (1 : A)) =
        (1 ⊗ₜ[R] op a : A ⊗[R] Aᵐᵒᵖ) • (show Env R A A from (1 : A)) := by
      rw [env_smul, env_smul]; simp
    have h2 := congrArg φ h1
    rw [map_smul, map_smul, outer_smul, outer_smul] at h2
    have e1 : ract R W (1 : A) = LinearMap.id := LinearMap.ext fun w => one_smul Aᵐᵒᵖ w
    have e2 : lact R W (1 : A) = LinearMap.id := LinearMap.ext fun w => one_smul A w
    rw [e1, e2, LinearMap.lTensor_id, LinearMap.rTensor_id] at h2
    exact h2⟩
  invFun z :=
    { toFun := fun a => show Outer R W A from (lact R W (show A from a)).rTensor W z.1
      map_add' := fun a b => by
        have : lact R W ((show A from a) + (show A from b)) = lact R W (show A from a) + lact R W (show A from b) :=
          map_add (Algebra.lsmul R R W) _ _
        change (lact R W ((show A from a) + (show A from b))).rTensor W z.1 = _
        rw [this, LinearMap.rTensor_add]; rfl
      map_smul' := fun s a => by
        induction s with
        | zero =>
          refine Eq.trans ?_ (mzero_smul (S := A ⊗[R] Aᵐᵒᵖ) (N := Outer R W A) _).symm
          have h : (0 : A ⊗[R] Aᵐᵒᵖ) • a = 0 := mzero_smul a
          refine (congrArg (fun c : A => (Algebra.lsmul R R W c).rTensor W z.1) h).trans ?_
          change (Algebra.lsmul R R W (0 : A)).rTensor W z.1 = _
          rw [map_zero, LinearMap.rTensor_zero]; rfl
        | add s t hs ht =>
          rw [add_smul, RingHom.id_apply, add_smul]
          rw [RingHom.id_apply] at hs ht
          rw [← hs, ← ht]
          change (Algebra.lsmul R R W ((show A from s • a) + (show A from t • a))).rTensor W z.1 = _
          rw [map_add, LinearMap.rTensor_add]; rfl
        | tmul x y =>
          obtain ⟨y⟩ := y
          rw [RingHom.id_apply]
          refine Eq.trans ?_ (outer_smul x y _).symm
          have hz : (ract R W y).lTensor W z.1 = (lact R W y).rTensor W z.1 := (z.2 y).symm
          change (lact R W (x * ((show A from a) * y))).rTensor W z.1 = _
          have e : ∀ (u v : A) (t : W ⊗[R] W), (lact R W (u * v)).rTensor W t =
              (lact R W u).rTensor W ((lact R W v).rTensor W t) := fun u v t => by
            rw [← LinearMap.comp_apply, ← LinearMap.rTensor_comp]
            exact congrArg (fun f => LinearMap.rTensor W f t) (map_mul (Algebra.lsmul R R W) u v)
          rw [e, e, ← hz]
          congr 1
          rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, LinearMap.rTensor_comp_lTensor,
            LinearMap.lTensor_comp_rTensor] }
  left_inv φ := LinearMap.ext fun a => by
    have h1 : (show Env R A A from a) = ((show A from a) ⊗ₜ[R] op 1 : A ⊗[R] Aᵐᵒᵖ) • (show Env R A A from (1 : A)) := by
      rw [env_smul]; simp
    conv_rhs => rw [h1, map_smul, outer_smul]
    have e1 : ract R W (1 : A) = LinearMap.id := LinearMap.ext fun w => one_smul Aᵐᵒᵖ w
    have e2 : ∀ z : W ⊗[R] W, (ract R W (1 : A)).lTensor W z = z := fun z => by
      rw [e1, LinearMap.lTensor_id]; rfl
    exact (congrArg ((lact R W (show A from a)).rTensor W) (e2 _)).symm
  right_inv z := Subtype.ext (by
    have e2 : lact R W (1 : A) = LinearMap.id := LinearMap.ext fun w => one_smul A w
    change (lact R W (1 : A)).rTensor W z.1 = z.1
    rw [e2, LinearMap.rTensor_id]; rfl)
  map_add' _ _ := rfl

end Outer

section Dual

variable [Module.Finite R A] [Module.Projective R A]

/-- **`Omega ⊗ Omega` with the outer action is the dual of the enveloping algebra**: `f ⊗ g` goes to
`a ⊗ b ↦ f a * g b`. -/
theorem exists_outerOmega : ∃ e : Outer R (Omega R A) A ≃ₗ[A ⊗[R] Aᵐᵒᵖ] Omega R (A ⊗[R] Aᵐᵒᵖ),
    ∀ (f g : Omega R A) (a b : A), e (show Outer R (Omega R A) A from f ⊗ₜ[R] g) (a ⊗ₜ op b) = f a * g b := by
  let d : Omega R A ⊗[R] Omega R A →ₗ[R] Omega R (A ⊗[R] Aᵐᵒᵖ) :=
    TensorProduct.lift (LinearMap.mk₂ R
      (fun f g => (show Omega R (A ⊗[R] Aᵐᵒᵖ) from LinearMap.mul' R R ∘ₗ
        TensorProduct.map (show A →ₗ[R] R from f)
          ((show A →ₗ[R] R from g) ∘ₗ (opLinearEquiv R (M := A)).symm.toLinearMap)))
      (fun f f' g => by
        refine LinearMap.ext fun t => ?_
        induction t with
        | zero => simp
        | add t t' h h' => rw [map_add, h, h', map_add]
        | tmul a b => exact add_mul (f a) (f' a) (g b.unop))
      (fun r f g => by
        refine LinearMap.ext fun t => ?_
        induction t with
        | zero => simp
        | add t t' h h' => rw [map_add, h, h', map_add]
        | tmul a b => exact mul_assoc r (f a) (g b.unop))
      (fun f g g' => by
        refine LinearMap.ext fun t => ?_
        induction t with
        | zero => simp
        | add t t' h h' => rw [map_add, h, h', map_add]
        | tmul a b => exact mul_add (f a) (g b.unop) (g' b.unop))
      (fun r f g => by
        refine LinearMap.ext fun t => ?_
        induction t with
        | zero => simp
        | add t t' h h' => rw [map_add, h, h', map_add]
        | tmul a b => exact mul_left_comm (f a) r (g b.unop)))
  have hd : ∀ (f g : Omega R A) (a b : A), d (f ⊗ₜ g) (a ⊗ₜ op b) = f a * g b := fun f g a b => rfl
  have hev : ∀ (z : Omega R A ⊗[R] Omega R A) (a b : A), d z (a ⊗ₜ op b) = evl (ev a) z b := fun z a b => by
    induction z with
    | zero => simp
    | add z z' h h' => rw [map_add, map_add, Omega.add_apply, Omega.add_apply, h, h']
    | tmul f g => rw [hd, evl_tmul, Omega.smul_apply, ev_apply]
  have hinj : Function.Injective d := fun z z' h => ext_ev fun a => Omega.ext fun b => by
    rw [← hev, ← hev, h]
  have hsurj : Function.Surjective d := fun h => by
    obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := A)
    refine ⟨∑ i, (show Omega R A from e' i) ⊗ₜ[R] (show Omega R A from
      (show A ⊗[R] Aᵐᵒᵖ →ₗ[R] R from h) ∘ₗ TensorProduct.mk R A Aᵐᵒᵖ (e i) ∘ₗ
        (opLinearEquiv R (M := A)).toLinearMap), LinearMap.ext fun t => ?_⟩
    induction t with
    | zero => rw [map_zero, map_zero]
    | add t t' h h' => rw [map_add, h, h', map_add]
    | tmul a b =>
      obtain ⟨b⟩ := b
      change d _ (a ⊗ₜ op b) = h (a ⊗ₜ op b)
      conv_rhs => rw [← he a, sum_tmul, map_sum]
      rw [hev, map_sum]
      simp only [evl_tmul, ev_apply]
      refine (map_sum (ev b) _ _).trans (Finset.sum_congr rfl fun i _ => ?_)
      rw [← smul_tmul', map_smul]
      exact (LinearMap.map_smul (show A ⊗[R] Aᵐᵒᵖ →ₗ[R] R from h) (e' i a) (e i ⊗ₜ op b)).symm
  have hlin : ∀ (s : A ⊗[R] Aᵐᵒᵖ) (z : Outer R (Omega R A) A), d (show Omega R A ⊗[R] Omega R A from s • z) =
      s • d (show Omega R A ⊗[R] Omega R A from z) := fun s z => by
    induction s with
    | zero =>
      have h : (0 : A ⊗[R] Aᵐᵒᵖ) • z = 0 := mzero_smul z
      exact (congrArg d h).trans ((map_zero d).trans (mzero_smul (S := A ⊗[R] Aᵐᵒᵖ) (N := Omega R (A ⊗[R] Aᵐᵒᵖ)) _).symm)
    | add s t hs ht =>
      have h : (s + t) • z = s • z + t • z := add_smul s t z
      exact (congrArg d h).trans ((map_add d _ _).trans ((congrArg₂ (· + ·) hs ht).trans (add_smul s t _).symm))
    | tmul x y =>
      obtain ⟨y⟩ := y
      refine (congrArg d (outer_smul x y z)).trans (LinearMap.ext fun t => ?_)
      induction t with
      | zero => rw [map_zero, map_zero]
      | add t t' h h' => rw [map_add, h, h', map_add]
      | tmul a b =>
        obtain ⟨b⟩ := b
        change d _ (a ⊗ₜ op b) = d _ ((a ⊗ₜ op b) * (x ⊗ₜ[R] op y))
        rw [Algebra.TensorProduct.tmul_mul_tmul, ← op_mul, hev, hev, evl_rTensor, evl_lTensor]
        rfl
  exact ⟨LinearEquiv.ofBijective
    (show Outer R (Omega R A) A →ₗ[A ⊗[R] Aᵐᵒᵖ] Omega R (A ⊗[R] Aᵐᵒᵖ) from { toFun := d, map_add' := map_add d, map_smul' := hlin }) ⟨hinj, hsurj⟩, hd⟩

end Dual

end MathlibExt.RigidDual
