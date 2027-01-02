import Mathlib.Algebra.Star.Unitary
import MathlibExt.LieCohomology.PairDimension
import MathlibExt.LieCohomology.PlaceCount
import MathlibExt.LieCohomology.UnitaryFormCount.NormOne

/-!
# The relative Lie algebra cohomology of an algebra with involution

Let `A` be an algebra with involution over a commutative ring `R` in which `2` is a unit. The Lie algebra
`A` is the sum of the skew-adjoint elements `K` (`skewLie`) and the self-adjoint elements, and the unitary
elements act on it by conjugation (`starUnitaryConj`). This is a symmetric pair (`isPair_star`), and its
relative cohomology with trivial coefficients is given by the invariant alternating forms on the
self-adjoint elements.

Let `A ≃ ∏ End(V i)` over a finite family of places, as in `MathlibExt.LieCohomology.UnitaryFormCount`, with
`r₁` places equal to `R` and `r₂` quadratic ones, all `V i` of rank at least `N`. Let `T` be a commutative
`R`-algebra that receives all places, and `M` a `T`-module on which `A` acts trivially.

* `relCohomology_star_places`: for `n ≤ N`, `Hⁿ(A, K; M)` is a sum of copies of `M`, and their number is the
  coefficient of `Xⁿ` in `(∏_j (1 + X^{4j+1}))^{r₁} (∏_j (1 + X^{2j+1}))^{r₂}`. This holds over every
  commutative ring `R` in which `2` is a unit.
* `finrank_relCohomology_star_normOne`: over a principal ideal domain, the rank for the kernel of any trace
  that is invariant under the involution and has a unit as its value at `1`, with one factor `1 + X`
  removed.

Reference: A. Borel, *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7 (1974), 235–272.
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

section Pair

variable (R : Type*) [CommRing R] [StarRing R] [TrivialStar R] (A : Type u) [Ring A] [StarRing A]
variable [Algebra R A] [StarModule R A]

/-- The Lie algebra of the skew-adjoint elements. -/
def skewLie : LieSubalgebra R A where
  carrier := {x | star x = -x}
  zero_mem' := (star_zero A).trans neg_zero.symm
  add_mem' {x y} hx hy := by
    change star (x + y) = -(x + y)
    rw [star_add, hx, hy, neg_add]
  smul_mem' r x hx := by
    change star (r • x) = -(r • x)
    rw [star_smul, star_trivial, hx, smul_neg]
  lie_mem' {x y} hx hy := by
    change star (x * y - y * x) = -(x * y - y * x)
    rw [star_sub, star_mul, star_mul, hx, hy]
    simp only [neg_mul_neg, neg_sub]

variable {A} in
theorem mem_skewLie {x : A} : x ∈ skewLie R A ↔ star x = -x := Iff.rfl

/-- Conjugation by a unitary element. -/
def starUnitaryConj (v : unitary A) : A →ₗ⁅R⁆ A where
  toFun X := v * X * star (v : A)
  map_add' X Y := by rw [mul_add, add_mul]
  map_smul' r X := by rw [RingHom.id_apply, mul_smul_comm, smul_mul_assoc]
  map_lie' {X Y} := by
    have h : ∀ B C : A, (v : A) * (B * C) * star (v : A) =
        v * B * star (v : A) * (v * C * star (v : A)) := fun B C => by
      rw [mul_assoc (v * B : A), ← mul_assoc (star (v : A)), ← mul_assoc (star (v : A)),
        Unitary.coe_star_mul_self, one_mul, mul_assoc (v : A), mul_assoc (v : A), mul_assoc B]
    change (v : A) * (X * Y - Y * X) * star (v : A) = _ * _ - _ * _
    rw [mul_sub, sub_mul, h, h]

omit [StarRing R] [TrivialStar R] [StarModule R A] in
theorem starUnitaryConj_apply (v : unitary A) (X : A) :
    starUnitaryConj R A v X = v * X * star (v : A) := rfl

