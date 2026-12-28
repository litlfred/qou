import Mathlib.Algebra.DualNumber
import Mathlib.RingTheory.Derivation.Lie
import MathlibExt.TangentHopfAlgebra

/-!
# Derivations of the tangent algebra, and their descent

`A` is a commutative algebra over a commutative ring `R` and `T(A) = Sym_A(Ω[A⁄R])`, with structure map
`ℓ = incl`, retraction `r = retr` and differential `d = diff`. Two derivations `X`, `Y` of `A` give the
derivation `D X Y` of `T(A)` with `ℓ a ↦ ℓ (X a)` and `d a ↦ d (X a) + ℓ (Y a)`.

* `D_bracket`: `[D X Y, D X' Y'] = D [X, X'] ([X, Y'] − [X', Y])`, the bracket of the semidirect product
  with an abelian ideal.
* `descent`: `φ ↦ r ∘ φ ∘ ℓ`. It sends `D X Y` to `X`, and is multiplicative on these derivations.
* `D_conj`: an automorphism `α` of `A` extends to `T(A)`, commutes with `ℓ` and `r`, and conjugates
  `D X Y` to `D (α X α⁻¹) (α Y α⁻¹)`.
* `leftInvariant_iff`: for a commutative Hopf algebra `A` the derivation `D X Y` is left invariant exactly
  when `X` and `Y` are, and every left-invariant derivation of `T(A)` is of this form.

Everything holds over an arbitrary commutative ring.
-/

set_option autoImplicit false

open TensorProduct Coalgebra TangentAlgebra

namespace MathlibExt.TangentDerivations

