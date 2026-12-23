import MathlibExt.RigidDual.Dualizing

/-!
# Frobenius forms and the dual bimodule

`A` is an algebra over a commutative ring `R`, finite and projective as a module. A linear form `lam` is a
Frobenius form when `a ↦ lam (a · -)` is a bijection from `A` to the dual.

* `IsFrobenius.right`: then `a ↦ lam (- · a)` is a bijection too.
* `IsFrobenius.existsUnique_nakayama`: there is exactly one algebra automorphism `ν` with
  `lam (a b) = lam (b (ν a))`.
* `IsFrobenius.exists_twisted_iso`: the dual is `A` with the right action twisted by `ν`.
* `IsFrobenius.iff_unit`: the Frobenius forms are the `lam (u · -)`, for exactly one unit `u` each.
* `IsFrobenius.symm_iff_central`: when `lam` is symmetric, `lam (u · -)` is symmetric exactly for central `u`.
* `exists_bimodule_iso_iff`: `A` and its dual are isomorphic bimodules exactly when `A` has a symmetric
  Frobenius form.
-/

set_option autoImplicit false

open TensorProduct MulOpposite

noncomputable section

namespace MathlibExt.RigidDual

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A linear form is a Frobenius form when `a ↦ lam (a · -)` is a bijection from `A` to its dual. -/
def IsFrobenius (lam : A →ₗ[R] R) : Prop :=
  Function.Bijective fun a : A => (show Omega R A from lam ∘ₗ LinearMap.mulLeft R a)

variable {lam : A →ₗ[R] R}

theorem IsFrobenius.eq (h : IsFrobenius lam) {a a' : A} (H : ∀ b, lam (a * b) = lam (a' * b)) : a = a' :=
  h.1 (Omega.ext H)

theorem IsFrobenius.exists_eq (h : IsFrobenius lam) (f : A →ₗ[R] R) : ∃ a, ∀ b, lam (a * b) = f b := by
  obtain ⟨a, ha⟩ := h.2 (show Omega R A from f)
  exact ⟨a, fun b => DFunLike.congr_fun ha b⟩

/-- Over a field a Frobenius form is one whose pairing `lam (a b)` is non-degenerate. -/
theorem isFrobenius_iff_nondegenerate {k B : Type*} [Field k] [Ring B] [Algebra k B] [Module.Finite k B]
    {mu : B →ₗ[k] k} : IsFrobenius mu ↔ ∀ a, (∀ b, mu (a * b) = 0) → a = 0 := by
  let φ : B →ₗ[k] (B →ₗ[k] k) := (LinearMap.mul k B).compr₂ mu
  have hφ : IsFrobenius mu ↔ Function.Bijective φ := Iff.rfl
  have hi : Function.Injective φ ↔ ∀ a, (∀ b, mu (a * b) = 0) → a = 0 := by
    rw [injective_iff_map_eq_zero]
    exact forall_congr' fun a => imp_congr_left LinearMap.ext_iff
  rw [hφ, ← hi]
  exact ⟨fun h => h.1, fun h => ⟨h, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    Subspace.dual_finrank_eq.symm).1 h⟩⟩

variable [Module.Finite R A] [Module.Projective R A]