/-- **An algebra with involution is a symmetric pair.** -/
theorem isPair_star (hu : IsUnit (2 : R)) :
    IsPair (skewLie R A) (selfAdjoint.submodule R A) (starUnitaryConj R A) where
  isCompl := by
    obtain ⟨c, hc⟩ := hu.exists_left_inv
    refine IsCompl.of_eq (eq_bot_iff.mpr ?_) (eq_top_iff.mpr ?_)
    · rintro x ⟨h1, h2⟩
      have h3 : (2 : R) • x = 0 := by
        rw [two_smul]
        nth_rewrite 1 [← show star x = x from h2]
        rw [show star x = -x from h1, neg_add_cancel]
      rw [Submodule.mem_bot, ← one_smul R x, ← hc, mul_smul, h3, smul_zero]
    · intro x _
      have h3 : x = c • (x - star x) + c • (x + star x) := by
        rw [← smul_add, sub_add_add_cancel, ← two_smul R x, smul_smul, hc, one_smul]
      rw [h3]
      refine Submodule.add_mem_sup (Submodule.smul_mem _ _ ?_) (Submodule.smul_mem _ _ ?_)
      · change star (x - star x) = -(x - star x)
        rw [star_sub, star_star, neg_sub]
      · change star (x + star x) = x + star x
        rw [star_add, star_star, add_comm]
  lie_KP x hx y hy := by
    change star (x * y - y * x) = x * y - y * x
    rw [star_sub, star_mul, star_mul, show star x = -x from hx, show star y = y from hy, mul_neg,
      neg_mul, sub_neg_eq_add, neg_add_eq_sub]
  lie_PP x hx y hy := by
    change star (x * y - y * x) = -(x * y - y * x)
    rw [star_sub, star_mul, star_mul, show star x = x from hx, show star y = y from hy, neg_sub]
  symm_K v x hx := by
    change star (v * x * star (v : A)) = -(v * x * star (v : A))
    rw [star_mul, star_mul, star_star, show star x = -x from hx, neg_mul, mul_neg, mul_assoc]
  symm_P v x hx := by
    change star (v * x * star (v : A)) = v * x * star (v : A)
    rw [star_mul, star_mul, star_star, show star x = x from hx, mul_assoc]
  exists_id := ⟨1, fun x => by
    rw [starUnitaryConj_apply, OneMemClass.coe_one, star_one, one_mul, mul_one]⟩

theorem pairDer_skewLie : pairDer (skewLie R A) (selfAdjoint.submodule R A) = commDer R A := rfl

theorem pairSubst_starUnitaryConj :
    pairSubst (starUnitaryConj R A) (selfAdjoint.submodule R A) = unitarySubst R A := by
  refine Set.ext fun a => ⟨?_, ?_⟩
  · rintro ⟨v, hv⟩
    exact ⟨v, Unitary.coe_star_mul_self v, Unitary.coe_mul_star_self v, hv⟩
  · rintro ⟨v, h₁, h₂, hv⟩
    exact ⟨⟨v, Unitary.mem_iff.mpr ⟨h₁, h₂⟩⟩, hv⟩

end Pair

section Cohomology

variable {R : Type*} [CommRing R] [StarRing R] [TrivialStar R] {A : Type u} [Ring A] [StarRing A]
variable [Algebra R A] [StarModule R A] {T : Type*} [CommRing T] [Algebra R T]
variable (M : Type u) [AddCommGroup M] [Module R M] [Module T M] [IsScalarTower R T M]
variable [LieRingModule A M] [LieModule R A M] [LieModule.IsTrivial A M]

variable (R A) in
/-- The relative cohomology `Hⁿ(A, K; M)` of an algebra with involution, for its skew-adjoint elements `K`
and the group of its unitary elements, with coefficients in a module with trivial action. -/
noncomputable abbrev starCohomology (n : ℕ) : ModuleCat R :=
  relCohomology (skewLie R A) (trivialSymmetries (starUnitaryConj R A) M) n

