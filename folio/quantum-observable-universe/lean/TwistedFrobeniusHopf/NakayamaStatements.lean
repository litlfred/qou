import TwistedFrobeniusHopf.FrobeniusSchurExpectationCancellation
import TwistedFrobeniusHopf.HigmanNormMap
import TwistedFrobeniusHopf.NakayamaTwist
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# Twisted Frobenius forms: one theorem for each page

* `nakayama_twist_properties`: a Nakayama twist preserves the form, and its relation to a bar map.
* `frobenius_dual_twisted_bimodule`: the form identifies the algebra with its dual, with the twist on
  the right action.
* `twisted_induction_coinduction`: twisted induction is right adjoint to restriction, naturally, and it is
  isomorphic to ordinary induction.
* `higman_norm_map`: the two Casimir identities, their consequences for the norm map, and their proof for the
  dual bases of a form.
* `conditioned_expectation_scale_free`: conditioned expectations do not see the scale of the form.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.QuantumObservableUniverse

open TensorProduct

namespace Nakayama

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (τ : A →ₗ[R] R) (ν : A ≃ₐ[R] A)
  (hν : ∀ a b : A, τ (a * b) = τ (b * ν a))

include hν in
/-- **Properties of a Nakayama twist.** (1) It preserves the form. (2) If the right radical of the form
is zero, a surjective map that reverses products and acts on the values of the form through a ring
endomorphism `σ` exchanges `ν` and `ν⁻¹`. -/
theorem nakayama_twist_properties : (∀ a, τ (ν a) = τ a) ∧
    ((∀ y : A, (∀ x, τ (x * y) = 0) → y = 0) → ∀ (σ : R →+* R) (dag : A → A), Function.Surjective dag →
      (∀ a b, dag (a * b) = dag b * dag a) → (∀ a, τ (dag a) = σ (τ a)) →
        ∀ a, ν (dag a) = dag (ν.symm a)) :=
  ⟨tau_nu τ ν hν, fun hnd σ dag h1 h2 h3 a => nu_dag τ ν hν σ dag h1 h2 h3 hnd a⟩

