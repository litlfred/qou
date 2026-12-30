import BraidKnotOctonion.SL2TangentForms
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Projection
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Module.Basic

/-!
# Descent on the tangent group of `SL₂`: every item

`A = O R` is the coordinate algebra of `SL₂` over a commutative ring `R`, and `T(A)` its tangent algebra. For `R = ℂ` these
are the coordinate algebras of `SU(2)` and of its tangent group, and `R³` is the complexified Lie algebra of trace-zero
arrays. `Dv X Y` is the left-invariant derivation of `T(A)` attached to `(X, Y)`, `L X` the one of `A`.

* `descent_every_item`: the derivations, their bracket, the descent map `φ ↦ r φ ℓ`, the descent projection, equivariance.
* `eigenspaces_every_item`: the splitting, the ideal, the two copies of the spin-one representation, the torus.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2Coordinate

open MathlibExt.TangentDerivations TangentAlgebra

section General

variable {R : Type*} [CommRing R]

local notation "T" => TangentAlgebra R (O R)

/-- Conjugation by `g` on `T(A)`. -/
noncomputable def conjT (g : SL2 R) : TangentAlgebra R (O R) →ₐ[R] TangentAlgebra R (O R) := mapT (conj g).toAlgHom

theorem conjT_inv (g : SL2 R) (z : T) : conjT g (conjT g⁻¹ z) = z := by
  have h : (conjT g).comp (conjT g⁻¹) = AlgHom.id R _ := TangentAlgebra.hom_ext
    (fun a => by simp only [conjT, AlgHom.comp_apply, AlgHom.id_apply, mapT_incl]
                 exact congrArg (incl R) (DFunLike.congr_fun (conjHom_inv g) a))
    (fun a => by simp only [conjT, AlgHom.comp_apply, AlgHom.id_apply, mapT_diff]
                 exact congrArg (diff R) (DFunLike.congr_fun (conjHom_inv g) a))
  exact DFunLike.congr_fun h z

theorem Dv_conj (g : SL2 R) (X Y : Fin 3 → R) (z : T) : Dv (Ad g X) (Ad g Y) (conjT g z) = conjT g (Dv X Y z) :=
  D_conj (conj g) (L X) (L Y) (L (Ad g X)) (L (Ad g Y)) (L_conj g X) (L_conj g Y) z

theorem L_zero : L (0 : Fin 3 → R) = 0 := der_ext fun i => by
  rw [L_x, Derivation.zero_apply]
  fin_cases i <;> simp [act]

theorem Dv_incl (X Y : Fin 3 → R) (a : O R) : Dv X Y (incl R a) = incl R (L X a) := D_incl _ _ a

theorem tauHat_Dv (X Y : Fin 3 → R) (z : T) : tauHat (Dv X Y).toLinearMap z = incl R (L X (retr R z)) := by
  change incl R (descent (Dv X Y).toLinearMap (retr R z)) = _
  rw [Dv, descent_D]; rfl

theorem retr_om (i : Fin 3) : retr R (om i : T) = 0 := by
  fin_cases i <;> simp [om, dx]

theorem retr_Dv_zero (X : Fin 3 → R) (z : T) : retr R (Dv X 0 z) = L X (retr R z) :=
  LinearMap.congr_fun (MathlibExt.TangentDerivations.along_ext (retr R) ((retr R).toLinearMap ∘ₗ (Dv X 0).toLinearMap)
    ((L X).toLinearMap ∘ₗ (retr R).toLinearMap)
    (fun a b => by
      change retr R (Dv X 0 (a * b)) = _
      rw [Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul]; rfl)
    (fun a b => by
      change L X (retr R (a * b)) = _
      rw [map_mul, Derivation.leibniz]; rfl)
    (fun a => by
      change retr R (Dv X 0 (incl R a)) = L X (retr R (incl R a))
      rw [Dv_incl, retr_incl, retr_incl])
    (fun a => by
      change retr R (Dv X 0 (diff R a)) = L X (retr R (diff R a))
      rw [Dv, D_diff, L_zero]; simp)) z

