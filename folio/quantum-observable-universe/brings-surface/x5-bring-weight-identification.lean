import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Data.Complex.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Algebraic.Basic
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Basis.Submodule
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Tactic

/-!
# `QOU.HyperellipticQuintic.bring_weight_match` — `ℤ₅`-weight identification (`prop:x5-bring-weight-identification`)

Formalises `prop:x5-bring-weight-identification`: under the cyclic `ℤ₅ ⊂ S₅` generator `σ`,
both the hyperelliptic-quintic coordinate `x` on `𝒳₅ : y² = x⁵ - 1` (acting by contragredient
pullback `(σ · f)(x, y) = f(ζ₅⁻¹ x, y)`) and Bring's first 5-point DFT Lagrange resolvent
`w₁(c) = ∑_{j ∈ ℤ/5ℤ} ζ₅^j c_j` (under cyclic root shift `(σ c)_j = c_{j+1}`) transform in
the **weight-`(-1)` character** with common eigenvalue `ζ₅⁻¹ = ζ₅⁴`, while their fifth powers
`x⁵` and `w₁⁵` are `ℤ₅`-invariant.

LaTeX label: `prop:x5-bring-weight-identification`

## References

- [bolza1887] https://doi.org/10.2307/2369402
- [edge1978] https://doi.org/10.1112/jlms/s2-18.3.539
-/

open scoped BigOperators

namespace QOU.HyperellipticQuintic

/-- Primitive fifth root of unity `ζ₅ = exp(2πi / 5)`. -/
-- Ref: [bolza1887] https://doi.org/10.2307/2369402
noncomputable def zeta5 : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / 5)

/-- `ζ₅ ≠ 0` since the complex exponential never vanishes. -/
theorem zeta5_ne_zero : zeta5 ≠ 0 := by
  unfold zeta5
  exact Complex.exp_ne_zero _

/-- `ζ₅⁵ = 1`. -/
-- Ref: [bolza1887] https://doi.org/10.2307/2369402
theorem zeta5_pow_five : zeta5 ^ 5 = 1 := by
  unfold zeta5
  rw [← Complex.exp_nat_mul]
  have h5 : (5 : ℕ) * (2 * (Real.pi : ℂ) * Complex.I / 5) =
      2 * (Real.pi : ℂ) * Complex.I := by
    push_cast
    ring
  rw [h5]
  exact Complex.exp_two_pi_mul_I

/-- Reduction of exponents modulo `5`: `ζ₅^(n % 5) = ζ₅^n`. -/
theorem zeta5_pow_mod (n : ℕ) : zeta5 ^ (n % 5) = zeta5 ^ n := by
  conv_rhs => rw [← Nat.div_add_mod n 5]
  rw [pow_add, pow_mul, zeta5_pow_five, one_pow, one_mul]

/-- Character homomorphism identity `ζ₅^((a + b).val) = ζ₅^(a.val) · ζ₅^(b.val)` on `ZMod 5`. -/
theorem zeta5_zmod_add (a b : ZMod 5) :
    zeta5 ^ (a + b).val = zeta5 ^ a.val * zeta5 ^ b.val := by
  rw [ZMod.val_add, zeta5_pow_mod, pow_add]

/-- **Bring / `𝒳₅` eigenvalue identity (`prop:x5-bring-weight-identification`)**: `ζ₅⁴ = ζ₅⁻¹`. -/
-- Ref: [edge1978] https://doi.org/10.1112/jlms/s2-18.3.539
theorem bring_weight_match : zeta5 ^ (4 : ℕ) = zeta5⁻¹ := by
  have hz_ne : zeta5 ≠ 0 := zeta5_ne_zero
  have h4 : zeta5 ^ 4 * zeta5 = 1 := by
    rw [← pow_succ]
    exact zeta5_pow_five
  field_simp
  linear_combination h4

/-! ### Coordinate-ring contragredient `ℤ₅`-action on `𝒳₅` -/

/-- Left contragredient pullback `(σ · f)(x, y) = f(ζ₅⁻¹ x, y)` induced by
    `φ₅(x, y) = (ζ₅ x, y)` on functions `ℂ × ℂ → ℂ`. -/
noncomputable def x5CoordPullback (f : ℂ × ℂ → ℂ) : ℂ × ℂ → ℂ :=
  fun p => f (zeta5⁻¹ * p.1, p.2)

