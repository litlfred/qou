import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The dual of an algebra as a bimodule, and its rigidifying isomorphism

`R` is a commutative ring and `A` an `R`-algebra, not necessarily commutative. `Omega R A` is the dual
`Hom_R(A, R)` with the actions `(x f y)(b) = f (y b x)`.

For a bimodule `W` the tensor product `W ⊗ W` has an outer action `x (u ⊗ v) y = x u ⊗ v y` and an inner one
`x (u ⊗ v) y = u y ⊗ x v`. `outerCentre R A W` is the set of the `z` with `a z = z a` for the outer action. It
is `Hom (A, W ⊗ W)` over the enveloping algebra `A ⊗ Aᵐᵒᵖ`.

* `Rigid R A W`: an isomorphism of `W` with the outer centre, linear for the inner action.
* `omegaRigid`: `Omega R A` has one, when `A` is finite and projective over `R`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite

noncomputable section

namespace MathlibExt.RigidDual

variable (R A : Type*) [CommRing R] [Ring A] [Algebra R A]

/-- The dual of `A`, as an `A`-bimodule. -/
def Omega : Type _ := A →ₗ[R] R

namespace Omega

instance : AddCommGroup (Omega R A) := inferInstanceAs (AddCommGroup (A →ₗ[R] R))
instance : Module R (Omega R A) := inferInstanceAs (Module R (A →ₗ[R] R))
instance : FunLike (Omega R A) A R := inferInstanceAs (FunLike (A →ₗ[R] R) A R)
instance : LinearMapClass (Omega R A) R A R := inferInstanceAs (LinearMapClass (A →ₗ[R] R) R A R)

variable {R A}

@[ext] theorem ext {f g : Omega R A} (h : ∀ b, f b = g b) : f = g := DFunLike.ext _ _ h
@[simp] theorem add_apply (f g : Omega R A) (b : A) : (f + g) b = f b + g b := rfl
@[simp] theorem zero_apply (b : A) : (0 : Omega R A) b = 0 := rfl
@[simp] theorem smul_apply (r : R) (f : Omega R A) (b : A) : (r • f) b = r * f b := rfl

instance : Module A (Omega R A) where
  smul x f := LinearMap.comp (f : A →ₗ[R] R) (LinearMap.mulRight R x)
  one_smul f := ext fun b => congrArg f (mul_one b)
  mul_smul x y f := ext fun b => congrArg f (mul_assoc b x y).symm
  smul_zero _ := rfl
  smul_add _ _ _ := rfl
  add_smul x y f := ext fun b => (congrArg f (mul_add b x y)).trans (map_add f _ _)
  zero_smul f := ext fun b => (congrArg f (mul_zero b)).trans (map_zero f)

instance : Module Aᵐᵒᵖ (Omega R A) where
  smul y f := LinearMap.comp (f : A →ₗ[R] R) (LinearMap.mulLeft R y.unop)
  one_smul f := ext fun b => congrArg f (one_mul b)
  mul_smul x y f := ext fun b => congrArg f (mul_assoc y.unop x.unop b)
  smul_zero _ := rfl
  smul_add _ _ _ := rfl
  add_smul x y f := ext fun b => (congrArg f (add_mul x.unop y.unop b)).trans (map_add f _ _)
  zero_smul f := ext fun b => (congrArg f (zero_mul b)).trans (map_zero f)

@[simp] theorem left_apply (x : A) (f : Omega R A) (b : A) : (x • f) b = f (b * x) := rfl
@[simp] theorem right_apply (y : A) (f : Omega R A) (b : A) : (op y • f) b = f (y * b) := rfl

instance : IsScalarTower R A (Omega R A) :=
  ⟨fun r x f => ext fun b => by simp⟩
instance : IsScalarTower R Aᵐᵒᵖ (Omega R A) :=
  ⟨fun r x f => ext fun b => by
    obtain ⟨x⟩ := x
    change f ((r • x) * b) = r * f (x * b)
    simp⟩
instance : SMulCommClass A Aᵐᵒᵖ (Omega R A) :=
  ⟨fun x y f => ext fun b => congrArg f (mul_assoc y.unop b x).symm⟩

end Omega

section Bimodule

variable (W : Type*) [AddCommGroup W] [Module R W] [Module A W] [Module Aᵐᵒᵖ W] [IsScalarTower R A W]
  [IsScalarTower R Aᵐᵒᵖ W]

variable {A} in
/-- The left action as an `R`-linear map. -/
def lact (x : A) : W →ₗ[R] W := Algebra.lsmul R R W x

variable {A} in
/-- The right action as an `R`-linear map. -/
def ract (y : A) : W →ₗ[R] W := Algebra.lsmul R R W (op y)

omit [Module Aᵐᵒᵖ W] [IsScalarTower R Aᵐᵒᵖ W] in
variable {A} in
@[simp] theorem lact_apply (x : A) (w : W) : lact R W x w = x • w := rfl
omit [Module A W] [IsScalarTower R A W] in
variable {A} in
@[simp] theorem ract_apply (y : A) (w : W) : ract R W y w = op y • w := rfl

