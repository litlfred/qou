/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Rat
import TwistedFrobeniusHopf.TangentHopf
import Mathlib.Tactic.LinearCombination

/-!
# The tangent group has no invariant integral in characteristic zero

Let `A` be a commutative Hopf algebra over a `ℚ`-algebra `R`, and let `v : A → R` be a tangent
vector at the unit: `v (x y) = ε(x) v(y) + ε(y) v(x)`. If `v` takes the value `1`, every left
integral on the Hopf algebra `T(A)` is zero (`tangent_no_integral`). A unit value is enough
(`tangent_no_integral_of_isUnit`); over a field of characteristic zero this is `Lie(G) ≠ 0`.

The tangent vector `v` is a vertical tangent vector of `TG` at the unit, and gives a left-invariant
derivation `D` of `T(A)`, with `D (ℓ a) = 0` and `D (da) = ℓ (v ⇀ a)`. A left integral kills every
`D x`. The invariant form `s = ∑ S(b₂) db₁` has `D s = v(b) = 1`. Since `D` is locally nilpotent,
antidifferentiation in `s` shows that `D` is surjective, so the integral is zero.

## References
- [demazuregabriel1980] the tangent group of an affine group scheme
- [sweedler1969] integrals on Hopf algebras
- [leitner2026] lifting-and-descent/jet-prolongation
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.LiftingDescent

section Slice

variable {R T : Type*} [CommRing R] [Algebra ℚ R] [CommRing T] [Algebra R T]

/-- A locally nilpotent derivation with `D s = 1` is surjective over a `ℚ`-algebra. -/
theorem surjective_of_slice (D : T →ₗ[R] T) (hD : ∀ x y, D (x * y) = x * D y + y * D x)
    (s : T) (hs : D s = 1) (hnil : ∀ b, ∃ n, D^[n] b = 0) : Function.Surjective D := by
  have hpow : ∀ k : ℕ, D (s ^ (k + 1)) = ((k : T) + 1) * s ^ k := by
    intro k
    induction k with
    | zero => simp [hs]
    | succ k ih =>
      rw [pow_succ, hD, ih, hs]; push_cast; ring
  have key : ∀ (n : ℕ) (b : T), D^[n] b = 0 → ∀ k : ℕ, ∃ a, D a = s ^ k * b := by
    intro n
    induction n with
    | zero => intro b hb k; exact ⟨0, by simp [show b = 0 from hb]⟩
    | succ n ih =>
      intro b hb k
      obtain ⟨a, ha⟩ := ih (D b) hb (k + 1)
      let c : R := algebraMap ℚ R ((k : ℚ) + 1)⁻¹
      have hc : algebraMap R T c * ((k : T) + 1) = 1 := by
        have h1 : c * ((k : R) + 1) = 1 := by
          have h2 : ((k : R) + 1) = algebraMap ℚ R ((k : ℚ) + 1) := by simp
          rw [h2, ← map_mul, inv_mul_cancel₀ (by positivity), map_one]
        simpa using congrArg (algebraMap R T) h1
      refine ⟨c • (s ^ (k + 1) * b - a), ?_⟩
      rw [map_smul, map_sub, hD, hpow, ha, Algebra.smul_def]
      linear_combination (s ^ k * b) * hc
  intro b
  obtain ⟨n, hn⟩ := hnil b
  simpa using key n b hn 0

end Slice

section NoIntegral

open Algebra.TensorProduct MathlibExt.AffineGroupPoints

variable {R A : Type*} [CommRing R] [CommRing A] [HopfAlgebra R A]
variable (v : A →ₗ[R] R)
  (hv : ∀ x y, v (x * y) = Coalgebra.counit (R := R) x * v y + Coalgebra.counit (R := R) y * v x)

