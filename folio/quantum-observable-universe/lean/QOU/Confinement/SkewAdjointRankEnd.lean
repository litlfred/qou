import Mathlib.Algebra.Lie.Rank
import Mathlib.Algebra.Lie.SkewAdjoint
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import QOU.Confinement.CommutantDimension

/-!
# A lower bound on the rank of the skew-adjoint Lie algebra of a form, basis-free

Let `B` be a nondegenerate bilinear form on a finite-dimensional vector space `V` with
`B y x = c · B x y` for a fixed `c` with `c² = 1` (symmetric for `c = 1`, alternating-type for
`c = −1`). Its skew-adjoint endomorphisms form the Lie algebra `skewAdjointLieSubalgebra B`
(`𝔰𝔬(B)` or `𝔰𝔭(B)`). If that Lie algebra contains an invertible element and `2 ≠ 0` in an
infinite field, its rank is at least `dim V / 2`.

The proof is the matrix argument of `LieRankSp` written over `Module.End` (owner ruling
2026-12-19): the `B`-adjoint `τ` is an anti-involution of `End(V)`, the skew-adjoint algebra is
`{τ y = −y}`, and for invertible skew `x` the map `y ↦ (y − τy, x(y + τy))` embeds the
commutant of `x` (dimension `≥ dim V`) into two copies of its skew-adjoint part. A regular
element can be chosen invertible, because the constant term of the characteristic polynomial
is a nonzero polynomial function on the Lie algebra.

Tier: proved.
-/

namespace QOU.Atomicity.SkewAdjointRank

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

open Module LieAlgebra LieSubalgebra LinearMap.BilinForm

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
  (B : LinearMap.BilinForm K V) (hB : B.Nondegenerate)

/-- The `B`-adjoint: `B (τ f x) y = B x (f y)`. -/
noncomputable def tau (f : Module.End K V) : Module.End K V :=
  B.leftAdjointOfNondegenerate hB f

variable {B hB}

theorem tau_apply_left (f : Module.End K V) (x y : V) : B (tau B hB f x) y = B x (f y) :=
  isAdjointPairLeftAdjointOfNondegenerate B hB f x y

theorem eq_tau_iff (g f : Module.End K V) : g = tau B hB f ↔ ∀ x y, B (g x) y = B x (f y) :=
  ((isAdjointPair_iff_eq_of_nondegenerate B hB g f).symm.trans Iff.rfl)

theorem tau_mul (f g : Module.End K V) : tau B hB (f * g) = tau B hB g * tau B hB f := by
  symm; rw [eq_tau_iff]; intro x y
  simp [Module.End.mul_apply, tau_apply_left]

theorem tau_add (f g : Module.End K V) : tau B hB (f + g) = tau B hB f + tau B hB g := by
  symm; rw [eq_tau_iff]; intro x y
  simp [tau_apply_left]

theorem tau_smul (a : K) (f : Module.End K V) : tau B hB (a • f) = a • tau B hB f := by
  symm; rw [eq_tau_iff]; intro x y
  simp [tau_apply_left]

theorem tau_neg (f : Module.End K V) : tau B hB (-f) = -tau B hB f := by
  symm; rw [eq_tau_iff]; intro x y
  simp [tau_apply_left]

theorem tau_sub (f g : Module.End K V) : tau B hB (f - g) = tau B hB f - tau B hB g := by
  rw [sub_eq_add_neg, tau_add, tau_neg, ← sub_eq_add_neg]

theorem tau_tau {c : K} (hc : c * c = 1) (hsym : ∀ x y, B y x = c * B x y)
    (f : Module.End K V) : tau B hB (tau B hB f) = f := by
  symm; rw [eq_tau_iff]; intro x y
  rw [hsym (tau B hB f y) x, tau_apply_left, hsym (f x) y, ← mul_assoc, hc, one_mul]

