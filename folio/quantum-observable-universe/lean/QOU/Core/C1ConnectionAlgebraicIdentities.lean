/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Nuclear.C1ZeroSideExponents

set_option autoImplicit false

/-!
# C1 connection, Casoratian and torus-degree identities, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e; milestone `qou-tnz0`). Every
declaration keeps its old name and namespace `QOU.QBeta.C1ConnectionAlgebra`.

Over a commutative ring, division is `Ring.inverse` (the field inverse over a field, by
`Ring.inverse_eq_inv`), and a nonvanishing hypothesis `x ≠ 0` becomes `IsUnit x`. Where the
old statement only needed cancellation (`q ≠ 0` with no division in the statement), the
binder is `[CommRing R] [IsDomain R]`, which every field satisfies, so the hypotheses are
unchanged.

1. **§1 Casoratian propagation.** For two solutions of the ramified C1 recurrence
   `(p⁴ z² - 1) y(p² z) = (p² - 1) y(p z) + (p² - 1) y(z)`, the Casoratian obeys
   `(p⁴ z² - 1) W(p z) = -(p² - 1) W(z)` (`casoratian_step_cleared`), its `N`-step product
   (`casoratian_iterated_cleared`), and off the singular orbit
   `W(p z) = -(p² - 1) W(z) (p⁴ z² - 1)⁻¹` (`casoratian_step_div`).
2. **§2 `p`-ellipticity and rebasing.** `P = Y₀⁻¹ Y_∞` is `p`-periodic
   (`connectionMatrix_elliptic_units`, `connectionMatrix2_elliptic`), so is the Casoratian ratio
   (`casoratian_ratio_elliptic`), and unit row/column rebasing leaves
   `χ = P₀₀ P₁₁ (P₀₁ P₁₀)⁻¹` unchanged (`chi_rebasing_invariant`).
3. **§3 Conjugate rows and the reflection law.** For a ring endomorphism `σ`,
   `P(σ z) = J · P(z)^σ` (`connectionMatrix2_conj_row_swap`), the fixed-locus rows
   (`connectionMatrix2_fixed_locus_rows`) and `χ(σ z) · σ(χ(z)) = 1` (`chi_reflection_law`).
4. **§4 Canonical parameter.** `T_θ² T_edge⁻² = p`, `(T_θ T_edge⁻¹)⁴ = q`
   (`canonical_vs_edge_sq_ratio`) and `(α₁ α₂)² = q³` (`connDivisor_product_sq_eq_q_cubed`).
5. **§5 Torus degree.** `q`-dilation `X ↦ q X` preserves degree, trailing degree and torus degree
   over a domain (`torusDeg_comp_scale_eq`), and the gauge determinant law
   (`det_companion_gauge`).

The unit-modulus statement over `ℂ`, the `q^{3/4}` divisor modulus, the identification with
`QOU.QBeta.detA` over a field, and the bound-form q-Gevrey section stay in the Transcendental
file.

No `sorry`, no axiom, no empirical input.

-- Ref: [ramis-sauloy-zhang2013] Astérisque 355 §1.3.2, §2.2, §3.3, §5.5 (Ramis–Sauloy–Zhang)
-- Ref: [leitner2026] computations/qbeta/c3_w2_c1_connection_matrix.py
-/

namespace QOU.QBeta.C1ConnectionAlgebra

open scoped BigOperators Matrix Polynomial
open Polynomial Matrix

/-- A right inverse is the `Ring.inverse` (commutative monoid with zero). -/
theorem ringInverse_eq_of_mul_eq_one {R : Type*} [CommRing R] {a b : R} (h : a * b = 1) :
    Ring.inverse a = b := by
  have hu : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hu, one_mul]

/-- `Ring.inverse` of a unit times anything splits. -/
theorem ringInverse_unit_mul {R : Type*} [CommRing R] {u : R} (hu : IsUnit u) (x : R) :
    Ring.inverse (u * x) = Ring.inverse u * Ring.inverse x := by
  by_cases hx : IsUnit x
  · apply ringInverse_eq_of_mul_eq_one
    have h1 := Ring.mul_inverse_cancel u hu
    have h2 := Ring.mul_inverse_cancel x hx
    linear_combination (x * Ring.inverse x) * h1 + h2
  · have hux : ¬ IsUnit (u * x) := fun h => hx (isUnit_of_mul_isUnit_right h)
    rw [Ring.inverse_non_unit _ hux, Ring.inverse_non_unit _ hx, mul_zero]

/-- A ring homomorphism carries `Ring.inverse` of a unit to `Ring.inverse` of its image. -/
theorem map_ringInverse {R S : Type*} [CommRing R] [CommRing S] (σ : R →+* S) {x : R}
    (hx : IsUnit x) : σ (Ring.inverse x) = Ring.inverse (σ x) := by
  symm
  apply ringInverse_eq_of_mul_eq_one
  rw [← map_mul, Ring.mul_inverse_cancel x hx, map_one]