/-- `m`-th coordinate monomial `x^m` on `ℂ × ℂ`. -/
def x5Monomial (m : ℕ) : ℂ × ℂ → ℂ :=
  fun p => p.1 ^ m

/-- `x^m` is a `ℤ₅`-eigenvector of `x5CoordPullback` with eigenvalue `(ζ₅⁻¹)^m`; in
    particular `x` (`m = 1`) has eigenvalue `ζ₅⁻¹` and `x⁵` (`m = 5`) is invariant. -/
theorem x5CoordPullback_monomial :
    (∀ (m : ℕ) (p : ℂ × ℂ),
      x5CoordPullback (x5Monomial m) p = (zeta5⁻¹) ^ m * x5Monomial m p) ∧
    (∀ p : ℂ × ℂ, x5CoordPullback (x5Monomial 1) p = zeta5⁻¹ * x5Monomial 1 p) ∧
    (∀ p : ℂ × ℂ, x5CoordPullback (x5Monomial 5) p = x5Monomial 5 p) := by
  have hm : ∀ (m : ℕ) (p : ℂ × ℂ),
      x5CoordPullback (x5Monomial m) p = (zeta5⁻¹) ^ m * x5Monomial m p := by
    intro m p
    unfold x5CoordPullback x5Monomial
    ring
  refine ⟨hm, ?_, ?_⟩
  · intro p
    simpa using hm 1 p
  · intro p
    rw [hm 5 p, inv_pow, zeta5_pow_five, inv_one, one_mul]

/-! ### 5-point DFT Lagrange resolvents on Bring's root space `ZMod 5 → ℂ` -/

/-- Cyclic permutation `(σ c)_j = c_{j + 1}` of the 5 Bring roots `ZMod 5 → ℂ`. -/
def bringCyclicShift (c : ZMod 5 → ℂ) : ZMod 5 → ℂ :=
  fun j => c (j + 1)

/-- `k`-th Lagrange resolvent `w_k(c) = ∑_{j ∈ ZMod 5} ζ₅^((k * j).val) · c_j`. -/
noncomputable def lagrangeResolvent (k : ZMod 5) (c : ZMod 5 → ℂ) : ℂ :=
  ∑ j : ZMod 5, zeta5 ^ (k * j).val * c j

/-- **DFT eigenvector theorem for Bring's Lagrange resolvents**:
    under `bringCyclicShift`, `w_k(σ c) = ζ₅^((-k).val) · w_k(c)`; at `k = 1`,
    `w₁(σ c) = ζ₅⁻¹ · w₁(c)` (matching `x` on `𝒳₅`) and `w₁(σ c)⁵ = w₁(c)⁵`. -/
-- Ref: [edge1978] https://doi.org/10.1112/jlms/s2-18.3.539
theorem lagrangeResolvent_shift_eigenvalue (c : ZMod 5 → ℂ) :
    (∀ k : ZMod 5,
      lagrangeResolvent k (bringCyclicShift c) =
        zeta5 ^ (-k).val * lagrangeResolvent k c) ∧
    lagrangeResolvent 1 (bringCyclicShift c) = zeta5⁻¹ * lagrangeResolvent 1 c ∧
    (lagrangeResolvent 1 (bringCyclicShift c)) ^ 5 = (lagrangeResolvent 1 c) ^ 5 := by
  have hgen : ∀ k : ZMod 5,
      lagrangeResolvent k (bringCyclicShift c) =
        zeta5 ^ (-k).val * lagrangeResolvent k c := by
    intro k
    unfold lagrangeResolvent bringCyclicShift
    rw [← Equiv.sum_comp (Equiv.subRight (1 : ZMod 5))]
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    simp only [Equiv.subRight_apply, sub_add_cancel]
    have hmul : k * (u - 1) = (-k) + k * u := by ring
    rw [hmul, zeta5_zmod_add]
    ring
  have hw1 : lagrangeResolvent 1 (bringCyclicShift c) = zeta5⁻¹ * lagrangeResolvent 1 c := by
    rw [hgen 1]
    have hval : (-1 : ZMod 5).val = 4 := rfl
    rw [hval, bring_weight_match]
  refine ⟨hgen, hw1, ?_⟩
  rw [hw1, mul_pow, inv_pow, zeta5_pow_five, inv_one, one_mul]

end QOU.HyperellipticQuintic

namespace QOU.X5BringWeight

