import CompactQuantumMetrics.OqSU2PeterWeylStar
import Mathlib.LinearAlgebra.Basis.SMul

/-!
# The unitary corepresentations of `O_q(SU(2))`

`OqSU2PeterWeylStar` gives the matrix coefficients `D^n_ij` in a weight basis of `V_n` that is orthogonal,
with squared lengths `m_i⁻¹`, `m_i = norm q n i`. Suppose the ring contains square roots of these numbers:
units `len n i` with `len n i ² = m_i` for `i ≤ n`. In the orthonormal basis the coefficients are
`U^n_ij = (len n i / len n j) D^n_ij`.

* `spinCoeff_one`: `D^1` is the fundamental matrix `(α, β; γ, δ)`;
* `unitaryCoeff_isCorep`, `compactStar_unitaryCoeff`: `U^n` is a corepresentation and
  `(U^n_ij)* = S(U^n_ji)`, so it is unitary;
* `haarState_star_unitaryCoeff`: the `U^n_ij` are orthogonal for `h(x* y)`, of squared length
  `rowWeight q n i = q^{2(n−i)} / (1 + q² + ⋯ + q^{2n})`;
* `unitaryBasis`: together they are a basis of `O_q(SU(2))`;
* `haarState_star_unitBasis`: divided by square roots of the `rowWeight`, they are orthonormal.

Base ring: any commutative ring, `q` a unit, `q^k − 1` a unit for `k > 0`. The square roots are data, so
there is no completion here. Over `ℝ` they exist because the numbers are positive.

-- Ref: [woronowicz1987] Thm. 5.7
-- Ref: [klimyk-schmudgen1997] Ch. 11
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open TensorProduct Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "A" => OqSU2 K q

/-- `q^{2(n−i)} / (1 + q² + ⋯ + q^{2n}) = q^{n−2i} / [n+1]_q`. -/
noncomputable def rowWeight (n i : ℕ) : K := (q : K) ^ (2 * (n - i)) * Ring.inverse (qSqNum q n)

variable (len : ℕ → ℕ → Kˣ)

/-- The matrix coefficients `U^n_ij = (len n i / len n j) D^n_ij` in an orthonormal basis of `V_n`. -/
noncomputable def unitaryCoeff (n i j : ℕ) : A :=
  ((len n i * (len n j)⁻¹ : Kˣ) : K) • spinCoeff q n i j

/-- **Spin `1/2`**: `D^1` is the fundamental matrix `(α, β; γ, δ)`, for every `q`. -/
theorem spinCoeff_one :
    norm q 1 1 = 1 ∧ spinCoeff q 1 0 0 = α q ∧ spinCoeff q 1 0 1 = β q ∧
      spinCoeff q 1 1 0 = γ q ∧ spinCoeff q 1 1 1 = δ q := by
  have h0 : norm q 1 0 = 1 := prod_range_zero _
  have h1 : norm q 1 1 = 1 := by simp [norm, step]
  have r00 : raw q 1 0 0 = α q := pow_one _
  have r01 : raw q 1 0 1 = β q := by
    rw [← fieldMinus_raw, r00]; exact (fieldMinus_generators q).1
  have r10 : raw q 1 1 0 = γ q := by
    rw [← transpose_raw, r01, transpose_beta]
  have r11 : raw q 1 1 1 = δ q := by
    rw [← fieldMinus_raw, r10]; exact (fieldMinus_generators q).2.2.1
  refine ⟨h1, ?_, ?_, ?_, ?_⟩ <;>
    simp only [spinCoeff, h0, h1, Ring.inverse_one, one_smul, r00, r01, r10, r11]

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

include hq

