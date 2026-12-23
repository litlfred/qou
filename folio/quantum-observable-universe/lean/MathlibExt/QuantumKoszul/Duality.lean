import MathlibExt.QuantumKoszul.Bimodule

/-!
# The rigid dualizing bimodule of a Hopf algebra with a regular triple

In the setting of `MathlibExt.QuantumKoszul.Bimodule`, with `E = A ⊗ Aᵐᵒᵖ` and an automorphism `σ` with
`∑ S (a₂) σ (a₁) = χ (a)`:

* `extThree`: `Ext³ (A, E) ≃ A`, linear for the inner structure when `A` is twisted by `σ`: right multiplication by
  `u ⊗ v` on `E` becomes `x ↦ v x σ (u)`.
* `top_eq_zero_iff`: `Ext³ (A, N) = N / (u n - n σ (u))` for every bimodule `N`.
* `Canon σ`: the bimodule `A` with `y • x = y x` and `x • y = x σ⁻¹ (y)`, and `canon_rigid`: `Extⁱ (A, Canon ⊗ Canon)`
  is `Canon` for `i = 3`, as a bimodule, and zero for `i ≠ 3`. So `Canon` in degree `-3` is a rigid complex.
-/

set_option autoImplicit false

open TensorProduct MulOpposite Coalgebra HopfAlgebra CategoryTheory Abelian MathlibExt.RigidDual

noncomputable section

namespace MathlibExt.QuantumKoszul

universe u w

variable {R A : Type u} [CommRing R] [Ring A] [HopfAlgebra R A] {q : Rˣ} {l : R} {b c a : A} {T : A →ₗ[R] A}
  {χ : A →ₐ[R] R} {σ : A ≃ₐ[R] A}

theorem toMod_comp {E N : Type u} [Ring E] [AddCommGroup N] [Module E N] (e : E) (n : N) :
    toMod e ≫ toMod n = (toMod (e • n) : ModuleCat.of E E ⟶ ModuleCat.of E N) :=
  ModuleCat.hom_ext (LinearMap.ext fun x => mul_smul x e n)

theorem toMod_add {E N : Type u} [Ring E] [AddCommGroup N] [Module E N] (n n' : N) :
    (toMod (n + n') : ModuleCat.of E E ⟶ ModuleCat.of E N) = toMod n + toMod n' :=
  ModuleCat.hom_ext (LinearMap.ext fun x => smul_add x n n')

variable [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))]

/-- The class of the Koszul resolution, followed by the map `E → N` with `1 ↦ n`. -/
def topMap (h : Resolved q l (envDelta R A b) (envDelta R A c) (envDelta R A a) (augEnv R A)) (N : Type u)
    [AddCommGroup N] [Module (A ⊗[R] Aᵐᵒᵖ) N] :
    N →+ Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) N) 3 :=
  AddMonoidHom.mk' (fun n => h.top.comp (Ext.mk₀ (toMod n)) (add_zero 3)) fun n n' => by
    beta_reduce
    rw [toMod_add, Ext.mk₀_add, Ext.comp_add]

variable (h : Resolved q l (envDelta R A b) (envDelta R A c) (envDelta R A a) (augEnv R A))
  (t : Twisting (q * (q * l)) b c a χ σ) (hT : IsCoAntipode T)

theorem topMap_surjective (N : Type u) [AddCommGroup N] [Module (A ⊗[R] Aᵐᵒᵖ) N] : Function.Surjective (topMap h N) :=
  h.top_surjective

theorem topMap_comp {N N' : Type u} [AddCommGroup N] [Module (A ⊗[R] Aᵐᵒᵖ) N] [AddCommGroup N']
    [Module (A ⊗[R] Aᵐᵒᵖ) N'] (f : N →ₗ[A ⊗[R] Aᵐᵒᵖ] N') (n : N) :
    (topMap h N n).comp (Ext.mk₀ (ModuleCat.ofHom f)) (add_zero 3) = topMap h N' (f n) := by
  change (h.top.comp (Ext.mk₀ (toMod n)) (add_zero 3)).comp (Ext.mk₀ (ModuleCat.ofHom f)) (add_zero 3) =
    h.top.comp (Ext.mk₀ (toMod (f n))) (add_zero 3)
  rw [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀]
  congr 2
  exact ModuleCat.hom_ext (LinearMap.ext fun x => map_smul f x n)