/-- The elements `z` of `W ⊗ W` with `a z = z a` for the outer action, for all `a` in `A`. -/
def outerCentre : Submodule R (W ⊗[R] W) where
  carrier := {z | ∀ a : A, (lact R W a).rTensor W z = (ract R W a).lTensor W z}
  add_mem' h h' a := by rw [map_add, map_add, h a, h' a]
  zero_mem' a := by rw [map_zero, map_zero]
  smul_mem' r z h a := by rw [map_smul, map_smul, h a]

/-- A rigidifying isomorphism of the bimodule `W`: an isomorphism of `W` with the outer centre of `W ⊗ W`,
linear for the inner action. -/
structure Rigid where
  /-- the map -/
  ρ : W →ₗ[R] W ⊗[R] W
  injective : Function.Injective ρ
  range : LinearMap.range ρ = outerCentre R A W
  left : ∀ (x : A) (w : W), ρ (x • w) = (lact R W x).lTensor W (ρ w)
  right : ∀ (y : A) (w : W), ρ (op y • w) = (ract R W y).rTensor W (ρ w)

end Bimodule

section Eval

variable {R} {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- Apply a linear form to the first factor. -/
def evl (v : M →ₗ[R] R) : M ⊗[R] N →ₗ[R] N := (TensorProduct.lid R N).toLinearMap ∘ₗ v.rTensor N

@[simp] theorem evl_tmul (v : M →ₗ[R] R) (x : M) (y : N) : evl v (x ⊗ₜ[R] y) = v x • y := by simp [evl]

/-- A finite dual basis of a finite projective module. -/
theorem exists_dualBasis [Module.Finite R M] [Module.Projective R M] :
    ∃ (n : ℕ) (e : Fin n → M) (e' : Fin n → M →ₗ[R] R), ∀ x, ∑ i, e' i x • e i = x := by
  obtain ⟨n, p, q, -, -, h⟩ := Module.Finite.exists_comp_eq_id_of_projective R M
  refine ⟨n, fun i => p (Pi.single i 1), fun i => LinearMap.proj i ∘ₗ q, fun x => ?_⟩
  have := LinearMap.congr_fun h x
  simp only [LinearMap.comp_apply, LinearMap.id_apply] at this
  conv_rhs => rw [← this, ← Finset.univ_sum_single (q x), map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [LinearMap.comp_apply, LinearMap.proj_apply, ← map_smul]
  congr 1
  ext j
  by_cases h : j = i
  · subst h; simp
  · simp [h]

/-- Linear forms separate the points of a finite projective module. -/
theorem ext_dual [Module.Finite R M] [Module.Projective R M] {x y : M} (h : ∀ v : M →ₗ[R] R, v x = v y) :
    x = y := by
  obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := M)
  rw [← he x, ← he y]
  exact Finset.sum_congr rfl fun i _ => by rw [h]

theorem sum_tmul_evl {n : ℕ} {e : Fin n → M} {e' : Fin n → M →ₗ[R] R} (he : ∀ x, ∑ i, e' i x • e i = x)
    (z : M ⊗[R] N) : ∑ i, e i ⊗ₜ[R] evl (e' i) z = z := by
  induction z with
  | tmul x y =>
    have : ∀ i, e i ⊗ₜ[R] evl (e' i) (x ⊗ₜ[R] y) = (e' i x • e i) ⊗ₜ[R] y := fun i => by
      rw [evl_tmul, tmul_smul, smul_tmul']
    simp only [this, ← sum_tmul, he]
  | add z z' hz hz' => simp only [map_add, tmul_add, Finset.sum_add_distrib, hz, hz']

/-- An element of `M ⊗ N` is determined by its images under the linear forms on `M`. -/
theorem ext_evl [Module.Finite R M] [Module.Projective R M] {z z' : M ⊗[R] N}
    (h : ∀ v : M →ₗ[R] R, evl v z = evl v z') : z = z' := by
  obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := M)
  rw [← sum_tmul_evl he z, ← sum_tmul_evl he z']
  exact Finset.sum_congr rfl fun i _ => by rw [h]

@[simp] theorem evl_rTensor {M' : Type*} [AddCommGroup M'] [Module R M'] (v : M' →ₗ[R] R) (f : M →ₗ[R] M')
    (z : M ⊗[R] N) : evl v (f.rTensor N z) = evl (v ∘ₗ f) z := by
  induction z with
  | zero => simp
  | tmul x y => simp
  | add z z' hz hz' => simp only [map_add, hz, hz']

@[simp] theorem evl_lTensor {N' : Type*} [AddCommGroup N'] [Module R N'] (v : M →ₗ[R] R) (f : N →ₗ[R] N')
    (z : M ⊗[R] N) : evl v (f.lTensor M z) = f (evl v z) := by
  induction z with
  | zero => simp
  | tmul x y => simp
  | add z z' hz hz' => simp only [map_add, hz, hz']

end Eval

section Rigid

variable {R A} [Module.Finite R A] [Module.Projective R A]

/-- Evaluation at `a`, a linear form on the dual. -/
def ev (a : A) : Omega R A →ₗ[R] R where
  toFun f := f a
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

omit [Module.Finite R A] [Module.Projective R A] in
@[simp] theorem ev_apply (a : A) (f : Omega R A) : ev a f = f a := rfl

omit [Module.Finite R A] [Module.Projective R A] in
theorem omega_dualBasis {n : ℕ} {e : Fin n → A} {e' : Fin n → A →ₗ[R] R} (he : ∀ x, ∑ i, e' i x • e i = x)
    (f : Omega R A) : ∑ i, ev (e i) f • (show Omega R A from e' i) = f := by
  refine Omega.ext fun b => ?_
  change ev b (∑ i, ev (e i) f • (show Omega R A from e' i)) = f b
  rw [map_sum]
  conv_rhs => rw [← he b, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, map_smul, ev_apply, smul_eq_mul, smul_eq_mul, mul_comm]
  rfl

/-- An element of `Omega ⊗ N` is determined by its images under the evaluations. -/
theorem ext_ev {N : Type*} [AddCommGroup N] [Module R N] {z z' : Omega R A ⊗[R] N}
    (h : ∀ a : A, evl (ev a) z = evl (ev a) z') : z = z' := by
  obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := A)
  rw [← sum_tmul_evl (omega_dualBasis he) z, ← sum_tmul_evl (omega_dualBasis he) z']
  exact Finset.sum_congr rfl fun i _ => by rw [h]

variable (R A) in
/-- For a bimodule `W` and `w` in `W`, the element of `Omega ⊗ W` whose image under the evaluation at `a` is
`w a`. -/
theorem exists_coact (W : Type*) [AddCommGroup W] [Module R W] [Module Aᵐᵒᵖ W] [IsScalarTower R Aᵐᵒᵖ W] :
    ∃ c : W →ₗ[R] Omega R A ⊗[R] W, ∀ (a : A) (w : W), evl (ev a) (c w) = op a • w := by
  obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := A)
  refine ⟨∑ i, TensorProduct.mk R (Omega R A) W (show Omega R A from e' i) ∘ₗ
    Algebra.lsmul R R W (op (e i)), fun a w => ?_⟩
  simp only [LinearMap.sum_apply, LinearMap.comp_apply, map_sum, mk_apply, evl_tmul, ev_apply,
    Algebra.lsmul_coe]
  have : ∀ i, (show Omega R A from e' i) a • op (e i) • w = op (e' i a • e i) • w := fun i => by
    rw [op_smul, smul_assoc]
    try rfl
  (try simp only [this, ← Finset.sum_smul, ← Finset.op_sum, he])

/-- **The dual of a finite projective algebra is rigid.** The form `f` goes to the element of
`Omega ⊗ Omega` whose value at `(a, b)` is `f (a b)`. -/
theorem exists_omegaRigid : ∃ r : Rigid R A (Omega R A), ∀ (a : A) (f : Omega R A),
    evl (ev a) (r.ρ f) = op a • f := by
  obtain ⟨c, hc⟩ := exists_coact R A (Omega R A)
  have hl : ∀ a x : A, ev a ∘ₗ lact R (Omega R A) x = ev (a * x) := fun a x => rfl
  have hr : ∀ a x : A, ev a ∘ₗ ract R (Omega R A) x = ev (x * a) := fun a x => rfl
  refine ⟨⟨c, fun f g h => ?_, le_antisymm ?_ fun z hz => ⟨evl (ev 1) z, ext_ev fun a => ?_⟩,
    fun x f => ext_ev fun a => ?_, fun y f => ext_ev fun a => ?_⟩, hc⟩
  · have := congrArg (evl (ev 1)) h
    rwa [hc, hc, op_one, one_smul, one_smul] at this
  · rintro _ ⟨f, rfl⟩ a
    refine ext_ev fun b => ?_
    rw [evl_rTensor, evl_lTensor, hl, hc, hc, ract_apply, smul_smul, op_mul]
  · rw [evl_lTensor, hc, hc, lact_apply, ← smul_comm]
  · rw [evl_rTensor, hr, hc, hc, smul_smul, op_mul]
  · have h := congrArg (evl (ev 1)) (hz a)
    rw [evl_rTensor, evl_lTensor, hl, one_mul] at h
    rw [hc, h]; rfl

/-- Every linear form on the dual is an evaluation. -/
theorem exists_ev (ξ : Omega R A →ₗ[R] R) : ∃ a : A, ξ = ev a := by
  obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := A)
  refine ⟨∑ i, ξ (show Omega R A from e' i) • e i, LinearMap.ext fun f => ?_⟩
  conv_lhs => rw [← omega_dualBasis he f]
  rw [map_sum, ev_apply, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, map_smul, ev_apply, smul_eq_mul, smul_eq_mul, mul_comm]

end Rigid

end MathlibExt.RigidDual