/-! ## §1. Companion system and Casoratian propagation -/

section Casoratian

/-- Fundamental `2 × 2` Casoratian matrix `[[y₁(z), y₂(z)], [y₁(p z), y₂(p z)]]` of two functions
under the ramified shift `z ↦ p z`. -/
def fundMat2 {R : Type*} [CommRing R] (y₁ y₂ : R → R) (p z : R) : Matrix (Fin 2) (Fin 2) R :=
  !![y₁ z, y₂ z; y₁ (p * z), y₂ (p * z)]

/-- Scalar Casoratian determinant `W(z) = y₁(z) y₂(p z) - y₂(z) y₁(p z)`. -/
def casoratian {R : Type*} [CommRing R] (y₁ y₂ : R → R) (p z : R) : R :=
  y₁ z * y₂ (p * z) - y₂ z * y₁ (p * z)

/-- `det (fundMat2 y₁ y₂ p z) = casoratian y₁ y₂ p z`. -/
theorem det_fundMat2 {R : Type*} [CommRing R] (y₁ y₂ : R → R) (p z : R) :
    (fundMat2 y₁ y₂ p z).det = casoratian y₁ y₂ p z := by
  simp [fundMat2, casoratian, Matrix.det_fin_two_of]

/-- Ramified C1 recurrence predicate at `(p, z)`:
`(p⁴ z² - 1) y(p² z) = (p² - 1) y(p z) + (p² - 1) y(z)`. -/
def SatisfiesRamifiedC1At {R : Type*} [CommRing R] (p : R) (y : R → R) (z : R) : Prop :=
  (p ^ 4 * z ^ 2 - 1) * y (p * (p * z)) = (p ^ 2 - 1) * y (p * z) + (p ^ 2 - 1) * y z

/-- **Division-free Casoratian step (`c3_w2_c1_connection_matrix.py` §2):**
if `y₁` and `y₂` satisfy the ramified C1 recurrence at `z`, then
`(p⁴ z² - 1) W(p z) = -(p² - 1) W(z)` (with `q = p²`, `-(q - 1) W(z)`). -/
theorem casoratian_step_cleared {R : Type*} [CommRing R] {p z : R} {y₁ y₂ : R → R}
    (hy₁ : SatisfiesRamifiedC1At p y₁ z) (hy₂ : SatisfiesRamifiedC1At p y₂ z) :
    (p ^ 4 * z ^ 2 - 1) * casoratian y₁ y₂ p (p * z) = -(p ^ 2 - 1) * casoratian y₁ y₂ p z := by
  unfold casoratian
  unfold SatisfiesRamifiedC1At at hy₁ hy₂
  linear_combination y₁ (p * z) * hy₂ - y₂ (p * z) * hy₁

