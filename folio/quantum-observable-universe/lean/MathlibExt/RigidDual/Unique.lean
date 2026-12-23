import MathlibExt.RigidDual.Omega

/-!
# A rigid dualizing bimodule is the dual of the algebra, in exactly one way

`A` is an algebra over a commutative ring `R`, finite and projective as a module. A bimodule `W`, also finite
and projective over `R`, is `IsDualizing` when it is balanced (the `A`-linear endomorphisms of the left module
`W` are the right multiplications, each by one element) and the left module `W` is a direct summand of a
finite power of the dual `Omega R A`. The second condition says that `W` is relatively injective (`isDualizing_iff`
in the next file); over a field, that it is injective.

`Rigid.existsUnique_iso`: if such a `W` has a rigidifying isomorphism, there is exactly one isomorphism of
bimodules from `Omega R A` to `W` that is compatible with the rigidifying isomorphisms.

The proof does not pass to residue fields. The rigidifying isomorphism is `w ↦ ∑ eₖ ⊗ w aₖ` for some `eₖ` in
`W` and `aₖ` in `A`. The map `j v = ∑ v (eₖ) aₖ` from the dual of `W` to `A` is linear for both actions; it is
injective because `W` is balanced, and `1` is in its image because `W` is a summand of a power of the dual.
-/

set_option autoImplicit false

open TensorProduct MulOpposite

noncomputable section

namespace MathlibExt.RigidDual

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
  {W : Type*} [AddCommGroup W] [Module R W] [Module A W] [Module Aᵐᵒᵖ W] [IsScalarTower R A W]
  [IsScalarTower R Aᵐᵒᵖ W]

variable (R A W) in
/-- A balanced bimodule whose left module is a summand of a finite power of the dual. -/
structure IsDualizing : Prop where
  balanced : ∀ g : W →ₗ[A] W, ∃! c : A, ∀ w, g w = op c • w
  summand : ∃ (n : ℕ) (i : W →ₗ[A] (Fin n → Omega R A)) (p : (Fin n → Omega R A) →ₗ[A] W),
    p ∘ₗ i = LinearMap.id

