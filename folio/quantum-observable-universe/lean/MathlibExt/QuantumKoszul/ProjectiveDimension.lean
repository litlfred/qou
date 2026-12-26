import MathlibExt.QuantumKoszul.Bimodule
import MathlibExt.QuantumKoszul.Operators

/-!
# Modules over a Hopf algebra with a regular triple have projective dimension at most `3`

Let `A` be a Hopf algebra over `R` with a right regular `q`-normal triple `b, c, a` that generates the kernel of the
counit as a left ideal. `projectiveDimension_lt_four`: a left `A`-module that is projective over `R` has projective
dimension at most `3`. The statement is for the modules over any algebra `B` with an isomorphism `e : A ≃ B`, so that it
also covers right modules, by an isomorphism of a Hopf algebra with `Aᵐᵒᵖ`.

The resolution of `M` is the Koszul complex of the operators `v ↦ v · δ (x)`, for `x = b, c, a`, on `B ⊗ M`, where
`(y ⊗ m) · δ (x) = ∑ y x₁ ⊗ S (x₂) m`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite Coalgebra HopfAlgebra CategoryTheory

noncomputable section

namespace MathlibExt.QuantumKoszul

universe u

variable {R A B M : Type u} [CommRing R] [Ring A] [HopfAlgebra R A] [Ring B] [Algebra R B] (e : A ≃ₐ[R] B)
  [AddCommGroup M] [Module R M] [Module B M] [IsScalarTower R B M]

