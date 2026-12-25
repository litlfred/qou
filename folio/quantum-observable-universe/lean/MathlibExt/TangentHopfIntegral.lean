/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.DualNumber
import MathlibExt.TangentHopfAlgebra

/-!
# The tangent algebra has no nonzero integral in characteristic zero

Let `R` be an integral domain of characteristic zero and `A` a commutative Hopf algebra over
`R` with a nonzero tangent vector at the identity: a nonzero linear map `v : A → R` with
`v(ab) = ε(a) v(b) + ε(b) v(a)`. For `A = 𝒪(G)` these are the elements of `Lie(G)`, so over a
field the hypothesis is `Lie(G) ≠ 0`.

`TangentAlgebra.integral_eq_zero`: every left integral `T(A) → R` is zero.

The proof is translation along the fibre. The vector `v` gives a derivation `∂` of `T(A)` that
kills `ℓ(A)` and contracts one-forms with `v`. A left integral is invariant under translation,
so it kills every `∂ g`. The right-invariant form `ω = Σ d(a₁) ℓ(S a₂)` satisfies `∂ ω = v(a)`, a
nonzero constant, and `∂` is locally nilpotent, so repeated integration by parts writes a
nonzero integer-and-constant multiple of every element as some `∂ g`. No division is used.
-/

open TensorProduct Coalgebra

namespace TangentAlgebra

universe u v

variable {R : Type u} {A : Type v} [CommRing R] [CommRing A] [HopfAlgebra R A]

local notation "T" => TangentAlgebra R A

lemma algebraMap_dualNumber (r : R) :
    algebraMap R (DualNumber T) r = TrivSqZeroExt.inl (algebraMap R T r) := rfl

/-- `θ(ℓ a) = ε(a)`, `θ(d a) = v(a) ε`: the tangent vector `v`, as a point of `T(A)` over the dual
numbers of `T(A)`. -/
noncomputable def vectorPoint (v : A →ₗ[R] R)
    (hv : ∀ a b, v (a * b) = counit (R := R) a * v b + counit (R := R) b * v a) :
    T →ₐ[R] DualNumber T :=
  lift ((Algebra.ofId R (DualNumber T)).comp (Bialgebra.counitAlgHom R A))
    ((TrivSqZeroExt.inrHom T T).restrictScalars R ∘ₗ Algebra.linearMap R T ∘ₗ v) fun a b => by
      ext <;> simp [hv, Algebra.ofId_apply, algebraMap_dualNumber]
      simp [Algebra.smul_def, mul_comm]

variable (v : A →ₗ[R] R)
  (hv : ∀ a b, v (a * b) = counit (R := R) a * v b + counit (R := R) b * v a)

/-- Translation by `v`: the algebra map `f ↦ f + ε ∂f` from `T(A)` to its dual numbers. -/
noncomputable def translate : T →ₐ[R] DualNumber T :=
  (Algebra.TensorProduct.lift (vectorPoint v hv) (TrivSqZeroExt.inlAlgHom R T T)
    (fun _ _ => .all _ _)).comp (Bialgebra.comulAlgHom R T)

/-- `a ↦ Σ v(a₁) a₂`, the invariant vector field of `v` on the base. -/
noncomputable def field : A →ₗ[R] A :=
  (TensorProduct.lid R A).toLinearMap ∘ₗ v.rTensor A ∘ₗ comul

lemma vectorPoint_incl₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.lift (vectorPoint v hv) (TrivSqZeroExt.inlAlgHom R T T)
        (fun _ _ => .all _ _) (incl₂ R A t) =
      TrivSqZeroExt.inl (incl R (TensorProduct.lid R A (counit.rTensor A t))) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, TrivSqZeroExt.inl_add]
  | tmul a b =>
    ext <;> simp [vectorPoint, Algebra.ofId_apply, algebraMap_dualNumber]
    simp [Algebra.smul_def]

