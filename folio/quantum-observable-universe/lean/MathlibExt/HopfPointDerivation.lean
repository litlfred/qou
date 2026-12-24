/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Ideal.Cotangent
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RingTheory.HopkinsLevitzki
import Mathlib.RingTheory.Unramified.Finite
import MathlibExt.AffineGroupPoints

/-!
# A group of positive dimension has a nonzero tangent vector at the identity

Let `A = 𝒪(G)` be a commutative Hopf algebra over a commutative ring `R`, with augmentation ideal
`𝔪 = ker ε`. A point derivation is a linear map `v : A → B` with `v(ab) = ε(a) v(b) + ε(b) v(a)`;
for `B = R` these are the elements of `Lie(G)`.

* `HopfPoint.formallyUnramified_of_isIdempotentElem`: if `𝔪 = 𝔪²` then `A` is formally unramified
  over `R`. Two points of `G` that agree modulo a square-zero ideal differ by a point that is
  trivial modulo that ideal, hence trivial on `𝔪 = 𝔪²`.
* `HopfPoint.finite_of_lie_eq_bot`: if `A` is of finite type and free over `R`, `𝔪/𝔪²` is
  projective over `R`, and `Lie(G) = 0`, then `A` is a finite `R`-module.
* `HopfPoint.exists_ne_zero_of_not_finite`: the same read backwards. Over a field the hypotheses
  "free" and "projective" hold, so an algebraic group that is not finite has `Lie(G) ≠ 0`, in
  every characteristic.
* `HopfPoint.exists_ne_zero_of_one_le_dim`: over an artinian ring, in particular over a field,
  Krull dimension at least one gives `Lie(G) ≠ 0`.
* `HopfPoint.lie_eq_bot_of_isArtinianRing`: conversely, over an integral domain of characteristic
  zero, if `A` is artinian then `Lie(G) = 0`.

So over a field of characteristic zero `Lie(G) ≠ 0` exactly when `dim G ≥ 1`
(`HopfPoint.lie_ne_bot_iff_one_le_dim`). Neither smoothness nor Cartier's theorem is used.
-/

open TensorProduct Coalgebra

namespace HopfPoint

open MathlibExt.AffineGroupPoints

universe u v w

section Lie

variable (R : Type u) (A : Type v) (B : Type w) [CommRing R] [CommRing A] [CommRing B]
  [Bialgebra R A] [Algebra R B]

/-- The point derivations `A → B` at the identity: for `A = 𝒪(G)`, the `B`-points of the tangent
space of `G` at the identity. -/
def lie : Submodule B (A →ₗ[R] B) where
  carrier := {v | ∀ a b, v (a * b) =
    algebraMap R B (counit a) * v b + algebraMap R B (counit b) * v a}
  zero_mem' a b := by simp
  add_mem' {v w} hv hw a b := by
    simp only [LinearMap.add_apply, hv a b, hw a b]; ring
  smul_mem' c v hv a b := by
    simp only [LinearMap.smul_apply, smul_eq_mul, hv a b]; ring

variable {R A B}

lemma lie_mul (v : lie R A B) (a b : A) : v.1 (a * b) =
    algebraMap R B (counit a) * v.1 b + algebraMap R B (counit b) * v.1 a := v.2 a b

lemma lie_one (v : lie R A B) : v.1 1 = 0 := by simpa using lie_mul v 1 1

lemma lie_algebraMap (v : lie R A B) (r : R) : v.1 (algebraMap R A r) = 0 := by
  rw [Algebra.algebraMap_eq_smul_one, map_smul, lie_one, smul_zero]

variable (R A) in
/-- The augmentation ideal `𝔪 = ker ε`. -/
def aug : Ideal A := RingHom.ker (Bialgebra.counitAlgHom R A)

lemma mem_aug {a : A} : a ∈ aug R A ↔ counit (R := R) a = 0 := Iff.rfl

variable (R) in
lemma sub_counit_mem_aug (a : A) : a - algebraMap R A (counit a) ∈ aug R A := by
  simp [mem_aug]

/-- `a ↦ [a - ε(a)] ∈ 𝔪/𝔪²`, the universal point derivation. -/
def toCot : A →ₗ[R] (aug R A).Cotangent :=
  ((aug R A).toCotangent.restrictScalars R) ∘ₗ
    LinearMap.codRestrict ((aug R A).restrictScalars R)
      (LinearMap.id - Algebra.linearMap R A ∘ₗ counit) (sub_counit_mem_aug R)