/-- **Iterated `N`-step outward Casoratian propagation:**
if `y₁, y₂` satisfy the ramified C1 recurrence along the orbit `p^k z` (`k < N`), then
`(∏_{k < N} (p⁴ (p^k z)² - 1)) · W(p^N z) = (-(p² - 1))^N · W(z)`. -/
theorem casoratian_iterated_cleared {R : Type*} [CommRing R] (p z : R) (y₁ y₂ : R → R) (N : ℕ)
    (horb : ∀ k < N, SatisfiesRamifiedC1At p y₁ (p ^ k * z) ∧
      SatisfiesRamifiedC1At p y₂ (p ^ k * z)) :
    (∏ k ∈ Finset.range N, (p ^ 4 * (p ^ k * z) ^ 2 - 1)) *
        casoratian y₁ y₂ p (p ^ N * z) =
      (-(p ^ 2 - 1)) ^ N * casoratian y₁ y₂ p z := by
  induction N with
  | zero =>
    simp
  | succ n ih =>
    have hprev : ∀ k < n, SatisfiesRamifiedC1At p y₁ (p ^ k * z) ∧
        SatisfiesRamifiedC1At p y₂ (p ^ k * z) :=
      fun k hk => horb k (Nat.lt_succ_of_lt hk)
    obtain ⟨h1n, h2n⟩ := horb n (Nat.lt_succ_self n)
    have hstep := casoratian_step_cleared h1n h2n
    have hp_pow : p * (p ^ n * z) = p ^ (n + 1) * z := by
      rw [pow_succ', mul_assoc]
    rw [hp_pow] at hstep
    rw [Finset.prod_range_succ]
    calc
      ((∏ k ∈ Finset.range n, (p ^ 4 * (p ^ k * z) ^ 2 - 1)) *
          (p ^ 4 * (p ^ n * z) ^ 2 - 1)) * casoratian y₁ y₂ p (p ^ (n + 1) * z)
          = (∏ k ∈ Finset.range n, (p ^ 4 * (p ^ k * z) ^ 2 - 1)) *
              ((p ^ 4 * (p ^ n * z) ^ 2 - 1) * casoratian y₁ y₂ p (p ^ (n + 1) * z)) := by ring
      _ = (∏ k ∈ Finset.range n, (p ^ 4 * (p ^ k * z) ^ 2 - 1)) *
            (-(p ^ 2 - 1) * casoratian y₁ y₂ p (p ^ n * z)) := by rw [hstep]
      _ = -(p ^ 2 - 1) *
            ((∏ k ∈ Finset.range n, (p ^ 4 * (p ^ k * z) ^ 2 - 1)) *
              casoratian y₁ y₂ p (p ^ n * z)) := by ring
      _ = -(p ^ 2 - 1) * ((-(p ^ 2 - 1)) ^ n * casoratian y₁ y₂ p z) := by rw [ih hprev]
      _ = (-(p ^ 2 - 1)) ^ (n + 1) * casoratian y₁ y₂ p z := by rw [pow_succ']; ring

/-- **Casoratian propagation off the singular orbit:**
if `p⁴ z² - 1` is a unit, `W(p z) = -(p² - 1) W(z) (p⁴ z² - 1)⁻¹`. -/
theorem casoratian_step_div {R : Type*} [CommRing R] {p z : R} {y₁ y₂ : R → R}
    (hy₁ : SatisfiesRamifiedC1At p y₁ z) (hy₂ : SatisfiesRamifiedC1At p y₂ z)
    (hden : IsUnit (p ^ 4 * z ^ 2 - 1)) :
    casoratian y₁ y₂ p (p * z) =
      -(p ^ 2 - 1) * casoratian y₁ y₂ p z * Ring.inverse (p ^ 4 * z ^ 2 - 1) := by
  have h := casoratian_step_cleared hy₁ hy₂
  have hi := Ring.inverse_mul_cancel _ hden
  linear_combination (-casoratian y₁ y₂ p (p * z)) * hi + Ring.inverse (p ^ 4 * z ^ 2 - 1) * h

/-- Companion matrix `A_ram(p, z) = [[0, 1], [a, a]]`, `a = (p² - 1)(p⁴ z² - 1)⁻¹`, of the
ramified C1 operator, with determinant `-(p² - 1)(p⁴ z² - 1)⁻¹`. -/
noncomputable def ramifiedCompanion {R : Type*} [CommRing R] (p z : R) :
    Matrix (Fin 2) (Fin 2) R :=
  let a := (p ^ 2 - 1) * Ring.inverse (p ^ 4 * z ^ 2 - 1)
  !![0, 1; a, a]

theorem det_ramifiedCompanion {R : Type*} [CommRing R] (p z : R) :
    (ramifiedCompanion p z).det = -(p ^ 2 - 1) * Ring.inverse (p ^ 4 * z ^ 2 - 1) := by
  simp only [ramifiedCompanion, Matrix.det_fin_two_of]
  ring

end Casoratian

/-! ## §2. `p`-ellipticity of `P = Y₀⁻¹ Y_∞` and rebasing cancellation -/

section ConnectionEllipticity

/-- **General matrix-unit `p`-ellipticity (`c3_w2_c1_connection_matrix.py` §4):**
if two invertible fundamental matrix families `Y₀, Y_∞ : S → (Matrix n n R)ˣ`
satisfy the same `q`-difference system `Y₀(τ z) = A(z) * Y₀(z)` and `Y_∞(τ z) = A(z) * Y_∞(z)`
for a unit matrix `A(z)`, then `P(z) = Y₀(z)⁻¹ * Y_∞(z)` satisfies `P(τ z) = P(z)` identically. -/
theorem connectionMatrix_elliptic_units {R S n : Type*} [CommRing R] [Fintype n] [DecidableEq n]
    (τ : S → S) (A Y₀ Y_inf : S → (Matrix n n R)ˣ)
    (h0 : ∀ z, Y₀ (τ z) = A z * Y₀ z)
    (hinf : ∀ z, Y_inf (τ z) = A z * Y_inf z) (z : S) :
    (Y₀ (τ z))⁻¹ * Y_inf (τ z) = (Y₀ z)⁻¹ * Y_inf z := by
  rw [h0 z, hinf z, _root_.mul_inv_rev, mul_assoc, inv_mul_cancel_left]

/-- **Nonsingular-inverse `p`-ellipticity for `2 × 2` matrices:**
if `Y₀(p z) = A(z) * Y₀(z)` and `Y_∞(p z) = A(z) * Y_∞(z)` with `det A(z)` a unit, then
`(Y₀ (p * z))⁻¹ * Y_∞ (p * z) = (Y₀ z)⁻¹ * Y_∞ z`. -/
theorem connectionMatrix2_elliptic {R : Type*} [CommRing R]
    (p z : R) (A Y₀ Y_inf : R → Matrix (Fin 2) (Fin 2) R)
    (h0 : Y₀ (p * z) = A z * Y₀ z)
    (hinf : Y_inf (p * z) = A z * Y_inf z)
    (hA : IsUnit (A z).det) :
    (Y₀ (p * z))⁻¹ * Y_inf (p * z) = (Y₀ z)⁻¹ * Y_inf z := by
  rw [h0, hinf, Matrix.mul_inv_rev]
  calc
    (Y₀ z)⁻¹ * (A z)⁻¹ * (A z * Y_inf z)
        = (Y₀ z)⁻¹ * ((A z)⁻¹ * A z) * Y_inf z := by simp only [Matrix.mul_assoc]
    _ = (Y₀ z)⁻¹ * 1 * Y_inf z := by rw [Matrix.nonsing_inv_mul _ hA]
    _ = (Y₀ z)⁻¹ * Y_inf z := by simp

/-- **Casoratian ratio `p`-ellipticity (`det P(p z) = det P(z)`):**
both fundamental Casoratians multiply by the same factor `-(p² - 1)(p⁴ z² - 1)⁻¹`, so their
ratio `W_∞ W₀⁻¹ = det P` is `p`-periodic off the singular locus without inverting matrices. -/
theorem casoratian_ratio_elliptic {R : Type*} [CommRing R] {p z : R}
    {y₀₁ y₀₂ yᵢ₁ yᵢ₂ : R → R}
    (h01 : SatisfiesRamifiedC1At p y₀₁ z) (h02 : SatisfiesRamifiedC1At p y₀₂ z)
    (hi1 : SatisfiesRamifiedC1At p yᵢ₁ z) (hi2 : SatisfiesRamifiedC1At p yᵢ₂ z)
    (hden : IsUnit (p ^ 4 * z ^ 2 - 1)) (hp2 : IsUnit (p ^ 2 - 1))
    (hW0 : IsUnit (casoratian y₀₁ y₀₂ p z)) :
    casoratian yᵢ₁ yᵢ₂ p (p * z) * Ring.inverse (casoratian y₀₁ y₀₂ p (p * z)) =
      casoratian yᵢ₁ yᵢ₂ p z * Ring.inverse (casoratian y₀₁ y₀₂ p z) := by
  rw [casoratian_step_div hi1 hi2 hden, casoratian_step_div h01 h02 hden]
  set m : R := -(p ^ 2 - 1)
  set d : R := p ^ 4 * z ^ 2 - 1
  set W0 : R := casoratian y₀₁ y₀₂ p z
  set Wi : R := casoratian yᵢ₁ yᵢ₂ p z
  have hm : IsUnit m := hp2.neg
  have h1 : m * Ring.inverse m = 1 := Ring.mul_inverse_cancel _ hm
  have h2 : W0 * Ring.inverse W0 = 1 := Ring.mul_inverse_cancel _ hW0
  have h3 : Ring.inverse d * d = 1 := Ring.inverse_mul_cancel _ hden
  have hinv : Ring.inverse (m * W0 * Ring.inverse d) = Ring.inverse m * Ring.inverse W0 * d := by
    apply ringInverse_eq_of_mul_eq_one
    linear_combination (W0 * Ring.inverse W0 * (Ring.inverse d * d)) * h1
      + (Ring.inverse d * d) * h2 + h3
  rw [hinv]
  linear_combination (Wi * Ring.inverse W0 * (Ring.inverse d * d)) * h1
    + (Wi * Ring.inverse W0) * h3

/-- Connection cross-ratio `χ(P) = P₀₀ P₁₁ (P₀₁ P₁₀)⁻¹` (`C1ConnectionPoles` convention). -/
noncomputable def connChi {R : Type*} [CommRing R] (P : Matrix (Fin 2) (Fin 2) R) : R :=
  P 0 0 * P 1 1 * Ring.inverse (P 0 1 * P 1 0)

/-- **`[−1]` rebasing and canonical scaling invariance (`c3_w2_c1_connection_invariant.py` §3):**
scaling `P`'s rows by units `(r₀, r₁)` and its columns by units `(s₀, s₁)` leaves `connChi`
unchanged. -/
theorem chi_rebasing_invariant {R : Type*} [CommRing R]
    (P : Matrix (Fin 2) (Fin 2) R) (r₀ r₁ s₀ s₁ : R)
    (hr₀ : IsUnit r₀) (hr₁ : IsUnit r₁) (hs₀ : IsUnit s₀) (hs₁ : IsUnit s₁) :
    connChi !![r₀ * P 0 0 * s₀, r₀ * P 0 1 * s₁; r₁ * P 1 0 * s₀, r₁ * P 1 1 * s₁] =
      connChi P := by
  unfold connChi
  simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val',
    Matrix.empty_val', Matrix.cons_val_fin_one]
  have hu : IsUnit (r₀ * s₁ * r₁ * s₀) := ((hr₀.mul hs₁).mul hr₁).mul hs₀
  have hprod : r₀ * P 0 1 * s₁ * (r₁ * P 1 0 * s₀) = (r₀ * s₁ * r₁ * s₀) * (P 0 1 * P 1 0) := by
    ring
  rw [hprod, ringInverse_unit_mul hu]
  have h1 := Ring.mul_inverse_cancel _ hu
  linear_combination (P 0 0 * P 1 1 * Ring.inverse (P 0 1 * P 1 0)) * h1

end ConnectionEllipticity

/-! ## §3. Conjugate-row structure and reflection law -/

section ReflectionAndUnitModulus

/-- Permutation matrix `J = [[0, 1], [1, 0]]` swapping the two conjugate `0`-side basis columns. -/
def swapMat2 (R : Type*) [CommRing R] : Matrix (Fin 2) (Fin 2) R :=
  !![0, 1; 1, 0]

theorem swapMat2_mul_self (R : Type*) [CommRing R] :
    swapMat2 R * swapMat2 R = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [swapMat2]

theorem det_swapMat2 (R : Type*) [CommRing R] :
    (swapMat2 R).det = -1 := by
  simp [swapMat2, Matrix.det_fin_two_of]

/-- Entrywise action of a ring endomorphism `σ` on a `2 × 2` matrix (`M.map σ`). -/
def mapMat {R S : Type*} [Semiring R] [Semiring S] (σ : R →+* S)
    (M : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) S :=
  M.map σ

theorem mapMat_mul {R S : Type*} [CommRing R] [CommRing S] (σ : R →+* S)
    (A B : Matrix (Fin 2) (Fin 2) R) :
    mapMat σ (A * B) = mapMat σ A * mapMat σ B := by
  simp [mapMat]

theorem mapMat_one {R S : Type*} [CommRing R] [CommRing S] (σ : R →+* S) :
    mapMat σ (1 : Matrix (Fin 2) (Fin 2) R) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [mapMat]

/-- **Row-swap conjugation law for `P = Y₀⁻¹ Y_∞` (`c3_w2_c1_connection_matrix.py` §4):**
for a ring endomorphism `σ`, if `Y₀(σ z) = mapMat σ (Y₀ z) * J` and `Y_∞(σ z) = mapMat σ (Y_∞ z)`,
then for `Y₀ z` with unit determinant, `P(σ z) = J * mapMat σ (P z)`. -/
theorem connectionMatrix2_conj_row_swap {R : Type*} [CommRing R] (σ : R →+* R)
    {Y₀z Y₀σ Yᵢz Yᵢσ : Matrix (Fin 2) (Fin 2) R}
    (hY₀ : Y₀σ = mapMat σ Y₀z * swapMat2 R)
    (hYᵢ : Yᵢσ = mapMat σ Yᵢz)
    (hdet : IsUnit Y₀z.det) :
    Y₀σ⁻¹ * Yᵢσ = swapMat2 R * mapMat σ (Y₀z⁻¹ * Yᵢz) := by
  have hmul1 : Y₀z * Y₀z⁻¹ = 1 := Matrix.mul_nonsing_inv Y₀z hdet
  have hmap1 : mapMat σ Y₀z * mapMat σ (Y₀z⁻¹) = 1 := by
    rw [← mapMat_mul, hmul1, mapMat_one]
  have hY₀σ_mul : Y₀σ * (swapMat2 R * mapMat σ (Y₀z⁻¹)) = 1 := by
    calc
      Y₀σ * (swapMat2 R * mapMat σ (Y₀z⁻¹))
          = mapMat σ Y₀z * (swapMat2 R * swapMat2 R) * mapMat σ (Y₀z⁻¹) := by
            rw [hY₀]; simp only [Matrix.mul_assoc]
      _ = mapMat σ Y₀z * mapMat σ (Y₀z⁻¹) := by rw [swapMat2_mul_self, Matrix.mul_one]
      _ = 1 := hmap1
  have hdet_map : (mapMat σ Y₀z).det = σ Y₀z.det := by
    simp [mapMat, Matrix.det_fin_two]
  have hdetσ : IsUnit Y₀σ.det := by
    rw [hY₀, Matrix.det_mul, hdet_map, det_swapMat2]
    exact (hdet.map σ).mul isUnit_one.neg
  have hinv_eq : Y₀σ⁻¹ = swapMat2 R * mapMat σ (Y₀z⁻¹) := by
    calc
      Y₀σ⁻¹ = Y₀σ⁻¹ * 1 := (Matrix.mul_one _).symm
      _ = Y₀σ⁻¹ * (Y₀σ * (swapMat2 R * mapMat σ (Y₀z⁻¹))) := by rw [hY₀σ_mul]
      _ = (Y₀σ⁻¹ * Y₀σ) * (swapMat2 R * mapMat σ (Y₀z⁻¹)) := by simp only [Matrix.mul_assoc]
      _ = 1 * (swapMat2 R * mapMat σ (Y₀z⁻¹)) := by
          rw [Matrix.nonsing_inv_mul _ hdetσ]
      _ = swapMat2 R * mapMat σ (Y₀z⁻¹) := Matrix.one_mul _
  rw [hinv_eq, hYᵢ, mapMat_mul, Matrix.mul_assoc]

/-- **Conjugate-row structure on the `σ`-fixed locus (`P = [[c₊, c₋], [σ c₊, σ c₋]]`):**
whenever `P = swapMat2 R * mapMat σ P`, the bottom row of `P` is the entrywise `σ`-image of its
top row. -/
theorem connectionMatrix2_fixed_locus_rows {R : Type*} [CommRing R] (σ : R →+* R)
    {P : Matrix (Fin 2) (Fin 2) R} (hP : P = swapMat2 R * mapMat σ P) :
    P 1 0 = σ (P 0 0) ∧ P 1 1 = σ (P 0 1) := by
  have h10 := congrArg (fun M => M 1 0) hP
  have h11 := congrArg (fun M => M 1 1) hP
  simp only [swapMat2, mapMat, Matrix.mul_apply, Fin.sum_univ_two, Matrix.map_apply,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, one_mul, zero_mul, add_zero]
    at h10 h11
  exact ⟨h10, h11⟩

/-- **Exact reflection law `χ(σ z) · σ(χ(z)) = 1` (`c3_w2_c1_invariant_structure.py` §2):**
whenever `Pσ = J * mapMat σ P` with unit entries,
`connChi Pσ = Ring.inverse (σ (connChi P))` and `connChi Pσ * σ (connChi P) = 1`. -/
theorem chi_reflection_law {R : Type*} [CommRing R] (σ : R →+* R)
    {P Pσ : Matrix (Fin 2) (Fin 2) R}
    (hswap : Pσ = swapMat2 R * mapMat σ P)
    (h00 : IsUnit (P 0 0)) (h01 : IsUnit (P 0 1)) (h10 : IsUnit (P 1 0))
    (h11 : IsUnit (P 1 1)) :
    connChi Pσ = Ring.inverse (σ (connChi P)) ∧ connChi Pσ * σ (connChi P) = 1 := by
  have e00 : Pσ 0 0 = σ (P 1 0) := by
    rw [hswap]; simp [swapMat2, mapMat, Matrix.mul_apply, Fin.sum_univ_two]
  have e01 : Pσ 0 1 = σ (P 1 1) := by
    rw [hswap]; simp [swapMat2, mapMat, Matrix.mul_apply, Fin.sum_univ_two]
  have e10 : Pσ 1 0 = σ (P 0 0) := by
    rw [hswap]; simp [swapMat2, mapMat, Matrix.mul_apply, Fin.sum_univ_two]
  have e11 : Pσ 1 1 = σ (P 0 1) := by
    rw [hswap]; simp [swapMat2, mapMat, Matrix.mul_apply, Fin.sum_univ_two]
  have hbc : IsUnit (P 0 1 * P 1 0) := h01.mul h10
  have hσbc : σ (Ring.inverse (P 0 1 * P 1 0)) = Ring.inverse (σ (P 0 1) * σ (P 1 0)) := by
    rw [map_ringInverse σ hbc, map_mul]
  have hda : IsUnit (σ (P 1 1) * σ (P 0 0)) := (h11.map σ).mul (h00.map σ)
  have hbc' : IsUnit (σ (P 0 1) * σ (P 1 0)) := (h01.map σ).mul (h10.map σ)
  have k1 := Ring.mul_inverse_cancel _ hda
  have k2 := Ring.mul_inverse_cancel _ hbc'
  have hprod : connChi Pσ * σ (connChi P) = 1 := by
    unfold connChi
    rw [e00, e01, e10, e11, map_mul, map_mul, hσbc]
    linear_combination (σ (P 0 1) * σ (P 1 0) * Ring.inverse (σ (P 0 1) * σ (P 1 0))) * k1 + k2
  refine ⟨?_, hprod⟩
  symm
  apply ringInverse_eq_of_mul_eq_one
  rw [mul_comm]
  exact hprod

end ReflectionAndUnitModulus

/-! ## §4. Canonical parameter `T_θ` vs `T_edge` and the divisor product -/

section CanonicalParameterAndDivisorModulus

/-- **Algebraic `q^{1/4}` separation between `T_θ` and `T_edge` (`c3_w2_c1_theta_canonical.py` §1):**
if `T_θ` solves `p³ T_θ² = p² - 1` and `T_edge` solves `p⁴ T_edge² = p² - 1` (`p` and `p² - 1`
units), then `T_θ² T_edge⁻² = p` and `(T_θ T_edge⁻¹)⁴ = q` for `q = p²`. -/
theorem canonical_vs_edge_sq_ratio {R : Type*} [CommRing R] {p q T_theta T_edge : R}
    (hp : IsUnit p) (hp2 : IsUnit (p ^ 2 - 1)) (hq : q = p ^ 2)
    (htheta : p ^ 3 * T_theta ^ 2 = p ^ 2 - 1)
    (hedge : p ^ 4 * T_edge ^ 2 = p ^ 2 - 1) :
    T_theta ^ 2 * Ring.inverse (T_edge ^ 2) = p ∧
      (T_theta * Ring.inverse T_edge) ^ 4 = q := by
  have hTe2 : IsUnit (T_edge ^ 2) := by
    rw [← hedge] at hp2
    exact isUnit_of_mul_isUnit_right hp2
  have hTe : IsUnit T_edge := by
    rw [pow_two] at hTe2
    exact isUnit_of_mul_isUnit_left hTe2
  have hsq : T_theta ^ 2 = p * T_edge ^ 2 := by
    apply (hp.pow 3).mul_left_cancel
    calc
      p ^ 3 * T_theta ^ 2 = p ^ 4 * T_edge ^ 2 := by rw [htheta, hedge]
      _ = p ^ 3 * (p * T_edge ^ 2) := by ring
  have k2 := Ring.mul_inverse_cancel _ hTe2
  have k1 := Ring.mul_inverse_cancel _ hTe
  refine ⟨?_, ?_⟩
  · rw [hsq]
    linear_combination p * k2
  · rw [hq]
    linear_combination (Ring.inverse T_edge ^ 4 * (T_theta ^ 2 + p * T_edge ^ 2)) * hsq
      + (p ^ 2 * (1 + T_edge * Ring.inverse T_edge + (T_edge * Ring.inverse T_edge) ^ 2
        + (T_edge * Ring.inverse T_edge) ^ 3)) * k1

/-- **Algebraic connection divisor product (`(α₁ α₂)² = q³`, `qou-wgnx`):**
if `(t₁, t₂)` are the `0`-side Fuchsian roots and `T_θ` satisfies `p³ T_θ² = p² - 1` with
`q = p²` and `p² - 1` a unit, then `α_j = t_j T_θ⁻¹` satisfy `α₁ α₂ = p³` and
`(α₁ α₂)² = q³`. -/
theorem connDivisor_product_sq_eq_q_cubed {R : Type*} [CommRing R] {p q t₁ t₂ T_theta : R}
    (hq : q = p ^ 2) (hp2 : IsUnit (p ^ 2 - 1))
    (hfac : ∀ t : R, C1ZeroSide.zeroSideIndicial q t = (t - t₁) * (t - t₂))
    (htheta : p ^ 3 * T_theta ^ 2 = p ^ 2 - 1) :
    (t₁ * Ring.inverse T_theta) * (t₂ * Ring.inverse T_theta) = p ^ 3 ∧
      ((t₁ * Ring.inverse T_theta) * (t₂ * Ring.inverse T_theta)) ^ 2 = q ^ 3 := by
  have hprod : t₁ * t₂ = q - 1 := ((C1ZeroSide.vieta q t₁ t₂).mp hfac).2
  have hT2 : IsUnit (T_theta ^ 2) := by
    rw [← htheta] at hp2
    exact isUnit_of_mul_isUnit_right hp2
  have hT : IsUnit T_theta := by
    rw [pow_two] at hT2
    exact isUnit_of_mul_isUnit_left hT2
  have k := Ring.mul_inverse_cancel _ hT
  have hp3 : (t₁ * Ring.inverse T_theta) * (t₂ * Ring.inverse T_theta) = p ^ 3 := by
    linear_combination Ring.inverse T_theta ^ 2 * hprod + Ring.inverse T_theta ^ 2 * hq
      - Ring.inverse T_theta ^ 2 * htheta
      + p ^ 3 * (T_theta * Ring.inverse T_theta + 1) * k
  refine ⟨hp3, ?_⟩
  rw [hp3, hq]
  ring

end CanonicalParameterAndDivisorModulus

/-! ## §5. Torus degree under `q`-dilation and the gauge determinant -/

section ThirdSingularSite

/-- **Determinant under a `q`-difference gauge transformation (`qou-qbe9x`):**
transforming a companion matrix `A ↦ Fq * A * F⁻¹` multiplies its determinant by
`det Fq · (det F)⁻¹` (`Ring.inverse`; no hypothesis needed). -/
theorem det_companion_gauge {R n : Type*} [CommRing R] [Fintype n] [DecidableEq n]
    (A F Fq : Matrix n n R) :
    (Fq * A * F⁻¹).det = (Fq.det * Ring.inverse F.det) * A.det := by
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv]
  ring

/-- Coefficientwise action of `q`-dilation `P(X) ↦ P(q X)` on `R[X]`. -/
theorem coeff_comp_C_mul_X {R : Type*} [CommRing R] (q : R) (P : R[X]) (k : ℕ) :
    (P.comp (C q * X)).coeff k = P.coeff k * q ^ k := by
  induction P using Polynomial.induction_on' with
  | add p r hp hr =>
    rw [add_comp, coeff_add, hp, hr, coeff_add, add_mul]
  | monomial n a =>
    rw [monomial_comp, mul_pow, ← C_pow, ← mul_assoc, ← C_mul,
      C_mul_X_pow_eq_monomial, coeff_monomial, coeff_monomial]
    split_ifs with hnk
    · subst hnk; rfl
    · simp

/-- Over a domain (`q ≠ 0`), `q`-dilation preserves `natDegree`. -/
theorem natDegree_comp_C_mul_X {R : Type*} [CommRing R] [IsDomain R] {q : R} (hq : q ≠ 0)
    (P : R[X]) : (P.comp (C q * X)).natDegree = P.natDegree := by
  apply le_antisymm
  · rw [natDegree_le_iff_coeff_eq_zero]
    intro k hk
    rw [coeff_comp_C_mul_X, coeff_eq_zero_of_natDegree_lt hk, zero_mul]
  · rw [natDegree_le_iff_coeff_eq_zero]
    intro k hk
    have hc := coeff_eq_zero_of_natDegree_lt hk
    rw [coeff_comp_C_mul_X] at hc
    exact (mul_eq_zero.mp hc).resolve_right (pow_ne_zero k hq)

/-- Over a domain (`q ≠ 0`), `q`-dilation preserves non-vanishing of polynomials. -/
theorem comp_C_mul_X_ne_zero {R : Type*} [CommRing R] [IsDomain R] {q : R} (hq : q ≠ 0)
    {P : R[X]} (hP : P ≠ 0) : P.comp (C q * X) ≠ 0 := by
  intro h0
  apply hP
  ext k
  have hk : (P.comp (C q * X)).coeff k = 0 := by rw [h0, coeff_zero]
  rw [coeff_comp_C_mul_X] at hk
  simpa using (mul_eq_zero.mp hk).resolve_right (pow_ne_zero k hq)

/-- Over a domain (`q ≠ 0`), `q`-dilation preserves `natTrailingDegree`. -/
theorem natTrailingDegree_comp_C_mul_X {R : Type*} [CommRing R] [IsDomain R] {q : R}
    (hq : q ≠ 0) (P : R[X]) :
    (P.comp (C q * X)).natTrailingDegree = P.natTrailingDegree := by
  by_cases hP : P = 0
  · subst hP; simp
  · have hPq : P.comp (C q * X) ≠ 0 := comp_C_mul_X_ne_zero hq hP
    apply le_antisymm
    · refine le_natTrailingDegree hP fun i hi => ?_
      have hc := coeff_eq_zero_of_lt_natTrailingDegree hi
      rw [coeff_comp_C_mul_X] at hc
      exact (mul_eq_zero.mp hc).resolve_right (pow_ne_zero i hq)
    · refine le_natTrailingDegree hPq fun i hi => ?_
      rw [coeff_comp_C_mul_X, coeff_eq_zero_of_lt_natTrailingDegree hi, zero_mul]

/-- Torus divisor degree `natDegree P - natTrailingDegree P` of a polynomial
(total root multiplicity on `Kˣ` over an algebraically closed extension). -/
def torusDeg {R : Type*} [CommRing R] (P : R[X]) : ℤ :=
  (P.natDegree : ℤ) - (P.natTrailingDegree : ℤ)

/-- **Gauge coboundary torus degree is identically `0` (`qou-qbe9x`):**
`q`-dilation preserves `torusDeg`, so a coboundary `g(q X) / g(X)` contributes zero net torus
divisor degree. -/
theorem torusDeg_comp_scale_eq {R : Type*} [CommRing R] [IsDomain R] {q : R} (hq : q ≠ 0)
    (P : R[X]) :
    torusDeg (P.comp (C q * X)) = torusDeg P ∧
      torusDeg (P.comp (C q * X)) - torusDeg P = 0 := by
  have heq : torusDeg (P.comp (C q * X)) = torusDeg P := by
    unfold torusDeg
    rw [natDegree_comp_C_mul_X hq, natTrailingDegree_comp_C_mul_X hq]
  exact ⟨heq, sub_eq_zero.mpr heq⟩

/-- Numerator `-(q - 1)` and denominator `q² X - 1` of C1's unramified companion determinant
`QOU.QBeta.detA q x = -(q - 1) / (q² x - 1)`. -/
noncomputable def c1DetANumPoly {R : Type*} [CommRing R] (q : R) : R[X] :=
  C (-(q - 1))

noncomputable def c1DetADenPoly {R : Type*} [CommRing R] (q : R) : R[X] :=
  C (q ^ 2) * X - 1

end ThirdSingularSite

end QOU.QBeta.C1ConnectionAlgebra