lemma vectorPoint_diff₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.lift (vectorPoint v hv) (TrivSqZeroExt.inlAlgHom R T T)
        (fun _ _ => .all _ _) (diff₂ R A t) =
      TrivSqZeroExt.inl (diff R (TensorProduct.lid R A (counit.rTensor A t))) +
        TrivSqZeroExt.inr (incl R (TensorProduct.lid R A (v.rTensor A t))) := by
  induction t with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add, hx, hy, TrivSqZeroExt.inl_add, TrivSqZeroExt.inr_add]; abel
  | tmul a b =>
    ext <;> simp [vectorPoint, Algebra.ofId_apply, algebraMap_dualNumber]
    simp [Algebra.smul_def]

lemma translate_incl (a : A) : translate v hv (incl R a) = TrivSqZeroExt.inl (incl R a) := by
  rw [translate, AlgHom.comp_apply, Bialgebra.comulAlgHom_apply, comul_incl, vectorPoint_incl₂,
    rTensor_counit_comul, TensorProduct.lid_tmul, one_smul]

lemma translate_diff (a : A) : translate v hv (diff R a) =
    TrivSqZeroExt.inl (diff R a) + TrivSqZeroExt.inr (incl R (field v a)) := by
  rw [translate, AlgHom.comp_apply, Bialgebra.comulAlgHom_apply, comul_diff, vectorPoint_diff₂,
    rTensor_counit_comul, TensorProduct.lid_tmul, one_smul]
  rfl

lemma fst_translate (x : T) : (translate v hv x).fst = x := by
  have h : (TrivSqZeroExt.fstHom R T T).comp (translate v hv) = AlgHom.id R T :=
    hom_ext (fun a => by simp [translate_incl]) (fun a => by simp [translate_diff])
  exact DFunLike.congr_fun h x

/-- The derivative of a function on the tangent group along the fibre direction `v`. -/
noncomputable def fibreDeriv : T →ₗ[R] T :=
  (TrivSqZeroExt.sndHom T T).restrictScalars R ∘ₗ (translate v hv).toLinearMap

local notation "∂" => fibreDeriv v hv

lemma fibreDeriv_apply (x : T) : ∂ x = (translate v hv x).snd := rfl

lemma fibreDeriv_mul (x y : T) : ∂ (x * y) = x * ∂ y + y * ∂ x := by
  simp [fibreDeriv_apply, fst_translate, mul_comm]

@[simp] lemma fibreDeriv_incl (a : A) : ∂ (incl R a) = 0 := by
  simp [fibreDeriv_apply, translate_incl]

@[simp] lemma fibreDeriv_diff (a : A) : ∂ (diff R a) = incl R (field v a) := by
  simp [fibreDeriv_apply, translate_diff]

lemma fibreDeriv_pow_succ (x : T) (c : R) (hx : ∂ x = algebraMap R T c) (k : ℕ) :
    ∂ (x ^ (k + 1)) = ((k + 1 : ℕ) : T) * algebraMap R T c * x ^ k := by
  induction k with
  | zero => simp [hx]
  | succ k ih => rw [pow_succ, fibreDeriv_mul, ih, hx]; push_cast; ring

/-! ### `∂` is locally nilpotent -/

lemma nilpotent_mul (n : ℕ) : ∀ (N M : ℕ) (x y : T), N + M ≤ n → (∂ ^ N) x = 0 → (∂ ^ M) y = 0 →
    (∂ ^ n) (x * y) = 0 := by
  induction n with
  | zero =>
    intro N M x y h hx _
    obtain rfl : N = 0 := by omega
    have : x = 0 := by simpa using hx
    simp [this]
  | succ n ih =>
    intro N M x y h hx hy
    rcases N with _ | N
    · have : x = 0 := by simpa using hx
      simp [this]
    rcases M with _ | M
    · have : y = 0 := by simpa using hy
      simp [this]
    rw [pow_succ, Module.End.mul_apply, fibreDeriv_mul, map_add,
      ih (N + 1) M x (∂ y) (by omega) hx (by rwa [pow_succ, Module.End.mul_apply] at hy),
      ih (M + 1) N y (∂ x) (by omega) hy (by rwa [pow_succ, Module.End.mul_apply] at hx), add_zero]