omit [Module T M] [IsScalarTower R T M] [LieModule R A M] in
/-- The count for the pair of an algebra with involution. -/
theorem HasCount.pair_star {N : ℕ} {φ : PowerSeries ℕ}
    (hc : HasCount T (commDer R A) (unitarySubst R A) N φ) :
    HasCount T (pairDer (skewLie R A) (selfAdjoint.submodule R A))
      (pairSubst (trivialSymmetries (starUnitaryConj R A) M).onLie (selfAdjoint.submodule R A)) N φ :=
  (pairSubst_starUnitaryConj R A).symm ▸ hc

omit [LieModule R A M] in
/-- **A trace of an algebra with involution** that is invariant under the involution is a trace form for
the pair. -/
theorem isTraceForm_star (hu : IsUnit (2 : R)) {τ : A →ₗ[R] R} (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (hs : ∀ x, τ (star x) = τ x) :
    IsTraceForm (skewLie R A) (trivialSymmetries (starUnitaryConj R A) M).onLie τ where
  map_lie x y := by
    change τ (x * y - y * x) = 0
    rw [map_sub, hτ, sub_self]
  map_K x hx := by
    have h1 : 2 * τ x = 0 := by
      rw [two_mul]
      nth_rewrite 1 [← hs x]
      rw [(mem_skewLie R).mp hx, map_neg, neg_add_cancel]
    exact hu.mul_left_cancel (h1.trans (mul_zero _).symm)
  map_symm v x := by
    change τ (v * x * star (v : A)) = τ x
    rw [hτ, ← mul_assoc, Unitary.coe_star_mul_self, one_mul]

/-- **The rank for the elements of trace zero.** If the count for `A` is `(1 + X) ψ`, and the value of the
trace at `1` is a unit, the relative cohomology of the kernel of the trace is counted by `ψ`. -/
theorem finrank_starCohomology_ker [IsDomain R] [IsPrincipalIdealRing R] [Module.Finite R M]
    [Module.Free R M] (hu : IsUnit (2 : R)) {τ : A →ₗ[R] R} (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (hs : ∀ x, τ (star x) = τ x) (h1 : IsUnit (τ 1)) {N : ℕ} {ψ : PowerSeries ℕ}
    (hc : HasCount T (commDer R A) (unitarySubst R A) N ((1 + PowerSeries.X) * ψ)) {n : ℕ}
    (hn : n ≤ N) :
    Module.Finite R (relCohomology (isTraceForm_star M hu hτ hs).kerK
        (isTraceForm_star M hu hτ hs).kerSymmetries n) ∧
      Module.finrank R (relCohomology (isTraceForm_star M hu hτ hs).kerK
        (isTraceForm_star M hu hτ hs).kerSymmetries n) =
          PowerSeries.coeff n ψ * Module.finrank R M := by
  obtain ⟨c, h2⟩ := h1.exists_left_inv
  have h3 : ∀ x : A, ⁅x, c • (1 : A)⁆ = 0 := fun x => by
    change x * (c • (1 : A)) - c • (1 : A) * x = 0
    rw [mul_smul_comm, smul_mul_assoc, mul_one, one_mul, sub_self]
  refine IsTraceForm.finrank_relCohomology_ker (isTraceForm_star M hu hτ hs) (z := c • 1)
    (isPair_star R A hu).isSymmetricPair ((selfAdjoint.submodule R A).smul_mem c (star_one A)) ?_
    (fun _ _ => rfl) (fun x _ => h3 x) (fun v => ?_) (isPair_star R A hu).exists_id (hc.pair_star M) hn
  · rw [map_smul, smul_eq_mul, h2]
  · change (v : A) * (c • (1 : A)) * star (v : A) = c • (1 : A)
    rw [mul_smul_comm, smul_mul_assoc, mul_one]
    exact congrArg (c • ·) (Unitary.coe_mul_star_self v)

variable {ι : Type} [Fintype ι] {S : ι → Type*} [∀ i, CommRing (S i)] [∀ i, StarRing (S i)]
variable [∀ i, Algebra R (S i)] {V : ι → Type u} [∀ i, AddCommGroup (V i)] [∀ i, Module (S i) (V i)]
variable [∀ i, Module R (V i)] [∀ i, IsScalarTower R (S i) (V i)]
variable [∀ i, StarRing (Module.End (S i) (V i))] {κ : ι → Type*} [∀ i, Fintype (κ i)]
variable {b : ∀ i, Module.Basis (κ i) (S i) (V i)} (hb : ∀ i, IsStarBasis (b i))
variable {re : ∀ i, S i →ₗ[R] R} (hS : ∀ i, IsPlace (re i)) (hu : IsUnit (2 : R))
variable (e : A ≃⋆ₐ[R] ∀ i, Module.End (S i) (V i)) (f : ∀ i, S i →ₐ[R] T) {N : ℕ}
variable (hN : ∀ i, N ≤ Fintype.card (κ i)) {n : ℕ} (hn : n ≤ N)
include hb hS hu e f hN hn

/-- **The relative cohomology for a product of places**, over a commutative ring. -/
theorem relCohomology_star_places [Nontrivial R] :
    Nonempty (starCohomology R A M n ≃ₗ[R]
      (Fin (PowerSeries.coeff n (placesSeries (realCount R S) (complexCount R S) N)) → M)) :=
  ((hasCount_places hb hS e f hN).pair_star M).relCohomology (isPair_star R A hu).isSymmetricPair
    (fun _ _ => rfl) hn

omit hu f hN hn [StarModule R A] [StarRing R] [TrivialStar R] in
/-- The sum of the real parts of the traces is invariant under the involution, so it is an example of `τ` in
`finrank_relCohomology_star_normOne`. -/
theorem placesTraceForm_star (x : A) : placesTraceForm re e (star x) = placesTraceForm re e x := by
  rw [placesTraceForm_apply, placesTraceForm_apply, map_star]
  refine Finset.sum_congr rfl fun i _ => ?_
  have : DecidableEq (κ i) := (Fintype.equivFin (κ i)).decidableEq
  have h : ∀ X : Module.End (S i) (V i), LinearMap.trace (S i) (V i) X = ∑ k, (b i).repr (X (b i k)) k :=
    fun X => by
      rw [LinearMap.trace_eq_matrix_trace (S i) (b i)]
      exact Finset.sum_congr rfl fun k _ => LinearMap.toMatrix_apply ..
  rw [← (hS i).re_star (LinearMap.trace (S i) (V i) (e x i)), h, h, star_sum]
  exact congrArg (re i) (Finset.sum_congr rfl fun k _ => hb i (e x i) k k)

omit hn in
/-- **The rank for the elements of trace zero in a product of places.** -/
theorem finrank_relCohomology_star_normOne [IsDomain R] [IsPrincipalIdealRing R] [Nonempty ι]
    [Module.Finite R M] [Module.Free R M] {τ : A →ₗ[R] R} (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (hs : ∀ x, τ (star x) = τ x) (h1 : IsUnit (τ 1)) {n : ℕ} (hn : n ≤ N) :
    Module.Finite R (relCohomology (isTraceForm_star M hu hτ hs).kerK
        (isTraceForm_star M hu hτ hs).kerSymmetries n) ∧
      Module.finrank R (relCohomology (isTraceForm_star M hu hτ hs).kerK
        (isTraceForm_star M hu hτ hs).kerSymmetries n) =
          PowerSeries.coeff n (normOneSeries (realCount R S) (complexCount R S) N) *
            Module.finrank R M := by
  have hr : 0 < realCount R S + complexCount R S := by
    rw [realCount_add_complexCount]
    exact Fintype.card_pos
  exact finrank_starCohomology_ker M hu hτ hs h1 (placesSeries_eq hr N ▸ hasCount_places hb hS e f hN) hn

end Cohomology

end LieCohomology
