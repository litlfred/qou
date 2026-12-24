import MathlibExt.RigidDual.Omega
import Mathlib.RingTheory.IsTensorProduct
import Mathlib.RingTheory.TensorProduct.Finite

/-!
# The rigid dual commutes with base change

`R → S` is a homomorphism of commutative rings, `A` an `R`-algebra that is finite and projective as a module, and
`π : A → B` exhibits the `S`-algebra `B` as `S ⊗ A`. The dual of `B` over `S` is then `S ⊗ A*`:

* `omegaBaseChange` : the isomorphism `S ⊗ Omega R A ≃ Omega S B`; it takes `s ⊗ f` to the form with value `s f(a)` at
  `π a`;
* `omegaMap_left`, `omegaMap_right` : it respects both actions;
* `omegaMap_rigid` : it carries the rigidifying isomorphism of `Omega R A` to that of `Omega S B`.

`isBaseChange_of_ker` recognises a base change along a surjection. `exists_omega_fibre` is the case of a fibre
`S = R / c`, `B = A / c`, in terms of ring homomorphisms only.
-/

open TensorProduct MulOpposite

noncomputable section

namespace MathlibExt.RigidDual

section Ker

variable {R S M N : Type*} [CommRing R] [CommRing S] [Algebra R S] [AddCommGroup M] [Module R M] [AddCommGroup N]
  [Module R N] [Module S N] [IsScalarTower R S N]