theorem mem_skew_iff (f : Module.End K V) :
    f ∈ skewAdjointLieSubalgebra B ↔ tau B hB f = -f := by
  change f ∈ B.skewAdjointSubmodule ↔ _
  rw [LinearMap.mem_skewAdjointSubmodule]
  change (∀ x y, B (f x) y = B x ((-f) y)) ↔ _
  constructor
  · intro h
    have : f = tau B hB (-f) := (eq_tau_iff f (-f)).mpr h
    rw [tau_neg] at this
    nth_rewrite 2 [this]
    rw [neg_neg]
  · intro h x y
    have h' : -f = tau B hB f := h.symm
    have := tau_apply_left (B := B) (hB := hB) f x y
    rw [← h'] at this
    simp only [LinearMap.neg_apply, map_neg, LinearMap.neg_apply] at this ⊢
    linear_combination -this

/-! ## The commutant bound at an invertible skew element -/

/-- The skew-adjoint part of the commutant of `x`. -/
def skewCommutant (B : LinearMap.BilinForm K V) (x : Module.End K V) :
    Submodule K (Module.End K V) :=
  Commutant.commutant x ⊓ (skewAdjointLieSubalgebra B).toSubmodule

include hB in
theorem finrank_le_two_mul_finrank_skewCommutant {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (x : Module.End K V)
    (hx : x ∈ skewAdjointLieSubalgebra B) (hu : IsUnit x) (h2 : (2 : K) ≠ 0) :
    finrank K V ≤ 2 * finrank K (skewCommutant B x) := by
  have hτx : tau B hB x = -x := (mem_skew_iff x).mp hx
  have hτC : ∀ y, x * y = y * x → x * tau B hB y = tau B hB y * x := by
    intro y hy
    have := congrArg (tau B hB) hy
    rw [tau_mul, tau_mul, hτx, mul_neg, neg_mul, neg_inj] at this
    exact this.symm
  have hA : ∀ y : Commutant.commutant x, ((y : Module.End K V) - tau B hB y) ∈
      skewCommutant B x := by
    intro y
    have hy : x * y.1 = y.1 * x := Commutant.mem_commutant.mp y.2
    refine ⟨Commutant.mem_commutant.mpr (by rw [mul_sub, sub_mul, hy, hτC _ hy]), ?_⟩
    show _ ∈ skewAdjointLieSubalgebra B
    rw [mem_skew_iff (hB := hB), tau_sub, tau_tau hc hsym, neg_sub]
  have hBm : ∀ y : Commutant.commutant x, (x * ((y : Module.End K V) + tau B hB y)) ∈
      skewCommutant B x := by
    intro y
    have hy : x * y.1 = y.1 * x := Commutant.mem_commutant.mp y.2
    have hz : x * ((y : Module.End K V) + tau B hB y) = ((y : Module.End K V) + tau B hB y) * x := by
      rw [mul_add, add_mul, hy, hτC _ hy]
    refine ⟨Commutant.mem_commutant.mpr (by rw [hz, ← mul_assoc, hz]), ?_⟩
    show _ ∈ skewAdjointLieSubalgebra B
    rw [mem_skew_iff (hB := hB), tau_mul, tau_add, tau_tau hc hsym, hτx, add_comm (tau B hB _),
      mul_neg, hz]
  let Ψ : Commutant.commutant x →ₗ[K] skewCommutant B x × skewCommutant B x :=
    { toFun := fun y => (⟨_, hA y⟩, ⟨_, hBm y⟩)
      map_add' := by
        intro a b; ext <;> simp [tau_add, mul_add] <;> abel
      map_smul' := by
        intro a f; ext <;> simp [tau_smul, smul_sub, mul_add] }
  have hinj : Function.Injective Ψ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro y hy
    have h1 : y.1 - tau B hB y.1 = 0 :=
      congrArg (fun p : skewCommutant B x × skewCommutant B x => (p.1.1 : Module.End K V)) hy
    have h2' : x * (y.1 + tau B hB y.1) = 0 :=
      congrArg (fun p : skewCommutant B x × skewCommutant B x => (p.2.1 : Module.End K V)) hy
    have h3 : y.1 + tau B hB y.1 = 0 := hu.mul_left_cancel (h2'.trans (mul_zero x).symm)
    have h4 : (2 : K) • y.1 = 0 := by
      rw [two_smul]
      calc y.1 + y.1 = (y.1 - tau B hB y.1) + (y.1 + tau B hB y.1) := by abel
        _ = 0 := by rw [h1, h3, add_zero]
    exact Subtype.ext ((smul_eq_zero.mp h4).resolve_left h2)
  have hC := Commutant.finrank_le_finrank_commutant x
  have hle := LinearMap.finrank_le_finrank_of_injective hinj
  rw [Module.finrank_prod] at hle
  omega

instance : Module.Finite K (skewAdjointLieSubalgebra B) :=
  Module.Finite.of_injective (skewAdjointLieSubalgebra B).toSubmodule.subtype
    Subtype.val_injective

include hB in
theorem finrank_le_two_mul_finrank_engel {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (x : skewAdjointLieSubalgebra B)
    (hu : IsUnit (x : Module.End K V)) (h2 : (2 : K) ≠ 0) :
    finrank K V ≤ 2 * finrank K (engel K x) := by
  refine (finrank_le_two_mul_finrank_skewCommutant (hB := hB) hc hsym (x : Module.End K V)
    x.2 hu h2).trans (Nat.mul_le_mul_left 2 ?_)
  let φ : skewCommutant B (x : Module.End K V) →ₗ[K] engel K x :=
    { toFun := fun y => ⟨⟨y, y.2.2⟩, by
        rw [mem_engel_iff]
        refine ⟨1, ?_⟩
        apply Subtype.ext
        have hc' : x.1 * y.1 = y.1 * x.1 := Commutant.mem_commutant.mp y.2.1
        simp [LieRing.of_associative_ring_bracket, hc']⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b h => by
    have := congrArg (fun z : engel K x => (z.1.1 : Module.End K V)) h
    exact Subtype.ext this)

/-! ## A regular element can be taken invertible -/

/-- Over an infinite field a regular element can avoid the zero set of any nonzero polynomial in
the coordinates of a basis. -/
theorem exists_isRegular_eval_ne_zero {L : Type*} [LieRing L] [LieAlgebra K L]
    [Module.Finite K L] [Infinite K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : Basis ι K L) (D : MvPolynomial ι K) (hD : D ≠ 0) :
    ∃ x : L, LieAlgebra.IsRegular K x ∧ MvPolynomial.eval (b.repr x) D ≠ 0 := by
  by_contra hcon
  push_neg at hcon
  have hP := LieAlgebra.polyCharpoly_coeff_rank_ne_zero K L b
  apply mul_ne_zero hP hD
  apply MvPolynomial.funext
  intro c
  let x : L := b.equivFun.symm c
  have hx : (b.repr x : ι → K) = c := by
    funext i
    rw [← Basis.equivFun_apply, LinearEquiv.apply_symm_apply]
  rw [map_mul, map_zero]
  by_cases hc : MvPolynomial.eval c
      ((LinearMap.polyCharpoly (LieAlgebra.ad K L).toLinearMap b).coeff (LieAlgebra.rank K L)) = 0
  · rw [hc, zero_mul]
  · have hreg : LieAlgebra.IsRegular K x := by
      rw [LieAlgebra.isRegular_iff_coeff_polyCharpoly_rank_ne_zero K b x, hx]
      exact hc
    have := hcon x hreg
    rw [hx] at this
    rw [this, mul_zero]

open Cardinal in
/-- Over a field with at least `dim L + m` elements, a regular element can avoid the zero set of
a nonzero homogeneous polynomial of degree `m` in the coordinates of a basis. -/
theorem exists_isRegular_eval_ne_zero_of_card {L : Type*} [LieRing L] [LieAlgebra K L]
    [Module.Finite K L] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : Basis ι K L) (D : MvPolynomial ι K) (m : ℕ) (hDh : D.IsHomogeneous m) (hD : D ≠ 0)
    (hK : ((finrank K L + m : ℕ) : Cardinal) ≤ #K) :
    ∃ x : L, LieAlgebra.IsRegular K x ∧ MvPolynomial.eval (b.repr x) D ≠ 0 := by
  let P := (LinearMap.polyCharpoly (LieAlgebra.ad K L).toLinearMap b).coeff (LieAlgebra.rank K L)
  have hP : P ≠ 0 := LieAlgebra.polyCharpoly_coeff_rank_ne_zero K L b
  have hPh : P.IsHomogeneous (finrank K L - LieAlgebra.rank K L) :=
    LinearMap.polyCharpoly_coeff_isHomogeneous _ b _ _
      (by have := LieAlgebra.rank_le_finrank K L; omega)
  have hle : finrank K L - LieAlgebra.rank K L + m ≤ finrank K L + m := by omega
  obtain ⟨c, hc⟩ : ∃ c : ι → K, MvPolynomial.eval c (P * D) ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    exact mul_ne_zero hP hD ((hPh.mul hDh).eq_zero_of_forall_eval_eq_zero_of_le_card hcon
      ((Nat.cast_le.mpr hle).trans hK))
  rw [map_mul] at hc
  let x : L := b.equivFun.symm c
  have hx : (b.repr x : ι → K) = c := by
    funext i
    rw [← Basis.equivFun_apply, LinearEquiv.apply_symm_apply]
  refine ⟨x, ?_, by rw [hx]; exact right_ne_zero_of_mul hc⟩
  rw [LieAlgebra.isRegular_iff_coeff_polyCharpoly_rank_ne_zero K b x, hx]
  exact left_ne_zero_of_mul hc

theorem finrank_le_sq_of_submodule (L : Submodule K (Module.End K V)) :
    finrank K L ≤ finrank K V ^ 2 := by
  have := Submodule.finrank_le L
  rwa [Module.finrank_linearMap, ← sq] at this

include hB in
open Cardinal in
/-- **Lower bound, finite fields.** As `finrank_le_two_mul_rank`, over any field with at least
`(dim V)² + dim V` elements. -/
theorem finrank_le_two_mul_rank_of_card {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (h2 : (2 : K) ≠ 0)
    (hK : ((finrank K V ^ 2 + finrank K V : ℕ) : Cardinal) ≤ #K)
    (hunit : ∃ u ∈ skewAdjointLieSubalgebra B, IsUnit u) :
    finrank K V ≤ 2 * LieAlgebra.rank K (skewAdjointLieSubalgebra B) := by
  let L := skewAdjointLieSubalgebra B
  let b := Module.Free.chooseBasis K L
  let incl : L →ₗ[K] Module.End K V := L.toSubmodule.subtype
  let D := (LinearMap.polyCharpoly incl b).coeff 0
  have hDh : D.IsHomogeneous (finrank K V) :=
    LinearMap.polyCharpoly_coeff_isHomogeneous _ b _ _ (zero_add _)
  have hdet : ∀ y : L, MvPolynomial.eval (b.repr y) D = 0 →
      ¬ IsUnit (y : Module.End K V) := by
    intro y hy hu
    rw [LinearMap.polyCharpoly_coeff_eval] at hy
    have := (LinearMap.isUnit_iff_isUnit_det _).mp hu
    rw [LinearMap.det_eq_sign_charpoly_coeff] at this
    exact this.ne_zero (by rw [show (LinearMap.charpoly (y : Module.End K V)).coeff 0 = 0 from hy, mul_zero])
  have hD : D ≠ 0 := by
    obtain ⟨u, hu, huu⟩ := hunit
    intro h
    exact hdet ⟨u, hu⟩ (by rw [h, map_zero]) huu
  have hL : finrank K L ≤ finrank K V ^ 2 := finrank_le_sq_of_submodule L.toSubmodule
  have hLK : ((finrank K L + finrank K V : ℕ) : Cardinal) ≤ #K :=
    (Nat.cast_le.mpr (by omega)).trans hK
  obtain ⟨x, hreg, hx⟩ := exists_isRegular_eval_ne_zero_of_card b D _ hDh hD hLK
  have hux : IsUnit (x : Module.End K V) := by
    rw [LinearMap.polyCharpoly_coeff_eval] at hx
    rw [LinearMap.isUnit_iff_isUnit_det, LinearMap.det_eq_sign_charpoly_coeff, isUnit_iff_ne_zero]
    exact mul_ne_zero (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)) (by simp only [incl] at hx; exact hx)
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hreg]
  exact finrank_le_two_mul_finrank_engel (hB := hB) hc hsym x hux h2

include hB in
/-- **Lower bound.** If the skew-adjoint Lie algebra of `B` contains an invertible element, then
over an infinite field with `2 ≠ 0` its rank is at least `dim V / 2`. -/
theorem finrank_le_two_mul_rank [Infinite K] {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (h2 : (2 : K) ≠ 0)
    (hunit : ∃ u ∈ skewAdjointLieSubalgebra B, IsUnit u) :
    finrank K V ≤ 2 * LieAlgebra.rank K (skewAdjointLieSubalgebra B) := by
  let L := skewAdjointLieSubalgebra B
  let b := Module.Free.chooseBasis K L
  let incl : L →ₗ[K] Module.End K V := L.toSubmodule.subtype
  let D := (LinearMap.polyCharpoly incl b).coeff 0
  have hdet : ∀ y : L, MvPolynomial.eval (b.repr y) D = 0 →
      ¬ IsUnit (y : Module.End K V) := by
    intro y hy hu
    rw [LinearMap.polyCharpoly_coeff_eval] at hy
    have := (LinearMap.isUnit_iff_isUnit_det _).mp hu
    rw [LinearMap.det_eq_sign_charpoly_coeff] at this
    exact this.ne_zero (by rw [show (LinearMap.charpoly (y : Module.End K V)).coeff 0 = 0 from hy, mul_zero])
  have hD : D ≠ 0 := by
    obtain ⟨u, hu, huu⟩ := hunit
    intro h
    exact hdet ⟨u, hu⟩ (by rw [h, map_zero]) huu
  obtain ⟨x, hreg, hx⟩ := exists_isRegular_eval_ne_zero b D hD
  have hux : IsUnit (x : Module.End K V) := by
    rw [LinearMap.polyCharpoly_coeff_eval] at hx
    rw [LinearMap.isUnit_iff_isUnit_det, LinearMap.det_eq_sign_charpoly_coeff, isUnit_iff_ne_zero]
    exact mul_ne_zero (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)) (by simp only [incl] at hx; exact hx)
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hreg]
  exact finrank_le_two_mul_finrank_engel (hB := hB) hc hsym x hux h2

end QOU.Atomicity.SkewAdjointRank