lemma toCot_apply (a : A) :
    toCot (R := R) a = (aug R A).toCotangent ⟨_, sub_counit_mem_aug R a⟩ := rfl

lemma toCot_surjective : Function.Surjective (toCot (R := R) (A := A)) := fun y => by
  obtain ⟨⟨a, ha⟩, rfl⟩ := (aug R A).toCotangent_surjective y
  refine ⟨a, ?_⟩
  rw [toCot_apply]
  congr 2
  simp [mem_aug.mp ha]

lemma toCot_mul (a b : A) : toCot (R := R) (a * b) =
    (counit (R := R) a) • toCot b + (counit (R := R) b) • toCot a := by
  rw [← map_smul, ← map_smul, ← map_add, ← sub_eq_zero, ← map_sub, toCot_apply,
    Ideal.toCotangent_eq_zero, pow_two]
  convert Ideal.mul_mem_mul (sub_counit_mem_aug R a) (sub_counit_mem_aug R b) using 1
  simp only [Algebra.smul_def, map_sub, map_add, Bialgebra.counit_mul,
    Bialgebra.counit_algebraMap, map_mul]
  ring

/-- A linear map that vanishes on the kernel of a surjection factors through it. -/
lemma exists_comp_eq_of_ker_le {R M N P : Type*} [CommRing R] [AddCommGroup M] [AddCommGroup N]
    [AddCommGroup P] [Module R M] [Module R N] [Module R P] (f : M →ₗ[R] N) (g : M →ₗ[R] P)
    (hf : Function.Surjective f) (h : LinearMap.ker f ≤ LinearMap.ker g) :
    ∃ φ : N →ₗ[R] P, φ ∘ₗ f = g := by
  refine ⟨((LinearMap.ker f).liftQ g h) ∘ₗ (f.quotKerEquivOfSurjective hf).symm.toLinearMap,
    LinearMap.ext fun a => ?_⟩
  have h1 : (f.quotKerEquivOfSurjective hf).symm (f a) = Submodule.Quotient.mk a := by
    rw [LinearEquiv.symm_apply_eq]; rfl
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, h1, Submodule.liftQ_apply]

/-- **Point derivations are the linear forms on `𝔪/𝔪²`.** -/
noncomputable def lieEquiv : ((aug R A).Cotangent →ₗ[R] B) ≃ₗ[B] lie R A B := by
  refine LinearEquiv.ofBijective
    { toFun := fun φ => ⟨φ ∘ₗ toCot, fun a b => by
        simp [toCot_mul, Algebra.smul_def]⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } ⟨fun φ ψ h => ?_, fun v => ?_⟩
  · have h' := congrArg Subtype.val h
    ext y
    obtain ⟨a, rfl⟩ := toCot_surjective y
    exact LinearMap.congr_fun h' a
  · have hk : LinearMap.ker (toCot (R := R) (A := A)) ≤ LinearMap.ker v.1 := by
      intro a ha
      rw [LinearMap.mem_ker, toCot_apply, Ideal.toCotangent_eq_zero, pow_two] at ha
      have key : ∀ x ∈ aug R A * aug R A, v.1 x = 0 := fun x hx => by
        induction hx using Submodule.mul_induction_on' with
        | mem_mul_mem x hx y hy => simp [lie_mul, mem_aug.mp hx, mem_aug.mp hy]
        | add x _ y _ hx hy => rw [map_add, hx, hy, add_zero]
      have := key _ ha
      rwa [map_sub, lie_algebraMap, sub_zero] at this
    obtain ⟨φ, hφ⟩ := exists_comp_eq_of_ker_le (toCot (R := R) (A := A)) v.1 toCot_surjective hk
    exact ⟨φ, Subtype.ext hφ⟩

end Lie

section Unramified

variable {R : Type u} {A : Type v} [CommRing R] [CommRing A] [HopfAlgebra R A]