theorem retr_Dv_om (X Y : Fin 3 → R) (i : Fin 3) : retr R (Dv X Y (om i)) = algebraMap R (O R) (Y i) := by
  rw [Dv_om, map_sub, AlgHom.commutes]
  fin_cases i <;> simp [br, retr_om]

/-- `Dv X Y` maps the forms into the ideal that they generate only for `Y = 0`. -/
theorem block_diagonal_iff (X Y : Fin 3 → R) : (∀ z : T, retr R z = 0 → retr R (Dv X Y z) = 0) ↔ Y = 0 := by
  constructor
  · intro h
    funext i
    have h1 := congrArg (counit (R := R)) ((retr_Dv_om X Y i).symm.trans (h _ (retr_om i)))
    rwa [Bialgebra.counit_algebraMap, map_zero] at h1
  · rintro rfl z hz
    rw [retr_Dv_zero, hz, map_zero]

/-- The space of all endomorphisms of `T(A)` is not finite. -/
theorem not_finite_end [Nontrivial R] : ¬Module.Finite R (TangentAlgebra R (O R) →ₗ[R] TangentAlgebra R (O R)) := fun _ => by
  let P : O R →ₐ[R] Polynomial R := lift ![1, 0, 0, 1] (by simp)
  let F : TangentAlgebra R (O R) →ₐ[R] Polynomial R := TangentAlgebra.lift P (along P ![Polynomial.X, 0, 0]) (along_mul _ _)
  have hF : F (om 0) = Polynomial.X := by simp [om, y, dx, F, P, act]
  let E : (TangentAlgebra R (O R) →ₗ[R] TangentAlgebra R (O R)) →ₗ[R] Polynomial R := F.toLinearMap ∘ₗ LinearMap.applyₗ 1
  have hE : Function.Surjective E := fun p => by
    refine ⟨LinearMap.mulLeft R (Polynomial.aeval (om 0) p), ?_⟩
    change F (Polynomial.aeval (om 0) p * 1) = p
    rw [mul_one, ← Polynomial.aeval_algHom_apply, hF, Polynomial.aeval_X_left_apply]
  exact Polynomial.not_finite (Module.Finite.of_surjective E hE)