lemma pow_eq_zero_of_le {N M : ℕ} (h : N ≤ M) {x : T} (hx : (∂ ^ N) x = 0) : (∂ ^ M) x = 0 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [add_comm, pow_add, Module.End.mul_apply, hx, map_zero]

/-- The elements killed by a power of `∂` form a subalgebra. -/
noncomputable def nilSubalgebra : Subalgebra R T where
  carrier := {x | ∃ N, (∂ ^ N) x = 0}
  mul_mem' := fun ⟨N, hN⟩ ⟨M, hM⟩ => ⟨N + M, nilpotent_mul v hv _ N M _ _ le_rfl hN hM⟩
  add_mem' := fun ⟨N, hN⟩ ⟨M, hM⟩ => ⟨N + M, by
    rw [map_add, pow_eq_zero_of_le v hv (Nat.le_add_right N M) hN,
      pow_eq_zero_of_le v hv (Nat.le_add_left M N) hM, add_zero]⟩
  algebraMap_mem' r := ⟨1, by
    rw [pow_one, ← AlgHom.commutes (incl R (A := A)), fibreDeriv_incl]⟩

/-- The generators `ℓ a`, `d a` generate `T(A)`. -/
lemma eq_top_of_mem (B : Subalgebra R T) (h₀ : ∀ a, incl R a ∈ B) (h₁ : ∀ a, diff R a ∈ B) :
    B = ⊤ := by
  let δ : A →ₗ[R] B := (diff R).codRestrict (Subalgebra.toSubmodule B) h₁
  have hδ : ∀ a, (δ a : T) = diff R a := fun _ => rfl
  let F : T →ₐ[R] B := lift ((incl R).codRestrict B h₀) δ fun a b => by
    ext; simp [hδ, diff_mul]
  have hF : B.val.comp F = AlgHom.id R T :=
    hom_ext (fun a => by simp [F]) (fun a => by simp [F, hδ])
  refine Algebra.eq_top_iff.mpr fun x => ?_
  have h : (F x : T) = x := DFunLike.congr_fun hF x
  exact h ▸ (F x).2

theorem locally_nilpotent (x : T) : ∃ N, (∂ ^ N) x = 0 := by
  have h : nilSubalgebra v hv = ⊤ := eq_top_of_mem _
    (fun a => ⟨1, by rw [pow_one, fibreDeriv_incl]⟩)
    (fun a => ⟨2, by rw [pow_two, Module.End.mul_apply, fibreDeriv_diff, fibreDeriv_incl]⟩)
  have : x ∈ nilSubalgebra v hv := h ▸ Algebra.mem_top
  exact this

/-! ### The invariant form with constant derivative -/

/-- The invariant one-form `Σ d(a₁) ℓ(S a₂)` of `a`. -/
noncomputable def invForm : A →ₗ[R] T :=
  LinearMap.mul' R T ∘ₗ
    TensorProduct.map (diff R) ((incl R).toLinearMap ∘ₗ HopfAlgebra.antipode R) ∘ₗ comul