include t hT in
/-- The kernel of `N → Ext³ (A, N)` is `ker (x ⊗ y ↦ y σ (x)) N`. -/
theorem topMap_eq_zero (N : Type u) [AddCommGroup N] [Module (A ⊗[R] Aᵐᵒᵖ) N] (n : N) :
    topMap h N n = 0 ↔ n ∈ AddSubgroup.closure {m : N | ∃ e m', twistMap σ e = 0 ∧ m = e • m'} := by
  refine (h.top_eq_zero n).trans ⟨?_, fun hn => ?_⟩
  · rintro ⟨n₁, n₂, n₃, rfl⟩
    have key : ∀ e₁ e₂ e₃, twistMap σ (envDelta R A b * e₁ + envDelta R A c * e₂ +
        (envDelta R A a - algebraMap R _ ((q : R) * (q * l))) * e₃) = 0 := fun e₁ e₂ e₃ =>
      (t.twist_eq_zero hT _).2 ⟨e₁, e₂, e₃, rfl⟩
    refine add_mem (add_mem (AddSubgroup.subset_closure ⟨_, n₁, ?_, rfl⟩) (AddSubgroup.subset_closure ⟨_, n₂, ?_, rfl⟩))
      (AddSubgroup.subset_closure ⟨_, n₃, ?_, rfl⟩)
    · simpa only [mul_one, mul_zero, add_zero] using key 1 0 0
    · simpa only [mul_one, mul_zero, add_zero, zero_add] using key 0 1 0
    · simpa only [mul_one, mul_zero, zero_add] using key 0 0 1
  · induction hn using AddSubgroup.closure_induction with
    | mem m hm =>
      obtain ⟨e, m', he, rfl⟩ := hm
      obtain ⟨e₁, e₂, e₃, rfl⟩ := (t.twist_eq_zero hT e).1 he
      exact ⟨e₁ • m', e₂ • m', e₃ • m', by rw [add_smul, add_smul, mul_smul, mul_smul, mul_smul]⟩
    | zero => exact ⟨0, 0, 0, by rw [smul_zero, smul_zero, smul_zero, add_zero, add_zero]⟩
    | add x y _ _ hx hy =>
      obtain ⟨n₁, n₂, n₃, rfl⟩ := hx
      obtain ⟨m₁, m₂, m₃, rfl⟩ := hy
      exact ⟨n₁ + m₁, n₂ + m₂, n₃ + m₃, by rw [smul_add, smul_add, smul_add]; abel⟩
    | neg x _ hx =>
      obtain ⟨n₁, n₂, n₃, rfl⟩ := hx
      exact ⟨-n₁, -n₂, -n₃, by rw [smul_neg, smul_neg, smul_neg]; abel⟩