/-- **The other side.** For a Frobenius form, `a ↦ lam (- · a)` is also a bijection onto the dual. -/
theorem IsFrobenius.right (h : IsFrobenius lam) :
    Function.Bijective fun a : A => (show Omega R A from lam ∘ₗ LinearMap.mulRight R a) := by
  let φ : A ≃ₗ[R] Omega R A := LinearEquiv.ofBijective
    { toFun := fun a => (show Omega R A from lam ∘ₗ LinearMap.mulLeft R a)
      map_add' := fun a a' => Omega.ext fun b => (congrArg lam (add_mul a a' b)).trans (map_add lam _ _)
      map_smul' := fun r a => Omega.ext fun b => (congrArg lam (smul_mul_assoc r a b)).trans (map_smul lam _ _) } h
  have hφ : ∀ a b, φ a b = lam (a * b) := fun _ _ => rfl
  refine ⟨fun a a' H => ext_dual (R := R) fun f => ?_, fun f => ?_⟩
  · obtain ⟨b, hb⟩ := h.exists_eq f
    rw [← hb, ← hb]
    exact DFunLike.congr_fun H b
  · obtain ⟨a, ha⟩ := exists_ev ((show A →ₗ[R] R from f) ∘ₗ φ.symm.toLinearMap)
    refine ⟨a, Omega.ext fun b => ?_⟩
    have := LinearMap.congr_fun ha (φ b)
    rw [LinearMap.comp_apply, LinearEquiv.coe_coe, φ.symm_apply_apply, ev_apply, hφ] at this
    exact this.symm

theorem IsFrobenius.eq' (h : IsFrobenius lam) {a a' : A} (H : ∀ b, lam (b * a) = lam (b * a')) : a = a' :=
  h.right.1 (Omega.ext H)

/-- **The Nakayama automorphism.** -/
theorem IsFrobenius.existsUnique_nakayama (h : IsFrobenius lam) :
    ∃! ν : A ≃ₐ[R] A, ∀ a b, lam (a * b) = lam (b * ν a) := by
  have H : ∀ a, ∃ a', ∀ b, lam (a * b) = lam (b * a') := fun a => by
    obtain ⟨a', ha'⟩ := h.right.2 (show Omega R A from lam ∘ₗ LinearMap.mulLeft R a)
    exact ⟨a', fun b => (DFunLike.congr_fun ha' b).symm⟩
  choose ν hν using H
  let f : A →ₐ[R] A := AlgHom.ofLinearMap
    { toFun := ν
      map_add' := fun a a' => h.eq' fun b => by rw [← hν, add_mul, map_add, hν a, hν a', mul_add, map_add]
      map_smul' := fun r a => h.eq' fun b => by
        rw [← hν, smul_mul_assoc, map_smul, hν a, RingHom.id_apply, mul_smul_comm, map_smul] }
    (h.eq' fun b => by change lam (b * ν 1) = _; rw [← hν, one_mul, mul_one])
    (fun a a' => h.eq' fun b => by
      change lam (b * ν (a * a')) = lam (b * (ν a * ν a'))
      rw [← hν, mul_assoc, hν a, ← mul_assoc, ← hν a', ← mul_assoc])
  refine ⟨AlgEquiv.ofBijective f ⟨fun a a' H => h.eq fun b => ?_, fun c => ?_⟩, hν, fun ν' hν' =>
    AlgEquiv.ext fun a => h.eq' fun b => (hν' a b).symm.trans (hν a b)⟩
  · have H' : ν a = ν a' := H
    exact (hν a b).trans ((congrArg (fun c => lam (b * c)) H').trans (hν a' b).symm)
  · obtain ⟨a, ha⟩ := h.exists_eq (lam ∘ₗ LinearMap.mulRight R c)
    exact ⟨a, h.eq' fun b => (hν a b).symm.trans (ha b)⟩

/-- **The dual is the twisted bimodule**: `a ↦ lam (- · a)` is linear on the left, and on the right up to the
Nakayama automorphism. -/
theorem IsFrobenius.exists_twisted_iso (h : IsFrobenius lam) {ν : A ≃ₐ[R] A}
    (hν : ∀ a b, lam (a * b) = lam (b * ν a)) : ∃ e : A ≃ₗ[R] Omega R A, (∀ a b, e a b = lam (b * a)) ∧
      ∀ x a y : A, e (x * a * ν y) = x • op y • e a := by
  refine ⟨LinearEquiv.ofBijective
    { toFun := fun a => (show Omega R A from lam ∘ₗ LinearMap.mulRight R a)
      map_add' := fun a a' => Omega.ext fun b => (congrArg lam (mul_add b a a')).trans (map_add lam _ _)
      map_smul' := fun r a => Omega.ext fun b => (congrArg lam (mul_smul_comm r b a)).trans (map_smul lam _ _) }
    h.right, fun _ _ => rfl, fun x a y => Omega.ext fun b => ?_⟩
  change lam (b * (x * a * ν y)) = lam (y * (b * x) * a)
  rw [← mul_assoc, ← hν]
  simp only [mul_assoc]

omit [Module.Finite R A] [Module.Projective R A] in
/-- **The Frobenius forms are the translates of one of them by units**, each by exactly one unit. -/
theorem IsFrobenius.iff_unit (h : IsFrobenius lam) (lam' : A →ₗ[R] R) :
    IsFrobenius lam' ↔ ∃! u : Aˣ, ∀ b, lam' b = lam (u * b) := by
  constructor
  · intro h'
    obtain ⟨u, hu⟩ := h.exists_eq lam'
    obtain ⟨v, hv⟩ := h'.exists_eq lam
    have huv : ∀ a b, lam (u * v * a * b) = lam (a * b) := fun a b => by
      rw [mul_assoc, mul_assoc, hu, hv]
    have h1 : u * v = 1 := h.eq fun b => by have := huv 1 b; rwa [mul_one] at this
    have h2 : v * u = 1 := h'.eq fun b => by rw [← hu, ← hu, ← mul_assoc, ← mul_assoc, h1, one_mul, one_mul]
    exact ⟨⟨u, v, h1, h2⟩, fun b => (hu b).symm, fun w hw => Units.ext (h.eq fun b =>
      (hw b).symm.trans (hu b).symm)⟩
  · rintro ⟨u, hu, -⟩
    refine ⟨fun a a' H => ?_, fun f => ?_⟩
    · have : (u : A) * a = u * a' := h.eq fun b => by
        have := DFunLike.congr_fun H b
        change lam' (a * b) = lam' (a' * b) at this
        rwa [hu, hu, ← mul_assoc, ← mul_assoc] at this
      exact u.mul_right_inj.1 this
    · obtain ⟨a, ha⟩ := h.exists_eq f
      refine ⟨↑u⁻¹ * a, Omega.ext fun b => ?_⟩
      change lam' (↑u⁻¹ * a * b) = f b
      rw [hu, mul_assoc, Units.mul_inv_cancel_left, ha]

omit [Module.Finite R A] [Module.Projective R A] in
/-- **Symmetric translates come from central elements.** -/
theorem IsFrobenius.symm_iff_central (h : IsFrobenius lam) (hs : ∀ a b, lam (a * b) = lam (b * a)) (u : A) :
    (∀ a b, lam (u * (a * b)) = lam (u * (b * a))) ↔ u ∈ Set.center A := by
  have key : ∀ a b, lam (u * (b * a)) = lam (a * u * b) := fun a b => by
    rw [← mul_assoc, hs, ← mul_assoc]
  rw [Semigroup.mem_center_iff]
  constructor
  · intro H a
    exact h.eq fun b => by rw [← key, ← H, mul_assoc]
  · intro H a b
    rw [key, H, mul_assoc]

omit [Module.Finite R A] [Module.Projective R A] in
/-- **`A` is isomorphic to its dual as a bimodule exactly when it has a symmetric Frobenius form.** -/
theorem exists_bimodule_iso_iff : (∃ e : A ≃ₗ[R] Omega R A, ∀ x a y : A, e (x * a * y) = x • op y • e a) ↔
    ∃ lam : A →ₗ[R] R, IsFrobenius lam ∧ ∀ a b, lam (a * b) = lam (b * a) := by
  constructor
  · rintro ⟨e, he⟩
    have h1 : ∀ a b, e a b = e 1 (b * a) := fun a b => by
      have := he a 1 1
      rw [mul_one, mul_one, op_one, one_smul] at this
      rw [this, Omega.left_apply]
    have h2 : ∀ a b, e a b = e 1 (a * b) := fun a b => by
      have := he 1 1 a
      rw [mul_one, one_mul, one_smul] at this
      rw [this, Omega.right_apply]
    refine ⟨show A →ₗ[R] R from e 1, ?_, fun a b => (h2 a b).symm.trans (h1 a b)⟩
    have : (fun a : A => (show Omega R A from (show A →ₗ[R] R from e 1) ∘ₗ LinearMap.mulLeft R a)) = e :=
      funext fun a => Omega.ext fun b => (h2 a b).symm
    rw [IsFrobenius, this]
    exact e.bijective
  · rintro ⟨lam, h, hs⟩
    refine ⟨LinearEquiv.ofBijective
      { toFun := fun a => (show Omega R A from lam ∘ₗ LinearMap.mulLeft R a)
        map_add' := fun a a' => Omega.ext fun b => (congrArg lam (add_mul a a' b)).trans (map_add lam _ _)
        map_smul' := fun r a => Omega.ext fun b =>
          (congrArg lam (smul_mul_assoc r a b)).trans (map_smul lam _ _) } h, fun x a y => Omega.ext fun b => ?_⟩
    change lam (x * a * y * b) = lam (a * (y * (b * x)))
    rw [mul_assoc, mul_assoc, hs]
    simp only [mul_assoc]

end MathlibExt.RigidDual