/-- Backwards-compatible alias for `QOU.HyperellipticQuintic.zeta5`. -/
noncomputable abbrev zeta5 : ℂ := QOU.HyperellipticQuintic.zeta5

/-- Backwards-compatible alias for `QOU.HyperellipticQuintic.zeta5_pow_five`. -/
theorem zeta5_pow_five : zeta5 ^ 5 = 1 :=
  QOU.HyperellipticQuintic.zeta5_pow_five

/-- Backwards-compatible alias for `QOU.HyperellipticQuintic.bring_weight_match`. -/
theorem bring_weight_match : zeta5 ^ (4 : ℕ) = zeta5⁻¹ :=
  QOU.HyperellipticQuintic.bring_weight_match

end QOU.X5BringWeight

namespace QOU.HyperellipticQuintic

open Polynomial

/-- **The weight-matching isomorphism of the spans of powers.** Let `x ∈ A` and
    `w ∈ B` be transcendental over the field `K` (their powers are linearly
    independent) and eigenvectors of `K`-algebra maps `σA`, `σB` with the same
    eigenvalue `μ`. Then `x^k ↦ w^k` extends to an isomorphism
    `e : K[x] ≃ K[w]` of the spans of the powers (`K[x]` is the range of
    `aeval x`), sending `f(x) ↦ f(w)` for every polynomial `f`, and it is
    equivariant: `σA` and `σB` act on `f(x)` and `f(w)` by the same
    substitution `f ↦ f(μ X)`. For `prop:x5-bring-weight-identification`,
    `x` is the coordinate on `𝒳₅`, `w = w₁` and `μ = ζ₅⁻¹`
    (`lagrangeResolvent_shift_eigenvalue`, `bring_weight_match`); the
    transcendence of `x` and `w₁` is the linear-independence step of the
    narrative proof. -/
-- Ref: [leitner2026] prop:x5-bring-weight-identification
theorem weight_match_iso {K A B : Type*} [Field K] [CommRing A] [CommRing B]
    [Algebra K A] [Algebra K B] (σA : A →ₐ[K] A) (σB : B →ₐ[K] B) (μ : K)
    (x : A) (w : B) (hx : Transcendental K x) (hw : Transcendental K w)
    (hσx : σA x = algebraMap K A μ * x) (hσw : σB w = algebraMap K B μ * w) :
    ∃ e : (aeval (R := K) x).range ≃ₐ[K] (aeval (R := K) w).range,
      (∀ f : K[X], (e ⟨aeval x f, f, rfl⟩ : B) = aeval w f) ∧
      (∀ f : K[X], σA (aeval x f) = aeval x (f.comp (C μ * X)) ∧
                   σB (aeval w f) = aeval w (f.comp (C μ * X))) := by
  have ix : Function.Injective (aeval (R := K) x) :=
    (transcendental_iff_injective).mp hx
  have iw : Function.Injective (aeval (R := K) w) :=
    (transcendental_iff_injective).mp hw
  let eX := AlgEquiv.ofInjective (aeval (R := K) x) ix
  let eW := AlgEquiv.ofInjective (aeval (R := K) w) iw
  refine ⟨eX.symm.trans eW, fun f => ?_, fun f => ⟨?_, ?_⟩⟩
  · have h : eX f = ⟨aeval x f, f, rfl⟩ := rfl
    simp only [AlgEquiv.trans_apply, ← h, AlgEquiv.symm_apply_apply]
    rfl
  · rw [← Polynomial.aeval_algHom_apply, hσx, aeval_comp]
    rw [map_mul, aeval_C, aeval_X]
  · rw [← Polynomial.aeval_algHom_apply, hσw, aeval_comp]
    rw [map_mul, aeval_C, aeval_X]

end QOU.HyperellipticQuintic

/-! ## The proposition on the genuine coordinate rings (2026-12-11)

The declarations above work with functions `ℂ × ℂ → ℂ` and coefficient vectors and prove only the
eigenvalue identity. The section below states the proposition on the coordinate rings themselves,
over any field `K` with a primitive fifth root of unity `ζ`:

* `X5Ring K = K[x][y]/(y² − (x⁵ − 1))` is `𝒪(𝒳₅)`; `sigmaX` is the action `x ↦ ζ⁴x = ζ⁻¹x`,
  `y ↦ y` of the generator on functions; `linearIndependent_xCoord_pow` proves the powers of `x`
  independent (`K[x]` embeds in `𝒪(𝒳₅)` because `y² − (x⁵ − 1)` is monic of degree `2`);