section Algebra

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- The infinitesimal flow `T(A) → T(A)[ε]` of `D X Y`. -/
noncomputable def flow (X Y : Derivation R A A) : TangentAlgebra R A →ₐ[R] DualNumber (TangentAlgebra R A) :=
  lift
    (AlgHom.ofLinearMap
      { toFun := fun a => TrivSqZeroExt.inl (incl R a) + TrivSqZeroExt.inr (incl R (X a))
        map_add' := fun x y => by ext <;> simp
        map_smul' := fun r x => by ext <;> simp; exact smul_zero (A := TangentAlgebra R A) r }
      (by ext <;> simp) (fun x y => by ext <;> simp [mul_comm]))
    { toFun := fun a => TrivSqZeroExt.inl (diff R a) + TrivSqZeroExt.inr (diff R (X a) + incl R (Y a))
      map_add' := fun x y => by ext <;> simp; abel
      map_smul' := fun r x => by ext <;> simp; exact smul_zero (A := TangentAlgebra R A) r }
    (fun x y => by
      ext
      · simp [diff_mul]
      · simp [diff_mul, mul_comm]; ring)

theorem flow_incl (X Y : Derivation R A A) (a : A) :
    flow X Y (incl R a) = TrivSqZeroExt.inl (incl R a) + TrivSqZeroExt.inr (incl R (X a)) := by
  simp [flow]

theorem flow_diff (X Y : Derivation R A A) (a : A) :
    flow X Y (diff R a) = TrivSqZeroExt.inl (diff R a) + TrivSqZeroExt.inr (diff R (X a) + incl R (Y a)) := by
  simp [flow]

theorem flow_fst (X Y : Derivation R A A) (x : TangentAlgebra R A) : (flow X Y x).fst = x := by
  have h : (TrivSqZeroExt.fstHom R _ _).comp (flow X Y) = AlgHom.id R _ :=
    hom_ext (fun a => by simp [flow_incl]) (fun a => by simp [flow_diff])
  exact DFunLike.congr_fun h x

/-- **The derivation `D X Y` of `T(A)`.** -/
noncomputable def D (X Y : Derivation R A A) : Derivation R (TangentAlgebra R A) (TangentAlgebra R A) :=
  Derivation.mk'
    { toFun := fun x => (flow X Y x).snd
      map_add' := fun x y => by simp
      map_smul' := fun r x => by simp }
    (fun x y => by simp [flow_fst, mul_comm])

@[simp] theorem D_incl (X Y : Derivation R A A) (a : A) : D X Y (incl R a) = incl R (X a) := by
  change (flow X Y (incl R a)).snd = _
  simp [flow_incl]

@[simp] theorem D_diff (X Y : Derivation R A A) (a : A) : D X Y (diff R a) = diff R (X a) + incl R (Y a) := by
  change (flow X Y (diff R a)).snd = _
  simp [flow_diff]

/-- A derivation along an algebra map out of `T(A)` is determined by its values on `ℓ a` and `d a`. -/
theorem along_ext {C : Type*} [CommRing C] [Algebra R C] (P : TangentAlgebra R A →ₐ[R] C)
    (E F : TangentAlgebra R A →ₗ[R] C) (hE : ∀ x y, E (x * y) = P x * E y + P y * E x)
    (hF : ∀ x y, F (x * y) = P x * F y + P y * F x)
    (h0 : ∀ a, E (incl R a) = F (incl R a)) (h1 : ∀ a, E (diff R a) = F (diff R a)) : E = F := by
  let Q : (F : TangentAlgebra R A →ₗ[R] C) → (∀ x y, F (x * y) = P x * F y + P y * F x) → (TangentAlgebra R A →ₐ[R] DualNumber C) :=
    fun F hF => AlgHom.ofLinearMap
      { toFun := fun x => TrivSqZeroExt.inl (P x) + TrivSqZeroExt.inr (F x)
        map_add' := fun x y => by ext <;> simp
        map_smul' := fun r x => by ext <;> simp }
      (by
        have h1 : F 1 = 0 := by simpa using hF 1 1
        ext <;> simp [h1])
      (fun x y => by ext <;> simp [hF, mul_comm])
  have hsnd : ∀ F hF x, (Q F hF x).snd = F x := fun F hF x => by simp [Q]
  have h : Q E hE = Q F hF := hom_ext (fun a => by simp [Q, h0]) (fun a => by simp [Q, h1])
  exact LinearMap.ext fun x => by rw [← hsnd E hE, h, hsnd F hF]

/-- A derivation of `T(A)` is determined by its values on `ℓ a` and `d a`. -/
theorem der_ext {E F : Derivation R (TangentAlgebra R A) (TangentAlgebra R A)}
    (h0 : ∀ a, E (incl R a) = F (incl R a)) (h1 : ∀ a, E (diff R a) = F (diff R a)) : E = F :=
  Derivation.ext fun x => LinearMap.congr_fun
    (along_ext (AlgHom.id R _) E.toLinearMap F.toLinearMap E.leibniz F.leibniz h0 h1) x

theorem incl_injective : Function.Injective (incl R (A := A)) :=
  Function.LeftInverse.injective (retr_incl R)

theorem D_injective {X Y X' Y' : Derivation R A A} (h : D X Y = D X' Y') : X = X' ∧ Y = Y' := by
  have h0 : X = X' := Derivation.ext fun a => incl_injective (R := R) (by
    simpa using DFunLike.congr_fun h (incl R a))
  subst h0
  exact ⟨rfl, Derivation.ext fun a => incl_injective (R := R) (by
    simpa using DFunLike.congr_fun h (diff R a))⟩

theorem D_add_smul (c : R) (X Y X' Y' : Derivation R A A) : D (c • X + X') (c • Y + Y') = c • D X Y + D X' Y' :=
  der_ext (fun a => by simp) (fun a => by simp; abel)

/-- **The bracket of the semidirect product.** -/
theorem D_bracket (X Y X' Y' : Derivation R A A) : ⁅D X Y, D X' Y'⁆ = D ⁅X, X'⁆ (⁅X, Y'⁆ - ⁅X', Y⁆) :=
  der_ext (fun a => by simp [Derivation.commutator_apply])
    (fun a => by simp [Derivation.commutator_apply]; abel)

/-- **Descent**: include, apply, set the differentials to `0`. -/
noncomputable def descent : (TangentAlgebra R A →ₗ[R] TangentAlgebra R A) →ₗ[R] (A →ₗ[R] A) where
  toFun φ := (retr R).toLinearMap ∘ₗ φ ∘ₗ (incl R).toLinearMap
  map_add' _ _ := by ext; simp
  map_smul' _ _ := by ext; simp

theorem descent_apply (φ : TangentAlgebra R A →ₗ[R] TangentAlgebra R A) (a : A) :
    descent φ a = retr R (φ (incl R a)) := rfl

/-- The descent projection `φ ↦ ℓ ∘ (r ∘ φ ∘ ℓ) ∘ r`. -/
noncomputable def tauHat (φ : TangentAlgebra R A →ₗ[R] TangentAlgebra R A) : TangentAlgebra R A →ₗ[R] TangentAlgebra R A :=
  (incl R).toLinearMap ∘ₗ descent φ ∘ₗ (retr R).toLinearMap

theorem descent_D (X Y : Derivation R A A) : descent (D X Y).toLinearMap = X.toLinearMap :=
  LinearMap.ext fun a => by
    rw [descent_apply]
    exact (congrArg _ (D_incl X Y a)).trans (retr_incl R _)

theorem descent_comp (X Y : Derivation R A A) (φ : TangentAlgebra R A →ₗ[R] TangentAlgebra R A) :
    descent (φ ∘ₗ (D X Y).toLinearMap) = descent φ ∘ₗ X.toLinearMap :=
  LinearMap.ext fun a => by
    change retr R (φ (D X Y (incl R a))) = retr R (φ (incl R (X a)))
    rw [D_incl]

theorem tauHat_idem (φ : TangentAlgebra R A →ₗ[R] TangentAlgebra R A) : tauHat (tauHat φ) = tauHat φ :=
  LinearMap.ext fun x => by simp [tauHat, descent]

/-- The lift of an algebra automorphism to `T(A)`. -/
noncomputable def mapT {B : Type*} [CommRing B] [Algebra R B] (α : A →ₐ[R] B) : TangentAlgebra R A →ₐ[R] TangentAlgebra R B :=
  lift ((incl R).comp α) (diff R ∘ₗ α.toLinearMap) fun a b => by simp [diff_mul]

@[simp] theorem mapT_incl {B : Type*} [CommRing B] [Algebra R B] (α : A →ₐ[R] B) (a : A) :
    mapT α (incl R a) = incl R (α a) := by simp [mapT]

@[simp] theorem mapT_diff {B : Type*} [CommRing B] [Algebra R B] (α : A →ₐ[R] B) (a : A) :
    mapT α (diff R a) = diff R (α a) := by simp [mapT]

theorem retr_mapT {B : Type*} [CommRing B] [Algebra R B] (α : A →ₐ[R] B) (x : TangentAlgebra R A) :
    retr R (mapT α x) = α (retr R x) := by
  have h : (retr R).comp (mapT α) = α.comp (retr R) := hom_ext (fun a => by simp) (fun a => by simp)
  exact DFunLike.congr_fun h x

/-- Conjugation of `D X Y` by an automorphism. -/
theorem D_conj (α : A ≃ₐ[R] A) (X Y X' Y' : Derivation R A A) (hX : ∀ a, X' (α a) = α (X a)) (hY : ∀ a, Y' (α a) = α (Y a))
    (x : TangentAlgebra R A) : D X' Y' (mapT α.toAlgHom x) = mapT α.toAlgHom (D X Y x) := by
  let β := mapT (R := R) α.toAlgHom
  let G : TangentAlgebra R A →ₐ[R] DualNumber (TangentAlgebra R A) := (flow X' Y').comp β
  let H : TangentAlgebra R A →ₐ[R] DualNumber (TangentAlgebra R A) := (AlgHom.ofLinearMap
      { toFun := fun x : DualNumber (TangentAlgebra R A) => TrivSqZeroExt.inl (β x.fst) + TrivSqZeroExt.inr (β x.snd)
        map_add' := fun x y => by ext <;> simp
        map_smul' := fun r x => by ext <;> simp; exact smul_zero (A := TangentAlgebra R A) r }
      (by ext <;> simp) (fun x y => by ext <;> simp [mul_comm])).comp (flow X Y)
  have h : G = H := hom_ext
    (fun a => by simp [G, H, β, flow_incl, hX])
    (fun a => by simp [G, H, β, flow_diff, hX, hY])
  have h2 := congrArg TrivSqZeroExt.snd (DFunLike.congr_fun h x)
  simpa [G, H, β] using h2

end Algebra

section Hopf

/-- **Left invariance** of an operator on a bialgebra: `Δ ∘ E = (id ⊗ E) ∘ Δ`. -/
def LeftInvariant {R H : Type*} [CommRing R] [Ring H] [Bialgebra R H] (E : H →ₗ[R] H) : Prop :=
  comul ∘ₗ E = E.lTensor H ∘ₗ comul (R := R)

/-- A left-invariant operator is `h ↦ ∑ h₁ ε(E h₂)`. -/
theorem LeftInvariant.eq {R H : Type*} [CommRing R] [Ring H] [Bialgebra R H] {E : H →ₗ[R] H}
    (h : LeftInvariant (R := R) E) (x : H) :
    E x = TensorProduct.rid R H ((counit (R := R) ∘ₗ E).lTensor H (comul (R := R) x)) := by
  have h1 := congrArg ((counit (R := R)).lTensor H) (LinearMap.congr_fun h x)
  simp only [LinearMap.comp_apply] at h1
  rw [lTensor_counit_comul, ← LinearMap.comp_apply, ← LinearMap.lTensor_comp] at h1
  rw [← h1]; simp

variable {R A : Type*} [CommRing R] [CommRing A] [HopfAlgebra R A]

local notation "T" => TangentAlgebra R A

theorem lTensor_incl₂ (E : T →ₗ[R] T) (X : A →ₗ[R] A) (h : ∀ a, E (incl R a) = incl R (X a)) (t : A ⊗[R] A) :
    E.lTensor T (incl₂ R A t) = incl₂ R A (X.lTensor A t) := by
  induction t with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => rw [incl₂_tmul, LinearMap.lTensor_tmul, h, LinearMap.lTensor_tmul, incl₂_tmul]

theorem lTensor_diff₂ (E : T →ₗ[R] T) (X Y : A →ₗ[R] A) (h : ∀ a, E (incl R a) = incl R (X a))
    (h' : ∀ a, E (diff R a) = diff R (X a) + incl R (Y a)) (t : A ⊗[R] A) :
    E.lTensor T (diff₂ R A t) = diff₂ R A (X.lTensor A t) + incl₂ R A (Y.lTensor A t) := by
  induction t with
  | zero => simp only [map_zero, add_zero]
  | add x y hx hy => simp only [map_add, hx, hy]; abel
  | tmul a b =>
    rw [diff₂_tmul, map_add, LinearMap.lTensor_tmul, LinearMap.lTensor_tmul, h, h', LinearMap.lTensor_tmul,
      LinearMap.lTensor_tmul, diff₂_tmul, incl₂_tmul, tmul_add]
    abel

theorem incl₂_injective : Function.Injective (incl₂ R A) := fun x y h => by
  rw [← map_retr_incl₂ x, h, map_retr_incl₂]

/-- `id ⊗ E` satisfies the Leibniz rule when `E` does. -/
theorem lTensor_mul {H : Type*} [CommRing H] [Algebra R H] (E : Derivation R H H) (x y : H ⊗[R] H) :
    E.toLinearMap.lTensor H (x * y) = x * E.toLinearMap.lTensor H y + y * E.toLinearMap.lTensor H x := by
  induction x with
  | zero => simp only [zero_mul, map_zero, mul_zero, add_zero]
  | add x x' hx hx' => simp only [add_mul, map_add, hx, hx', mul_add]; abel
  | tmul a b =>
    induction y with
    | zero => simp only [zero_mul, map_zero, mul_zero, add_zero]
    | add y y' hy hy' => simp only [add_mul, map_add, hy, hy', mul_add]; abel
    | tmul c d =>
      rw [Algebra.TensorProduct.tmul_mul_tmul, LinearMap.lTensor_tmul, LinearMap.lTensor_tmul, LinearMap.lTensor_tmul,
        Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, mul_comm c a, ← tmul_add]
      congr 1
      exact E.leibniz b d

/-- **`D X Y` is left invariant exactly when `X` and `Y` are.** -/
theorem leftInvariant_iff (X Y : Derivation R A A) :
    LeftInvariant (R := R) (D X Y).toLinearMap ↔ LeftInvariant (R := R) X.toLinearMap ∧ LeftInvariant (R := R) Y.toLinearMap := by
  have e0 : ∀ a, (D X Y).toLinearMap (incl R a) = incl R (X.toLinearMap a) := D_incl X Y
  have e1 : ∀ a, (D X Y).toLinearMap (diff R a) = diff R (X.toLinearMap a) + incl R (Y.toLinearMap a) := D_diff X Y
  constructor
  · intro h
    have hX : LeftInvariant (R := R) X.toLinearMap := LinearMap.ext fun a => incl₂_injective (R := R) (A := A) (by
      have := LinearMap.congr_fun h (incl R a)
      simp only [LinearMap.comp_apply] at this ⊢
      rwa [e0, comul_incl, comul_incl, lTensor_incl₂ _ _ e0] at this)
    refine ⟨hX, LinearMap.ext fun a => incl₂_injective (R := R) (A := A) ?_⟩
    have h1 := LinearMap.congr_fun h (diff R a)
    have h2 := LinearMap.congr_fun hX a
    simp only [LinearMap.comp_apply] at h1 h2 ⊢
    rw [e1, map_add, comul_incl, comul_diff, comul_diff, lTensor_diff₂ _ _ _ e0 e1, h2] at h1
    exact add_left_cancel h1
  · rintro ⟨hX, hY⟩
    let P : T →ₐ[R] T ⊗[R] T := comulHom R A
    have hF1 : ∀ x y, (comul (R := R) ∘ₗ (D X Y).toLinearMap) (x * y) =
        P x * (comul (R := R) ∘ₗ (D X Y).toLinearMap) y + P y * (comul (R := R) ∘ₗ (D X Y).toLinearMap) x := fun x y => by
      change P (D X Y (x * y)) = P x * P (D X Y y) + P y * P (D X Y x)
      rw [Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul]
    have hF2 : ∀ x y, ((D X Y).toLinearMap.lTensor T ∘ₗ comul (R := R)) (x * y) =
        P x * ((D X Y).toLinearMap.lTensor T ∘ₗ comul (R := R)) y +
          P y * ((D X Y).toLinearMap.lTensor T ∘ₗ comul (R := R)) x := fun x y => by
      change (D X Y).toLinearMap.lTensor T (P (x * y)) = _
      rw [map_mul, lTensor_mul]; rfl
    refine along_ext (C := T ⊗[R] T) P _ _ hF1 hF2 (fun a => ?_) (fun a => ?_)
    · have h2 := LinearMap.congr_fun hX a
      simp only [LinearMap.comp_apply] at h2 ⊢
      rw [e0, comul_incl, comul_incl, lTensor_incl₂ _ _ e0, h2]
    · have h2 := LinearMap.congr_fun hX a
      have h3 := LinearMap.congr_fun hY a
      simp only [LinearMap.comp_apply] at h2 h3 ⊢
      rw [e1, map_add, comul_incl, comul_diff, comul_diff, lTensor_diff₂ _ _ _ e0 e1, h2, h3]

/-- **Every left-invariant derivation of `T(A)` is `D X Y`.** -/
theorem exists_eq_D (E : Derivation R T T) (h : LeftInvariant (R := R) E.toLinearMap) :
    ∃ X Y : Derivation R A A, E = D X Y := by
  have hE : ∀ x, E x = TensorProduct.rid R T ((counit (R := R) ∘ₗ E.toLinearMap).lTensor T (comul (R := R) x)) := h.eq
  let X : Derivation R A A := Derivation.mk' ((retr R).toLinearMap ∘ₗ E.toLinearMap ∘ₗ (incl R).toLinearMap) fun a b => by
    simp
  let Y : Derivation R A A := Derivation.mk' ((retr R).toLinearMap ∘ₗ E.toLinearMap ∘ₗ diff R) fun a b => by
    simp [diff_mul]
  let φ : T →ₗ[R] R := counit (R := R) ∘ₗ E.toLinearMap
  have k0 : ∀ t : A ⊗[R] A, TensorProduct.rid R T (φ.lTensor T (incl₂ R A t)) =
      incl R (TensorProduct.rid R A ((φ ∘ₗ (incl R).toLinearMap).lTensor A t)) := fun t => by
    induction t with
    | zero => simp only [map_zero]
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul a b => simp
  have k1 : ∀ t : A ⊗[R] A, TensorProduct.rid R T (φ.lTensor T (diff₂ R A t)) =
      diff R (TensorProduct.rid R A ((φ ∘ₗ (incl R).toLinearMap).lTensor A t)) +
        incl R (TensorProduct.rid R A ((φ ∘ₗ diff R).lTensor A t)) := fun t => by
    induction t with
    | zero => simp only [map_zero, add_zero]
    | add x y hx hy => simp only [map_add, hx, hy]; abel
    | tmul a b => simp
  have hX : ∀ a, E (incl R a) = incl R (X a) := fun a => by
    have h1 := (hE (incl R a)).trans ((congrArg _ (congrArg _ (comul_incl a))).trans (k0 _))
    change _ = incl R (retr R (E (incl R a)))
    rw [h1, retr_incl]
  have hXa : ∀ a, X a = TensorProduct.rid R A ((φ ∘ₗ (incl R).toLinearMap).lTensor A (comul (R := R) a)) := fun a =>
    incl_injective (R := R) ((hX a).symm.trans ((hE (incl R a)).trans ((congrArg _ (congrArg _ (comul_incl a))).trans (k0 _))))
  have hY : ∀ a, E (diff R a) = diff R (X a) + incl R (Y a) := fun a => by
    have h1 := (hE (diff R a)).trans ((congrArg _ (congrArg _ (comul_diff a))).trans (k1 _))
    rw [← hXa] at h1
    change _ = _ + incl R (retr R (E (diff R a)))
    rw [h1, map_add, retr_diff, retr_incl, zero_add]
  exact ⟨X, Y, der_ext (fun a => by rw [hX, D_incl]) (fun a => by rw [hY, D_diff])⟩

end Hopf

end MathlibExt.TangentDerivations
