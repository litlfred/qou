import MathlibExt.DualQuasiBialgebra.Twist

/-!
# Comodule quasialgebras and their twists

An `H`-comodule quasialgebra over a dual quasi-bialgebra `H` is an algebra in the category of right
`H`-comodules: `(a b) c = a₀ (b₀ c₀) φ(a₁, b₁, c₁)` and the coaction is multiplicative. Twisting its
product by a 2-cochain `F`, to `a₀ b₀ F(a₁, b₁)`, gives a comodule quasialgebra over the twist `H_F`.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 2,
Definition 2.1 and Proposition 2.2 (arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

/-- A right comodule structure on `V` over the coalgebra `C`. -/
structure Coaction (R C V : Type*) [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    [AddCommGroup V] [Module R V] where
  /-- The coaction `v ↦ v₀ ⊗ v₁`. -/
  ρ : V →ₗ[R] V ⊗[R] C
  coassoc : ∀ v, TensorProduct.assoc R V C C (TensorProduct.map ρ LinearMap.id (ρ v)) =
    TensorProduct.map LinearMap.id comul (ρ v)
  rid_counit : ∀ v, TensorProduct.rid R V (TensorProduct.map LinearMap.id counit (ρ v)) = v

namespace Coaction

variable {R C D V W : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup V] [Module R V]
  [AddCommGroup W] [Module R W]

/-- `v ↦ v₀ u(v₁)`. -/
noncomputable def act (A : Coaction R C V) (u : Functional R C) : V →ₗ[R] V :=
  TensorProduct.rid R V ∘ₗ TensorProduct.map LinearMap.id u.lin ∘ₗ A.ρ

theorem act_apply (A : Coaction R C V) (u : Functional R C) (v : V) :
    A.act u v = TensorProduct.rid R V (TensorProduct.map LinearMap.id u.lin (A.ρ v)) := rfl

theorem act_one (A : Coaction R C V) (v : V) : A.act 1 v = v := by
  have h : (1 : Functional R C).lin = counit := by ext; rfl
  rw [act_apply, h, A.rid_counit]

private theorem coassoc_comp (A : Coaction R C V) {M : Type*} [AddCommGroup M] [Module R M]
    (g : V ⊗[R] (C ⊗[R] C) →ₗ[R] M) (f : (V ⊗[R] C) ⊗[R] C →ₗ[R] M)
    (h : f = g ∘ₗ (TensorProduct.assoc R V C C).toLinearMap) (v : V) :
    (f ∘ₗ TensorProduct.map A.ρ LinearMap.id) (A.ρ v) =
      (g ∘ₗ TensorProduct.map LinearMap.id comul) (A.ρ v) := by
  rw [h, LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, A.coassoc,
    LinearMap.comp_apply]

theorem ρ_act (A : Coaction R C V) (u : Functional R C) (v : V) :
    A.ρ (A.act u v) = TensorProduct.map LinearMap.id (actR u) (A.ρ v) := by
  have h1 : A.ρ ∘ₗ (TensorProduct.rid R V).toLinearMap ∘ₗ TensorProduct.map LinearMap.id u.lin =
      ((TensorProduct.rid R (V ⊗[R] C)).toLinearMap ∘ₗ TensorProduct.map LinearMap.id u.lin) ∘ₗ
        TensorProduct.map A.ρ LinearMap.id := by
    ext a b; simp
  have h2 : TensorProduct.map (LinearMap.id : V →ₗ[R] V) (actR u) =
      TensorProduct.map LinearMap.id ((TensorProduct.rid R C).toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id u.lin) ∘ₗ TensorProduct.map LinearMap.id comul := by
    ext a b; rfl
  refine (LinearMap.congr_fun h1 (A.ρ v)).trans ?_
  rw [h2]
  refine A.coassoc_comp _ _ ?_ v
  ext a b d
  simp [TensorProduct.tmul_smul]

theorem map_act_ρ (A : Coaction R C V) (u : Functional R C) (v : V) :
    TensorProduct.map (A.act u) LinearMap.id (A.ρ v) =
      TensorProduct.map LinearMap.id (actL u) (A.ρ v) := by
  have h1 : TensorProduct.map (A.act u) (LinearMap.id : C →ₗ[R] C) =
      TensorProduct.map ((TensorProduct.rid R V).toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id u.lin) LinearMap.id ∘ₗ
          TensorProduct.map A.ρ LinearMap.id := by
    ext a b; rfl
  have h2 : TensorProduct.map (LinearMap.id : V →ₗ[R] V) (actL u) =
      TensorProduct.map LinearMap.id ((TensorProduct.lid R C).toLinearMap ∘ₗ
        TensorProduct.map u.lin LinearMap.id) ∘ₗ TensorProduct.map LinearMap.id comul := by
    ext a b; rfl
  rw [h1, h2]
  refine A.coassoc_comp _ _ ?_ v
  ext a b d
  simp [TensorProduct.smul_tmul]

theorem act_mul (A : Coaction R C V) (u w : Functional R C) (v : V) :
    A.act (u * w) v = A.act u (A.act w v) := by
  rw [act_apply A u, ρ_act, act_apply]
  generalize A.ρ v = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp [mul_eq_actR]

/-- The coaction after the action of an invertible functional. -/
theorem ρ_act_units (A : Coaction R C V) (u : (Functional R C)ˣ) (v : V) :
    A.ρ (A.act u.1 v) = TensorProduct.map (A.act u.1) (coinner u).toLinearMap (A.ρ v) := by
  have h : TensorProduct.map (A.act u.1) (coinner u).toLinearMap =
      TensorProduct.map LinearMap.id (coinner u).toLinearMap ∘ₗ
        TensorProduct.map (A.act u.1) LinearMap.id := by
    rw [← TensorProduct.map_comp, LinearMap.id_comp, LinearMap.comp_id]
  have h' : TensorProduct.map (LinearMap.id : V →ₗ[R] V) (actR u.1) =
      TensorProduct.map LinearMap.id (coinner u).toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id (actL u.1) := by
    rw [← TensorProduct.map_comp, LinearMap.id_comp]
    congr 1
    ext c
    change actR u.1 c = actL _ (actR u.1 (actL u.1 c))
    rw [← actL_actR, ← actL_mul, Units.mul_inv, actL_one, LinearMap.id_apply]
  rw [h, LinearMap.comp_apply, map_act_ρ, ρ_act, h', LinearMap.comp_apply]

/-- The tensor product of two comodules, over the tensor product of the coalgebras. -/
noncomputable def tensor (A : Coaction R C V) (B : Coaction R D W) :
    Coaction R (C ⊗[R] D) (V ⊗[R] W) where
  ρ := (TensorProduct.tensorTensorTensorComm R V C W D).toLinearMap ∘ₗ TensorProduct.map A.ρ B.ρ
  coassoc t := by
    let G : (V ⊗[R] (C ⊗[R] C)) ⊗[R] (W ⊗[R] (D ⊗[R] D)) →ₗ[R]
        (V ⊗[R] W) ⊗[R] ((C ⊗[R] D) ⊗[R] (C ⊗[R] D)) :=
      TensorProduct.map LinearMap.id
        (TensorProduct.tensorTensorTensorComm R C C D D).toLinearMap ∘ₗ
          (TensorProduct.tensorTensorTensorComm R V (C ⊗[R] C) W (D ⊗[R] D)).toLinearMap
    let T := (TensorProduct.tensorTensorTensorComm R V C W D).toLinearMap
    have h0 : (TensorProduct.assoc R (V ⊗[R] W) (C ⊗[R] D) (C ⊗[R] D)).toLinearMap ∘ₗ
        TensorProduct.map T LinearMap.id ∘ₗ
          (TensorProduct.tensorTensorTensorComm R (V ⊗[R] C) C (W ⊗[R] D) D).toLinearMap =
        G ∘ₗ TensorProduct.map (TensorProduct.assoc R V C C).toLinearMap
          (TensorProduct.assoc R W D D).toLinearMap := by
      ext; rfl
    have h1 : (TensorProduct.assoc R (V ⊗[R] W) (C ⊗[R] D) (C ⊗[R] D)).toLinearMap ∘ₗ
        TensorProduct.map (T ∘ₗ TensorProduct.map A.ρ B.ρ) LinearMap.id ∘ₗ T =
        G ∘ₗ TensorProduct.map
          ((TensorProduct.assoc R V C C).toLinearMap ∘ₗ TensorProduct.map A.ρ LinearMap.id)
          ((TensorProduct.assoc R W D D).toLinearMap ∘ₗ TensorProduct.map B.ρ LinearMap.id) := by
      ext v c w d
      exact LinearMap.congr_fun h0 ((A.ρ v ⊗ₜ c) ⊗ₜ (B.ρ w ⊗ₜ d))
    have h2 : TensorProduct.map LinearMap.id comul ∘ₗ T =
        G ∘ₗ TensorProduct.map (TensorProduct.map LinearMap.id comul)
          (TensorProduct.map LinearMap.id comul) := by
      ext; rfl
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul v w =>
      refine (LinearMap.congr_fun h1 (A.ρ v ⊗ₜ B.ρ w)).trans
        (Eq.trans ?_ (LinearMap.congr_fun h2 (A.ρ v ⊗ₜ B.ρ w)).symm)
      exact congrArg G (congrArg₂ (· ⊗ₜ[R] ·) (A.coassoc v) (B.coassoc w))
  rid_counit t := by
    have h : (TensorProduct.rid R (V ⊗[R] W)).toLinearMap ∘ₗ TensorProduct.map LinearMap.id counit ∘ₗ
        (TensorProduct.tensorTensorTensorComm R V C W D).toLinearMap =
        TensorProduct.map ((TensorProduct.rid R V).toLinearMap ∘ₗ TensorProduct.map LinearMap.id counit)
          ((TensorProduct.rid R W).toLinearMap ∘ₗ TensorProduct.map LinearMap.id counit) := by
      ext v c w d
      change counit (R := R) (c ⊗ₜ[R] d) • (v ⊗ₜ[R] w) =
        (counit (R := R) c • v) ⊗ₜ[R] (counit (R := R) d • w)
      rw [TensorProduct.counit_tmul, TensorProduct.smul_tmul_smul, smul_eq_mul, mul_comm]
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul v w =>
      refine (LinearMap.congr_fun h (A.ρ v ⊗ₜ B.ρ w)).trans ?_
      rw [TensorProduct.map_tmul, LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe,
        LinearEquiv.coe_coe, A.rid_counit, B.rid_counit]

theorem tensor_ρ_tmul (A : Coaction R C V) (B : Coaction R D W) (v : V) (w : W) :
    (A.tensor B).ρ (v ⊗ₜ w) = TensorProduct.tensorTensorTensorComm R V C W D (A.ρ v ⊗ₜ B.ρ w) := rfl

/-- `f` is a map of comodules over the coalgebra map `g`. -/
def Covariant (A : Coaction R C V) (B : Coaction R D W) (f : V →ₗ[R] W) (g : C →ₗc[R] D) : Prop :=
  ∀ v, B.ρ (f v) = TensorProduct.map f g.toLinearMap (A.ρ v)

theorem Covariant.map_act {A : Coaction R C V} {B : Coaction R D W} {f : V →ₗ[R] W}
    {g : C →ₗc[R] D} (h : A.Covariant B f g) (u : Functional R D) (v : V) :
    f (A.act (pull g u) v) = B.act u (f v) := by
  rw [act_apply, act_apply, h]
  generalize A.ρ v = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul a b => simp

theorem act_tmul (A : Coaction R C V) (B : Coaction R D W) (f : Functional R C)
    (g : Functional R D) (h : Functional R (C ⊗[R] D)) (hh : ∀ c d, h (c ⊗ₜ d) = f c * g d) :
    (A.tensor B).act h = TensorProduct.map (A.act f) (B.act g) := by
  refine TensorProduct.ext' fun v w => ?_
  rw [act_apply, tensor_ρ_tmul, TensorProduct.map_tmul, act_apply, act_apply]
  generalize A.ρ v = s
  generalize B.ρ w = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
  | tmul d₁ d₂ =>
    induction s with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul c₁ c₂ =>
      change h (c₂ ⊗ₜ d₂) • (c₁ ⊗ₜ[R] d₁) = (f c₂ • c₁) ⊗ₜ[R] (g d₂ • d₁)
      rw [hh, TensorProduct.smul_tmul_smul]

theorem act_dropL (A : Coaction R C V) (B : Coaction R D W) (u : Functional R D) :
    (A.tensor B).act (pull (dropL R C D) u) = TensorProduct.map LinearMap.id (B.act u) := by
  rw [act_tmul A B _ _ _ (dropL_apply_tmul u)]
  congr 1
  ext v; exact A.act_one v

theorem act_dropR (A : Coaction R C V) (B : Coaction R D W) (u : Functional R C) :
    (A.tensor B).act (pull (dropR R C D) u) = TensorProduct.map (A.act u) LinearMap.id := by
  rw [act_tmul A B _ _ _ (dropR_apply_tmul u)]
  congr 1
  ext v; exact B.act_one v

theorem Covariant.tensor {C' D' V' W' : Type*} [AddCommGroup C'] [Module R C'] [Coalgebra R C']
    [AddCommGroup D'] [Module R D'] [Coalgebra R D'] [AddCommGroup V'] [Module R V']
    [AddCommGroup W'] [Module R W'] {A : Coaction R C V} {B : Coaction R D W}
    {A' : Coaction R C' V'} {B' : Coaction R D' W'} {f : V →ₗ[R] V'} {g : C →ₗc[R] C'}
    {f' : W →ₗ[R] W'} {g' : D →ₗc[R] D'} (h : A.Covariant A' f g) (h' : B.Covariant B' f' g') :
    (A.tensor B).Covariant (A'.tensor B') (TensorProduct.map f f') (tmap g g') := by
  intro t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul v w =>
    rw [TensorProduct.map_tmul, tensor_ρ_tmul, tensor_ρ_tmul, h, h']
    generalize A.ρ v = s
    generalize B.ρ w = t
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul d₁ d₂ =>
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul c₁ c₂ => rfl

theorem covariant_id (A : Coaction R C V) : A.Covariant A LinearMap.id (CoalgHom.id R C) :=
  fun v => (LinearMap.congr_fun TensorProduct.map_id (A.ρ v)).symm

theorem covariant_assoc {E U : Type*} [AddCommGroup E] [Module R E] [Coalgebra R E]
    [AddCommGroup U] [Module R U] (A : Coaction R C V) (B : Coaction R D W) (K : Coaction R E U) :
    (A.tensor (B.tensor K)).Covariant ((A.tensor B).tensor K)
      (TensorProduct.assoc R V W U).symm.toLinearMap (assocInv R C D E) := by
  have h : TensorProduct.map (TensorProduct.assoc R V W U).symm.toLinearMap
      (assocInv R C D E).toLinearMap ∘ₗ
        (TensorProduct.tensorTensorTensorComm R V C (W ⊗[R] U) (D ⊗[R] E)).toLinearMap ∘ₗ
          TensorProduct.map LinearMap.id
            (TensorProduct.tensorTensorTensorComm R W D U E).toLinearMap =
      (TensorProduct.tensorTensorTensorComm R (V ⊗[R] W) (C ⊗[R] D) U E).toLinearMap ∘ₗ
        TensorProduct.map (TensorProduct.tensorTensorTensorComm R V C W D).toLinearMap
          LinearMap.id ∘ₗ
            (TensorProduct.assoc R (V ⊗[R] C) (W ⊗[R] D) (U ⊗[R] E)).symm.toLinearMap := by
    ext; rfl
  have h' : ((A.tensor B).tensor K).ρ ∘ₗ (TensorProduct.assoc R V W U).symm.toLinearMap =
      TensorProduct.map (TensorProduct.assoc R V W U).symm.toLinearMap
        (assocInv R C D E).toLinearMap ∘ₗ (A.tensor (B.tensor K)).ρ := by
    refine TensorProduct.ext_threefold' fun v w u => ?_
    exact (LinearMap.congr_fun h (A.ρ v ⊗ₜ (B.ρ w ⊗ₜ K.ρ u))).symm
  exact LinearMap.congr_fun h'

end Coaction

variable {R H : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

/-- **Definition 2.1**: an `H`-comodule quasialgebra, an algebra in the category of `H`-comodules. -/
structure ComoduleQuasialgebra (Q : DualQuasiBialgebra R H) (A : Type*) [AddCommGroup A]
    [Module R A] where
  /-- The coaction. -/
  coaction : Coaction R H A
  /-- The product. -/
  mul : A ⊗[R] A →ₗ[R] A
  /-- The unit. -/
  one : A
  one_mul : ∀ a, mul (one ⊗ₜ a) = a
  mul_one : ∀ a, mul (a ⊗ₜ one) = a
  /-- `(a b) c = a₀ (b₀ c₀) φ(a₁, b₁, c₁)`. -/
  quasi_assoc : ∀ a b c, mul (mul (a ⊗ₜ b) ⊗ₜ c) =
    mul (TensorProduct.map LinearMap.id mul
      ((coaction.tensor (coaction.tensor coaction)).act Q.φ.1 (a ⊗ₜ (b ⊗ₜ c))))
  /-- The coaction is multiplicative. -/
  coaction_mul : (coaction.tensor coaction).Covariant coaction mul Q.mul
  coaction_one : coaction.ρ one = one ⊗ₜ Q.one

namespace ComoduleQuasialgebra

variable {Q : DualQuasiBialgebra R H} {A : Type*} [AddCommGroup A] [Module R A]
  (𝒜 : ComoduleQuasialgebra Q A) (F : (Functional R (H ⊗[R] H))ˣ)

/-- The twisted product `a₀ b₀ F(a₁, b₁)`. -/
noncomputable def twistMul : A ⊗[R] A →ₗ[R] A :=
  𝒜.mul ∘ₗ (𝒜.coaction.tensor 𝒜.coaction).act F.1

theorem quasi_assoc' (t : A ⊗[R] (A ⊗[R] A)) :
    𝒜.mul (TensorProduct.map 𝒜.mul LinearMap.id ((TensorProduct.assoc R A A A).symm t)) =
      𝒜.mul (TensorProduct.map LinearMap.id 𝒜.mul
        ((𝒜.coaction.tensor (𝒜.coaction.tensor 𝒜.coaction)).act Q.φ.1 t)) := by
  have h : 𝒜.mul ∘ₗ TensorProduct.map 𝒜.mul LinearMap.id ∘ₗ
      (TensorProduct.assoc R A A A).symm.toLinearMap =
      𝒜.mul ∘ₗ TensorProduct.map LinearMap.id 𝒜.mul ∘ₗ
        (𝒜.coaction.tensor (𝒜.coaction.tensor 𝒜.coaction)).act Q.φ.1 :=
    TensorProduct.ext_threefold' 𝒜.quasi_assoc
  exact LinearMap.congr_fun h t

theorem twist_right (t : A ⊗[R] (A ⊗[R] A)) :
    𝒜.twistMul F (TensorProduct.map LinearMap.id (𝒜.twistMul F) t) =
      𝒜.mul (TensorProduct.map LinearMap.id 𝒜.mul
        ((𝒜.coaction.tensor (𝒜.coaction.tensor 𝒜.coaction)).act
          (pullUnits (right₃ Q.mul) F * pullUnits (dropL R H (H ⊗[R] H)) F).1 t)) := by
  have h1 : TensorProduct.map LinearMap.id (𝒜.twistMul F) t =
      TensorProduct.map LinearMap.id 𝒜.mul
        ((𝒜.coaction.tensor (𝒜.coaction.tensor 𝒜.coaction)).act
          (pull (dropL R H (H ⊗[R] H)) F.1) t) := by
    rw [Coaction.act_dropL, ← LinearMap.comp_apply, ← TensorProduct.map_comp, LinearMap.id_comp]
    rfl
  rw [h1, twistMul, LinearMap.comp_apply,
    ← ((𝒜.coaction.covariant_id).tensor 𝒜.coaction_mul).map_act, ← Coaction.act_mul]
  rfl

theorem twist_left (t : A ⊗[R] (A ⊗[R] A)) :
    𝒜.twistMul F (TensorProduct.map (𝒜.twistMul F) LinearMap.id
      ((TensorProduct.assoc R A A A).symm t)) =
      𝒜.mul (TensorProduct.map 𝒜.mul LinearMap.id ((TensorProduct.assoc R A A A).symm
        ((𝒜.coaction.tensor (𝒜.coaction.tensor 𝒜.coaction)).act
          (pullUnits (left₃ Q.mul) F * pullUnits (init₃ R H H) F).1 t))) := by
  have hc := 𝒜.coaction.covariant_assoc 𝒜.coaction 𝒜.coaction
  have h1 : TensorProduct.map (𝒜.twistMul F) LinearMap.id ((TensorProduct.assoc R A A A).symm t) =
      TensorProduct.map 𝒜.mul LinearMap.id ((TensorProduct.assoc R A A A).symm
        ((𝒜.coaction.tensor (𝒜.coaction.tensor 𝒜.coaction)).act
          (pull (init₃ R H H) F.1) t)) := by
    have h2 := hc.map_act (pull (dropR R (H ⊗[R] H) H) F.1) t
    rw [← pull_comp, dropR_assocInv, Coaction.act_dropR] at h2
    refine Eq.trans ?_ (congrArg _ h2).symm
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, LinearMap.id_comp]
    rfl
  have h3 := (𝒜.coaction_mul.tensor 𝒜.coaction.covariant_id).map_act F.1
  rw [h1, twistMul, LinearMap.comp_apply, ← h3]
  have h4 := hc.map_act (pull (tmap Q.mul (CoalgHom.id R H)) F.1)
  refine congrArg _ (congrArg _ ((h4 _).symm.trans ?_))
  rw [← Coaction.act_mul]
  rfl

/-- **Albuquerque–Majid, Proposition 2.2**: the product `a₀ b₀ F(a₁, b₁)` makes `A` a comodule
quasialgebra over the twist of `H` by `F`, with the same coaction and unit.

Cited result: arxiv-math-9802116v1#proposition:2.2 -/
noncomputable def twist (hF₁ : ∀ a, F.1 (Q.one ⊗ₜ a) = counit (R := R) a)
    (hF₂ : ∀ a, F.1 (a ⊗ₜ Q.one) = counit (R := R) a) :
    ComoduleQuasialgebra (Q.twist F hF₁ hF₂) A where
  coaction := 𝒜.coaction
  mul := 𝒜.twistMul F
  one := 𝒜.one
  one_mul a := by
    have hc : 𝒜.coaction.Covariant (𝒜.coaction.tensor 𝒜.coaction)
        (TensorProduct.mk R A A 𝒜.one) (Q.oneTensor H) := by
      intro v
      change (𝒜.coaction.tensor 𝒜.coaction).ρ (𝒜.one ⊗ₜ v) = _
      rw [Coaction.tensor_ρ_tmul, 𝒜.coaction_one]
      generalize 𝒜.coaction.ρ v = t
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
      | tmul a b =>
        change (𝒜.one ⊗ₜ a) ⊗ₜ (Q.one ⊗ₜ b) = (𝒜.one ⊗ₜ a) ⊗ₜ Q.oneTensor H b
        rw [oneTensor_apply]
    have h := hc.map_act F.1 a
    have h1 : pull (Q.oneTensor H) F.1 = 1 := congrArg Units.val (Q.pullUnits_oneTensor hF₁)
    rw [h1, Coaction.act_one] at h
    exact (congrArg 𝒜.mul h.symm).trans (𝒜.one_mul a)
  mul_one a := by
    have hc : 𝒜.coaction.Covariant (𝒜.coaction.tensor 𝒜.coaction)
        ((TensorProduct.mk R A A).flip 𝒜.one) Q.tensorOne := by
      intro v
      change (𝒜.coaction.tensor 𝒜.coaction).ρ (v ⊗ₜ 𝒜.one) = _
      rw [Coaction.tensor_ρ_tmul, 𝒜.coaction_one]
      generalize 𝒜.coaction.ρ v = t
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul a b =>
        change (a ⊗ₜ 𝒜.one) ⊗ₜ (b ⊗ₜ Q.one) = (a ⊗ₜ 𝒜.one) ⊗ₜ Q.tensorOne b
        rw [tensorOne_apply]
    have h := hc.map_act F.1 a
    have h1 : pull Q.tensorOne F.1 = 1 := congrArg Units.val (Q.pullUnits_tensorOne hF₂)
    rw [h1, Coaction.act_one] at h
    exact (congrArg 𝒜.mul h.symm).trans (𝒜.mul_one a)
  quasi_assoc a b c := by
    refine (𝒜.twist_left F (a ⊗ₜ (b ⊗ₜ c))).trans ?_
    rw [quasi_assoc', twist_right]
    refine congrArg _ (congrArg _ ?_)
    rw [← Coaction.act_mul, ← Coaction.act_mul, ← Units.val_mul, ← Units.val_mul]
    congr 3
    change _ = _ * _ * twistCocycle Q.mul Q.φ F
    rw [twistCocycle]
    group
  coaction_mul t := by
    change 𝒜.coaction.ρ (𝒜.mul ((𝒜.coaction.tensor 𝒜.coaction).act F.1 t)) = _
    rw [𝒜.coaction_mul, Coaction.ρ_act_units, ← LinearMap.comp_apply, ← TensorProduct.map_comp]
    rfl
  coaction_one := 𝒜.coaction_one

end ComoduleQuasialgebra

end DualQuasiBialgebra