/-- The vertical tangent vector of `TG` at the unit given by `v`, as a point of `T(A)`. -/
noncomputable def verticalPoint : tangentAlgebra R A →ₐ[R] DualNumber R :=
  tangentLift (dualPoint (B := DualNumber R) (oneHom (R := R) (H := A) (S := DualNumber R))
    ((TrivSqZeroExt.inrHom R R).comp v) (fun x y => by
      ext <;> simp [oneHom_apply, hv, TrivSqZeroExt.algebraMap_eq_inl', mul_comm]))

/-- The translation `T(A) → T(A)[ε]` along `verticalPoint`. -/
noncomputable def verticalFlow : tangentAlgebra R A →ₐ[R] DualNumber (tangentAlgebra R A) :=
  (productMap ((dualMap (Algebra.ofId R (tangentAlgebra R A))).comp (verticalPoint v hv))
    (TrivSqZeroExt.inlAlgHom R _ _)).comp (tangentComul R A)

/-- `v ⇀ a = ∑ v(a₁) a₂`. -/
noncomputable def lact : A →ₗ[R] A :=
  (TensorProduct.lid R A).toLinearMap ∘ₗ v.rTensor A ∘ₗ Coalgebra.comul

lemma verticalPoint_universal (a : A) :
    dualMap (verticalPoint v hv) (universalPoint R A a) =
      TrivSqZeroExt.inl (algebraMap R _ (Coalgebra.counit (R := R) a)) +
        TrivSqZeroExt.inr (TrivSqZeroExt.inr (v a)) := by
  refine (DFunLike.congr_fun (dualMap_tangentLift _) a).trans ?_
  ext <;> simp [oneHom_apply]

/-- `verticalPoint` as a point with values in `T(A)[ε][ε']`. -/
noncomputable def shiftPoint : A →ₐ[R] DualNumber (DualNumber (tangentAlgebra R A)) :=
  pointOf (universalPoint R A)
    ((dualMap (Algebra.ofId R (tangentAlgebra R A))).comp (verticalPoint v hv))

lemma shiftPoint_apply (a : A) : shiftPoint v hv a =
    TrivSqZeroExt.inl (TrivSqZeroExt.inl (algebraMap R _ (Coalgebra.counit (R := R) a))) +
      TrivSqZeroExt.inr (TrivSqZeroExt.inr (algebraMap R _ (v a))) := by
  have h := verticalPoint_universal v hv a
  have h1 : verticalPoint v hv (universalPoint R A a).fst =
      TrivSqZeroExt.inl (Coalgebra.counit (R := R) a) := by
    simpa [TrivSqZeroExt.algebraMap_eq_inl'] using congrArg TrivSqZeroExt.fst h
  have h2 : verticalPoint v hv (universalPoint R A a).snd = TrivSqZeroExt.inr (v a) := by
    simpa using congrArg TrivSqZeroExt.snd h
  have e1 : (shiftPoint v hv a).fst = dualMap (Algebra.ofId R (tangentAlgebra R A))
      (verticalPoint v hv (universalPoint R A a).fst) := dualMap_fst _ _
  have e2 : (shiftPoint v hv a).snd = dualMap (Algebra.ofId R (tangentAlgebra R A))
      (verticalPoint v hv (universalPoint R A a).snd) := dualMap_snd _ _
  rw [h1] at e1
  rw [h2] at e2
  refine TrivSqZeroExt.ext ?_ ?_
  · rw [e1]; ext <;> simp [Algebra.ofId_apply]
  · rw [e2]; ext <;> simp [Algebra.ofId_apply]

/-- The flow moves the universal point by `shiftPoint`. -/
lemma flow_universal : pointOf (universalPoint R A) (verticalFlow v hv) =
    mulHom (R := R) (H := A) (S := DualNumber (DualNumber (tangentAlgebra R A)))
      (shiftPoint v hv) (pointOf (universalPoint R A) (TrivSqZeroExt.inlAlgHom R _ _)) :=
  pointOf_mul _ _ (pointOf_tangentComul R A) _ _

/-- The second-order part of a point moved by `shiftPoint`. -/
lemma snd_snd_shift (Q : A →ₐ[R] DualNumber (tangentAlgebra R A)) (a : A) :
    (mulHom (R := R) (H := A) (S := DualNumber (DualNumber (tangentAlgebra R A)))
      (shiftPoint v hv) ((dualMap (TrivSqZeroExt.inlAlgHom R _ _)).comp Q) a).snd.snd =
    TensorProduct.lid R _ (TensorProduct.map v
      ((TrivSqZeroExt.fstHom R _ _).comp Q).toLinearMap (Coalgebra.comul (R := R) a)) := by
  rw [mulHom_apply]
  generalize Coalgebra.comul (R := R) a = y
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul x y =>
    rw [productMap_apply_tmul, shiftPoint_apply]
    simp [Algebra.smul_def, mul_comm, TrivSqZeroExt.algebraMap_eq_inl]
  | add y z hy hz => simp only [map_add, TrivSqZeroExt.snd_add, hy, hz]

lemma fst_shiftPoint : (TrivSqZeroExt.fstHom R _ _).comp (shiftPoint v hv) =
    oneHom (R := R) (H := A) (S := DualNumber (tangentAlgebra R A)) := by
  ext a <;> simp [shiftPoint_apply, oneHom_apply, TrivSqZeroExt.algebraMap_eq_inl']

lemma flow_section (a : A) : verticalFlow v hv (tangentSection R A a) =
    TrivSqZeroExt.inl (tangentSection R A a) := by
  have h : (verticalFlow v hv).comp (tangentSection R A) =
      (TrivSqZeroExt.inlAlgHom R _ _).comp (tangentSection R A) := by
    rw [← fst_comp_pointOf, flow_universal]
    refine (comp_mulHom (R := R) (A := A) (B := DualNumber (DualNumber (tangentAlgebra R A)))
      (TrivSqZeroExt.fstHom R _ _) _ _).trans ?_
    rw [fst_shiftPoint, fst_comp_pointOf]
    exact oneHom_mul (S := DualNumber (tangentAlgebra R A)) _
  exact DFunLike.congr_fun h a

lemma fst_flow (x : tangentAlgebra R A) : (verticalFlow v hv x).fst = x := by
  have h : (TrivSqZeroExt.fstHom R _ _).comp (verticalFlow v hv) = .id R _ := by
    refine tangent_hom_ext ?_
    change pointOf _ _ = pointOf _ _
    rw [pointOf_comp, flow_universal]
    refine (comp_mulHom (R := R) (A := A) (B := DualNumber (DualNumber (tangentAlgebra R A)))
      (B' := DualNumber (tangentAlgebra R A)) _ _ _).trans ?_
    have h1 : (dualMap (TrivSqZeroExt.fstHom R (tangentAlgebra R A) (tangentAlgebra R A))).comp
        (shiftPoint v hv) = oneHom (R := R) (H := A) (S := DualNumber (tangentAlgebra R A)) := by
      ext a <;> simp [shiftPoint_apply, oneHom_apply, TrivSqZeroExt.algebraMap_eq_inl']
      (try exact smul_zero (A := tangentAlgebra R A) (v a))
    rw [h1, ← pointOf_comp]
    refine (oneHom_mul (S := DualNumber (tangentAlgebra R A)) _).trans ?_
    congr 1
  exact DFunLike.congr_fun h x

/-- The left-invariant derivation of `T(A)` given by `v`. -/
noncomputable def verticalDer : tangentAlgebra R A →ₗ[R] tangentAlgebra R A :=
  { toFun := fun x => (verticalFlow v hv x).snd
    map_add' := fun x y => by simp
    map_smul' := fun r x => by simp }

lemma verticalDer_apply (x : tangentAlgebra R A) :
    verticalDer v hv x = (verticalFlow v hv x).snd := rfl

lemma verticalDer_mul (x y : tangentAlgebra R A) :
    verticalDer v hv (x * y) = x * verticalDer v hv y + y * verticalDer v hv x := by
  simp [verticalDer_apply, fst_flow, mul_comm]

lemma verticalDer_section (a : A) : verticalDer v hv (tangentSection R A a) = 0 := by
  rw [verticalDer_apply, flow_section]; simp

/-- `D (da) = ℓ (v ⇀ a)`. -/
lemma verticalDer_D (a : A) : verticalDer v hv
    (SymmetricAlgebra.ι A (Ω[A⁄R]) (KaehlerDifferential.D R A a)) =
      tangentSection R A (lact v a) := by
  have h := congrArg (fun z => TrivSqZeroExt.snd (TrivSqZeroExt.snd z))
    (DFunLike.congr_fun (flow_universal v hv) a)
  have h1 : (pointOf (universalPoint R A) (verticalFlow v hv) a).snd =
      verticalFlow v hv (SymmetricAlgebra.ι A (Ω[A⁄R]) (KaehlerDifferential.D R A a)) :=
    (dualMap_snd _ _).trans (congrArg _ (universalPoint_snd a))
  rw [verticalDer_apply, ← h1]
  refine h.trans ((snd_snd_shift v hv (universalPoint R A) a).trans ?_)
  simp only [lact, LinearMap.comp_apply, LinearEquiv.coe_coe]
  generalize Coalgebra.comul (R := R) a = y
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul x y =>
    simp only [TensorProduct.map_tmul, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, map_smul]
    congr 1
    exact universalPoint_fst y
  | add y z hy hz => simp only [map_add, hy, hz]

lemma verticalDer_ι (ω : Ω[A⁄R]) :
    ∃ a, verticalDer v hv (SymmetricAlgebra.ι A _ ω) = tangentSection R A a := by
  have hω : ω ∈ Submodule.span A (Set.range (KaehlerDifferential.D R A)) := by
    rw [KaehlerDifferential.span_range_derivation]; trivial
  induction hω using Submodule.span_induction with
  | mem x hx => obtain ⟨a, rfl⟩ := hx; exact ⟨_, verticalDer_D v hv a⟩
  | zero => exact ⟨0, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    exact ⟨a + b, by rw [map_add, map_add, map_add, ha, hb]⟩
  | smul c x _ hx =>
    obtain ⟨a, ha⟩ := hx
    refine ⟨c * a, ?_⟩
    have h0 : verticalDer v hv (algebraMap A (tangentAlgebra R A) c) = 0 :=
      verticalDer_section v hv c
    rw [map_smul, Algebra.smul_def, verticalDer_mul, ha, h0, mul_zero, add_zero, map_mul]
    rfl

lemma verticalDer_nilpotent (x : tangentAlgebra R A) : ∃ n, (verticalDer v hv)^[n] x = 0 := by
  set D := verticalDer v hv with hDdef
  have h0 : ∀ n, D^[n] 0 = 0 := fun n => by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply, map_zero, ih]
  have hmono : ∀ {m n x}, m ≤ n → D^[m] x = 0 → D^[n] x = 0 := fun {m n x} hmn h => by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hmn
    rw [Function.iterate_add_apply, h, h0]
  have hadd : ∀ x y, (∃ n, D^[n] x = 0) → (∃ n, D^[n] y = 0) → ∃ n, D^[n] (x + y) = 0 := by
    rintro x y ⟨m, hm⟩ ⟨n, hn⟩
    refine ⟨max m n, ?_⟩
    rw [iterate_map_add, hmono (le_max_left _ _) hm, hmono (le_max_right _ _) hn, add_zero]
  have hmul : ∀ N m n x y, m + n = N → D^[m] x = 0 → D^[n] y = 0 → ∃ k, D^[k] (x * y) = 0 := by
    intro N
    induction N with
    | zero =>
      intro m n x y h hx _
      obtain rfl : m = 0 := by omega
      exact ⟨0, by simp [show x = 0 from hx]⟩
    | succ N ih =>
      intro m n x y h hx hy
      rcases m with _ | m
      · exact ⟨0, by simp [show x = 0 from hx]⟩
      rcases n with _ | n
      · exact ⟨0, by simp [show y = 0 from hy]⟩
      obtain ⟨k, hk⟩ := hadd _ _ (ih (m + 1) n x (D y) (by omega) hx hy)
        (ih (n + 1) m y (D x) (by omega) hy hx)
      exact ⟨k + 1, by rw [Function.iterate_succ_apply, verticalDer_mul, hk]⟩
  induction x using SymmetricAlgebra.induction with
  | algebraMap a => exact ⟨1, verticalDer_section v hv a⟩
  | ι ω =>
    obtain ⟨a, ha⟩ := verticalDer_ι v hv ω
    exact ⟨2, by
      change D (D _) = 0
      rw [ha]; exact verticalDer_section v hv a⟩
  | mul x y hx hy =>
    obtain ⟨m, hm⟩ := hx
    obtain ⟨n, hn⟩ := hy
    exact hmul _ m n x y rfl hm hn
  | add x y hx hy => exact hadd x y hx hy

variable (R A) in
/-- The invariant point `u · ℓ⁻¹`; its `ε`-part at `b` is the invariant form `∑ S(b₂) db₁`. -/
noncomputable def invariantPoint : A →ₐ[R] DualNumber (tangentAlgebra R A) :=
  mulHom (R := R) (H := A) (S := DualNumber (tangentAlgebra R A)) (universalPoint R A)
    ((TrivSqZeroExt.inlAlgHom R _ _).comp ((tangentSection R A).comp antipodeAlgHom))

lemma fst_invariantPoint : (TrivSqZeroExt.fstHom R _ _).comp (invariantPoint R A) =
    oneHom (R := R) (H := A) (S := tangentAlgebra R A) := by
  refine (comp_mulHom (R := R) (A := A) (B := DualNumber (tangentAlgebra R A)) _ _ _).trans ?_
  refine Eq.trans ?_ (mul_inv_points (R := R) (A := A) (tangentSection R A))
  congr 1
  ext a
  simp
  rfl

/-- `D s = v(b)` for the invariant form `s` at `b`. -/
lemma verticalDer_invariant (b : A) :
    verticalDer v hv (invariantPoint R A b).snd = algebraMap R _ (v b) := by
  have h : (dualMap (verticalFlow v hv)).comp (invariantPoint R A) =
      mulHom (R := R) (H := A) (S := DualNumber (DualNumber (tangentAlgebra R A)))
        (shiftPoint v hv)
        ((dualMap (TrivSqZeroExt.inlAlgHom R _ _)).comp (invariantPoint R A)) := by
    refine (comp_mulHom (R := R) (A := A) (B := DualNumber (tangentAlgebra R A))
      (B' := DualNumber (DualNumber (tangentAlgebra R A))) _ _ _).trans ?_
    have h1 := flow_universal v hv
    rw [pointOf, pointOf] at h1
    rw [h1, mulHom_dual_assoc]
    congr 1
    refine Eq.trans ?_ (comp_mulHom (R := R) (A := A) (B := DualNumber (tangentAlgebra R A))
      (B' := DualNumber (DualNumber (tangentAlgebra R A))) _ _ _).symm
    congr 1
    refine AlgHom.ext fun a => TrivSqZeroExt.ext ?_ ?_
    · simp [flow_section]
    · simp
  have h2 := congrArg (fun z => TrivSqZeroExt.snd (TrivSqZeroExt.snd z)) (DFunLike.congr_fun h b)
  have h3 : ((dualMap (verticalFlow v hv)) (invariantPoint R A b)).snd =
      verticalFlow v hv (invariantPoint R A b).snd := dualMap_snd _ _
  rw [verticalDer_apply, ← h3]
  refine h2.trans ((snd_snd_shift v hv (invariantPoint R A) b).trans ?_)
  rw [fst_invariantPoint, toLinearMap_oneHom]
  have h4 := convL_unit_right (S := tangentAlgebra R A) ((Algebra.linearMap R _).comp v)
  refine Eq.trans ?_ (LinearMap.congr_fun h4 b)
  simp only [LinearMap.comp_apply]
  generalize Coalgebra.comul (R := R) b = y
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp [Algebra.smul_def]
  | add y z hy hz => simp only [map_add, hy, hz]

/-- A left integral kills every `D x`. -/
lemma integral_comp_verticalDer (lam : tangentAlgebra R A →ₗ[R] R)
    (hint : ∀ t, LinearMap.lTensor _ lam (tangentComul R A t) = 1 ⊗ₜ[R] lam t)
    (x : tangentAlgebra R A) : lam (verticalDer v hv x) = 0 := by
  let w : tangentAlgebra R A →ₗ[R] R :=
    (TrivSqZeroExt.sndHom R R) ∘ₗ (verticalPoint v hv).toLinearMap
  have hw : w 1 = 0 := by simp [w]
  have key : ∀ y : tangentAlgebra R A ⊗[R] tangentAlgebra R A,
      lam ((productMap ((dualMap (Algebra.ofId R (tangentAlgebra R A))).comp (verticalPoint v hv))
        (TrivSqZeroExt.inlAlgHom R _ _) y).snd) =
      TensorProduct.lid R R (w.rTensor R (LinearMap.lTensor _ lam y)) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul a b =>
      rw [productMap_apply_tmul]
      simp [w, Algebra.ofId_apply, ← Algebra.smul_def]
    | add y z hy hz => simp only [map_add, TrivSqZeroExt.snd_add, hy, hz]
  refine (key (tangentComul R A x)).trans ?_
  rw [hint, LinearMap.rTensor_tmul, hw]; simp

include hv in
/-- **No integral on the tangent group.** Over a `ℚ`-algebra, if some tangent vector `v` at the
unit takes the value `1`, every left integral on `T(A)` is zero. -/
theorem tangent_no_integral [Algebra ℚ R] (b : A) (hb : v b = 1)
    (lam : tangentAlgebra R A →ₗ[R] R)
    (hint : ∀ t, LinearMap.lTensor _ lam (tangentComul R A t) = 1 ⊗ₜ[R] lam t) : lam = 0 := by
  have hs := surjective_of_slice (verticalDer v hv) (verticalDer_mul v hv)
    (invariantPoint R A b).snd (by rw [verticalDer_invariant, hb, map_one])
    (verticalDer_nilpotent v hv)
  refine LinearMap.ext fun t => ?_
  obtain ⟨x, rfl⟩ := hs t
  exact integral_comp_verticalDer v hv lam hint x

end NoIntegral

/-- Over a `ℚ`-algebra `R`, if a tangent vector at the unit takes a unit value, then `𝒪(TG)` has no
nonzero left integral. Over a field of characteristic zero the hypothesis says `Lie(G) ≠ 0`. -/
-- Ref: [leitner2026] lifting-and-descent/jet-prolongation
theorem tangent_no_integral_of_isUnit {R A : Type*} [CommRing R] [Algebra ℚ R] [CommRing A]
    [HopfAlgebra R A] (v : A →ₗ[R] R)
    (hv : ∀ x y, v (x * y) =
      Coalgebra.counit (R := R) x * v y + Coalgebra.counit (R := R) y * v x)
    (b : A) (hb : IsUnit (v b)) (lam : tangentAlgebra R A →ₗ[R] R)
    (hint : ∀ t, LinearMap.lTensor _ lam (tangentComul R A t) = 1 ⊗ₜ[R] lam t) : lam = 0 := by
  obtain ⟨u, hu⟩ := hb
  refine tangent_no_integral ((↑u⁻¹ : R) • v) (fun x y => ?_) b ?_ lam hint
  · simp only [LinearMap.smul_apply, smul_eq_mul, hv]; ring
  · simp [← hu]

end QOU.LiftingDescent