* `BringRing K = K[x₀, …, x₄]/(p₁, p₂, p₃)` is the homogeneous coordinate ring of Bring's
  surface; `sigmaB` is the cyclic shift `x_j ↦ x_{j+1}`, which preserves the power sums;
  `w1 ζ = Σ_j ζ^j x_j` is the first Lagrange resolvent; `linearIndependent_w1_pow` proves its
  powers independent by evaluating on the cone over the point `(ζ^{4j})_j` of Bring's curve,
  where `w₁ ↦ 5t`;
* `x5_bring_weight_identification` gives both eigenvalue equations and the `σ`-equivariant linear
  isomorphism `span{x^k} ≃ span{w₁^k}` with `x^k ↦ w₁^k`. -/

namespace QOU.HyperellipticQuintic.Genuine

open Polynomial

variable {K : Type*} [Field K]

/-- The defining polynomial `y² − (x⁵ − 1)` of `𝒳₅`, as a polynomial in `y` over `K[x]`. -/
noncomputable def x5Poly (K : Type*) [Field K] : (K[X])[X] := X ^ 2 - C (X ^ 5 - 1)

/-- The coordinate ring `𝒪(𝒳₅) = K[x, y]/(y² − x⁵ + 1)`. -/
abbrev X5Ring (K : Type*) [Field K] := AdjoinRoot (x5Poly K)

/-- The coordinate function `x`. -/
noncomputable def xCoord : X5Ring K := AdjoinRoot.of (x5Poly K) X

/-- The coordinate function `y`. -/
noncomputable def yCoord : X5Ring K := AdjoinRoot.root (x5Poly K)

theorem x5Poly_degree : (x5Poly K).degree = 2 := by
  unfold x5Poly
  rw [degree_X_pow_sub_C (by norm_num)]
  rfl

theorem yCoord_sq : (yCoord : X5Ring K) ^ 2 = xCoord ^ 5 - 1 := by
  have h := AdjoinRoot.eval₂_root (x5Poly K)
  unfold x5Poly at h
  simp only [eval₂_sub, eval₂_X_pow, eval₂_C] at h
  unfold yCoord xCoord
  rw [sub_eq_zero] at h
  change AdjoinRoot.root (x5Poly K) ^ 2 = AdjoinRoot.of (x5Poly K) (X ^ 5 - 1) at h
  rw [h, map_sub, map_pow, map_one]

/-- The `ℤ₅`-action on functions, `σ · f = f ∘ φ₅⁻¹` with `φ₅(x, y) = (ζ x, y)`: it sends
`x ↦ ζ⁴ x = ζ⁻¹ x` and fixes `y`. -/
noncomputable def sigmaX (ζ : K) (h5 : ζ ^ 5 = 1) : X5Ring K →ₐ[K] X5Ring K :=
  { AdjoinRoot.lift (aeval (algebraMap K (X5Ring K) (ζ ^ 4) * xCoord)).toRingHom yCoord (by
      unfold x5Poly
      rw [eval₂_sub, eval₂_X_pow, eval₂_C]
      simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, map_sub, map_pow, aeval_X, map_one]
      have hz : ((algebraMap K (X5Ring K) ζ) ^ 4) ^ 5 = 1 := by
        rw [← map_pow, ← map_pow, ← pow_mul, show ζ ^ (4 * 5) = (ζ ^ 5) ^ 4 by ring, h5,
          one_pow, map_one]
      rw [yCoord_sq, mul_pow, hz, one_mul, sub_self]) with
    commutes' := by
      intro r
      rw [AdjoinRoot.algebraMap_eq']
      simp [AdjoinRoot.lift_of]
      rfl }

theorem sigmaX_x (ζ : K) (h5 : ζ ^ 5 = 1) :
    sigmaX ζ h5 xCoord = algebraMap K (X5Ring K) (ζ ^ 4) * xCoord := by
  simp [sigmaX, xCoord, AdjoinRoot.lift_of]

theorem sigmaX_y (ζ : K) (h5 : ζ ^ 5 = 1) : sigmaX ζ h5 yCoord = yCoord := by
  simp [sigmaX, yCoord, AdjoinRoot.lift_root]