/-- `(y ⊗ m) · (x ⊗ z) = y x ⊗ z m`. -/
def rightAct : A ⊗[R] Aᵐᵒᵖ →ₗ[R] (B ⊗[R] M →ₗ[B] B ⊗[R] M) :=
  TensorProduct.lift (LinearMap.mk₂ R (fun (x : A) (z : Aᵐᵒᵖ) =>
    TensorProduct.AlgebraTensorModule.map (LinearMap.toSpanSingleton B B (e x)) (Algebra.lsmul R R M (e z.unop)))
    (fun x x' z => by ext m; simp [add_tmul])
    (fun r x z => by ext m; simp [smul_tmul'])
    (fun x z z' => by ext m; simp [tmul_add])
    (fun r x z => by ext m; simp))

theorem rightAct_tmul (x z : A) (y : B) (m : M) :
    rightAct (M := M) e (x ⊗ₜ op z) (y ⊗ₜ m) = (y * e x) ⊗ₜ (e z • m) := rfl

theorem rightAct_mul (s t : A ⊗[R] Aᵐᵒᵖ) (v : B ⊗[R] M) :
    rightAct e (s * t) v = rightAct e t (rightAct e s v) := by
  induction s with
  | zero => rw [zero_mul, map_zero, LinearMap.zero_apply, map_zero]
  | add s s' h h' => rw [add_mul, map_add, LinearMap.add_apply, h, h', map_add, LinearMap.add_apply, map_add]
  | tmul x z =>
    induction t with
    | zero => rw [mul_zero, map_zero, LinearMap.zero_apply, LinearMap.zero_apply]
    | add t t' h h' => rw [mul_add, map_add, LinearMap.add_apply, h, h', map_add, LinearMap.add_apply]
    | tmul x' z' =>
      induction v with
      | zero => simp only [map_zero]
      | add v v' h h' => simp only [map_add, h, h']
      | tmul y m =>
        obtain ⟨z, rfl⟩ := op_surjective z
        obtain ⟨z', rfl⟩ := op_surjective z'
        rw [Algebra.TensorProduct.tmul_mul_tmul, ← op_mul, rightAct_tmul, rightAct_tmul, rightAct_tmul, map_mul,
          map_mul, mul_assoc, mul_smul]

/-- The operator `v ↦ v · δ (x)`. -/
def deltaOp : A →ₗ[R] (B ⊗[R] M →ₗ[B] B ⊗[R] M) := rightAct e ∘ₗ (envDelta R A).toLinearMap

theorem deltaOp_mul (x y : A) (v : B ⊗[R] M) : deltaOp e (x * y) v = deltaOp e y (deltaOp e x v) := by
  change rightAct e (envDelta R A (x * y)) v = _
  rw [map_mul, rightAct_mul]; rfl

theorem deltaOp_one (v : B ⊗[R] M) : deltaOp e 1 v = v := by
  change rightAct e (envDelta R A 1) v = _
  rw [map_one]
  induction v with
  | zero => rw [map_zero]
  | add v v' h h' => rw [map_add, h, h']
  | tmul y m => exact (rightAct_tmul e 1 1 y m).trans (by rw [map_one, mul_one, one_smul])

theorem deltaOp_eq {x : A} (r : Repr R x) (y : B) (m : M) :
    deltaOp e x (y ⊗ₜ m) = ∑ i ∈ r.index, (y * e (r.left i)) ⊗ₜ[R] (e (antipode R (r.right i)) • m) := by
  change rightAct e (envDelta R A x) _ = _
  rw [envDelta_eq r, map_sum, LinearMap.sum_apply]
  rfl

variable (M) in
/-- `y ⊗ m ↦ ∑ x₁ ⊗ x₂ m` for `y = e x`. -/
def unroll : B ⊗[R] M →ₗ[R] A ⊗[R] M :=
  TensorProduct.lift (LinearMap.flip
    { toFun := fun m => LinearMap.lTensor A ((LinearMap.toSpanSingleton B M m).restrictScalars R ∘ₗ e.toLinearMap) ∘ₗ
        comul ∘ₗ e.symm.toLinearMap
      map_add' := fun m m' => by
        rw [← LinearMap.add_comp, ← LinearMap.lTensor_add]
        congr 2
        ext x; simp
      map_smul' := fun r m => by
        rw [RingHom.id_apply, ← LinearMap.smul_comp, ← LinearMap.lTensor_smul]
        congr 2
        exact LinearMap.ext fun x => smul_comm (e x) r m })

/-- `x ⊗ z ↦ x ⊗ z m`. -/
def actOn (m : M) : A ⊗[R] A →ₗ[R] A ⊗[R] M :=
  LinearMap.lTensor A ((LinearMap.toSpanSingleton B M m).restrictScalars R ∘ₗ e.toLinearMap)

theorem actOn_tmul (m : M) (x z : A) : actOn e m (x ⊗ₜ z) = x ⊗ₜ[R] (e z • m) := rfl

theorem unroll_tmul (x : A) (m : M) : unroll M e (e x ⊗ₜ m) = actOn e m (comul (R := R) x) := by
  change LinearMap.lTensor A _ (comul (R := R) (e.symm (e x))) = _
  rw [AlgEquiv.symm_apply_apply]; rfl

/-- `rmulFirst x (y ⊗ m) = y x ⊗ m`. -/
def rmulFirst (x : A) : A ⊗[R] M →ₗ[R] A ⊗[R] M := LinearMap.rTensor M (LinearMap.mulRight R x)

theorem actOn_mul (m : M) (s : A ⊗[R] A) (z : A) : actOn e m (s * ((1 : A) ⊗ₜ z)) = actOn e (e z • m) s := by
  induction s with
  | zero => rw [zero_mul, map_zero, map_zero]
  | add s t h h' => rw [add_mul, map_add, map_add, h, h']
  | tmul x y => rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, actOn_tmul, actOn_tmul, map_mul, mul_smul]

/-- `unroll` turns the operator of `x` into right multiplication by `x` on the first factor. -/
theorem unroll_deltaOp (x : A) (v : B ⊗[R] M) : unroll M e (deltaOp e x v) = rmulFirst x (unroll M e v) := by
  induction v with
  | zero => simp only [map_zero]
  | add v v' h h' => simp only [map_add, h, h']
  | tmul y m =>
    obtain ⟨y, rfl⟩ := e.surjective y
    have r := Repr.arbitrary R x
    have h1 : ∀ i ∈ r.index, unroll M e ((e y * e (r.left i)) ⊗ₜ[R] (e (antipode R (r.right i)) • m)) =
        actOn e m (comul (R := R) y * (comul (R := R) (r.left i) * ((1 : A) ⊗ₜ[R] antipode R (r.right i)))) :=
      fun i _ => by rw [← map_mul, unroll_tmul, Bialgebra.comul_mul, ← mul_assoc, actOn_mul]
    rw [deltaOp_eq e r, map_sum, Finset.sum_congr rfl h1, ← map_sum, ← Finset.mul_sum, comul_mul_antipode, unroll_tmul]
    generalize comul (R := R) y = t
    induction t with
    | zero => simp only [zero_mul, map_zero]
    | add s t h h' => simp only [add_mul, map_add, h, h']
    | tmul u w => rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, actOn_tmul, actOn_tmul]; rfl

variable (M) in
/-- `x ⊗ m ↦ (1 ⊗ m) · δ (x)`. -/
def roll : A ⊗[R] M →ₗ[R] B ⊗[R] M :=
  TensorProduct.lift
    { toFun := fun x => ((deltaOp (M := M) e x).restrictScalars R) ∘ₗ TensorProduct.mk R B M 1
      map_add' := fun x y => by ext m; simp
      map_smul' := fun r x => by ext m; simp }

theorem roll_tmul (x : A) (m : M) : roll M e (x ⊗ₜ m) = deltaOp e x ((1 : B) ⊗ₜ m) := rfl

theorem roll_rmulFirst (x : A) (t : A ⊗[R] M) : roll M e (rmulFirst x t) = deltaOp e x (roll M e t) := by
  induction t with
  | zero => simp only [map_zero]
  | add s t h h' => simp only [map_add, h, h']
  | tmul y m => exact deltaOp_mul e y x _

theorem roll_unroll (v : B ⊗[R] M) : roll M e (unroll M e v) = v := by
  induction v with
  | zero => simp only [map_zero]
  | add v v' h h' => simp only [map_add, h, h']
  | tmul y m =>
    obtain ⟨x, rfl⟩ := e.surjective y
    have r := Repr.arbitrary R x
    have h2 := congrArg (fun t => rightAct (M := M) e t ((1 : B) ⊗ₜ m)) (op_mul_envDelta r)
    simp only [map_sum, LinearMap.sum_apply, rightAct_mul] at h2
    rw [unroll_tmul, ← r.eq, map_sum, map_sum]
    refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) (h2.trans ?_)
    · rw [actOn_tmul, roll_tmul]
      rw [rightAct_tmul, map_one, mul_one]; rfl
    · exact (rightAct_tmul e x 1 1 m).trans (by rw [one_mul, map_one, one_smul])

theorem deltaOp_algebraMap (r : R) (v : B ⊗[R] M) : deltaOp e (algebraMap R A r) v = r • v := by
  rw [Algebra.algebraMap_eq_smul_one, map_smul, LinearMap.smul_apply, deltaOp_one]

/-! ### Regularity of the operators -/

/-- Coefficients of `B ⊗ M` in a free right `A`-module, by a section `s` of the free cover of `M`. -/
def moduleCoords [DecidableEq M] (s : M →ₗ[R] M →₀ R) : B ⊗[R] M →ₗ[R] (M →₀ A) :=
  (TensorProduct.finsuppScalarRight R A M).toLinearMap ∘ₗ LinearMap.lTensor A s ∘ₗ unroll M e

/-- The retraction `f ↦ ∑ (1 ⊗ m) · δ (f m)`. -/
def moduleRetract [DecidableEq M] : (M →₀ A) →ₗ[R] B ⊗[R] M :=
  roll M e ∘ₗ LinearMap.lTensor A (Finsupp.linearCombination R id) ∘ₗ
    (TensorProduct.finsuppScalarRight R A M).symm.toLinearMap

theorem moduleRetract_coords [DecidableEq M] (s : M →ₗ[R] M →₀ R)
    (hs : Finsupp.linearCombination R id ∘ₗ s = LinearMap.id) (v : B ⊗[R] M) :
    moduleRetract e (moduleCoords e s v) = v := by
  change roll M e (LinearMap.lTensor A _ ((TensorProduct.finsuppScalarRight R A M).symm
    (TensorProduct.finsuppScalarRight R A M (LinearMap.lTensor A s (unroll M e v))))) = v
  rw [LinearEquiv.symm_apply_apply, ← LinearMap.lTensor_comp_apply, hs, LinearMap.lTensor_id,
    LinearMap.id_apply, roll_unroll]

theorem moduleCoords_deltaOp [DecidableEq M] (s : M →ₗ[R] M →₀ R) (x : A) (v : B ⊗[R] M) (i : M) :
    moduleCoords e s (deltaOp e x v) i = moduleCoords e s v i * x := by
  change TensorProduct.finsuppScalarRight R A M (LinearMap.lTensor A s (unroll M e (deltaOp e x v))) i =
    TensorProduct.finsuppScalarRight R A M (LinearMap.lTensor A s (unroll M e v)) i * x
  rw [unroll_deltaOp]
  induction unroll M e v with
  | zero => simp only [map_zero, Finsupp.zero_apply, zero_mul]
  | add t t' h h' => simp only [map_add, Finsupp.add_apply, h, h', add_mul]
  | tmul y m =>
    change TensorProduct.finsuppScalarRight R A M ((y * x) ⊗ₜ s m) i =
      TensorProduct.finsuppScalarRight R A M (y ⊗ₜ s m) i * x
    rw [TensorProduct.finsuppScalarRight_apply_tmul_apply, TensorProduct.finsuppScalarRight_apply_tmul_apply,
      smul_mul_assoc]

theorem moduleRetract_mapRange [DecidableEq M] (x : A) (f : M →₀ A) :
    moduleRetract (B := B) e (f.mapRange (· * x) (zero_mul x)) = deltaOp e x (moduleRetract e f) := by
  induction f using Finsupp.induction_linear with
  | zero => rw [Finsupp.mapRange_zero, map_zero, map_zero]
  | add f g hf hg => rw [Finsupp.mapRange_add fun a b => add_mul a b x, map_add, hf, hg, map_add, map_add]
  | single m a =>
    have h : ∀ y : A, moduleRetract (B := B) e (Finsupp.single m y) = roll M e (y ⊗ₜ m) := fun y => by
      change roll M e (LinearMap.lTensor A _ ((TensorProduct.finsuppScalarRight R A M).symm (Finsupp.single m y))) = _
      rw [TensorProduct.finsuppScalarRight_symm_apply_single, LinearMap.lTensor_tmul, Finsupp.linearCombination_single,
        one_smul]
      rfl
    rw [Finsupp.mapRange_single, h, h, ← roll_rmulFirst]
    rfl

variable {q : Rˣ} {l : R} {b c a : A}

/-- The operators of `b, c, a` on `B ⊗ M` are regular if `M` is projective over `R`. -/
theorem deltaOp_regular [DecidableEq M] [Module.Projective R M] (h : QTriple q b c a) (hr : RightRegular l b c a) :
    OpRegular (V := B ⊗[R] M) q l (deltaOp e b) (deltaOp e c) (deltaOp e a) := by
  obtain ⟨s, hs⟩ := Module.projective_def'.1 (inferInstanceAs (Module.Projective R M))
  have hψ := moduleCoords_deltaOp (B := B) e s
  have hrψ := moduleRetract_coords (B := B) e s hs
  have hsub : ∀ v : B ⊗[R] M, shiftOp (deltaOp e a) l v = deltaOp e (a - algebraMap R A l) v := fun v => by
    rw [shiftOp_apply, map_sub, LinearMap.sub_apply, deltaOp_algebraMap]
  refine ⟨fun v => ?_, fun v => ?_, fun v => ?_, fun v hv => ?_, fun v w hv => ?_, fun v w z hv => ?_⟩
  · rw [← deltaOp_mul, ← deltaOp_mul, h.bc]
  · rw [← deltaOp_mul, h.ab, map_smul, LinearMap.smul_apply, deltaOp_mul]
  · rw [← deltaOp_mul, h.ac, map_smul, LinearMap.smul_apply, deltaOp_mul]
  · have : moduleCoords e s v = 0 := Finsupp.ext fun i => hr.reg₁ _ (by rw [← hψ, hv, map_zero]; rfl)
    rw [← hrψ v, this, map_zero]
  · obtain ⟨f, hf0, hf⟩ := exists_coeff (A := A) (fun u z => u = z * b) (zero_mul b).symm
    refine ⟨moduleRetract e ((moduleCoords e s v).mapRange f hf0), ?_⟩
    rw [← moduleRetract_mapRange, ← hrψ v]
    congr 1
    refine Finsupp.ext fun i => ?_
    rw [hrψ, Finsupp.mapRange_apply, Finsupp.mapRange_apply]
    exact hf _ (hr.reg₂ _ (moduleCoords e s w i) (by rw [← hψ, ← hψ, hv]))
  · obtain ⟨f, hf0, hf⟩ := exists_coeff (A := A) (B := A × A) (fun u z => u = z.1 * b + z.2 * c) (by
      change (0 : A) = (0 : A) * b + (0 : A) * c
      rw [zero_mul, zero_mul, add_zero])
    refine ⟨moduleRetract e ((moduleCoords e s v).mapRange (fun u => (f u).1) (congrArg Prod.fst hf0)),
      moduleRetract e ((moduleCoords e s v).mapRange (fun u => (f u).2) (congrArg Prod.snd hf0)), ?_⟩
    rw [← moduleRetract_mapRange, ← moduleRetract_mapRange, ← map_add, ← hrψ v]
    congr 1
    refine Finsupp.ext fun i => ?_
    rw [hrψ, Finsupp.add_apply, Finsupp.mapRange_apply, Finsupp.mapRange_apply, Finsupp.mapRange_apply,
      Finsupp.mapRange_apply]
    refine hf _ ?_
    obtain ⟨y', z', h'⟩ := hr.reg₃ (moduleCoords e s v i) (moduleCoords e s w i) (moduleCoords e s z i) (by
      rw [← hψ, ← hψ, ← hψ, ← hsub, hv, map_add, Finsupp.add_apply])
    exact ⟨(y', z'), h'⟩

/-! ### The resolution -/

variable (B M) in
/-- `y ⊗ m ↦ y m`. -/
def moduleAug : B ⊗[R] M →ₗ[B] M :=
  TensorProduct.AlgebraTensorModule.lift
    { toFun := fun y => Algebra.lsmul R R M y
      map_add' := fun y y' => map_add _ y y'
      map_smul' := fun y y' => map_mul (Algebra.lsmul R R M) y y' }

theorem moduleAug_tmul (y : B) (m : M) : moduleAug (R := R) B M (y ⊗ₜ m) = y • m := rfl

theorem moduleAug_deltaOp (x : A) (v : B ⊗[R] M) :
    moduleAug B M (deltaOp e x v) = counit (R := R) x • moduleAug B M v := by
  induction v with
  | zero => simp only [map_zero, smul_zero]
  | add v v' h h' => simp only [map_add, h, h', smul_add]
  | tmul y m =>
    have r := Repr.arbitrary R x
    rw [deltaOp_eq e r, map_sum]
    have h1 : ∀ i ∈ r.index, moduleAug B M ((y * e (r.left i)) ⊗ₜ[R] (e (antipode R (r.right i)) • m)) =
        y • e (r.left i * antipode R (r.right i)) • m := fun i _ => by
      rw [moduleAug_tmul, map_mul, mul_smul, mul_smul]
    rw [Finset.sum_congr rfl h1, ← Finset.smul_sum, ← Finset.sum_smul, ← map_sum,
      sum_mul_antipode_eq_algebraMap_counit, AlgEquiv.commutes, algebraMap_smul, moduleAug_tmul, smul_comm]

/-- The image of the first differential is the kernel of `y ⊗ m ↦ y m`, for every module. -/
theorem koszul_exact₀ (hg : GeneratesLeft l b c a) (v : B ⊗[R] M) :
    moduleAug (R := R) B M v = 0 ↔ ∃ w, o₁ l (deltaOp e b) (deltaOp e c) (deltaOp e a) w = v := by
  have hsub : ∀ v : B ⊗[R] M, shiftOp (deltaOp e a) l v = deltaOp e (a - algebraMap R A l) v := fun v => by
    rw [shiftOp_apply, map_sub, LinearMap.sub_apply, deltaOp_algebraMap]
  refine ⟨fun hv => ?_, ?_⟩
  · have key : ∀ t : A ⊗[R] M, ∃ w, o₁ l (deltaOp e b) (deltaOp e c) (deltaOp e a) w =
        roll M e t - (1 : B) ⊗ₜ moduleAug B M (roll M e t) := fun t => by
      induction t with
      | zero => exact ⟨0, by simp only [map_zero, tmul_zero, sub_zero]⟩
      | add s t hs ht =>
        obtain ⟨w, hw⟩ := hs
        obtain ⟨w', hw'⟩ := ht
        exact ⟨w + w', by rw [map_add, hw, hw', map_add, map_add, tmul_add]; abel⟩
      | tmul x m =>
        obtain ⟨y, z, w, h'⟩ := hg.gen x
        refine ⟨(deltaOp e y (1 ⊗ₜ m), deltaOp e z (1 ⊗ₜ m), deltaOp e w (1 ⊗ₜ m)), ?_⟩
        have h2 := congrArg (fun x => deltaOp (M := M) e x ((1 : B) ⊗ₜ m)) h'
        simp only [map_sub, map_add, LinearMap.sub_apply, LinearMap.add_apply, deltaOp_mul, deltaOp_algebraMap] at h2
        rw [o₁_apply, hsub, roll_tmul, moduleAug_deltaOp, moduleAug_tmul, one_smul, tmul_smul, h2, ← add_assoc,
          map_sub, LinearMap.sub_apply, deltaOp_algebraMap]
    obtain ⟨w, hw⟩ := key (unroll M e v)
    exact ⟨w, by rw [hw, roll_unroll, hv, tmul_zero, sub_zero]⟩
  · rintro ⟨w, rfl⟩
    rw [o₁_apply, hsub, map_add, map_add, moduleAug_deltaOp, moduleAug_deltaOp, moduleAug_deltaOp, map_sub, hg.hb, hg.hc,
      hg.ha, Bialgebra.counit_algebraMap, sub_self, zero_smul, zero_smul, zero_smul, add_zero, add_zero]

theorem moduleAug_surjective : Function.Surjective (moduleAug (R := R) B M) := fun m =>
  ⟨1 ⊗ₜ m, by rw [moduleAug_tmul, one_smul]⟩

include e in
/-- **Projective dimension at most `3`** for the modules over an algebra isomorphic to `A` that are projective over
`R`. -/
theorem projectiveDimension_of_hopf [DecidableEq M] [Module.Projective R M] (h : QTriple q b c a) (hr : RightRegular l b c a)
    (hg : GeneratesLeft l b c a) : HasProjectiveDimensionLT (ModuleCat.of B M) 4 :=
  projectiveDimension_lt_four (V := B ⊗[R] M) (deltaOp_regular e h hr) (moduleAug B M) moduleAug_surjective
    (koszul_exact₀ e hg)

end MathlibExt.QuantumKoszul