/-- **Descent, every item.** -/
theorem descent_every_item (R : Type*) [CommRing R] :
    -- the left-invariant derivations of `A` and of `T(A)`
    ((∀ E : Derivation R (O R) (O R), LeftInvariant (R := R) E.toLinearMap ↔ ∃! X, E = L X) ∧
      (∀ E : Derivation R (TangentAlgebra R (O R)) (TangentAlgebra R (O R)),
        LeftInvariant (R := R) E.toLinearMap ↔ ∃! p : (Fin 3 → R) × (Fin 3 → R), E = Dv p.1 p.2)) ∧
    -- both are parametrised linearly, with the bracket of `sl₂ ⋉ sl₂`
    (∀ (c : R) (X Y X' Y' : Fin 3 → R), L (c • X + X') = c • L X + L X' ∧ ⁅L X, L X'⁆ = L (br X X') ∧
      Dv (c • X + X') (c • Y + Y') = c • Dv X Y + Dv X' Y' ∧ ⁅Dv X Y, Dv X' Y'⁆ = Dv (br X X') (br X Y' - br X' Y)) ∧
    -- the values on the base and on the forms
    (∀ (X Y : Fin 3 → R), (∀ a, Dv X Y (incl R a) = incl R (L X a)) ∧
      ∀ i, Dv X Y (om i) = algebraMap R _ (Y i) - br (fun j => algebraMap R _ (X j)) om i) ∧
    -- the restriction
    ((∀ a : O R, retr R (incl R a) = a) ∧ ∀ i, retr R (om i : TangentAlgebra R (O R)) = 0) ∧
    -- descent on the derivations, and the descent projection
    (∀ (X Y : Fin 3 → R), descent (Dv X Y).toLinearMap = (L X).toLinearMap ∧
      tauHat (Dv X Y).toLinearMap = (incl R).toLinearMap ∘ₗ (L X).toLinearMap ∘ₗ (retr R).toLinearMap ∧
      tauHat (Dv X 0).toLinearMap = tauHat (Dv X Y).toLinearMap ∧
      descent (tauHat (Dv X Y).toLinearMap) = (L X).toLinearMap ∧
      (tauHat (Dv X Y).toLinearMap = 0 ↔ X = 0) ∧
      (∀ (i : Fin 3) (z : TangentAlgebra R (O R)), tauHat (Dv X Y).toLinearMap (om i * z) = 0) ∧
      ((∃ E : Derivation R (TangentAlgebra R (O R)) (TangentAlgebra R (O R)), E.toLinearMap = tauHat (Dv X Y).toLinearMap) ↔
        X = 0)) ∧
    (∀ φ : TangentAlgebra R (O R) →ₗ[R] TangentAlgebra R (O R), tauHat (tauHat φ) = tauHat φ) ∧
    -- only the `Dv X 0` respect the ideal of the forms; the space of all endomorphisms is not finite
    (∀ X Y : Fin 3 → R, (∀ z : TangentAlgebra R (O R), retr R z = 0 → retr R (Dv X Y z) = 0) ↔ Y = 0) ∧
    (Nontrivial R → ¬Module.Finite R (TangentAlgebra R (O R) →ₗ[R] TangentAlgebra R (O R))) ∧
    -- composites
    (∀ X Y X' Y' : Fin 3 → R,
      descent ((Dv X Y).toLinearMap ∘ₗ (Dv X' Y').toLinearMap) = (L X).toLinearMap ∘ₗ (L X').toLinearMap ∧
      descent (⁅Dv X Y, Dv X' Y'⁆ : Derivation R (TangentAlgebra R (O R)) (TangentAlgebra R (O R))).toLinearMap =
        (⁅L X, L X'⁆ : Derivation R (O R) (O R)).toLinearMap) ∧
    -- equivariance
    (∀ g : SL2 R, (∀ a, conjT g (incl R a) = incl R (conj g a)) ∧ (∀ z, retr R (conjT g z) = conj g (retr R z)) ∧
      (∀ z, conjT g (conjT g⁻¹ z) = z) ∧
      (∀ φ : TangentAlgebra R (O R) →ₗ[R] TangentAlgebra R (O R),
        descent ((conjT g).toLinearMap ∘ₗ φ ∘ₗ (conjT g⁻¹).toLinearMap) =
          (conjHom g).toLinearMap ∘ₗ descent φ ∘ₗ (conjHom g⁻¹).toLinearMap) ∧
      ∀ (X Y : Fin 3 → R) z, conjT g (Dv X Y (conjT g⁻¹ z)) = Dv (Ad g X) (Ad g Y) z) := by
  have key : ∀ X Y : Fin 3 → R, tauHat (Dv X Y).toLinearMap = 0 ↔ X = 0 := fun X Y => by
    constructor
    · intro h
      refine L_injective (Eq.trans (Derivation.ext fun a => ?_) L_zero.symm)
      have h1 := LinearMap.congr_fun h (incl R a)
      rw [tauHat_Dv, retr_incl, LinearMap.zero_apply] at h1
      exact incl_injective (R := R) (h1.trans (map_zero _).symm)
    · rintro rfl
      exact LinearMap.ext fun z => by rw [tauHat_Dv, L_zero]; simp
  refine ⟨⟨fun E => ⟨fun h => ?_, ?_⟩, fun E => ⟨fun h => ?_, ?_⟩⟩,
    fun c X Y X' Y' => ⟨L_add_smul c X X', L_bracket X X', Dv_add_smul c X Y X' Y', Dv_bracket X Y X' Y'⟩,
    fun X Y => ⟨Dv_incl X Y, Dv_om X Y⟩, ⟨retr_incl R, retr_om⟩, fun X Y => ⟨descent_D _ _, ?_, ?_, ?_, key X Y, ?_, ?_⟩, tauHat_idem,
    block_diagonal_iff, fun _ => not_finite_end,
    fun X Y X' Y' => ⟨?_, ?_⟩, fun g => ⟨?_, ?_, conjT_inv g, fun φ => ?_, fun X Y z => ?_⟩⟩
  · obtain ⟨X, rfl⟩ := exists_eq_L E h
    exact ⟨X, rfl, fun X' h' => (L_injective h').symm⟩
  · rintro ⟨X, rfl, -⟩; exact L_leftInvariant X
  · obtain ⟨X, Y, rfl⟩ := exists_eq_Dv E h
    exact ⟨(X, Y), rfl, fun p h' => (Prod.ext (Dv_injective h').1 (Dv_injective h').2).symm⟩
  · rintro ⟨p, rfl, -⟩; exact Dv_leftInvariant _ _
  · exact LinearMap.ext fun z => tauHat_Dv X Y z
  · exact LinearMap.ext fun z => by rw [tauHat_Dv, tauHat_Dv]
  · refine LinearMap.ext fun a => ?_
    rw [descent_apply, tauHat_Dv, retr_incl, retr_incl]; rfl
  · intro i z
    rw [tauHat_Dv, map_mul, retr_om, zero_mul, map_zero, map_zero]
  · constructor
    · rintro ⟨E, hE⟩
      have hE' : ∀ z, E z = incl R (L X (retr R z)) := fun z => (LinearMap.congr_fun hE z).trans (tauHat_Dv X Y z)
      refine L_injective (Eq.trans (Derivation.ext fun a => ?_) L_zero.symm)
      have h1 := E.leibniz (om 0) (incl R a)
      rw [hE', hE', hE', map_mul, retr_om, zero_mul, map_zero, map_zero, smul_zero, add_zero, retr_incl, smul_eq_mul] at h1
      have h2 := congrArg toPoly h1
      rw [map_zero, map_mul, toPoly_om, toPoly_incl, mul_comm] at h2
      have h3 := congrArg (fun p : MvPolynomial (Fin 3) (O R) => p.coeff (Finsupp.single 0 1)) h2
      simpa using h3.symm
    · intro h
      exact ⟨0, ((key X Y).2 h).symm⟩
  · refine (descent_comp (L X') (L Y') _).trans ?_
    rw [Dv, descent_D]
  · rw [Dv_bracket, Dv, descent_D, L_bracket]
  · intro a; exact mapT_incl _ a
  · intro z; exact retr_mapT _ z
  · refine LinearMap.ext fun a => ?_
    change retr R (conjT g (φ (conjT g⁻¹ (incl R a)))) = conjHom g (retr R (φ (incl R (conjHom g⁻¹ a))))
    rw [conjT, retr_mapT, conjT, mapT_incl]; rfl
  · rw [← Dv_conj, conjT_inv]

/-! ### The splitting -/

/-- The projection to the first factor on the image of an injective linear map from `V × V`. -/
theorem split_range {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (f : ((Fin 3 → R) × (Fin 3 → R)) →ₗ[R] M)
    (hf : Function.Injective f) : ∃ p : LinearMap.range f →ₗ[R] LinearMap.range f,
      (∀ X Y, (p ⟨f (X, Y), (X, Y), rfl⟩).1 = f (X, 0)) ∧ p ∘ₗ p = p ∧ IsCompl (LinearMap.range p) (LinearMap.ker p) ∧
      (∀ X Y, (⟨f (X, Y), (X, Y), rfl⟩ ∈ LinearMap.range p ↔ Y = 0) ∧ (⟨f (X, Y), (X, Y), rfl⟩ ∈ LinearMap.ker p ↔ X = 0)) ∧
      (Nontrivial R → Module.finrank R (LinearMap.range f) = 6 ∧ Module.finrank R (LinearMap.range p) = 3 ∧
        Module.finrank R (LinearMap.ker p) = 3) := by
  let q : ((Fin 3 → R) × (Fin 3 → R)) ≃ₗ[R] LinearMap.range f := LinearEquiv.ofInjective f hf
  have hq : ∀ X Y, (⟨f (X, Y), (X, Y), rfl⟩ : LinearMap.range f) = q (X, Y) := fun X Y => rfl
  let p : LinearMap.range f →ₗ[R] LinearMap.range f :=
    q.toLinearMap ∘ₗ LinearMap.inl R _ _ ∘ₗ LinearMap.fst R _ _ ∘ₗ q.symm.toLinearMap
  have hp : ∀ X Y, p (q (X, Y)) = q (X, 0) := fun X Y => by simp [p]
  have hk : ∀ X Y, q (X, Y) ∈ LinearMap.ker p ↔ X = 0 := fun X Y => by
    rw [LinearMap.mem_ker, hp, LinearEquiv.map_eq_zero_iff, Prod.mk_eq_zero]; simp
  have hr : ∀ X Y, q (X, Y) ∈ LinearMap.range p ↔ Y = 0 := fun X Y => by
    constructor
    · rintro ⟨E, h⟩
      obtain ⟨⟨X', Y'⟩, rfl⟩ := q.surjective E
      rw [hp] at h
      exact (Prod.ext_iff.1 (q.injective h)).2.symm
    · rintro rfl; exact ⟨q (X, 0), hp X 0⟩
  have hpp : p ∘ₗ p = p := LinearMap.ext fun E => by
    obtain ⟨⟨X, Y⟩, rfl⟩ := q.surjective E
    rw [LinearMap.comp_apply, hp, hp]
  refine ⟨p, fun X Y => by rw [hq, hp]; rfl, hpp, (LinearMap.IsIdempotentElem.isCompl hpp), fun X Y => ⟨hr X Y, hk X Y⟩,
    fun _ => ⟨?_, ?_, ?_⟩⟩
  · rw [← q.finrank_eq]; simp
  · have h : LinearMap.range p = LinearMap.range (q.toLinearMap ∘ₗ LinearMap.inl R _ _) := by
      ext E; obtain ⟨⟨X, Y⟩, rfl⟩ := q.surjective E
      rw [hr]
      exact ⟨fun h => ⟨X, by rw [h]; rfl⟩, fun ⟨X', h⟩ => (Prod.ext_iff.1 (q.injective h)).2.symm⟩
    have hi : Function.Injective (q.toLinearMap ∘ₗ LinearMap.inl R (Fin 3 → R) (Fin 3 → R)) :=
      q.injective.comp LinearMap.inl_injective
    rw [h, LinearMap.finrank_range_of_inj hi]; simp
  · have h : LinearMap.ker p = LinearMap.range (q.toLinearMap ∘ₗ LinearMap.inr R _ _) := by
      ext E; obtain ⟨⟨X, Y⟩, rfl⟩ := q.surjective E
      rw [hk]
      exact ⟨fun h => ⟨Y, by rw [h]; rfl⟩, fun ⟨X', h⟩ => (Prod.ext_iff.1 (q.injective h)).1.symm⟩
    have hi : Function.Injective (q.toLinearMap ∘ₗ LinearMap.inr R (Fin 3 → R) (Fin 3 → R)) :=
      q.injective.comp LinearMap.inr_injective
    rw [h, LinearMap.finrank_range_of_inj hi]; simp

theorem Dv_zero : Dv (0 : Fin 3 → R) 0 = 0 :=
  MathlibExt.TangentDerivations.der_ext (fun a => by rw [Dv, D_incl, L_zero]; simp) (fun a => by rw [Dv, D_diff, L_zero]; simp)

/-- `Dv`, as a linear map. -/
noncomputable def DvL : ((Fin 3 → R) × (Fin 3 → R)) →ₗ[R] Derivation R (TangentAlgebra R (O R)) (TangentAlgebra R (O R)) where
  toFun p := Dv p.1 p.2
  map_add' p q := by
    have h := Dv_add_smul (1 : R) p.1 p.2 q.1 q.2
    rw [one_smul, one_smul, one_smul] at h
    exact h
  map_smul' c p := by
    have h := Dv_add_smul c p.1 p.2 0 0
    rw [Dv_zero, add_zero, add_zero, add_zero] at h
    exact h

theorem DvL_injective : Function.Injective (DvL (R := R)) := fun _ _ h => Prod.ext (Dv_injective h).1 (Dv_injective h).2

/-- The torus element `diag(u, u⁻¹)`. -/
def tor (u : Rˣ) : SL2 R := ⟨u, 0, 0, ↑u⁻¹, by simp⟩

theorem Ad_tor (u : Rˣ) (v : Fin 3 → R) : Ad (tor u) v = ![v 0, (u : R) ^ 2 * v 1, (↑u⁻¹ : R) ^ 2 * v 2] := by
  ext i; fin_cases i <;> simp [Ad, tor]

/-- The quadratic form of a trace-zero array, as an element of `V(2)`. -/
def quad : (Fin 3 → R) ≃ₗ[R] (Fin (2 + 1) → R) where
  toFun v := ![-v 1, v 0, v 2]
  invFun c := ![c 1, -c 0, c 2]
  map_add' v w := by ext i; fin_cases i <;> simp; ring
  map_smul' c v := by ext i; fin_cases i <;> simp
  left_inv v := by ext i; fin_cases i <;> simp
  right_inv c := by ext i; fin_cases i <;> simp

end General

/-- The adjoint representation is `V(2)`, the spin-one representation. -/
theorem quad_Ad (g : SL2 ℂ) (v : Fin 3 → ℂ) : quad (Ad g v) = SL2.repV 2 g (quad v) := by
  refine SL2.form_injective 2 ?_
  rw [SL2.form_repV]
  funext z
  rw [SL2.subst_apply, SL2.form_apply, SL2.form_apply]
  simp [Fin.sum_univ_three, quad, Ad, Nat.choose]
  ring

/-- **The splitting of the left-invariant derivations, every item.** -/
theorem eigenspaces_every_item :
    (∀ (R : Type*) [CommRing R],
      -- the left-invariant derivations are the range of an injective linear map, closed under the bracket
      (∀ E, E ∈ LinearMap.range (DvL (R := R)) ↔ LeftInvariant (R := R) E.toLinearMap) ∧
      (∀ X Y : Fin 3 → R, DvL (X, Y) = Dv X Y) ∧ Function.Injective (DvL (R := R)) ∧
      (∀ X Y X' Y' : Fin 3 → R, ⁅Dv X Y, Dv X' Y'⁆ = Dv (br X X') (br X Y' - br X' Y)) ∧
      -- the projection and its two parts
      (∃ p : LinearMap.range (DvL (R := R)) →ₗ[R] LinearMap.range (DvL (R := R)),
        (∀ X Y, (p ⟨DvL (X, Y), (X, Y), rfl⟩).1 = DvL (X, 0)) ∧ p ∘ₗ p = p ∧ IsCompl (LinearMap.range p) (LinearMap.ker p) ∧
        (∀ X Y, (⟨DvL (X, Y), (X, Y), rfl⟩ ∈ LinearMap.range p ↔ Y = 0) ∧
          (⟨DvL (X, Y), (X, Y), rfl⟩ ∈ LinearMap.ker p ↔ X = 0)) ∧
        (Nontrivial R → Module.finrank R (LinearMap.range (DvL (R := R))) = 6 ∧ Module.finrank R (LinearMap.range p) = 3 ∧
          Module.finrank R (LinearMap.ker p) = 3)) ∧
      (∀ X Y : Fin 3 → R, tauHat (Dv X Y).toLinearMap = 0 ↔ X = 0) ∧
      -- the descended part is a subalgebra, isomorphic to the derivations of the base
      (∀ X X', ⁅Dv X 0, Dv X' 0⁆ = Dv (br X X') (0 : Fin 3 → R) ∧ descent (Dv X 0).toLinearMap = (L X).toLinearMap ∧
        ⁅L X, L X'⁆ = L (br X X') ∧ (L X = L X' ↔ X = X')) ∧
      -- the transient part is an abelian ideal, zero on the base and a translation of the fibre
      (∀ X Y Y' : Fin 3 → R, ⁅Dv 0 Y, Dv 0 Y'⁆ = 0 ∧ ⁅Dv X Y', Dv 0 Y⁆ = Dv 0 (br X Y)) ∧
      (∀ (Y : Fin 3 → R), (∀ a, Dv 0 Y (incl R a) = 0) ∧ ∀ i, Dv 0 Y (om i) = algebraMap R _ (Y i)) ∧
      -- the descended part is not an ideal
      (Nontrivial R → ∃ X Y : Fin 3 → R, ∀ X', ⁅Dv X 0, Dv 0 Y⁆ ≠ Dv X' 0) ∧
      -- the adjoint action, and the weights of the torus
      (∀ (g : SL2 R) (X Y : Fin 3 → R) z, conjT g (Dv X Y (conjT g⁻¹ z)) = Dv (Ad g X) (Ad g Y) z) ∧
      ∀ (u : Rˣ) (v : Fin 3 → R), Ad (tor u) v = ![v 0, (u : R) ^ 2 * v 1, (↑u⁻¹ : R) ^ 2 * v 2] ∧
        br ![1, 0, 0] v = ![0, 2 * v 1, -(2 * v 2)]) ∧
    -- each part is the spin-one representation `V(2)` of `SL₂(ℂ)`
    (∀ (g : SL2 ℂ) (v : Fin 3 → ℂ), quad (Ad g v) = SL2.repV 2 g (quad v)) ∧
    -- the average over the circle has a two-dimensional image: it is the map with these two properties
    (∀ E : ((Fin 3 → ℂ) × (Fin 3 → ℂ)) →ₗ[ℂ] ((Fin 3 → ℂ) × (Fin 3 → ℂ)),
      (∀ (u : ℂˣ), (u : ℂ) * star (u : ℂ) = 1 → ∀ X Y, E (Ad (tor u) X, Ad (tor u) Y) = E (X, Y)) →
      (∀ X Y, (∀ u : ℂˣ, (u : ℂ) * star (u : ℂ) = 1 → Ad (tor u) X = X ∧ Ad (tor u) Y = Y) → E (X, Y) = (X, Y)) →
      (∀ X Y, E (X, Y) = (![X 0, 0, 0], ![Y 0, 0, 0])) ∧ Module.finrank ℂ (LinearMap.range E) = 2) ∧
    ∃ E : ((Fin 3 → ℂ) × (Fin 3 → ℂ)) →ₗ[ℂ] ((Fin 3 → ℂ) × (Fin 3 → ℂ)),
      (∀ (u : ℂˣ), (u : ℂ) * star (u : ℂ) = 1 → ∀ X Y, E (Ad (tor u) X, Ad (tor u) Y) = E (X, Y)) ∧
      ∀ X Y, (∀ u : ℂˣ, (u : ℂ) * star (u : ℂ) = 1 → Ad (tor u) X = X ∧ Ad (tor u) Y = Y) → E (X, Y) = (X, Y) := by
  refine ⟨fun R _ => ?_, quad_Ad, fun E h1 h2 => ?_, ?_⟩
  · have b0 : ∀ v : Fin 3 → R, br v 0 = 0 ∧ br 0 v = 0 := fun v => by constructor <;> ext i <;> fin_cases i <;> simp [br]
    have hb : ∀ X Y : Fin 3 → R, ⁅Dv X 0, Dv 0 Y⁆ = Dv 0 (br X Y) := fun X Y => by simp [Dv_bracket, b0]
    have hk : ∀ X Y : Fin 3 → R, tauHat (Dv X Y).toLinearMap = 0 ↔ X = 0 := fun X Y => ((descent_every_item R).2.2.2.2.1 X Y).2.2.2.2.1
    refine ⟨fun E => ⟨?_, fun h => ?_⟩, fun _ _ => rfl, DvL_injective, Dv_bracket, split_range DvL DvL_injective, hk,
      fun X X' => ⟨by simp [Dv_bracket, b0], descent_D _ _, L_bracket X X', L_injective.eq_iff⟩,
      fun X Y Y' => ⟨by rw [Dv_bracket, (b0 _).1, (b0 _).2, (b0 _).2, sub_zero, Dv_zero], by simp [Dv_bracket, b0]⟩,
      fun Y => ⟨fun a => by rw [Dv_incl, L_zero]; simp, fun i => ?_⟩, fun _ => ⟨![0, 1, 0], ![0, 0, 1], fun X' h => ?_⟩,
      ((descent_every_item R).2.2.2.2.2.2.2.2.2 · |>.2.2.2.2), fun u v => ⟨Ad_tor u v, ?_⟩⟩
    · rintro ⟨⟨X, Y⟩, rfl⟩; exact Dv_leftInvariant X Y
    · obtain ⟨X, Y, rfl⟩ := exists_eq_Dv E h; exact ⟨(X, Y), rfl⟩
    · rw [Dv_om]; fin_cases i <;> simp [br]
    · rw [hb] at h
      have h3 := congrFun (Dv_injective h).2 0
      simp [br] at h3
    · ext i; fin_cases i <;> simp [br]
  · have hI : (Complex.I) * star Complex.I = 1 := by simp
    let u : ℂˣ := Units.mk0 Complex.I Complex.I_ne_zero
    have hu : (u : ℂ) * star (u : ℂ) = 1 := hI
    have hA : ∀ v : Fin 3 → ℂ, Ad (tor u) v = ![v 0, -v 1, -v 2] := fun v => by
      rw [Ad_tor]; ext i; fin_cases i <;> simp [u]
    have hfix : ∀ X Y : Fin 3 → ℂ, E (![X 0, 0, 0], ![Y 0, 0, 0]) = (![X 0, 0, 0], ![Y 0, 0, 0]) := fun X Y =>
      h2 _ _ fun w _ => by constructor <;> rw [Ad_tor] <;> ext i <;> fin_cases i <;> simp
    have hE : ∀ X Y, E (X, Y) = (![X 0, 0, 0], ![Y 0, 0, 0]) := fun X Y => by
      have e1 := h1 u hu X Y
      have e2 : (Ad (tor u) X, Ad (tor u) Y) + (X, Y) = (2 : ℂ) • (![X 0, 0, 0], ![Y 0, 0, 0]) := by
        rw [hA, hA, two_smul]; ext i <;> fin_cases i <;> simp <;> first | rfl | exact neg_add_cancel _
      have e3 := congrArg E e2
      rw [map_add, e1, map_smul, hfix, ← two_smul ℂ (E (X, Y))] at e3
      exact smul_right_injective _ (two_ne_zero (α := ℂ)) e3
    refine ⟨hE, ?_⟩
    let f : (Fin 2 → ℂ) →ₗ[ℂ] ((Fin 3 → ℂ) × (Fin 3 → ℂ)) :=
      { toFun := fun c => (![c 0, 0, 0], ![c 1, 0, 0])
        map_add' := fun c d => by ext i <;> fin_cases i <;> simp
        map_smul' := fun r c => by ext i <;> fin_cases i <;> simp }
    have hf : LinearMap.range E = LinearMap.range f := by
      ext p; constructor
      · rintro ⟨⟨X, Y⟩, rfl⟩; exact ⟨![X 0, Y 0], by rw [hE]; rfl⟩
      · rintro ⟨c, rfl⟩; exact ⟨(![c 0, 0, 0], ![c 1, 0, 0]), by rw [hE]; rfl⟩
    rw [hf, LinearMap.finrank_range_of_inj]
    · simp
    · intro c d h
      have h3 := congrFun (Prod.ext_iff.1 h).1 0
      have h4 := congrFun (Prod.ext_iff.1 h).2 0
      ext i; fin_cases i
      · exact h3
      · exact h4
  · refine ⟨{ toFun := fun p => (![p.1 0, 0, 0], ![p.2 0, 0, 0])
              map_add' := fun p r => by ext i <;> fin_cases i <;> simp
              map_smul' := fun r p => by ext i <;> fin_cases i <;> simp }, fun u _ X Y => ?_, fun X Y h => ?_⟩
    · change (![Ad (tor u) X 0, 0, 0], ![Ad (tor u) Y 0, 0, 0]) = (![X 0, 0, 0], ![Y 0, 0, 0])
      rw [Ad_tor, Ad_tor]; rfl
    · have key : ∀ v : Fin 3 → ℂ, Ad (tor (Units.mk0 Complex.I Complex.I_ne_zero)) v = v → ![v 0, 0, 0] = v := fun v hv => by
        rw [Ad_tor] at hv
        have h1 := congrFun hv 1
        have h2 := congrFun hv 2
        simp at h1 h2
        ext i; fin_cases i
        · rfl
        · change (0 : ℂ) = v 1; linear_combination (1 / 2 : ℂ) * h1
        · change (0 : ℂ) = v 2; linear_combination (1 / 2 : ℂ) * h2
      have := h (Units.mk0 Complex.I Complex.I_ne_zero) (by simp)
      exact Prod.ext (key X this.1) (key Y this.2)

end QOU.BraidKnot.SL2Coordinate