theorem unitaryCoeff_isCorep (n : ℕ) :
    IsCorep q (fun i j : Fin (n + 1) => unitaryCoeff q len n i j) where
  coprod_eq i j := by
    rw [unitaryCoeff, map_smul, (isCorep q hq n).coprod_eq i j, Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [unitaryCoeff, unitaryCoeff, TensorProduct.smul_tmul_smul, ← Units.val_mul]
    congr 2
    group
  counit_eq i j := by
    rw [unitaryCoeff, map_smul, counit_spinCoeff q hq]
    by_cases h : i = j
    · subst h
      rw [if_pos rfl, mul_inv_cancel, Units.val_one, one_smul]
    · rw [if_neg h, smul_zero]

variable (hl : ∀ n i, i ≤ n → ((len n i * len n i : Kˣ) : K) = norm q n i)

include hl

omit hq in
theorem inverse_norm {n i : ℕ} (hi : i ≤ n) :
    Ring.inverse (norm q n i) = (((len n i * len n i)⁻¹ : Kˣ) : K) := by
  rw [← hl n i hi, Ring.inverse_unit]

/-- `U^n` is unitary: `(U^n_ij)* = S(U^n_ji)`. -/
theorem compactStar_unitaryCoeff {n i j : ℕ} (hi : i ≤ n) (hj : j ≤ n) :
    compactStar q (unitaryCoeff q len n i j) = antipode q (unitaryCoeff q len n j i) := by
  rw [unitaryCoeff, unitaryCoeff, map_smul, map_smul, compactStar_spinCoeff q hq hj, smul_smul,
    inverse_norm q len hl hi, ← hl n j hj, ← Units.val_mul, ← Units.val_mul]
  congr 2
  rw [mul_inv]
  generalize len n i = a
  generalize len n j = b
  calc a * b⁻¹ * (b * b * (a⁻¹ * a⁻¹)) = (a * a⁻¹) * (b⁻¹ * b) * (b * a⁻¹) := by ac_rfl
    _ = b * a⁻¹ := by group

/-- `h((U^n_lb)* U^m_ak)` is `0` unless `m = n`, `a = l`, `k = b`, and then it is `rowWeight q n l`. -/
theorem haarState_star_unitaryCoeff {m n : ℕ} (a k : Fin (m + 1)) (l b : Fin (n + 1)) :
    haarState q (compactStar q (unitaryCoeff q len n l b) * unitaryCoeff q len m a k) =
      if m = n ∧ (a : ℕ) = l ∧ (k : ℕ) = b then rowWeight q n l else 0 := by
  rw [unitaryCoeff, unitaryCoeff, map_smul, smul_mul_smul_comm, map_smul, smul_eq_mul,
    haarState_star_spinCoeff q hq]
  split_ifs with h
  · obtain ⟨rfl, h1, h2⟩ := h
    rw [h1, h2, inverse_norm q len hl (Nat.lt_succ_iff.1 l.2), ← hl m b (Nat.lt_succ_iff.1 b.2),
      rowWeight, ← mul_assoc, ← Units.val_mul, ← Units.val_mul, ← Units.val_mul]
    generalize len m l = x
    generalize len m b = y
    have e : x * y⁻¹ * (x * y⁻¹) * (y * y * (x * x)⁻¹) = 1 := by
      rw [mul_inv]
      calc x * y⁻¹ * (x * y⁻¹) * (y * y * (x⁻¹ * x⁻¹))
          = (x * x⁻¹) * (x * x⁻¹) * ((y⁻¹ * y) * (y⁻¹ * y)) := by ac_rfl
        _ = 1 := by group
    rw [e, Units.val_one, one_mul]
  · rw [mul_zero]

omit hl in
/-- The unitary matrix coefficients are a basis of `O_q(SU(2))`. -/
noncomputable def unitaryBasis : Module.Basis SpinIdx K A :=
  (spinBasis q hq).unitsSMul fun I => len I.1 I.2.1 * (len I.1 I.2.2)⁻¹

omit hl in
theorem unitaryBasis_apply (I : SpinIdx) :
    unitaryBasis q len hq I = unitaryCoeff q len I.1 I.2.1 I.2.2 := by
  rw [unitaryBasis, Module.Basis.unitsSMul_apply, spinBasis_apply]
  rfl

variable (r : ℕ → ℕ → Kˣ)

omit hl in
/-- The unitary matrix coefficients divided by `r n i`. -/
noncomputable def unitBasis : Module.Basis SpinIdx K A :=
  (unitaryBasis q len hq).unitsSMul fun I => (r I.1 I.2.1)⁻¹

omit hl in
theorem unitBasis_apply (I : SpinIdx) :
    unitBasis q len hq r I =
      (((r I.1 I.2.1)⁻¹ : Kˣ) : K) • unitaryCoeff q len I.1 I.2.1 I.2.2 := by
  rw [unitBasis, Module.Basis.unitsSMul_apply, unitaryBasis_apply]
  rfl

/-- **Orthonormality**: if `r n i ² = rowWeight q n i`, the basis `U^n_ij / r n i` is orthonormal for
`h(x* y)`. -/
theorem haarState_star_unitBasis
    (hr : ∀ n i, i ≤ n → ((r n i * r n i : Kˣ) : K) = rowWeight q n i) (I J : SpinIdx) :
    haarState q (compactStar q (unitBasis q len hq r I) * unitBasis q len hq r J) =
      if I = J then 1 else 0 := by
  obtain ⟨n, l, b⟩ := I
  obtain ⟨m, a, k⟩ := J
  rw [unitBasis_apply, unitBasis_apply, map_smul, smul_mul_smul_comm, map_smul, smul_eq_mul,
    haarState_star_unitaryCoeff q len hq hl]
  by_cases h : (⟨n, l, b⟩ : SpinIdx) = ⟨m, a, k⟩
  · cases h
    rw [if_pos ⟨rfl, rfl, rfl⟩, if_pos rfl, ← hr n l (Nat.lt_succ_iff.1 l.2), ← Units.val_mul,
      ← Units.val_mul, ← mul_inv, inv_mul_cancel, Units.val_one]
  · rw [if_neg h, if_neg, mul_zero]
    rintro ⟨h1, h2, h3⟩
    subst h1
    obtain rfl : a = l := Fin.ext h2
    obtain rfl : k = b := Fin.ext h3
    exact h rfl

section Positive

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)

omit hq hl in
theorem rowWeight_pos (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (n i : ℕ) :
    0 < rowWeight q n i := by
  refine mul_pos ?_ (inverse_pos_of_pos (qSqNum_isUnit_of_not_root q hq n)
    (Finset.sum_pos (fun k _ => ?_) ⟨0, Finset.mem_range.2 n.succ_pos⟩))
  · rw [pow_mul, sq]; exact pow_pos (sq_unit_pos q) _
  · rw [pow_mul, sq]; exact pow_pos (sq_unit_pos q) _

end Positive

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