/-- If `R → S` is onto and `c` goes to zero in `S`, then a surjection `M → N` whose kernel is inside `c M` is a base
change along `R → S`. -/
theorem isBaseChange_of_ker (hS : Function.Surjective (algebraMap R S)) {c : R} (hc : algebraMap R S c = 0)
    (f : M →ₗ[R] N) (hf : Function.Surjective f) (hk : ∀ m, f m = 0 → ∃ m', m = c • m') : IsBaseChange S f := by
  have key : ∀ z : S ⊗[R] M, ∃ m : M, z = 1 ⊗ₜ[R] m := fun z => by
    induction z with
    | zero => exact ⟨0, (tmul_zero _ _).symm⟩
    | tmul s m =>
      obtain ⟨r, rfl⟩ := hS s
      exact ⟨r • m, by rw [tmul_smul, smul_tmul', Algebra.smul_def, mul_one]⟩
    | add z z' h h' =>
      obtain ⟨m, rfl⟩ := h
      obtain ⟨m', rfl⟩ := h'
      exact ⟨m + m', (tmul_add _ _ _).symm⟩
  let e : S ⊗[R] M →ₗ[S] N := AlgebraTensorModule.lift (LinearMap.toSpanSingleton S (M →ₗ[R] N) f)
  have he : ∀ m, e (1 ⊗ₜ[R] m) = f m := fun m => by simp [e]
  refine IsBaseChange.of_equiv (LinearEquiv.ofBijective e ⟨?_, fun n => ?_⟩) he
  · rw [injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨m, rfl⟩ := key z
    rw [he] at hz
    obtain ⟨m', rfl⟩ := hk m hz
    rw [tmul_smul, smul_tmul', Algebra.smul_def, hc, zero_mul, zero_tmul]
  · obtain ⟨m, rfl⟩ := hf n
    exact ⟨1 ⊗ₜ m, he m⟩

end Ker

variable {R S A B : Type*} [CommRing R] [CommRing S] [Algebra R S] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
  [Algebra S B] [IsScalarTower R S B] {π : A →ₐ[R] B} (hπ : IsBaseChange S π.toLinearMap)

/-- The form on `B` that a form on `A` gives. -/
def omegaMap (f : Omega R A) : Omega S B :=
  hπ.lift ((Algebra.linearMap R S) ∘ₗ (show A →ₗ[R] R from f))

@[simp] theorem omegaMap_apply (f : Omega R A) (a : A) : omegaMap hπ f (π a) = algebraMap R S (f a) :=
  hπ.lift_eq _ a

include hπ in
/-- A form on `B` is determined by its values on the image of `A`. -/
theorem omega_ext_of_isBaseChange {f g : Omega S B} (h : ∀ a, f (π a) = g (π a)) : f = g :=
  hπ.algHom_ext (show B →ₗ[S] S from f) (show B →ₗ[S] S from g) h

theorem omegaMap_add (f g : Omega R A) : omegaMap hπ (f + g) = omegaMap hπ f + omegaMap hπ g :=
  omega_ext_of_isBaseChange hπ fun a => by simp

theorem omegaMap_smul (r : R) (f : Omega R A) : omegaMap hπ (r • f) = algebraMap R S r • omegaMap hπ f :=
  omega_ext_of_isBaseChange hπ fun a => by simp

/-- The base change of the dual maps to the dual of the base change. -/
def omegaLift : S ⊗[R] Omega R A →ₗ[S] Omega S B :=
  letI : Module R (Omega S B) := Module.compHom _ (algebraMap R S)
  haveI : IsScalarTower R S (Omega S B) := ⟨fun r s f => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  AlgebraTensorModule.lift (LinearMap.toSpanSingleton S _
    { toFun := omegaMap hπ, map_add' := omegaMap_add hπ, map_smul' := omegaMap_smul hπ })

theorem omegaLift_tmul (s : S) (f : Omega R A) : omegaLift hπ (s ⊗ₜ f) = s • omegaMap hπ f := rfl

variable [Module.Finite R A] [Module.Projective R A]

theorem omegaLift_bijective : Function.Bijective (omegaLift hπ) := by
  obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := A)
  let g : Omega S B → S ⊗[R] Omega R A := fun h => ∑ i, h (π (e i)) ⊗ₜ[R] (show Omega R A from e' i)
  have hg : ∀ h h' , g (h + h') = g h + g h' := fun h h' => by
    simp only [g, Omega.add_apply, add_tmul, Finset.sum_add_distrib]
  refine Function.bijective_iff_has_inverse.2 ⟨g, fun z => ?_, fun h => omega_ext_of_isBaseChange hπ fun a => ?_⟩
  · induction z with
    | zero => rw [map_zero]; simp [g]
    | tmul s f =>
      have : ∀ i, (omegaLift hπ (s ⊗ₜ f)) (π (e i)) ⊗ₜ[R] (show Omega R A from e' i) =
          s ⊗ₜ[R] (ev (e i) f • (show Omega R A from e' i)) := fun i => by
        rw [omegaLift_tmul, Omega.smul_apply, omegaMap_apply, mul_comm, ← Algebra.smul_def, tmul_smul, smul_tmul',
          ev_apply]
      simp only [g, this]
      rw [← tmul_sum, omega_dualBasis he]
    | add z z' h h' => rw [map_add, hg, h, h']
  · have hs : ∀ (t : Finset (Fin n)), (omegaLift hπ (∑ i ∈ t, h (π (e i)) ⊗ₜ[R] (show Omega R A from e' i))) (π a) =
        ∑ i ∈ t, h (π (e i)) * algebraMap R S (e' i a) := fun t => by
      induction t using Finset.induction_on with
      | empty => simp
      | insert i t hi ih =>
        rw [Finset.sum_insert hi, Finset.sum_insert hi, map_add, Omega.add_apply, ih, omegaLift_tmul,
          Omega.smul_apply, omegaMap_apply]
    refine (hs _).trans ?_
    conv_rhs => rw [← he a, map_sum, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul, ← algebraMap_smul S, map_smul, smul_eq_mul, mul_comm]

/-- **The dual commutes with base change.** -/
def omegaBaseChange : S ⊗[R] Omega R A ≃ₗ[S] Omega S B := LinearEquiv.ofBijective _ (omegaLift_bijective hπ)

theorem omegaBaseChange_tmul (s : S) (f : Omega R A) (a : A) :
    omegaBaseChange hπ (s ⊗ₜ f) (π a) = s * algebraMap R S (f a) :=
  congrArg (s * ·) (omegaMap_apply hπ f a)

theorem omegaBaseChange_one (f : Omega R A) : omegaBaseChange hπ (1 ⊗ₜ f) = omegaMap hπ f :=
  one_smul S (omegaMap hπ f)

omit [Module.Finite R A] [Module.Projective R A] in
theorem omegaMap_left (x : A) (f : Omega R A) : omegaMap hπ (x • f) = π x • omegaMap hπ f :=
  omega_ext_of_isBaseChange hπ fun a => by
    rw [omegaMap_apply, Omega.left_apply, Omega.left_apply, ← map_mul, omegaMap_apply]

omit [Module.Finite R A] [Module.Projective R A] in
theorem omegaMap_right (y : A) (f : Omega R A) : omegaMap hπ (op y • f) = op (π y) • omegaMap hπ f :=
  omega_ext_of_isBaseChange hπ fun a => by
    rw [omegaMap_apply, Omega.right_apply, Omega.right_apply, ← map_mul, omegaMap_apply]

/-- The map on tensor squares. -/
def omegaMapSq : Omega R A ⊗[R] Omega R A →+ Omega S B ⊗[S] Omega S B :=
  TensorProduct.liftAddHom
    { toFun := fun f =>
        { toFun := fun g => omegaMap hπ f ⊗ₜ omegaMap hπ g
          map_zero' := by
            rw [show omegaMap hπ 0 = 0 from omega_ext_of_isBaseChange hπ fun a => by simp, tmul_zero]
          map_add' := fun g g' => by rw [omegaMap_add, tmul_add] }
      map_zero' := by
        ext g
        exact (congrArg (· ⊗ₜ omegaMap hπ g)
          (show omegaMap hπ 0 = 0 from omega_ext_of_isBaseChange hπ fun a => by simp)).trans (zero_tmul _ _)
      map_add' := fun f f' => by
        ext g
        exact (congrArg (· ⊗ₜ omegaMap hπ g) (omegaMap_add hπ f f')).trans (add_tmul _ _ _) }
    fun r f g => by
      change omegaMap hπ (r • f) ⊗ₜ omegaMap hπ g = omegaMap hπ f ⊗ₜ omegaMap hπ (r • g)
      rw [omegaMap_smul, omegaMap_smul, smul_tmul]

omit [Module.Finite R A] [Module.Projective R A] in
theorem omegaMapSq_tmul (f g : Omega R A) : omegaMapSq hπ (f ⊗ₜ g) = omegaMap hπ f ⊗ₜ omegaMap hπ g := rfl

omit [Module.Finite R A] [Module.Projective R A] in
theorem evl_omegaMapSq (a : A) (z : Omega R A ⊗[R] Omega R A) :
    evl (ev (π a)) (omegaMapSq hπ z) = omegaMap hπ (evl (ev a) z) := by
  induction z with
  | zero => rw [map_zero, map_zero, map_zero]; exact (omega_ext_of_isBaseChange hπ fun a => by simp).symm
  | tmul f g => rw [omegaMapSq_tmul, evl_tmul, evl_tmul, ev_apply, ev_apply, omegaMap_apply, omegaMap_smul]
  | add z z' h h' => rw [map_add, map_add, map_add, omegaMap_add, h, h']

include hπ in
omit [Module.Projective R A] in
theorem finite_of_isBaseChange : Module.Finite S B := Module.Finite.equiv hπ.equiv

include hπ in
omit [Module.Finite R A] in
theorem projective_of_isBaseChange : Module.Projective S B := Module.Projective.of_equiv hπ.equiv

/-- **The rigidifying isomorphisms correspond.** `r` and `r'` are the rigidifying isomorphisms of the two duals,
given by `f ↦ ((a, b) ↦ f (a b))`. -/
theorem omegaMap_rigid (r : Rigid R A (Omega R A)) (hr : ∀ (a : A) (f : Omega R A), evl (ev a) (r.ρ f) = op a • f)
    (r' : Rigid S B (Omega S B)) (hr' : ∀ (b : B) (f : Omega S B), evl (ev b) (r'.ρ f) = op b • f)
    (f : Omega R A) : omegaMapSq hπ (r.ρ f) = r'.ρ (omegaMap hπ f) := by
  haveI := finite_of_isBaseChange hπ
  haveI := projective_of_isBaseChange hπ
  let F : Omega S B ⊗[S] Omega S B → B →ₗ[S] Omega S B := fun z =>
    { toFun := fun b => evl (ev b) z
      map_add' := fun b b' => by
        induction z with
        | zero => simp
        | tmul f g => rw [evl_tmul, evl_tmul, evl_tmul, ev_apply, ev_apply, ev_apply, map_add, add_smul]
        | add z z' h h' => rw [map_add, map_add, map_add, h, h']; abel
      map_smul' := fun s b => by
        induction z with
        | zero => simp
        | tmul f g => rw [evl_tmul, evl_tmul, ev_apply, ev_apply, map_smul, RingHom.id_apply, smul_assoc]
        | add z z' h h' => rw [map_add, map_add, h, h', RingHom.id_apply, smul_add] }
  have : F (omegaMapSq hπ (r.ρ f)) = F (r'.ρ (omegaMap hπ f)) := hπ.algHom_ext _ _ fun a => by
    change evl (ev (π a)) _ = evl (ev (π a)) _
    rw [evl_omegaMapSq, hr, hr', omegaMap_right]
  exact ext_ev fun b => LinearMap.congr_fun this b

/-- **The dual on a fibre.** `σ : R → S` is a surjection of commutative rings with kernel `c R`, and `π : A → B` a
surjection over `σ` whose kernel is `c A`. Then `B` is finite and projective over `S`, and restriction of forms
`β : Omega R A → Omega S B` is onto with kernel `c (Omega R A)`. It respects both actions, and its square carries the
rigidifying isomorphism to the rigidifying isomorphism. -/
theorem exists_omega_fibre {R S A B : Type*} [CommRing R] [CommRing S] [Ring A] [Algebra R A] [Ring B] [Algebra S B]
    [Module.Finite R A] [Module.Projective R A] (σ : R →+* S) (π : A →+* B) (hσ : Function.Surjective σ)
    (hπ : Function.Surjective π) (h : ∀ r, π (algebraMap R A r) = algebraMap S B (σ r)) {c : R} (hσc : σ c = 0)
    (hσk : ∀ r, σ r = 0 → ∃ r', r = c * r') (hk : ∀ a, π a = 0 → ∃ a', a = c • a') :
    Module.Finite S B ∧ Module.Projective S B ∧ ∃ β : Omega R A →+ Omega S B,
      (∀ f a, β f (π a) = σ (f a)) ∧ Function.Surjective β ∧ (∀ f, β f = 0 ↔ ∃ g, f = c • g) ∧
      (∀ (x : A) f, β (x • f) = π x • β f) ∧ (∀ (y : A) f, β (op y • f) = op (π y) • β f) ∧
      ∃ β₂ : Omega R A ⊗[R] Omega R A →+ Omega S B ⊗[S] Omega S B, (∀ f g, β₂ (f ⊗ₜ g) = β f ⊗ₜ β g) ∧
        ∀ (r : Rigid R A (Omega R A)) (_ : ∀ (a : A) (f : Omega R A), evl (ev a) (r.ρ f) = op a • f)
          (r' : Rigid S B (Omega S B)) (_ : ∀ (b : B) (f : Omega S B), evl (ev b) (r'.ρ f) = op b • f) f,
          β₂ (r.ρ f) = r'.ρ (β f) := by
  letI : Algebra R S := σ.toAlgebra
  letI : Algebra R B := Algebra.compHom B σ
  haveI : IsScalarTower R S B := ⟨fun r s b => by
    change (σ r * s) • b = σ r • s • b
    rw [mul_smul]⟩
  let p : A →ₐ[R] B := { π with commutes' := h }
  have hp : IsBaseChange S p.toLinearMap := isBaseChange_of_ker hσ hσc _ hπ hk
  refine ⟨finite_of_isBaseChange hp, projective_of_isBaseChange hp,
    AddMonoidHom.mk' (omegaMap hp) (omegaMap_add hp), omegaMap_apply hp, fun g => ?_, fun f => ⟨fun hf => ?_, ?_⟩,
    omegaMap_left hp, omegaMap_right hp, omegaMapSq hp, omegaMapSq_tmul hp,
    fun r hr r' hr' f => omegaMap_rigid hp r hr r' hr' f⟩
  · obtain ⟨z, rfl⟩ := (omegaBaseChange hp).surjective g
    induction z with
    | zero => exact ⟨0, by rw [map_zero, map_zero]⟩
    | tmul s f =>
      obtain ⟨r, rfl⟩ := hσ s
      exact ⟨r • f, omegaMap_smul hp r f⟩
    | add z z' h h' =>
      obtain ⟨f, hf⟩ := h
      obtain ⟨f', hf'⟩ := h'
      exact ⟨f + f', by rw [map_add, map_add, hf, hf']⟩
  · obtain ⟨n, e, e', he⟩ := exists_dualBasis (R := R) (M := A)
    have : ∀ a, ∃ r', f a = c * r' := fun a => hσk _ <| by
      rw [show σ (f a) = omegaMap hp f (p a) from (omegaMap_apply hp f a).symm,
        show omegaMap hp f = 0 from hf, Omega.zero_apply]
    choose g hg using this
    refine ⟨∑ i, g (e i) • (show Omega R A from e' i), ?_⟩
    rw [Finset.smul_sum]
    conv_lhs => rw [← omega_dualBasis he f]
    exact Finset.sum_congr rfl fun i _ => by rw [ev_apply, hg, mul_smul]
  · rintro ⟨g, rfl⟩
    refine (omegaMap_smul hp c g).trans ?_
    rw [show algebraMap R S c = 0 from hσc, zero_smul]

end MathlibExt.RigidDual