set_option synthInstance.maxHeartbeats 100000 in
lemma fibreDeriv_form (t : A ⊗[R] A) :
    ∂ (LinearMap.mul' R T
        (TensorProduct.map (diff R) ((incl R).toLinearMap ∘ₗ HopfAlgebra.antipode R) t)) =
      incl R (TensorProduct.lid R A (v.rTensor A
        ((LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).lTensor A
          (TensorProduct.assoc R A A A (comul.rTensor A t))))) := by
  induction t with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b =>
    have key : ∀ s : A ⊗[R] A,
        incl R (TensorProduct.lid R A (v.rTensor A s)) * incl R (HopfAlgebra.antipode R b) =
          incl R (TensorProduct.lid R A (v.rTensor A
            ((LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).lTensor A
              (TensorProduct.assoc R A A A (s ⊗ₜ b))))) := by
      intro s
      induction s with
      | zero => simp only [map_zero, zero_tmul, zero_mul]
      | add x y hx hy => simp only [map_add, add_tmul, add_mul, hx, hy]
      | tmul c d => simp
    have := key (comul a)
    simp only [TensorProduct.map_tmul, LinearMap.mul'_apply, LinearMap.comp_apply,
      AlgHom.toLinearMap_apply, fibreDeriv_mul, fibreDeriv_incl, mul_zero, zero_add,
      fibreDeriv_diff, LinearMap.rTensor_tmul]
    rw [mul_comm, ← this]
    rfl