theorem tmulLeft_eq_smul {N : Type*} [AddCommGroup N] [Module R N] (a : A) (z : A ⊗[R] N) :
    tmulLeft (R := R) a z = a • z := by
  induction z with
  | zero => rw [map_zero, smul_zero]
  | tmul y n => rw [tmulLeft_tmul, TensorProduct.smul_tmul', smul_eq_mul]
  | add y z hy hz => rw [map_add, smul_add, hy, hz]

variable {ι : Type*} (s : Finset ι) (e f : ι → A) (hl : ∀ a : A, ∑ i ∈ s, τ (a * e i) • f i = a)
  (hr : ∀ a : A, ∑ i ∈ s, τ (f i * a) • e i = a)

include hν hl hr in
/-- **The Frobenius isomorphism.** (1) `a ↦ τ(- a)` is a linear isomorphism onto the dual, with inverse
`φ ↦ ∑ φ(f_i) e_i`. (2) It is a map of bimodules when the right action on `A` is twisted by `ν`. -/
theorem frobenius_dual_twisted_bimodule :
    (∃ E : A ≃ₗ[R] Module.Dual R A, (∀ a x, E a x = τ (x * a)) ∧ ∀ φ, E.symm φ = ∑ i ∈ s, φ (f i) • e i) ∧
    ∀ a b x : A, τ (x * (b * a)) = τ (x * b * a) ∧ τ (x * (a * ν b)) = τ (b * x * a) :=
  ⟨⟨frobDualEquiv τ s e f hl hr, fun _ _ => rfl, fun _ => rfl⟩,
    fun a b x => ⟨congrArg τ (mul_assoc x b a).symm, frobMap_mul_nu τ ν hν a b x⟩⟩

include hν hl hr in
/-- **Twisted induction and coinduction.** `TwistedIndHomSubmodule ν M N` consists of the linear maps
`Φ : M → A ⊗ N` with `Φ (a m) = (ν⁻¹(a) ⊗ 1) Φ m`. (1) `Φ ↦ (τ ⊗ id) ∘ Φ` is a linear bijection onto all
linear maps `M → N`, with inverse `g ↦ (m ↦ ∑ f_i ⊗ g (e_i m))`, and it is natural in `M` and `N`.
(2) For a symmetric form the same formulas identify the `A`-linear maps `M → A ⊗ N` with the linear maps
`M → N`. (3) `y ⊗ n ↦ ν y ⊗ n` is an isomorphism from the twisted action to the ordinary one. -/
theorem twisted_induction_coinduction (M N : Type*) [AddCommGroup M] [Module R M] [Module A M]
    [IsScalarTower R A M] [AddCommGroup N] [Module R N] :
    ((∃ E : TwistedIndHomSubmodule ν M N ≃ₗ[R] (M →ₗ[R] N),
        (∀ Φ m, E Φ m = tauEval τ (Φ.1 m)) ∧ ∀ g m, (E.symm g).1 m = ∑ i ∈ s, f i ⊗ₜ[R] g (e i • m)) ∧
      ∀ {M' N' : Type*} [AddCommGroup M'] [Module R M'] [Module A M'] [IsScalarTower R A M']
        [AddCommGroup N'] [Module R N'] (u : M' →ₗ[A] M) (w : N →ₗ[R] N') (Φ : TwistedIndHomSubmodule ν M N),
        (LinearMap.lTensor A w ∘ₗ Φ.1 ∘ₗ u.restrictScalars R) ∈ TwistedIndHomSubmodule ν M' N' ∧
          ∀ m, tauEval τ (LinearMap.lTensor A w (Φ.1 (u m))) = w (tauEval τ (Φ.1 (u m)))) ∧
    ((∀ a b : A, τ (a * b) = τ (b * a)) →
      Function.Bijective (fun Φ : M →ₗ[A] A ⊗[R] N => (tauEval τ).comp (Φ.restrictScalars R)) ∧
      ∀ g : M →ₗ[R] N, ∃ Φ : M →ₗ[A] A ⊗[R] N, (∀ m, Φ m = ∑ i ∈ s, f i ⊗ₜ[R] g (e i • m)) ∧
        (tauEval τ).comp (Φ.restrictScalars R) = g) ∧
    ∃ T : A ⊗[R] N ≃ₗ[R] A ⊗[R] N, (∀ y n, T (y ⊗ₜ n) = ν y ⊗ₜ n) ∧
      ∀ a z, T (tmulLeft (R := R) (ν.symm a) z) = a • T z := by
  refine ⟨⟨⟨twistedAmbidextrousEquiv τ ν hν s e f hl hr M N, fun _ _ => rfl, fun _ _ => rfl⟩, ?_⟩, ?_, ?_⟩
  · intro M' N' _ _ _ _ _ _ u w Φ
    have h1 : ∀ (a : A) (z : A ⊗[R] N), LinearMap.lTensor A w (tmulLeft (R := R) a z)
        = tmulLeft (R := R) a (LinearMap.lTensor A w z) := fun a z => by
      induction z with
      | zero => simp only [map_zero]
      | tmul y n => simp only [tmulLeft_tmul, LinearMap.lTensor_tmul]
      | add y z hy hz => simp only [map_add, hy, hz]
    refine ⟨fun a m => ?_, fun m => ?_⟩
    · show LinearMap.lTensor A w (Φ.1 (u (a • m))) = _
      rw [u.map_smul, Φ.2, h1]; rfl
    · generalize Φ.1 (u m) = z
      induction z with
      | zero => simp only [map_zero]
      | tmul y n => simp only [LinearMap.lTensor_tmul, tauEval_tmul, map_smul]
      | add y z hy hz => simp only [map_add, hy, hz]
  · intro hs
    let E := ambidextrousEquiv_of_refl τ s e f hs hl hr M N
    have h1 : ∀ Φ : TwistedIndHomSubmodule (AlgEquiv.refl : A ≃ₐ[R] A) M N,
        ∃ Ψ : M →ₗ[A] A ⊗[R] N, ∀ m, Ψ m = Φ.1 m := fun Φ =>
      ⟨{ toFun := Φ.1, map_add' := Φ.1.map_add, map_smul' := fun a m =>
          (Φ.2 a m).trans (tmulLeft_eq_smul a _) }, fun _ => rfl⟩
    have h2 : ∀ g : M →ₗ[R] N, ∃ Φ : M →ₗ[A] A ⊗[R] N, (∀ m, Φ m = ∑ i ∈ s, f i ⊗ₜ[R] g (e i • m)) ∧
        (tauEval τ).comp (Φ.restrictScalars R) = g := fun g => by
      obtain ⟨Ψ, hΨ⟩ := h1 (E.symm g)
      refine ⟨Ψ, fun m => (hΨ m).trans rfl, LinearMap.ext fun m => ?_⟩
      show tauEval τ (Ψ m) = g m
      rw [hΨ]
      exact LinearMap.congr_fun (E.apply_symm_apply g) m
    refine ⟨⟨fun Φ Φ' h => ?_, fun g => (h2 g).imp fun _ h => h.2⟩, h2⟩
    have h3 : ∀ Φ : M →ₗ[A] A ⊗[R] N, Φ.restrictScalars R ∈ TwistedIndHomSubmodule (AlgEquiv.refl : A ≃ₐ[R] A) M N :=
      fun Φ a m => (Φ.map_smul a m).trans (tmulLeft_eq_smul a _).symm
    have h4 := E.injective (a₁ := ⟨_, h3 Φ⟩) (a₂ := ⟨_, h3 Φ'⟩) h
    exact LinearMap.ext fun m => LinearMap.congr_fun (congrArg Subtype.val h4) m
  · refine ⟨TensorProduct.congr ν.toLinearEquiv (LinearEquiv.refl R N), fun y n => rfl, fun a z => ?_⟩
    induction z with
    | zero => simp only [map_zero, smul_zero]
    | tmul y n =>
      rw [tmulLeft_tmul]
      show ν (ν.symm a * y) ⊗ₜ[R] n = a • (ν y ⊗ₜ[R] n)
      rw [map_mul, AlgEquiv.apply_symm_apply, TensorProduct.smul_tmul', smul_eq_mul]
    | add y z hy hz => simp only [map_add, smul_add, hy, hz]

end Nakayama

/-- **The Higman norm map** `N x = ∑ e_i x f_i`. (1) If `∑ a e_i ⊗ f_i = ∑ e_i ⊗ f_i a` for every `a`, its
values are central. (2) If `∑ e_i ⊗ a f_i = ∑ e_i a ⊗ f_i` for every `a`, then `N (x y) = N (y x)`, so `N`
vanishes on commutators and factors through the quotient by their span. (3) For dual bases of a form with a
Nakayama twist `ν` the first condition holds, the second holds with `ν a` on the right, and
`N (x a) = N (ν a x)`. (4) For dual bases of a symmetric form both conditions hold. -/
theorem Higman.higman_norm_map {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {ι : Type*} (s : Finset ι)
    (e f : ι → A) :
    ((∀ a : A, ∑ i ∈ s, (a * e i) ⊗ₜ[R] f i = ∑ i ∈ s, e i ⊗ₜ[R] (f i * a)) →
      ∀ x a, a * Higman.norm s e f x = Higman.norm s e f x * a) ∧
    ((∀ a : A, ∑ i ∈ s, e i ⊗ₜ[R] (a * f i) = ∑ i ∈ s, (e i * a) ⊗ₜ[R] f i) →
      (∀ x y, Higman.norm s e f (x * y) = Higman.norm s e f (y * x)) ∧
      (∀ x y, Higman.norm s e f (x * y - y * x) = 0) ∧
      ∃ N : (A ⧸ Submodule.span R {z : A | ∃ x y, x * y - y * x = z}) →ₗ[R] A,
        ∀ x, N (Submodule.Quotient.mk x) = Higman.norm s e f x) ∧
    ∀ τ : A →ₗ[R] R, (∀ a : A, ∑ i ∈ s, τ (a * e i) • f i = a) → (∀ a : A, ∑ i ∈ s, τ (f i * a) • e i = a) →
      (∀ ν : A → A, (∀ a b : A, τ (a * b) = τ (b * ν a)) →
        (∀ a : A, ∑ i ∈ s, (a * e i) ⊗ₜ[R] f i = ∑ i ∈ s, e i ⊗ₜ[R] (f i * a)) ∧
        (∀ a : A, ∑ i ∈ s, e i ⊗ₜ[R] (a * f i) = ∑ i ∈ s, (e i * ν a) ⊗ₜ[R] f i) ∧
        ∀ x a, Higman.norm s e f (x * a) = Higman.norm s e f (ν a * x)) ∧
      ((∀ a b : A, τ (a * b) = τ (b * a)) →
        (∀ a : A, ∑ i ∈ s, (a * e i) ⊗ₜ[R] f i = ∑ i ∈ s, e i ⊗ₜ[R] (f i * a)) ∧
        ∀ a : A, ∑ i ∈ s, e i ⊗ₜ[R] (a * f i) = ∑ i ∈ s, (e i * a) ⊗ₜ[R] f i) := by
  refine ⟨Higman.norm_central_of_casimir s e f, fun h => ?_, fun τ hl hr => ?_⟩
  · have h1 := Higman.norm_comm_of_casimir (R := R) s e f h
    let L : A →ₗ[R] A := ∑ i ∈ s, LinearMap.mulRight R (f i) ∘ₗ LinearMap.mulLeft R (e i)
    have hL : ∀ x, L x = Higman.norm s e f x := fun x => by
      simp only [L, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.mulLeft_apply,
        LinearMap.mulRight_apply]
      rfl
    have h2 : ∀ x y, Higman.norm s e f (x * y - y * x) = 0 := fun x y => by
      rw [← hL, map_sub, hL, hL, h1, sub_self]
    refine ⟨h1, h2, Submodule.liftQ _ L (Submodule.span_le.2 ?_), fun x => hL x⟩
    rintro _ ⟨x, y, rfl⟩
    exact (hL _).trans (h2 x y)
  · have key : ∀ g g' : A → A, (∀ i j, τ (g (f j) * e i) = τ (f j * g' (e i))) →
        ∑ j ∈ s, e j ⊗ₜ[R] g (f j) = ∑ i ∈ s, g' (e i) ⊗ₜ[R] f i := fun g g' h => by
      calc ∑ j ∈ s, e j ⊗ₜ[R] g (f j)
          = ∑ j ∈ s, ∑ i ∈ s, τ (f j * g' (e i)) • (e j ⊗ₜ[R] f i) := Finset.sum_congr rfl fun j _ => by
            conv_lhs => rw [← hl (g (f j)), TensorProduct.tmul_sum]
            exact Finset.sum_congr rfl fun i _ => by rw [TensorProduct.tmul_smul, h]
        _ = ∑ i ∈ s, g' (e i) ⊗ₜ[R] f i := by
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun i _ => ?_
            conv_rhs => rw [← hr (g' (e i)), TensorProduct.sum_tmul]
            exact Finset.sum_congr rfl fun j _ => by rw [TensorProduct.smul_tmul']
    have h1 : ∀ a : A, ∑ i ∈ s, (a * e i) ⊗ₜ[R] f i = ∑ i ∈ s, e i ⊗ₜ[R] (f i * a) := fun a =>
      (key (· * a) (a * ·) fun i j => by rw [mul_assoc]).symm
    have h2 : ∀ ν : A → A, (∀ a b : A, τ (a * b) = τ (b * ν a)) → ∀ a : A,
        ∑ i ∈ s, e i ⊗ₜ[R] (a * f i) = ∑ i ∈ s, (e i * ν a) ⊗ₜ[R] f i := fun ν hν a =>
      key (a * ·) (· * ν a) fun i j => by rw [mul_assoc, hν, mul_assoc]
    refine ⟨fun ν hν => ⟨h1, h2 ν hν, fun x a => ?_⟩, fun h => ⟨h1, h2 id h⟩⟩
    let T : A ⊗[R] A →ₗ[R] A := TensorProduct.lift
      ((LinearMap.mul R A) ∘ₗ LinearMap.mulRight R x)
    have h3 := congrArg T (h2 ν hν a)
    simp only [map_sum, T, TensorProduct.lift.tmul, LinearMap.comp_apply, LinearMap.mulRight_apply,
      LinearMap.mul_apply'] at h3
    simp only [Higman.norm]
    refine (Finset.sum_congr rfl fun i _ => ?_).trans (h3.trans (Finset.sum_congr rfl fun i _ => ?_))
    · simp only [mul_assoc]
    · simp only [mul_assoc]

end QOU.QuantumObservableUniverse

namespace QOU.AlgebraicSubstrate

/-- **Conditioned expectations do not see the scale of the form.** `framedTrace τ u` is `u τ`, and
`IsStateExpectation τ e x w` says `w τ(e) = τ(e x)`. The five parts are the items of the page. -/
theorem conditioned_expectation_scale_free {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (τ : A →ₗ[R] R) (e x : A) :
    (IsUnit (τ e) → ∃! w, w * τ e = τ (e * x)) ∧
    ((∀ u : R, IsLeftRegular u → ∀ w, w * (u * τ e) = u * τ (e * x) ↔ w * τ e = τ (e * x)) ∧
      ∀ (q : Rˣ) (m : ℤ) (w : R), w * (((q ^ m : Rˣ) : R) * τ e) = ((q ^ m : Rˣ) : R) * τ (e * x) ↔
        w * τ e = τ (e * x)) ∧
    (∀ u : R, u * τ (e * x) * τ e = τ (e * x) * (u * τ e)) ∧
    (IsDomain R → ∀ u : R, u ≠ 1 → τ (e * x) ≠ 0 → u * τ (e * x) ≠ τ (e * x)) ∧
    (e * e = e → ∀ u : R, IsLeftRegular u → 1 * (u * τ e) = u * τ (e * e) ∧
      ∀ w, w * (u * τ e) = u * τ (e * x) ↔ w * τ e = τ (e * x)) :=
  ⟨fun h => existsUnique_isStateExpectation τ h x,
    ⟨fun _ hu w => expectation_framing_invariant τ hu e x w, fun q m w =>
      expectation_qPower_framing_invariant τ q m e x w⟩,
    fun u => framedTrace_cross_invariant τ u e x,
    fun _ _ hu hx => framedTrace_ne_of_ne_one τ hu hx,
    fun he _ hu => stateExpectation_idempotent_normalized_and_invariant τ hu he x⟩

end QOU.AlgebraicSubstrate