omit [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] in
/-- `ker (x ⊗ y ↦ y σ (x)) N` is spanned by the twisted commutators `u m - m σ (u)`. -/
theorem twist_span (N : Type u) [AddCommGroup N] [Module (A ⊗[R] Aᵐᵒᵖ) N] :
    AddSubgroup.closure {m : N | ∃ e m', twistMap σ e = 0 ∧ m = e • m'} =
      AddSubgroup.closure {m : N | ∃ (u : A) (m' : N), m = (u ⊗ₜ[R] (1 : Aᵐᵒᵖ)) • m' - ((1 : A) ⊗ₜ[R] op (σ u)) • m'} := by
  refine le_antisymm ((AddSubgroup.closure_le _).2 ?_) (AddSubgroup.closure_mono ?_)
  · rintro _ ⟨e, m', he, rfl⟩
    have key : ∀ e : A ⊗[R] Aᵐᵒᵖ, e • m' - ((1 : A) ⊗ₜ[R] op (twistMap σ e)) • m' ∈ AddSubgroup.closure
        {m : N | ∃ (u : A) (m' : N), m = (u ⊗ₜ[R] (1 : Aᵐᵒᵖ)) • m' - ((1 : A) ⊗ₜ[R] op (σ u)) • m'} := fun e => by
      induction e with
      | zero => rw [map_zero, MulOpposite.op_zero, tmul_zero, mzero_smul, sub_self]; exact zero_mem _
      | tmul x y =>
        obtain ⟨y, rfl⟩ := op_surjective y
        refine AddSubgroup.subset_closure ⟨x, ((1 : A) ⊗ₜ[R] op y) • m', ?_⟩
        rw [← mul_smul, ← mul_smul, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, mul_one,
          one_mul, one_mul, ← op_mul, twistMap_tmul]
      | add s s' hs hs' =>
        rw [map_add, MulOpposite.op_add, tmul_add, add_smul, add_smul, add_sub_add_comm]
        exact add_mem hs hs'
    have := key e
    rwa [he, MulOpposite.op_zero, tmul_zero, mzero_smul, sub_zero] at this
  · rintro _ ⟨x, m', rfl⟩
    refine ⟨x ⊗ₜ (1 : Aᵐᵒᵖ) - (1 : A) ⊗ₜ op (σ x), m', ?_, by rw [sub_smul]⟩
    rw [map_sub, ← op_one, twistMap_tmul, twistMap_tmul, map_one, one_mul, mul_one, sub_self]

include t hT in
theorem topMap_env_eq_zero (e : A ⊗[R] Aᵐᵒᵖ) : topMap h (A ⊗[R] Aᵐᵒᵖ) e = 0 ↔ twistMap σ e = 0 :=
  (h.top_eq_zero e).trans (t.twist_eq_zero hT e).symm

/-- **`Ext³ (A, A ⊗ Aᵐᵒᵖ)` is `A`**, by the map `x ⊗ y ↦ y σ (x)` on `A ⊗ Aᵐᵒᵖ`. -/
def extThree : A ≃+ Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (A ⊗[R] Aᵐᵒᵖ)) 3 :=
  AddEquiv.ofBijective (AddMonoidHom.mk' (fun x : A => topMap h (A ⊗[R] Aᵐᵒᵖ) ((1 : A) ⊗ₜ op x)) fun x y => by
    beta_reduce
    rw [MulOpposite.op_add, tmul_add, map_add]) (by
    have key : ∀ e : A ⊗[R] Aᵐᵒᵖ, topMap h (A ⊗[R] Aᵐᵒᵖ) ((1 : A) ⊗ₜ op (twistMap σ e)) = topMap h _ e := fun e => by
      rw [← sub_eq_zero, ← map_sub, topMap_env_eq_zero h t hT, map_sub, twistMap_tmul, map_one, mul_one, sub_self]
    refine ⟨(injective_iff_map_eq_zero _).2 fun x hx => ?_, fun x => ?_⟩
    · have := (topMap_env_eq_zero h t hT _).1 hx
      rwa [twistMap_tmul, map_one, mul_one] at this
    · obtain ⟨e, rfl⟩ := topMap_surjective h _ x
      exact ⟨twistMap σ e, key e⟩)

theorem extThree_symm_top (e : A ⊗[R] Aᵐᵒᵖ) : (extThree h t hT).symm (topMap h _ e) = twistMap σ e := by
  rw [AddEquiv.symm_apply_eq]
  change _ = topMap h _ ((1 : A) ⊗ₜ op (twistMap σ e))
  rw [← sub_eq_zero, ← map_sub, topMap_env_eq_zero h t hT, map_sub, twistMap_tmul, map_one, mul_one, sub_self]

/-- **The bimodule structure**: right multiplication by `u ⊗ v` on `A ⊗ Aᵐᵒᵖ` acts on `Ext³` as `x ↦ v x σ (u)`. -/
theorem extThree_symm_comp (x : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of _ (A ⊗[R] Aᵐᵒᵖ)) 3)
    (u v : A) : (extThree h t hT).symm (x.comp (Ext.mk₀ (toMod (u ⊗ₜ[R] op v))) (add_zero 3)) =
      v * (extThree h t hT).symm x * σ u := by
  obtain ⟨e, rfl⟩ := topMap_surjective h _ x
  have := topMap_comp h (LinearMap.toSpanSingleton (A ⊗[R] Aᵐᵒᵖ) (A ⊗[R] Aᵐᵒᵖ) (u ⊗ₜ op v)) e
  rw [toMod, this, extThree_symm_top, extThree_symm_top, LinearMap.toSpanSingleton_apply, smul_eq_mul, twistMap_mul]

include h in
/-- `Extⁱ (A, A ⊗ Aᵐᵒᵖ) = 0` for `i ≠ 3`. -/
theorem ext_ne_three (hl : LeftRegular (q * (q * l)) (envDelta R A b) (envDelta R A c) (envDelta R A a)) (i : ℕ)
    (hi : i ≠ 3) (x : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of _ (A ⊗[R] Aᵐᵒᵖ)) i) : x = 0 := by
  match i, hi, x with
  | 0, _, x =>
    obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 x
    have : φ = 0 := ModuleCat.hom_ext (h.hom_eq_zero hl φ.hom)
    rw [this, Ext.mk₀_zero]
  | 1, _, x => exact h.ext_one_eq_zero hl x
  | 2, _, x => exact h.ext_two_eq_zero hl x
  | n + 4, _, x => exact h.ext_vanish _ n x

/-! ### The rigid bimodule -/

/-- The bimodule `A` with the left multiplication, and with the right multiplication twisted by `σ⁻¹`. -/
def Canon (_ : A ≃ₐ[R] A) : Type u := A

section Canon

instance : AddCommGroup (Canon σ) := inferInstanceAs (AddCommGroup A)
instance : Module R (Canon σ) := inferInstanceAs (Module R A)
instance : Module A (Canon σ) := inferInstanceAs (Module A A)
instance : Module Aᵐᵒᵖ (Canon σ) := Module.compHom A (RingEquiv.op σ.symm.toRingEquiv).toRingHom

omit [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] in
theorem canon_smul (y x : A) : y • (show Canon σ from x) = (show Canon σ from y * x) := rfl
omit [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] in
theorem canon_op_smul (y x : A) : op y • (show Canon σ from x) = (show Canon σ from x * σ.symm y) := rfl

instance : IsScalarTower R A (Canon σ) := inferInstanceAs (IsScalarTower R A A)
instance : IsScalarTower R Aᵐᵒᵖ (Canon σ) := ⟨fun r y x => by
  obtain ⟨y, rfl⟩ := op_surjective y
  change (show A from x) * σ.symm (r • y) = r • ((show A from x) * σ.symm y)
  rw [map_smul, mul_smul_comm]⟩
instance : SMulCommClass A Aᵐᵒᵖ (Canon σ) := ⟨fun y z x => by
  obtain ⟨z, rfl⟩ := op_surjective z
  exact (mul_assoc y (show A from x) (σ.symm z)).symm⟩

variable (σ) in
/-- The free module of rank one is `Canon ⊗ Canon` with the outer action, by `x ⊗ y ↦ x ⊗ σ⁻¹ (y)`. -/
def canonOuter : (A ⊗[R] Aᵐᵒᵖ) ≃ₗ[A ⊗[R] Aᵐᵒᵖ] Outer R (Canon σ) A :=
  let f : A ⊗[R] Aᵐᵒᵖ ≃ₗ[R] Canon σ ⊗[R] Canon σ :=
    TensorProduct.congr (LinearEquiv.refl R A) ((opLinearEquiv R (M := A)).symm.trans σ.symm.toLinearEquiv)
  { f with
    map_smul' := fun e z => by
      induction e with
      | zero => exact (congrArg f (zero_mul z)).trans ((map_zero f).trans
          (mzero_smul (N := Outer R (Canon σ) A) (show Outer R (Canon σ) A from f z)).symm)
      | add e e' h h' =>
        refine (congrArg f (add_mul e e' z)).trans ((map_add f _ _).trans ?_)
        exact (congrArg₂ (· + ·) h h').trans (add_smul e e' (show Outer R (Canon σ) A from f z)).symm
      | tmul u v =>
        obtain ⟨v, rfl⟩ := op_surjective v
        induction z with
        | zero => exact (congrArg f (mul_zero _)).trans ((map_zero f).trans
            ((congrArg _ (map_zero f)).trans (smul_zero (A := Outer R (Canon σ) A) (u ⊗ₜ[R] op v))).symm)
        | add z z' h h' =>
          refine (congrArg f (mul_add _ z z')).trans ((map_add f _ _).trans ((congrArg₂ (· + ·) h h').trans ?_))
          exact ((congrArg _ (map_add f z z')).trans (smul_add (A := Outer R (Canon σ) A) (u ⊗ₜ[R] op v) _ _)).symm
        | tmul x y =>
          obtain ⟨y, rfl⟩ := op_surjective y
          refine (congrArg f (Algebra.TensorProduct.tmul_mul_tmul u x (op v) (op y))).trans
            (Eq.trans ?_ (outer_smul u v _).symm)
          exact congrArg (fun w : A => (show Canon σ from u * x) ⊗ₜ[R] (show Canon σ from w)) (map_mul σ.symm y v) }

omit [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] in
theorem canonOuter_tmul (x y : A) : canonOuter σ (x ⊗ₜ op y) =
    (show Outer R (Canon σ) A from (show Canon σ from x) ⊗ₜ[R] (show Canon σ from σ.symm y)) := rfl

/-- The inner action on `W ⊗ W`: `u ⊗ v ↦ u y ⊗ x v`. It commutes with the outer action. -/
def innerMap (W : Type u) [AddCommGroup W] [Module R W] [Module A W] [Module Aᵐᵒᵖ W] [IsScalarTower R A W]
    [IsScalarTower R Aᵐᵒᵖ W] [SMulCommClass A Aᵐᵒᵖ W] (x y : A) :
    Outer R W A →ₗ[A ⊗[R] Aᵐᵒᵖ] Outer R W A :=
  let f : W ⊗[R] W →ₗ[R] W ⊗[R] W := TensorProduct.map (ract R W y) (lact R W x)
  { toFun := fun z => f z
    map_add' := fun z z' => map_add f z z'
    map_smul' := fun e z => by
      induction e with
      | zero =>
        exact (congrArg f (mzero_smul (S := A ⊗[R] Aᵐᵒᵖ) (N := Outer R W A) z)).trans <|
          ((map_zero f).trans (mzero_smul (N := Outer R W A) (show Outer R W A from f z)).symm)
      | add e e' h h' =>
        refine (congrArg f (add_smul e e' z)).trans ((map_add f _ _).trans ?_)
        exact (congrArg₂ (· + ·) h h').trans (add_smul e e' (show Outer R W A from f z)).symm
      | tmul u v =>
        obtain ⟨v, rfl⟩ := op_surjective v
        refine (congrArg f (outer_smul u v z)).trans (Eq.trans ?_ (outer_smul u v (f z)).symm)
        change (TensorProduct.map (ract R W y) (lact R W x) ∘ₗ (lact R W u).rTensor W ∘ₗ (ract R W v).lTensor W) z =
          ((lact R W u).rTensor W ∘ₗ (ract R W v).lTensor W ∘ₗ TensorProduct.map (ract R W y) (lact R W x)) z
        congr 1
        refine TensorProduct.ext' fun m n => ?_
        change (op y • u • m) ⊗ₜ[R] (x • op v • n) = (u • op y • m) ⊗ₜ[R] (op v • x • n)
        rw [smul_comm u, smul_comm x] }

omit [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] in
theorem innerMap_canonOuter (x y : A) (e : A ⊗[R] Aᵐᵒᵖ) :
    innerMap (Canon σ) x y (canonOuter σ e) = canonOuter σ (e * (σ.symm y ⊗ₜ[R] op (σ x))) := by
  induction e with
  | zero => rw [map_zero, map_zero, zero_mul, map_zero]
  | add e e' h h' => rw [map_add, map_add, h, h', add_mul, map_add]
  | tmul u v =>
    obtain ⟨v, rfl⟩ := op_surjective v
    rw [Algebra.TensorProduct.tmul_mul_tmul, ← op_mul, canonOuter_tmul, canonOuter_tmul, map_mul,
      AlgEquiv.symm_apply_apply]
    rfl

end Canon

include h t hT in
/-- **`Canon` in degree `-3` is a rigid complex**: `Extⁱ (A, Canon ⊗ Canon)` over `A ⊗ Aᵐᵒᵖ` is zero for `i ≠ 3`, and
for `i = 3` it is `Canon`, by an isomorphism that is linear for the inner bimodule structure. -/
theorem canon_rigid (hl : LeftRegular (q * (q * l)) (envDelta R A b) (envDelta R A c) (envDelta R A a)) :
    (∀ i, i ≠ 3 → ∀ x : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A))
      (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R (Canon σ) A)) i, x = 0) ∧
    ∃ Ψ : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R (Canon σ) A)) 3 ≃+ Canon σ,
      ∀ (z : _) (x y : A), Ψ (z.comp (Ext.mk₀ (ModuleCat.ofHom (innerMap (Canon σ) x y))) (add_zero 3)) =
        x • op y • Ψ z := by
  let κ := ModuleCat.ofHom (canonOuter σ).toLinearMap
  let κ' := ModuleCat.ofHom (canonOuter σ).symm.toLinearMap
  have h1 : κ ≫ κ' = 𝟙 _ := ModuleCat.hom_ext (LinearMap.ext (canonOuter σ).symm_apply_apply)
  have h2 : κ' ≫ κ = 𝟙 _ := ModuleCat.hom_ext (LinearMap.ext (canonOuter σ).apply_symm_apply)
  let tr : ∀ i, Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R (Canon σ) A)) i ≃+
      Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (A ⊗[R] Aᵐᵒᵖ)) i := fun i =>
    { toFun := fun x => x.comp (Ext.mk₀ κ') (add_zero i)
      invFun := fun x => x.comp (Ext.mk₀ κ) (add_zero i)
      left_inv := fun x => by beta_reduce; rw [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀, h2, Ext.comp_mk₀_id]
      right_inv := fun x => by beta_reduce; rw [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀, h1, Ext.comp_mk₀_id]
      map_add' := fun x y => Ext.add_comp _ _ _ _ }
  refine ⟨fun i hi x => (tr i).injective ((ext_ne_three h hl i hi _).trans (map_zero _).symm),
    ((tr 3).trans (extThree h t hT).symm).trans σ.symm.toLinearEquiv.toAddEquiv, fun z x y => ?_⟩
  have h3 : ModuleCat.ofHom (innerMap (Canon σ) x y) ≫ κ' = κ' ≫ toMod (σ.symm y ⊗ₜ[R] op (σ x)) := by
    refine ModuleCat.hom_ext (LinearMap.ext fun w => ?_)
    obtain ⟨e, rfl⟩ := (canonOuter σ).surjective w
    change (canonOuter σ).symm (innerMap (Canon σ) x y (canonOuter σ e)) = (canonOuter σ).symm (canonOuter σ e) * _
    rw [innerMap_canonOuter, LinearEquiv.symm_apply_apply, LinearEquiv.symm_apply_apply]
  change σ.symm ((extThree h t hT).symm ((z.comp (Ext.mk₀ (ModuleCat.ofHom (innerMap (Canon σ) x y))) (add_zero 3)).comp
    (Ext.mk₀ κ') (add_zero 3))) = x * (σ.symm ((extThree h t hT).symm (z.comp (Ext.mk₀ κ') (add_zero 3))) * σ.symm y)
  rw [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀, h3, ← Ext.mk₀_comp_mk₀, ← Ext.comp_assoc_of_third_deg_zero,
    extThree_symm_comp, map_mul, map_mul, AlgEquiv.symm_apply_apply, AlgEquiv.apply_symm_apply, mul_assoc]

end MathlibExt.QuantumKoszul