omit [Module R W] [IsScalarTower R A W] [IsScalarTower R Aᵐᵒᵖ W] in
theorem IsDualizing.eq_of_smul [SMulCommClass A Aᵐᵒᵖ W] (h : IsDualizing R A W) {a b : A}
    (hab : ∀ w : W, op a • w = op b • w) : a = b := by
  let g : W →ₗ[A] W :=
    { toFun := fun w => op a • w
      map_add' := smul_add _
      map_smul' := fun x w => (smul_comm x (op a) w).symm }
  obtain ⟨c, -, hc⟩ := h.balanced g
  exact (hc a fun _ => rfl).trans (hc b hab).symm

variable [Module.Finite R W] [Module.Projective R W]

/-- The element of `A` that a linear form on `W` gives. -/
theorem Rigid.exists_j (h : IsDualizing R A W) (r : Rigid R A W) :
    ∃ (n : ℕ) (e : Fin n → W) (a : Fin n → A), ∀ (v : W →ₗ[R] R) (w : W),
      evl v (r.ρ w) = op (∑ k, v (e k) • a k) • w := by
  obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := W)
  let g : Fin n → W →ₗ[A] W := fun k =>
    { toFun := fun w => evl (e' k) (r.ρ w)
      map_add' := fun w w' => by rw [map_add, map_add]
      map_smul' := fun x w => by rw [r.left, evl_lTensor]; rfl }
  choose a ha _ using fun k => h.balanced (g k)
  refine ⟨n, e, a, fun v w => ?_⟩
  rw [← sum_tmul_evl he (r.ρ w), map_sum, Finset.op_sum, Finset.sum_smul]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [evl_tmul, op_smul, smul_assoc]
  exact congrArg _ (ha k w)

variable [SMulCommClass A Aᵐᵒᵖ W] [Module.Finite R A] [Module.Projective R A]

/-- **Uniqueness of the rigid dualizing bimodule.** `r₀` is the rigidifying isomorphism of the dual, given by
`f ↦ ((a, b) ↦ f (a b))`, and `r` one of `W`. -/
theorem Rigid.existsUnique_iso (h : IsDualizing R A W) (r : Rigid R A W) (r₀ : Rigid R A (Omega R A))
    (hr₀ : ∀ (a : A) (f : Omega R A), evl (ev a) (r₀.ρ f) = op a • f) :
    ∃! φ : Omega R A ≃ₗ[R] W, (∀ (x : A) f, φ (x • f) = x • φ f) ∧ (∀ (y : A) f, φ (op y • f) = op y • φ f) ∧
      ∀ f, r.ρ (φ f) = TensorProduct.map φ.toLinearMap φ.toLinearMap (r₀.ρ f) := by
  obtain ⟨m, e, a, hj⟩ := r.exists_j h
  let j : (W →ₗ[R] R) →ₗ[R] A :=
    { toFun := fun v => ∑ k, v (e k) • a k
      map_add' := fun v v' => by simp only [LinearMap.add_apply, add_smul, Finset.sum_add_distrib]
      map_smul' := fun s v => by
        simp only [LinearMap.smul_apply, smul_assoc, Finset.smul_sum, RingHom.id_apply] }
  replace hj : ∀ (v : W →ₗ[R] R) (w : W), evl v (r.ρ w) = op (j v) • w := hj
  have hcen : ∀ (w : W) (x : A), (lact R W x).rTensor W (r.ρ w) = (ract R W x).lTensor W (r.ρ w) :=
    fun w => by have : r.ρ w ∈ outerCentre R A W := r.range ▸ ⟨w, rfl⟩; exact this
  -- `j` is linear for both actions
  have j1 : ∀ (v : W →ₗ[R] R) (y : A), j (v ∘ₗ ract R W y) = y * j v := fun v y =>
    h.eq_of_smul fun w => by
      rw [← hj, ← evl_rTensor, ← r.right, hj, smul_smul, op_mul]
  have j2 : ∀ (v : W →ₗ[R] R) (x : A), j (v ∘ₗ lact R W x) = j v * x := fun v x =>
    h.eq_of_smul fun w => by
      rw [← hj, ← evl_rTensor, hcen, evl_lTensor, hj, ract_apply, smul_smul, op_mul]
  -- the summand data
  obtain ⟨n, i, p, hpi⟩ := h.summand
  let pl : Fin n → Omega R A →ₗ[A] W := fun l => p ∘ₗ LinearMap.single A (fun _ => Omega R A) l
  let il : Fin n → W →ₗ[A] Omega R A := fun l => LinearMap.proj l ∘ₗ i
  have hpl : ∀ w, ∑ l, pl l (il l w) = w := fun w => by
    have := LinearMap.congr_fun hpi w
    simp only [LinearMap.comp_apply, LinearMap.id_apply] at this
    conv_rhs => rw [← this, ← Finset.univ_sum_single (i w), map_sum]
    rfl
  let pR : Fin n → Omega R A →ₗ[R] W := fun l => (pl l).restrictScalars R
  let iR : Fin n → W →ₗ[R] Omega R A := fun l => (il l).restrictScalars R
  let vl : Fin n → W →ₗ[R] R := fun l => ev 1 ∘ₗ iR l
  have hil : ∀ l w b, il l w b = vl l (b • w) := fun l w b => by
    change _ = il l (b • w) 1
    rw [map_smul, Omega.left_apply, one_mul]
  -- every `ρ w` comes from `n` elements of `W`
  obtain ⟨c, hc⟩ := exists_coact R A W
  have hz : ∀ l y, (pR l).rTensor W (c y) ∈ LinearMap.range r.ρ := fun l y => by
    rw [r.range]
    intro x
    have e1 : lact R W x ∘ₗ pR l = pR l ∘ₗ lact R (Omega R A) x :=
      LinearMap.ext fun f => (map_smul (pl l) x f).symm
    have e2 : (lact R (Omega R A) x).rTensor W (c y) = (ract R W x).lTensor (Omega R A) (c y) :=
      ext_ev fun b => by
        rw [evl_rTensor, evl_lTensor, show ev b ∘ₗ lact R (Omega R A) x = ev (b * x) from rfl, hc, hc,
          ract_apply, smul_smul, op_mul]
    rw [← LinearMap.comp_apply, ← LinearMap.rTensor_comp, e1, LinearMap.rTensor_comp, LinearMap.comp_apply,
      e2, ← LinearMap.comp_apply, LinearMap.rTensor_comp_lTensor, ← LinearMap.lTensor_comp_rTensor,
      LinearMap.comp_apply]
  let q : Fin n → W →ₗ[R] W := fun l => (LinearEquiv.ofInjective r.ρ r.injective).symm.toLinearMap ∘ₗ
    LinearMap.codRestrict _ ((pR l).rTensor W ∘ₗ c) (hz l)
  have hq : ∀ l y, r.ρ (q l y) = (pR l).rTensor W (c y) := fun l y =>
    congrArg Subtype.val ((LinearEquiv.ofInjective r.ρ r.injective).apply_symm_apply ⟨_, hz l y⟩)
  have hw : ∀ w, ∑ l, q l (op (j (vl l)) • w) = w := fun w => r.injective <| by
    rw [map_sum]
    have e1 : ∀ l, (iR l).rTensor W (r.ρ w) = c (op (j (vl l)) • w) := fun l => ext_ev fun b => by
      have : ev b ∘ₗ iR l = vl l ∘ₗ lact R W b := LinearMap.ext fun w => hil l w b
      rw [evl_rTensor, this, ← evl_rTensor, hcen, evl_lTensor, hj, hc]; rfl
    have e2 : ∀ l, r.ρ (q l (op (j (vl l)) • w)) = (pR l ∘ₗ iR l).rTensor W (r.ρ w) := fun l => by
      rw [hq, ← e1, LinearMap.rTensor_comp]; rfl
    simp only [e2]
    rw [← LinearMap.sum_apply]
    have : ∑ l, (pR l ∘ₗ iR l) = LinearMap.id := LinearMap.ext fun w => by
      rw [LinearMap.sum_apply]; exact hpl w
    rw [show ∑ l, (pR l ∘ₗ iR l).rTensor W = (∑ l, (pR l ∘ₗ iR l)).rTensor W from
      (map_sum (LinearMap.rTensorHom W) _ _).symm, this, LinearMap.rTensor_id]; rfl
  -- `j` is injective
  have jinj : Function.Injective j := (injective_iff_map_eq_zero j).2 fun v hv => by
    have h1 : ∀ l, v ∘ₗ pR l = 0 := fun l => by
      obtain ⟨b, hb⟩ := exists_ev (v ∘ₗ pR l)
      have : b = 0 := h.eq_of_smul fun y => by
        rw [← hc, ← hb, ← evl_rTensor, ← hq, hj, hv, op_zero, zero_smul, zero_smul]
      rw [hb, this]; exact LinearMap.ext fun f => map_zero f
    refine LinearMap.ext fun w => ?_
    rw [← hpl w, map_sum]
    exact Finset.sum_eq_zero fun l _ => LinearMap.congr_fun (h1 l) _
  -- `1` is in the image of `j`
  let T : (W →ₗ[R] R) → W →ₗ[A] Omega R A := fun v =>
    { toFun := fun w => show A →ₗ[R] R from v ∘ₗ (LinearMap.toSpanSingleton A W w).restrictScalars R
      map_add' := fun w w' => Omega.ext fun b => (congrArg v (smul_add b w w')).trans (map_add v _ _)
      map_smul' := fun x w => Omega.ext fun b => congrArg v (smul_smul b x w) }
  have hT : ∀ v w b, T v w b = v (b • w) := fun _ _ _ => rfl
  choose d hd _ using fun (l : Fin n) (v : W →ₗ[R] R) => h.balanced (pl l ∘ₗ T v)
  have d1 : ∀ l (u : Fin n → W →ₗ[R] R) (y : Fin n → A),
      d l (∑ k, u k ∘ₗ ract R W (y k)) = ∑ k, y k * d l (u k) := fun l u y => h.eq_of_smul fun w => by
    rw [← hd, Finset.op_sum, Finset.sum_smul]
    have : T (∑ k, u k ∘ₗ ract R W (y k)) w = ∑ k, T (u k) (op (y k) • w) := Omega.ext fun b => by
      change _ = ev b (∑ k, T (u k) (op (y k) • w))
      rw [hT, map_sum, LinearMap.sum_apply]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [ev_apply, hT, smul_comm]; rfl
    rw [LinearMap.comp_apply, this, map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [op_mul, mul_smul]; exact hd l (u k) _
  have d2 : ∑ l, d l (vl l) = 1 := h.eq_of_smul fun w => by
    rw [Finset.op_sum, Finset.sum_smul, op_one, one_smul]
    conv_rhs => rw [← hpl w]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [← hd, LinearMap.comp_apply]
    exact congrArg _ (Omega.ext fun b => (hil l w b).symm)
  have j3 : ∃ v, j v = 1 := by
    refine ⟨∑ l, ∑ k, vl k ∘ₗ lact R W (d l (vl l ∘ₗ q k)), ?_⟩
    rw [map_sum, ← d2]
    refine Finset.sum_congr rfl fun l _ => ?_
    have : vl l = ∑ k, (vl l ∘ₗ q k) ∘ₗ ract R W (j (vl k)) := LinearMap.ext fun w => by
      conv_lhs => rw [← hw w, map_sum]
      rw [LinearMap.sum_apply]; rfl
    conv_rhs => rw [this, d1]
    rw [map_sum]
    exact Finset.sum_congr rfl fun k _ => j2 _ _
  have jsurj : Function.Surjective j := fun x => by
    obtain ⟨v, hv⟩ := j3
    exact ⟨v ∘ₗ lact R W x, by rw [j2, hv, one_mul]⟩
  -- the isomorphism is the dual of `j`
  let J := LinearEquiv.ofBijective j ⟨jinj, jsurj⟩
  let φ₀ : Omega R A →ₗ[R] W := ∑ k, (ev (a k)).smulRight (e k)
  have hφ₀ : ∀ (v : W →ₗ[R] R) (f : Omega R A), v (φ₀ f) = f (j v) := fun v f => by
    change _ = f (∑ k, v (e k) • a k)
    rw [LinearMap.sum_apply, map_sum, map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [LinearMap.smulRight_apply, map_smul, map_smul, ev_apply, smul_eq_mul, smul_eq_mul, mul_comm]
  have hinj : Function.Injective φ₀ := fun f g hfg => Omega.ext fun x => by
    obtain ⟨v, rfl⟩ := jsurj x
    rw [← hφ₀, ← hφ₀, hfg]
  have hsurj : Function.Surjective φ₀ := fun w =>
    ⟨show A →ₗ[R] R from LinearMap.applyₗ w ∘ₗ J.symm.toLinearMap, ext_dual (R := R) fun v => by
      rw [hφ₀]
      change (J.symm (J v)) w = v w
      rw [J.symm_apply_apply]⟩
  let φ := LinearEquiv.ofBijective φ₀ ⟨hinj, hsurj⟩
  have hφ : ∀ (v : W →ₗ[R] R) (f : Omega R A), v (φ f) = f (j v) := hφ₀
  have hevl : ∀ (θ : Omega R A →ₗ[R] W) (v : W →ₗ[R] R) z,
      evl v (TensorProduct.map θ θ z) = θ (evl (v ∘ₗ θ) z) := fun θ v z => by
    induction z with
    | zero => simp
    | tmul x y => simp
    | add z z' hz hz' => simp only [map_add, hz, hz']
  have hR : ∀ (y : A) f, φ (op y • f) = op y • φ f := fun y f => ext_dual (R := R) fun v => by
    rw [hφ, Omega.right_apply, ← j1, ← hφ]; rfl
  refine ⟨φ, ⟨fun x f => ext_dual (R := R) fun v => ?_, hR, fun f => ext_evl fun v => ?_⟩, fun θ hθ' => ?_⟩
  · rw [hφ, Omega.left_apply, ← j2, ← hφ]; rfl
  · have : v ∘ₗ φ.toLinearMap = ev (j v) := LinearMap.ext fun f => hφ v f
    rw [hj, hevl, this, hr₀]; exact (hR _ _).symm
  · obtain ⟨-, hθ, hθρ⟩ := hθ'
    refine LinearEquiv.ext fun f => ext_dual (R := R) fun v => ?_
    obtain ⟨b, hb⟩ := exists_ev (v ∘ₗ θ.toLinearMap)
    have hbj : b = j v := h.eq_of_smul fun w => by
      obtain ⟨g, rfl⟩ := θ.surjective w
      rw [← hj, hθρ, hevl, hb, hr₀]; exact (hθ _ _).symm
    rw [hφ, ← hbj]
    exact LinearMap.congr_fun hb f

end MathlibExt.RigidDual