/-- `x` is an eigenvector of `σ` with eigenvalue `ζ⁴ = ζ⁻¹`; so `x^k` has weight `ζ^{4k}`. -/
theorem sigmaX_x_pow (ζ : K) (h5 : ζ ^ 5 = 1) (k : ℕ) :
    sigmaX ζ h5 (xCoord ^ k) = ζ ^ (4 * k) • (xCoord : X5Ring K) ^ k := by
  rw [map_pow, sigmaX_x, mul_pow, ← map_pow, ← pow_mul, Algebra.smul_def]

/-- The powers `x^k` are linearly independent in `𝒪(𝒳₅)`. -/
theorem linearIndependent_xCoord_pow :
    LinearIndependent K (fun k : ℕ => (xCoord : X5Ring K) ^ k) := by
  have hinj : Function.Injective (AdjoinRoot.of (x5Poly K)) :=
    AdjoinRoot.of.injective_of_degree_ne_zero (by rw [x5Poly_degree]; decide)
  let L : K[X] →ₗ[K] X5Ring K := (IsScalarTower.toAlgHom K K[X] (X5Ring K)).toLinearMap
  have hL : ∀ p, L p = AdjoinRoot.of (x5Poly K) p := fun p => by
    simp [L, AdjoinRoot.algebraMap_eq]
  have hker : LinearMap.ker L = ⊥ := by
    rw [LinearMap.ker_eq_bot]
    intro a b hab
    rw [hL, hL] at hab
    exact hinj hab
  have hmono : LinearIndependent K (fun k : ℕ => (X : K[X]) ^ k) := by
    rw [linearIndependent_iff']
    intro s g hg i hi
    have h := congrArg (fun p : K[X] => p.coeff i) hg
    simp only [finset_sum_coeff, coeff_smul, coeff_X_pow, smul_eq_mul, mul_ite, mul_one,
      mul_zero, Finset.sum_ite_eq, coeff_zero] at h
    simpa [hi] using h
  have := hmono.map' L hker
  convert this using 1
  funext k
  simp [hL, xCoord]


/-! ### Bring's surface -/

open MvPolynomial in
/-- The power sum `p_m = Σ_j x_j^m` in the five homogeneous coordinates of `ℙ⁴`. -/
noncomputable def powerSum (K : Type*) [Field K] (m : ℕ) : MvPolynomial (Fin 5) K :=
  ∑ j, X j ^ m

/-- The homogeneous ideal of Bring's surface, `(p₁, p₂, p₃) ⊂ K[x₀, …, x₄]`. -/
noncomputable def bringIdeal (K : Type*) [Field K] : Ideal (MvPolynomial (Fin 5) K) :=
  Ideal.span {powerSum K 1, powerSum K 2, powerSum K 3}

/-- The homogeneous coordinate ring `S(ℬ_Br) = K[x₀, …, x₄]/(p₁, p₂, p₃)`. -/
abbrev BringRing (K : Type*) [Field K] := MvPolynomial (Fin 5) K ⧸ bringIdeal K

open MvPolynomial in
/-- The first Lagrange resolvent `w₁ = Σ_j ζ^j x_j`. -/
noncomputable def w1 (ζ : K) : BringRing K :=
  Ideal.Quotient.mk _ (∑ j : Fin 5, MvPolynomial.C (ζ ^ (j : ℕ)) * MvPolynomial.X j)

open MvPolynomial in
theorem rename_powerSum (m : ℕ) :
    rename (fun j : Fin 5 => j + 1) (powerSum K m) = powerSum K m := by
  simp only [powerSum, map_sum, map_pow, rename_X]
  exact Fintype.sum_equiv (Equiv.addRight 1) _ _ (fun j => rfl)

open MvPolynomial in
/-- The cyclic generator `σ : x_j ↦ x_{j+1}` acting on `S(ℬ_Br)`. -/
noncomputable def sigmaB (K : Type*) [Field K] : BringRing K →ₐ[K] BringRing K :=
  Ideal.quotientMapₐ (bringIdeal K) (rename (fun j : Fin 5 => j + 1)) (by
    unfold bringIdeal
    rw [Ideal.span_le]
    intro p hp
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
    simp only [SetLike.mem_coe, Ideal.mem_comap]
    rcases hp with rfl | rfl | rfl <;>
      · rw [rename_powerSum]
        exact Ideal.subset_span (by simp))

open MvPolynomial in
/-- `w₁` is an eigenvector of `σ` with eigenvalue `ζ⁴ = ζ⁻¹`. -/
theorem sigmaB_w1 (ζ : K) (h5 : ζ ^ 5 = 1) : sigmaB K (w1 ζ) = ζ ^ 4 • w1 ζ := by
  unfold w1 sigmaB
  rw [Ideal.quotient_map_mkₐ, Ideal.Quotient.mkₐ_eq_mk, Algebra.smul_def,
    ← Ideal.Quotient.mk_algebraMap, ← map_mul]
  · congr 1
    have hC : (C ζ : MvPolynomial (Fin 5) K) ^ 5 = 1 := by rw [← map_pow, h5, map_one]
    simp only [Fin.sum_univ_five, map_add, map_mul, rename_C, rename_X, map_pow,
      Fin.val_zero, Fin.val_one, Fin.val_two, MvPolynomial.algebraMap_eq, pow_zero, pow_one,
      map_one, one_mul]
    have e3 : ((3 : Fin 5) : ℕ) = 3 := rfl
    have e4 : ((4 : Fin 5) : ℕ) = 4 := rfl
    have a0 : (0 : Fin 5) + 1 = 1 := rfl
    have a1 : (1 : Fin 5) + 1 = 2 := rfl
    have a2 : (2 : Fin 5) + 1 = 3 := rfl
    have a3 : (3 : Fin 5) + 1 = 4 := rfl
    have a4 : (4 : Fin 5) + 1 = 0 := rfl
    simp only [e3, e4, a0, a1, a2, a3, a4]
    linear_combination (-(MvPolynomial.X 1 + MvPolynomial.C ζ * MvPolynomial.X 2
      + MvPolynomial.C ζ ^ 2 * MvPolynomial.X 3 + MvPolynomial.C ζ ^ 3 * MvPolynomial.X 4)
      : MvPolynomial (Fin 5) K) * hC

theorem sigmaB_w1_pow (ζ : K) (h5 : ζ ^ 5 = 1) (k : ℕ) :
    sigmaB K (w1 ζ ^ k) = ζ ^ (4 * k) • w1 ζ ^ k := by
  rw [map_pow, sigmaB_w1 ζ h5, smul_pow, ← pow_mul]

open MvPolynomial in
/-- Evaluation on the cone over the point `(1, ζ⁴, ζ⁸, ζ¹², ζ¹⁶)` of Bring's curve:
`x_j ↦ ζ^{4j} t` into `K[t]`. -/
noncomputable def coneEval {ζ : K} (hζ : IsPrimitiveRoot ζ 5) : BringRing K →ₐ[K] K[X] :=
  Ideal.Quotient.liftₐ (bringIdeal K)
    (aeval (fun j : Fin 5 => Polynomial.C (ζ ^ (4 * (j : ℕ))) * Polynomial.X)) (by
      intro a ha
      have hle : bringIdeal K ≤ RingHom.ker
          (aeval (fun j : Fin 5 => Polynomial.C (ζ ^ (4 * (j : ℕ))) * Polynomial.X)
            : MvPolynomial (Fin 5) K →ₐ[K] K[X]).toRingHom := by
        unfold bringIdeal
        rw [Ideal.span_le]
        intro p hp
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
        simp only [SetLike.mem_coe, RingHom.mem_ker, AlgHom.toRingHom_eq_coe, RingHom.coe_coe]
        have key : ∀ m : ℕ, Nat.Coprime (4 * m) 5 →
            aeval (fun j : Fin 5 => Polynomial.C (ζ ^ (4 * (j : ℕ))) * Polynomial.X)
              (powerSum K m) = 0 := by
          intro m hm
          have hp' : IsPrimitiveRoot (ζ ^ (4 * m)) 5 := hζ.pow_of_coprime _ hm
          have hgeom := hp'.geom_sum_eq_zero (by norm_num)
          simp only [powerSum, map_sum, map_pow, MvPolynomial.aeval_X, mul_pow]
          have hs : ∑ j : Fin 5, (ζ ^ (4 * (j : ℕ))) ^ m = 0 := by
            rw [Fin.sum_univ_eq_sum_range (fun j => (ζ ^ (4 * j)) ^ m) 5, ← hgeom]
            refine Finset.sum_congr rfl (fun j _ => ?_)
            rw [← pow_mul, ← pow_mul]; ring_nf
          rw [← Finset.sum_mul]
          have hs' : ∑ j : Fin 5, (Polynomial.C ζ ^ (4 * (j : ℕ))) ^ m
              = Polynomial.C (∑ j : Fin 5, (ζ ^ (4 * (j : ℕ))) ^ m) := by
            rw [map_sum]; simp only [map_pow]
          rw [hs', hs, map_zero, zero_mul]
        rcases hp with rfl | rfl | rfl
        · exact key 1 (by norm_num)
        · exact key 2 (by norm_num)
        · exact key 3 (by norm_num)
      exact hle ha)

theorem coneEval_w1 {ζ : K} (hζ : IsPrimitiveRoot ζ 5) :
    coneEval hζ (w1 ζ) = (5 : K) • (Polynomial.X : K[X]) := by
  have h5 : ζ ^ 5 = 1 := hζ.pow_eq_one
  unfold w1 coneEval
  rw [Ideal.Quotient.liftₐ_apply, Ideal.Quotient.lift_mk]
  simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, map_sum, map_mul, MvPolynomial.aeval_C,
    MvPolynomial.aeval_X, Polynomial.algebraMap_eq]
  show ∑ j : Fin 5, Polynomial.C (ζ ^ (j : ℕ)) *
      (Polynomial.C (ζ ^ (4 * (j : ℕ))) * Polynomial.X) = _
  have hterm : ∀ j : Fin 5, Polynomial.C (ζ ^ (j : ℕ)) *
      (Polynomial.C (ζ ^ (4 * (j : ℕ))) * Polynomial.X) = (Polynomial.X : K[X]) := by
    intro j
    rw [← mul_assoc, ← map_mul, ← pow_add, show (j : ℕ) + 4 * j = 5 * j by ring, pow_mul, h5,
      one_pow, map_one, one_mul]
  rw [Finset.sum_congr rfl (fun j _ => hterm j), Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, Polynomial.smul_eq_C_mul, nsmul_eq_mul]
  norm_num
  exact (map_ofNat Polynomial.C 5).symm

/-- The powers `w₁^k` are linearly independent in `S(ℬ_Br)`. -/
theorem linearIndependent_w1_pow {ζ : K} (hζ : IsPrimitiveRoot ζ 5) :
    LinearIndependent K (fun k : ℕ => w1 ζ ^ k) := by
  have h5ne : (5 : K) ≠ 0 := by
    intro h
    have := hζ.neZero'
    exact this.out (by exact_mod_cast h)
  have hmono : LinearIndependent K (fun k : ℕ => (Polynomial.X : K[X]) ^ k) := by
    rw [linearIndependent_iff']
    intro s g hg i hi
    have h := congrArg (fun p : K[X] => p.coeff i) hg
    simp only [finset_sum_coeff, coeff_smul, coeff_X_pow, smul_eq_mul, mul_ite, mul_one,
      mul_zero, Finset.sum_ite_eq, coeff_zero] at h
    simpa [hi] using h
  have hscaled := hmono.units_smul (fun k : ℕ => (Units.mk0 (5 : K) h5ne) ^ k)
  apply LinearIndependent.of_comp (coneEval hζ).toLinearMap
  convert hscaled using 1
  funext k
  simp only [Function.comp_apply, AlgHom.toLinearMap_apply, map_pow, coneEval_w1, smul_pow]
  simp [Units.smul_def]

/-! ### The equivariant isomorphism of the spans of powers -/

/-- The span of the powers of `x` in `𝒪(𝒳₅)`. -/
noncomputable abbrev spanX (K : Type*) [Field K] : Submodule K (X5Ring K) :=
  Submodule.span K (Set.range fun k : ℕ => (xCoord : X5Ring K) ^ k)

/-- The span of the powers of `w₁` in `S(ℬ_Br)`. -/
noncomputable abbrev spanW (ζ : K) : Submodule K (BringRing K) :=
  Submodule.span K (Set.range fun k : ℕ => w1 ζ ^ k)

theorem sigmaX_mapsTo (ζ : K) (h5 : ζ ^ 5 = 1) :
    ∀ v ∈ spanX K, (sigmaX ζ h5).toLinearMap v ∈ spanX K := by
  intro v hv
  induction hv using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨k, rfl⟩ := hy
    rw [AlgHom.toLinearMap_apply, sigmaX_x_pow]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
  | zero => simp
  | add a b _ _ ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
  | smul c a _ ha => rw [map_smul]; exact Submodule.smul_mem _ _ ha

theorem sigmaB_mapsTo (ζ : K) (h5 : ζ ^ 5 = 1) :
    ∀ v ∈ spanW ζ, (sigmaB K).toLinearMap v ∈ spanW ζ := by
  intro v hv
  induction hv using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨k, rfl⟩ := hy
    rw [AlgHom.toLinearMap_apply, sigmaB_w1_pow ζ h5]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
  | zero => simp
  | add a b _ _ ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
  | smul c a _ ha => rw [map_smul]; exact Submodule.smul_mem _ _ ha

/-- **`prop:x5-bring-weight-identification`.** Let `K` be a field with a primitive fifth root of
unity `ζ`. Then `x ∈ 𝒪(𝒳₅)` and `w₁ ∈ S(ℬ_Br)` are eigenvectors of `σ` with the same eigenvalue
`ζ⁴ = ζ⁻¹`, and `x^k ↦ w₁^k` defines a `K`-linear isomorphism
`span{x^k} ≃ span{w₁^k}` that commutes with `σ`. -/
theorem x5_bring_weight_identification {ζ : K} (hζ : IsPrimitiveRoot ζ 5) :
    sigmaX ζ hζ.pow_eq_one xCoord = ζ ^ 4 • (xCoord : X5Ring K) ∧
    sigmaB K (w1 ζ) = ζ ^ 4 • w1 ζ ∧
    ∃ e : spanX K ≃ₗ[K] spanW ζ,
      (∀ k : ℕ, (e ⟨xCoord ^ k, Submodule.subset_span ⟨k, rfl⟩⟩ : BringRing K) = w1 ζ ^ k) ∧
      ∀ v : spanX K,
        (e ((sigmaX ζ hζ.pow_eq_one).toLinearMap.restrict
            (sigmaX_mapsTo ζ hζ.pow_eq_one) v) : BringRing K)
          = sigmaB K (e v : BringRing K) := by
  have h5 := hζ.pow_eq_one
  refine ⟨by rw [sigmaX_x, Algebra.smul_def], sigmaB_w1 ζ h5, ?_⟩
  let bX := Module.Basis.span (linearIndependent_xCoord_pow (K := K))
  let bW := Module.Basis.span (linearIndependent_w1_pow hζ)
  let e := bX.equiv bW (Equiv.refl ℕ)
  have he : ∀ k, (e (bX k) : BringRing K) = w1 ζ ^ k := by
    intro k
    simp only [e, Module.Basis.equiv_apply, Equiv.refl_apply, bW, Module.Basis.span_apply]
  refine ⟨e, fun k => ?_, ?_⟩
  · have hb : bX k = ⟨xCoord ^ k, Submodule.subset_span ⟨k, rfl⟩⟩ := by
      apply Subtype.ext; simp [bX, Module.Basis.span_apply]
    rw [← hb, he]
  · intro v
    let L1 : spanX K →ₗ[K] BringRing K := (spanW ζ).subtype ∘ₗ e.toLinearMap ∘ₗ
      (sigmaX ζ h5).toLinearMap.restrict (sigmaX_mapsTo ζ h5)
    let L2 : spanX K →ₗ[K] BringRing K := (sigmaB K).toLinearMap ∘ₗ (spanW ζ).subtype ∘ₗ
      e.toLinearMap
    have hL : L1 = L2 := by
      refine bX.ext (fun k => ?_)
      have hbk : (bX k : X5Ring K) = xCoord ^ k := by simp [bX, Module.Basis.span_apply]
      have hres : (sigmaX ζ h5).toLinearMap.restrict (sigmaX_mapsTo ζ h5) (bX k)
          = ζ ^ (4 * k) • bX k := by
        apply Subtype.ext
        simp only [LinearMap.restrict_apply, AlgHom.toLinearMap_apply, hbk, sigmaX_x_pow,
          Submodule.coe_smul]
      simp only [L1, L2, LinearMap.comp_apply, Submodule.subtype_apply, LinearEquiv.coe_coe,
        AlgHom.toLinearMap_apply, hres, map_smul, Submodule.coe_smul, he, sigmaB_w1_pow ζ h5]
    exact LinearMap.congr_fun hL v

end QOU.HyperellipticQuintic.Genuine