theorem fibreDeriv_invForm (a : A) : ∂ (invForm a) = algebraMap R T (v a) := by
  have h : (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).lTensor A
      (comul.lTensor A (comul (R := R) a)) =
        (Algebra.linearMap R A).lTensor A (counit.lTensor A (comul a)) := by
    rw [← LinearMap.comp_apply, ← LinearMap.lTensor_comp, LinearMap.comp_assoc,
      HopfAlgebra.mul_antipode_lTensor_comul, LinearMap.lTensor_comp, LinearMap.comp_apply]
  change ∂ (LinearMap.mul' R T (TensorProduct.map _ _ (comul a))) = _
  rw [fibreDeriv_form, coassoc_apply, h, lTensor_counit_comul]
  simp [Algebra.algebraMap_eq_smul_one]

/-! ### Integrals -/

lemma algebraMap_injective : Function.Injective (algebraMap R T) := fun r s h => by
  simpa using congrArg (counit (R := R)) h

/-- The point `θ` has constant coordinates. -/
lemma exists_vectorPoint (x : T) : ∃ r s : R, vectorPoint v hv x =
    TrivSqZeroExt.inl (algebraMap R T r) + TrivSqZeroExt.inr (algebraMap R T s) := by
  let B : Subalgebra R T :=
    { carrier := {x | ∃ r s : R, vectorPoint v hv x =
        TrivSqZeroExt.inl (algebraMap R T r) + TrivSqZeroExt.inr (algebraMap R T s)}
      mul_mem' := by
        rintro x y ⟨r, s, h⟩ ⟨r', s', h'⟩
        refine ⟨r * r', r * s' + r' * s, ?_⟩
        rw [map_mul, h, h']
        ext <;> simp [mul_comm]
        simp [Algebra.smul_def, mul_comm]
      add_mem' := by
        rintro x y ⟨r, s, h⟩ ⟨r', s', h'⟩
        refine ⟨r + r', s + s', ?_⟩
        rw [map_add, h, h']
        ext <;> simp [Algebra.smul_def]
      algebraMap_mem' := fun r => ⟨r, 0, by
        rw [AlgHom.commutes, algebraMap_dualNumber]; simp⟩ }
  have hB : B = ⊤ := eq_top_of_mem B
    (fun a => ⟨counit (R := R) a, 0, by
      simp [vectorPoint, Algebra.ofId_apply, algebraMap_dualNumber]⟩)
    (fun a => ⟨0, v a, by simp [vectorPoint]⟩)
  have : x ∈ B := hB ▸ Algebra.mem_top
  exact this

/-- A left integral `λ : T(A) → R`, `(id ⊗ λ) Δ x = λ(x) 1`, kills every fibre derivative. -/
theorem integral_fibreDeriv (I : T →ₗ[R] R)
    (hI : ∀ x : T, TensorProduct.rid R T (I.lTensor T (comul x)) = algebraMap R T (I x)) (x : T) :
    I (∂ x) = 0 := by
  have key : ∀ t : T ⊗[R] T,
      algebraMap R T (I (Algebra.TensorProduct.lift (vectorPoint v hv)
        (TrivSqZeroExt.inlAlgHom R T T) (fun _ _ => .all _ _) t).snd) =
        (vectorPoint v hv (TensorProduct.rid R T (I.lTensor T t))).snd := by
    intro t
    induction t with
    | zero => simp only [map_zero, TrivSqZeroExt.snd_zero]
    | add x y hx hy => simp only [map_add, TrivSqZeroExt.snd_add, hx, hy]
    | tmul x y =>
      obtain ⟨r, s, h⟩ := exists_vectorPoint v hv x
      simp only [Algebra.TensorProduct.lift_tmul, LinearMap.lTensor_tmul, TensorProduct.rid_tmul,
        map_smul, h]
      simp [← Algebra.smul_def, mul_comm]
      simp [Algebra.algebraMap_eq_smul_one, smul_smul, mul_comm]
  refine algebraMap_injective (A := A) ?_
  have h := key (comul x)
  rw [hI, AlgHom.commutes, algebraMap_dualNumber, TrivSqZeroExt.snd_inl] at h
  rw [map_zero]
  exact h

/-- Integration by parts: a nonzero multiple of `x ^ k * f` is a fibre derivative. -/
lemma exists_antideriv (x : T) (c : R) (hx : ∂ x = algebraMap R T c) (N : ℕ) :
    ∀ (f : T), (∂ ^ N) f = 0 → ∀ k : ℕ, ∃ (m j : ℕ) (g : T), m ≠ 0 ∧
      ((m : R) * c ^ j) • (x ^ k * f) = ∂ g := by
  induction N with
  | zero =>
    intro f hf k
    have : f = 0 := by simpa using hf
    exact ⟨1, 0, 0, one_ne_zero, by simp [this]⟩
  | succ N ih =>
    intro f hf k
    obtain ⟨m, j, g, hm, hg⟩ := ih (∂ f) (by rwa [pow_succ, Module.End.mul_apply] at hf) (k + 1)
    refine ⟨m * (k + 1), j + 1, ((m : R) * c ^ j) • (x ^ (k + 1) * f) - g,
      Nat.mul_ne_zero hm k.succ_ne_zero, ?_⟩
    rw [map_sub, map_smul, ← hg, fibreDeriv_mul, fibreDeriv_pow_succ v hv x c hx, smul_add,
      add_sub_cancel_left]
    simp only [Algebra.smul_def, map_mul, map_pow, map_natCast]
    push_cast
    ring

include hv in
/-- **The tangent algebra has no nonzero left integral** over a domain of characteristic zero,
as soon as `A` has a nonzero tangent vector at the identity. -/
theorem integral_eq_zero [IsDomain R] [CharZero R] (hv0 : v ≠ 0) (I : T →ₗ[R] R)
    (hI : ∀ x : T, TensorProduct.rid R T (I.lTensor T (comul x)) = algebraMap R T (I x)) :
    I = 0 := by
  obtain ⟨a, ha⟩ : ∃ a, v a ≠ 0 := by
    by_contra h
    exact hv0 (LinearMap.ext fun a => not_not.mp fun ha => h ⟨a, ha⟩)
  ext f
  obtain ⟨N, hN⟩ := locally_nilpotent v hv f
  obtain ⟨m, j, g, hm, hg⟩ :=
    exists_antideriv v hv (invForm a) (v a) (fibreDeriv_invForm v hv a) N f hN 0
  have h := integral_fibreDeriv v hv I hI g
  rw [← hg, pow_zero, one_mul, map_smul, smul_eq_mul] at h
  exact (mul_eq_zero.mp h).resolve_left
    (mul_ne_zero (Nat.cast_ne_zero.mpr hm) (pow_ne_zero _ ha))

end TangentAlgebra