/-- **If `𝔪 = 𝔪²` then `A` is formally unramified over `R`.** -/
theorem formallyUnramified_of_isIdempotentElem (h : IsIdempotentElem (aug R A)) :
    Algebra.FormallyUnramified R A := by
  rw [Algebra.FormallyUnramified.iff_comp_injective]
  intro B _ _ I hI f g hfg
  let F : Pts R A B := f
  let G : Pts R A B := g
  let H : Pts R A B := F⁻¹ * G
  have hq : Pts.map (Ideal.Quotient.mkₐ R I) H = 1 := by
    have : Pts.map (Ideal.Quotient.mkₐ R I) F = Pts.map (Ideal.Quotient.mkₐ R I) G := hfg
    rw [map_mul, map_inv, this, inv_mul_cancel]
  have hmem : ∀ a ∈ aug R A, H.toAlgHom a ∈ I := fun a ha => by
    have h1 : Ideal.Quotient.mk I (H.toAlgHom a) = algebraMap R (B ⧸ I) (counit a) :=
      DFunLike.congr_fun (show (Ideal.Quotient.mkₐ R I).comp H.toAlgHom = oneHom from hq) a
    rwa [mem_aug.mp ha, map_zero, Ideal.Quotient.eq_zero_iff_mem] at h1
  have hzero : ∀ a ∈ aug R A, H.toAlgHom a = 0 := fun a ha => by
    have hle : aug R A ≤ I.comap H.toAlgHom := hmem
    rw [← h.eq, ← pow_two] at ha
    have := Ideal.le_comap_pow H.toAlgHom 2 (Ideal.pow_right_mono hle 2 ha)
    rwa [hI, Ideal.mem_comap, Ideal.mem_bot] at this
  have hH : H = 1 := by
    refine AlgHom.ext (R := R) (A := A) (B := B) fun a => ?_
    have h1 := hzero _ (sub_counit_mem_aug R a)
    rw [map_sub, AlgHom.commutes, sub_eq_zero] at h1
    exact h1
  exact (inv_mul_eq_one (G := Pts R A B)).mp hH

variable (R A)

/-- If `Lie(G) = 0` and `𝔪/𝔪²` is projective, then `𝔪 = 𝔪²`. -/
theorem isIdempotentElem_of_lie_eq_bot [Module.Projective R (aug R A).Cotangent]
    (h : lie R A R = ⊥) : IsIdempotentElem (aug R A) := by
  rw [← Ideal.cotangent_subsingleton_iff]
  refine subsingleton_of_forall_eq 0 fun y => ?_
  refine (Module.forall_dual_apply_eq_zero_iff R y).mp fun φ => ?_
  have h1 : lieEquiv φ = 0 := by
    exact Subtype.ext ((Submodule.mem_bot R).mp (h.le (lieEquiv φ).2))
  rw [(LinearEquiv.map_eq_zero_iff _).mp h1, LinearMap.zero_apply]

/-- **If `Lie(G) = 0` then `𝒪(G)` is a finite module**, for `𝒪(G)` of finite type and free over
`R` with `𝔪/𝔪²` projective. The last two hypotheses hold over every field. -/
theorem finite_of_lie_eq_bot [Algebra.FiniteType R A] [Module.Free R A]
    [Module.Projective R (aug R A).Cotangent] (h : lie R A R = ⊥) : Module.Finite R A :=
  haveI := formallyUnramified_of_isIdempotentElem (isIdempotentElem_of_lie_eq_bot R A h)
  Algebra.FormallyUnramified.finite_of_free R A

