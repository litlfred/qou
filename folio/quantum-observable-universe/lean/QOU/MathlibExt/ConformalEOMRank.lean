/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.Dimension.Localization
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.RingTheory.Finiteness.Finsupp
import QOU.MathlibExt.ConformalEOM

/-!
# Equations of motion as a graded quotient: the rank count

Tier A (`MathlibExt`) staging file; no `QOU.*` physics import and no physical input.
Post-transcription (stage `T3`: ranks of graded pieces). The ring-level part is
`QOU.MathlibExt.ConformalEOM`.

Over any integral domain `K`, for a nonzero weighted-homogeneous `f` of weight `e`:

* `mulMap`, `mulMap_injective`: multiplication by `f` from weight `m` to weight `m + e` is
  injective;
* `mem_range_mulMap_iff`: its range is exactly the multiples of `f` of weight `m + e`, so the
  quotient below is the weight-`(m + e)` piece of `K[σ] ⧸ (f)`;
* `finrank_quotient_add`, `finrank_quotient_add_ncard`: that piece has rank
  `N(m + e) − N(m)`, written additively, with `N` the monomial count;
* `box_quotient_count`: for the wave operator, derivatives of a free scalar modulo the
  equation of motion number `N(k + 2) − N(k)` at each Lorentz weight.
-/

set_option autoImplicit false

namespace ConformalEOM

open MvPolynomial

variable {K : Type*} [CommRing K] [IsDomain K] {σ : Type*} {M : Type*} [AddCommMonoid M]

/-- Multiplication by a weighted-homogeneous `f` of weight `e`, from weight `m` to `m + e`. -/
noncomputable def mulMap (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (m : M) :
    weightedHomogeneousSubmodule K w m →ₗ[K] weightedHomogeneousSubmodule K w (m + e) where
  toFun x := ⟨x * f, x.2.mul hf⟩
  map_add' x y := by ext1; simp [add_mul]
  map_smul' c x := by ext1; simp

omit [IsDomain K] in
theorem mulMap_apply (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (m : M) (x : weightedHomogeneousSubmodule K w m) :
    ((mulMap w hf m x : weightedHomogeneousSubmodule K w (m + e)) : MvPolynomial σ K) =
      x * f := rfl

/-- Multiplication by a nonzero polynomial is injective. -/
theorem mulMap_injective (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (hf0 : f ≠ 0) (m : M) :
    Function.Injective (mulMap w hf m) := by
  intro x y hxy
  have h : (x : MvPolynomial σ K) * f = y * f := congrArg Subtype.val hxy
  exact Subtype.ext (mul_right_cancel₀ hf0 h)

omit [IsDomain K] in
/-- A weighted piece with a finite monomial fibre is finite-dimensional. -/
theorem finite_of_fibre (w : σ → M) (m : M)
    (hfin : {d : σ →₀ ℕ | Finsupp.weight w d = m}.Finite) :
    Module.Finite K (weightedHomogeneousSubmodule K w m) := by
  let S : Set (σ →₀ ℕ) := {d | Finsupp.weight w d = m}
  haveI : Finite S := hfin.to_subtype
  haveI : Module.Finite K (S →₀ K) := Module.Finite.finsupp
  haveI : Module.Finite K (Finsupp.supported K K S) :=
    Module.Finite.equiv (Finsupp.supportedEquivFinsupp (M := K) (R := K) S).symm
  exact Module.Finite.equiv (R := K) (M := Finsupp.supported K K S) (LinearEquiv.ofEq _ _
    (weightedHomogeneousSubmodule_eq_finsupp_supported (R := K) w m).symm)

/-- **The `∂`-quotient count.** Modulo `f · (weight m)`, the weight-`(m + e)` piece has rank
`rank(m + e) − rank(m)`. -/
theorem finrank_quotient_add (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (hf0 : f ≠ 0) (m : M)
    (hfin : {d : σ →₀ ℕ | Finsupp.weight w d = m + e}.Finite) :
    Module.finrank K (weightedHomogeneousSubmodule K w (m + e) ⧸
        LinearMap.range (mulMap w hf m)) +
      Module.finrank K (weightedHomogeneousSubmodule K w m) =
      Module.finrank K (weightedHomogeneousSubmodule K w (m + e)) := by
  haveI := finite_of_fibre (K := K) w (m + e) hfin
  rw [← LinearMap.finrank_range_of_inj (mulMap_injective w hf hf0 m)]
  exact Submodule.finrank_quotient_add_finrank _

/-- The `∂`-quotient count in monomials: rank of the quotient plus the number of weight-`m`
monomials equals the number of weight-`(m + e)` monomials. -/
theorem finrank_quotient_add_ncard (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (hf0 : f ≠ 0) (m : M)
    (hfin : {d : σ →₀ ℕ | Finsupp.weight w d = m}.Finite)
    (hfin' : {d : σ →₀ ℕ | Finsupp.weight w d = m + e}.Finite) :
    Module.finrank K (weightedHomogeneousSubmodule K w (m + e) ⧸
        LinearMap.range (mulMap w hf m)) +
      {d : σ →₀ ℕ | Finsupp.weight w d = m}.ncard =
      {d : σ →₀ ℕ | Finsupp.weight w d = m + e}.ncard := by
  rw [← QOU.MathlibExt.WeightedMonomialInvariants.finrank_weightedHomogeneousSubmodule_eq_ncard
      K w m hfin,
    ← QOU.MathlibExt.WeightedMonomialInvariants.finrank_weightedHomogeneousSubmodule_eq_ncard
      K w (m + e) hfin']
  exact finrank_quotient_add w hf hf0 m hfin'

omit [IsDomain K] in
/-- The weight-`(m + e)` multiples of `f` are exactly `f` times the weight-`m` piece: the
quotient in `finrank_quotient_add` is the weight-`(m + e)` piece of `K[σ] ⧸ (f)`. -/
theorem mem_range_mulMap_iff [IsRightCancelAdd M] (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (m : M) (g : weightedHomogeneousSubmodule K w (m + e)) :
    g ∈ LinearMap.range (mulMap w hf m) ↔ f ∣ (g : MvPolynomial σ K) := by
  constructor
  · rintro ⟨x, rfl⟩
    exact Dvd.intro_left _ rfl
  · rintro ⟨h, hh⟩
    refine ⟨⟨weightedHomogeneousComponent w m h, weightedHomogeneousComponent_mem w h m⟩, ?_⟩
    apply Subtype.ext
    rw [mulMap_apply, ← weightedHomogeneousComponent_mul_homogeneous w hf m h, mul_comm h f,
      ← hh]
    exact (mem_weightedHomogeneousSubmodule _ _ _ _).1 g.2 |>.weightedHomogeneousComponent_same

/-- **Scalar equation of motion, counted.** At degree `k + 2` and Lorentz weight `(a, b)`,
the derivative monomials modulo `□ · (degree k)` number `N(k + 2) − N(k)`:
`dim (quotient) + N(k, a, b) = N(k + 2, a, b)`, with `N` the monomial count. -/
theorem box_quotient_count (k : ℕ) (a b : ℤ) :
    Module.finrank K (weightedHomogeneousSubmodule K wt ((k, (a, b)) + (2, (0, 0))) ⧸
        LinearMap.range (mulMap wt (box_isWeightedHomogeneous (K := K)) (k, (a, b)))) +
      {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = (k, (a, b))}.ncard =
      {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = (k, (a, b)) + (2, (0, 0))}.ncard :=
  finrank_quotient_add_ncard wt box_isWeightedHomogeneous box_ne_zero _
    (wt_fibre_finite _) (wt_fibre_finite _)

end ConformalEOM