/-- A group whose coordinate algebra is not a finite module has a nonzero tangent vector. -/
theorem exists_ne_zero_of_not_finite [Algebra.FiniteType R A] [Module.Free R A]
    [Module.Projective R (aug R A).Cotangent] (h : ¬ Module.Finite R A) :
    ∃ v ∈ lie R A R, v ≠ 0 := by
  by_contra! h'
  exact h (finite_of_lie_eq_bot R A ((Submodule.eq_bot_iff _).mpr h'))

/-- **`dim G ≥ 1` gives `Lie(G) ≠ 0`**, over an artinian ring and in every characteristic. -/
theorem exists_ne_zero_of_one_le_dim [IsArtinianRing R] [Algebra.FiniteType R A] [Module.Free R A]
    [Module.Projective R (aug R A).Cotangent] (h : 1 ≤ ringKrullDim A) :
    ∃ v ∈ lie R A R, v ≠ 0 := by
  refine exists_ne_zero_of_not_finite R A fun hf => ?_
  have : IsArtinianRing A := IsArtinianRing.of_finite R A
  have h0 : ringKrullDim A ≤ 0 := (Ring.krullDimLE_iff (n := 0)).mp inferInstance
  exact absurd (h.trans h0) (by decide)

end Unramified

section Converse

variable (R : Type u) (A : Type v) [CommRing R] [CommRing A] [HopfAlgebra R A]

variable {R A}

/-- The invariant vector field of a tangent vector: `a ↦ Σ a₁ v(a₂)`. -/
noncomputable def invField (v : lie R A R) : A →ₗ[R] A :=
  (TensorProduct.rid R A).toLinearMap ∘ₗ v.1.lTensor A ∘ₗ comul

lemma counit_invField (v : lie R A R) (a : A) : counit (R := R) (invField v a) = v.1 a := by
  have key : ∀ t : A ⊗[R] A, counit (R := R) (TensorProduct.rid R A (v.1.lTensor A t)) =
      v.1 (TensorProduct.lid R A (counit.rTensor A t)) := fun t => by
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y => simp [mul_comm]
  refine (key _).trans ?_
  rw [rTensor_counit_comul, TensorProduct.lid_tmul, one_smul]

lemma invField_mul (v : lie R A R) (a b : A) :
    invField v (a * b) = a * invField v b + b * invField v a := by
  have key : ∀ s t : A ⊗[R] A, TensorProduct.rid R A (v.1.lTensor A (s * t)) =
      TensorProduct.rid R A (counit.lTensor A s) * TensorProduct.rid R A (v.1.lTensor A t) +
      TensorProduct.rid R A (counit.lTensor A t) * TensorProduct.rid R A (v.1.lTensor A s) := by
    intro s t
    induction s with
    | zero => simp
    | add x y hx hy => simp only [add_mul, map_add, hx, hy, mul_add]; ring
    | tmul x y =>
      induction t with
      | zero => simp
      | add z w hz hw => simp only [mul_add, map_add, hz, hw, add_mul]; ring
      | tmul z w =>
        simp only [Algebra.TensorProduct.tmul_mul_tmul, LinearMap.lTensor_tmul,
          TensorProduct.rid_tmul, lie_mul, Algebra.algebraMap_self, RingHom.id_apply, 
          Algebra.smul_def, map_mul, map_add]
        ring
  change TensorProduct.rid R A (v.1.lTensor A (comul (a * b))) = _
  rw [Bialgebra.comul_mul, key, lTensor_counit_comul, lTensor_counit_comul, TensorProduct.rid_tmul,
    TensorProduct.rid_tmul, one_smul, one_smul]
  rfl

/-- Applying the vector field `n` times to `aⁿ b`, with `a ∈ 𝔪`, and evaluating at the identity. -/
lemma counit_iterate_invField (v : lie R A R) {a : A} (ha : a ∈ aug R A) (n : ℕ) (b : A) :
    counit (R := R) ((invField v)^[n] (a ^ n * b)) = n.factorial * v.1 a ^ n * counit (R := R) b := by
  induction n generalizing b with
  | zero => simp
  | succ n ih =>
    have hpow : ∀ m : ℕ, invField v (a ^ m) = m * a ^ (m - 1) * invField v a := fun m => by
      induction m with
      | zero =>
        have := invField_mul v 1 1
        simp only [mul_one, one_mul] at this
        simpa using this
      | succ m hm =>
        rw [pow_succ, invField_mul, hm]
        cases m with
        | zero => simp
        | succ m => simp only [Nat.cast_add, Nat.cast_one, Nat.add_sub_cancel, pow_succ]; ring
    have h1 : invField v (a ^ (n + 1) * b) =
        a ^ n * ((n + 1 : ℕ) * invField v a * b + a * invField v b) := by
      rw [invField_mul, hpow, Nat.add_sub_cancel, pow_succ]; ring
    rw [Function.iterate_succ_apply, h1, ih]
    simp only [map_add, Bialgebra.counit_mul, counit_invField, mem_aug.mp ha, zero_mul, add_zero,
      Bialgebra.counit_natCast, Nat.factorial_succ, Nat.cast_mul, pow_succ]
    ring

/-- The vector field lowers the order of vanishing at the identity by at most one. -/
lemma iterate_invField_mem (v : lie R A R) (n k : ℕ) {x : A} (hx : x ∈ aug R A ^ (n + k)) :
    (invField v)^[n] x ∈ aug R A ^ k := by
  have step : ∀ (j : ℕ) (y : A), y ∈ aug R A ^ (j + 1) → invField v y ∈ aug R A ^ j := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      intro y hy
      rw [pow_succ] at hy
      induction hy using Submodule.mul_induction_on' with
      | mem_mul_mem a ha b hb =>
        rw [invField_mul]
        refine add_mem (Ideal.mul_mem_right _ _ ha) ?_
        rw [pow_succ, mul_comm b]
        exact Ideal.mul_mem_mul (ih a ha) hb
      | add a _ b _ ha hb => rw [map_add]; exact add_mem ha hb
  induction n generalizing x with
  | zero => simpa using hx
  | succ n ih =>
    rw [Function.iterate_succ_apply]
    exact ih (step _ _ (by rwa [show n + k + 1 = n + 1 + k by ring]))

/-- **In characteristic zero a finite group has no tangent vectors**: if the powers of `𝔪` become
stationary, for example if `𝒪(G)` is artinian, then `Lie(G) = 0`. The base is an integral domain
of characteristic zero. -/
theorem lie_eq_bot_of_pow_eq [IsDomain R] [CharZero R] {n : ℕ}
    (hn : aug R A ^ n = aug R A ^ (n + 1)) : lie R A R = ⊥ := by
  refine (Submodule.eq_bot_iff _).mpr fun v hv => LinearMap.ext fun a => ?_
  let V : lie R A R := ⟨v, hv⟩
  have ha := sub_counit_mem_aug R a
  have h1 := counit_iterate_invField V ha n 1
  have h2 : (invField V)^[n] ((a - algebraMap R A (counit a)) ^ n * 1) ∈ aug R A ^ 1 :=
    iterate_invField_mem V n 1 (by rw [mul_one, ← hn]; exact Ideal.pow_mem_pow ha n)
  rw [pow_one, mem_aug] at h2
  rw [h2, Bialgebra.counit_one, mul_one] at h1
  have h3 := (mul_eq_zero.mp h1.symm).resolve_left (Nat.cast_ne_zero.mpr n.factorial_ne_zero)
  have h4 : V.1 (a - algebraMap R A (counit a)) = 0 := by_contra fun h => pow_ne_zero n h h3
  rwa [map_sub, lie_algebraMap, sub_zero] at h4

theorem lie_eq_bot_of_isArtinianRing [IsDomain R] [CharZero R] [IsArtinianRing A] :
    lie R A R = ⊥ := by
  obtain ⟨n, hn⟩ := IsArtinian.monotone_stabilizes
    (⟨fun k => OrderDual.toDual (aug R A ^ k), fun _ _ h => Ideal.pow_le_pow_right h⟩ :
      ℕ →o (Ideal A)ᵒᵈ)
  exact lie_eq_bot_of_pow_eq (hn (n + 1) n.le_succ)

variable (R A) in
/-- **`Lie(G) ≠ 0` exactly when `dim G ≥ 1`**, in characteristic zero. The hypotheses on `R` say
that it is a field of characteristic zero; over a field the freeness hypotheses hold. -/
theorem lie_ne_bot_iff_one_le_dim [IsArtinianRing R] [IsDomain R] [CharZero R]
    [Algebra.FiniteType R A] [Module.Free R A] [Module.Projective R (aug R A).Cotangent] :
    lie R A R ≠ ⊥ ↔ 1 ≤ ringKrullDim A := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · by_contra hd
    have hle : ringKrullDim A ≤ 0 := by
      have key : ∀ d : WithBot ℕ∞, d < 1 → d ≤ 0 := fun d hd => by
        induction d with
        | bot => exact bot_le
        | coe d => exact_mod_cast (ENat.lt_one_iff_eq_zero.mp (by exact_mod_cast hd)).le
      exact key _ (not_le.mp hd)
    have : Ring.KrullDimLE 0 A := (Ring.krullDimLE_iff (n := 0)).mpr hle
    have : IsNoetherianRing A := Algebra.FiniteType.isNoetherianRing R A
    have : IsArtinianRing A := isArtinianRing_iff_krullDimLE_zero.mpr inferInstance
    exact h lie_eq_bot_of_isArtinianRing
  · obtain ⟨v, hv, h0⟩ := exists_ne_zero_of_one_le_dim R A h
    exact fun hb => h0 (by rwa [hb, Submodule.mem_bot] at hv)

end Converse

end HopfPoint
