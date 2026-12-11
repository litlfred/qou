import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Data.Fin.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.RootsOfUnity.Complex


/-!
# QOU.BringsSurface.lagrange_resolvent_transform — DFT diagonalises C₅ on Bring's surface

The discrete Fourier transform w_k = (1/√5) Σ ζ^{kj} x_j converts the
three power-sum constraints of the Bring surface into spectral form,
and the cyclic permutation σ acts diagonally: σ(w_k) = ζ^{-k} w_k.
-/
namespace QOU.BringsSurface

-- Ref: [leitner2026] Ch. 6, §1
-- Ref: [bring1786] Bring, "Meletemata quaedam mathematica circa transformationem aequationum algebraicarum," Lund 1786
noncomputable def ζ : ℂ := Complex.exp (2 * Real.pi * Complex.I / 5)

/-- ζ is a primitive 5th root of unity: ζ^5 = 1.
    Since ζ = exp(2πi/5), we have ζ^5 = exp(5 · 2πi/5) = exp(2πi) = 1. -/
-- Ref: [leitner2026] Ch. 6, §1
lemma ζ_pow_five : ζ ^ 5 = 1 := by
  unfold ζ
  rw [← Complex.exp_nat_mul]
  have h : (↑(5 : ℕ) : ℂ) * (2 * ↑Real.pi * Complex.I / 5) =
      ↑(1 : ℕ) * (2 * ↑Real.pi * Complex.I) := by push_cast; ring
  rw [h]
  exact Complex.exp_nat_mul_two_pi_mul_I 1

/-- ζ is nonzero (since ζ^5 = 1 ≠ 0). -/
lemma ζ_ne_zero : ζ ≠ 0 := by
  intro h
  have := ζ_pow_five
  rw [h, zero_pow (by omega : 5 ≠ 0)] at this
  exact zero_ne_one this

/-- ζ^4 = ζ⁻¹, since ζ^4 · ζ = ζ^5 = 1 = ζ⁻¹ · ζ. -/
lemma ζ_pow_four_eq_inv : ζ ^ 4 = ζ⁻¹ := by
  have h : ζ ^ 4 * ζ = 1 := by rw [← pow_succ, ζ_pow_five]
  exact mul_right_cancel₀ ζ_ne_zero (h.trans (inv_mul_cancel₀ ζ_ne_zero).symm)

/-- **ζ-power reduction.**  `ζ^n = ζ^(n-5)` whenever `5 ≤ n`, from
    `ζ^5 = 1`.  As a conditional `simp` lemma this terminates: the
    exponent strictly decreases and the side condition fails once
    `n < 5`, so `simp` reduces any concrete power to its residue.

    **This replaces a hand-enumerated table** (`ζ^5, ζ^6, ζ^8, ζ^10,
    ζ^12, ζ^15, ζ^16`) whose comment justified the range as *"the
    products k·j for k,j ∈ {0,…,4} range over {0,…,16}"*.  That is
    true of the products and irrelevant to what the proof sees:
    `ring_nf` multiplies the `ζ^4` coming from `ζ⁻¹` into each term,
    so exponents reach `4·4 + 4·4 = 32`.  The `k = 4` case failed on
    `ζ^20, ζ^24, ζ^28, ζ^32`, none of them in the table.  A general
    lemma cannot go stale the way an enumerated one does. -/
@[simp] private lemma ζ_pow_reduce (n : ℕ) (h : 5 ≤ n) :
    ζ ^ n = ζ ^ (n - 5) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
  simp [pow_add, ζ_pow_five]

/-- The Lagrange resolvent (DFT) of coordinates on the Bring surface. -/
noncomputable def lagrangeResolvent (x : Fin 5 → ℂ) (k : Fin 5) : ℂ :=
  (1 / Complex.ofReal (Real.sqrt 5)) * ∑ j : Fin 5, ζ ^ (k.val * j.val) * x j

/-- The cyclic permutation σ: x_j ↦ x_{j+1 mod 5}. -/
def cyclicPerm (x : Fin 5 → ℂ) : Fin 5 → ℂ :=
  fun j => x ⟨(j.val + 1) % 5, Nat.mod_lt _ (by omega)⟩

/-- Part (1): w_0 = 0 from the constraint Σx_i = 0.
    At k=0, ζ^0 = 1, so w_0 = (1/√5) Σ x_j = 0. -/
-- Ref: [leitner2026] Ch. 6, §1
theorem lagrange_resolvent_w0_vanishes
    (x : Fin 5 → ℂ)
    (h_sum : ∑ i, x i = 0) :
    lagrangeResolvent x ⟨0, by omega⟩ = 0 := by
  unfold lagrangeResolvent
  simp only [Nat.zero_mul, pow_zero, one_mul]
  rw [h_sum, mul_zero]

/-- Part (2): The cyclic permutation acts diagonally on Lagrange resolvents.
    σ(w_k) = ζ^{-k} · w_k for all k.
    Proof: case-split on k ∈ {0,1,2,3,4}, expand the Fin 5 sums,
    reduce powers of ζ modulo 5 using ζ^5 = 1, and close by ring. -/
-- Ref: [leitner2026] Ch. 6, §1
-- Ref: [bring1786] Bring, "Meletemata quaedam mathematica circa transformationem aequationum algebraicarum," Lund 1786
theorem lagrange_resolvent_diagonal_action
    (x : Fin 5 → ℂ) :
    ∀ k : Fin 5, lagrangeResolvent (cyclicPerm x) k = ζ⁻¹ ^ k.val * lagrangeResolvent x k := by
  intro k
  -- Replace ζ⁻¹ with ζ^4 to work entirely with non-negative powers
  have hinv : ζ⁻¹ = ζ ^ 4 := ζ_pow_four_eq_inv.symm
  rw [hinv]
  -- Unfold the resolvent and permutation definitions
  unfold lagrangeResolvent cyclicPerm
  -- Expand sums over Fin 5 to get explicit 5-term expressions
  simp only [Fin.sum_univ_five]
  -- Evaluate the modular arithmetic (j+1)%5 for each j = 0,1,2,3,4
  norm_num
  -- Case-split on k ∈ {0,1,2,3,4}, reduce ζ powers mod 5, close by ring
  fin_cases k <;> ring_nf <;> simp <;> ring

/-! ## The case `n = 5`: power sums in resolvent coordinates (ring-first)

The statement's `n = 5` content: the three power-sum constraints of Bring's curve become `w₀ = 0`,
the quadric `w₁w₄ + w₂w₃ = 0` and the cubic `w₁²w₃ + w₄²w₂ + w₂²w₁ + w₃²w₄ = 0`. Over any
commutative ring and for any root `z` of the fifth cyclotomic polynomial `1 + z + z² + z³ + z⁴`,
the unnormalised resolvents `W_k = Σ_j z^(kj) x_j` (`w_k = W_k/√5` over `ℂ`) satisfy
`W₀ = p₁`, `W₀² + 2(W₁W₄ + W₂W₃) = 5p₂` and
`W₀³ + 6W₀(W₁W₄ + W₂W₃) + 3(W₁²W₃ + W₂²W₁ + W₄²W₂ + W₃²W₄) = 25p₃`.
These are the orthogonality relations `Σ_j z^(rj) = 0` for `r ≢ 0 (mod 5)`, packaged: the
`linear_combination` coefficients below are the quotients of (left − right) by the cyclotomic
polynomial in `z`, computed by polynomial division (remainder `0`). -/

section PowerSums

variable {R : Type*} [CommRing R]

/-- Unnormalised Lagrange resolvent `W_k = Σ_j z^(kj) x_j` on five coordinates. -/
def resolvent5 (z : R) (x : Fin 5 → R) (k : ℕ) : R :=
  x 0 + z ^ k * x 1 + z ^ (2 * k) * x 2 + z ^ (3 * k) * x 3 + z ^ (4 * k) * x 4

-- The cubic certificate below is a large polynomial; the heartbeat budget is raised for this
-- one declaration.
set_option maxHeartbeats 2000000 in
/-- **Power sums in resolvent coordinates.** -/
theorem power_sums_resolvent5 (z : R) (hz : 1 + z + z ^ 2 + z ^ 3 + z ^ 4 = 0)
    (x : Fin 5 → R) :
    resolvent5 z x 0 = ∑ j, x j ∧
    resolvent5 z x 0 ^ 2 + 2 * (resolvent5 z x 1 * resolvent5 z x 4 +
        resolvent5 z x 2 * resolvent5 z x 3) = 5 * ∑ j, x j ^ 2 ∧
    resolvent5 z x 0 ^ 3 + 6 * resolvent5 z x 0 * (resolvent5 z x 1 * resolvent5 z x 4 +
        resolvent5 z x 2 * resolvent5 z x 3) +
      3 * (resolvent5 z x 1 ^ 2 * resolvent5 z x 3 + resolvent5 z x 2 ^ 2 * resolvent5 z x 1 +
        resolvent5 z x 4 ^ 2 * resolvent5 z x 2 + resolvent5 z x 3 ^ 2 * resolvent5 z x 4) =
      25 * ∑ j, x j ^ 3 := by
  simp only [resolvent5, Fin.sum_univ_five]
  refine ⟨by ring, ?_, ?_⟩
  · linear_combination (2*x 0*x 1 + 2*x 0*x 2*z^4 - 2*x 0*x 2*z^3 + 2*x 0*x 2*z^2 - 2*x 0*x 2*z + 2*x 0*x 2
      + 2*x 0*x 3*z^8 - 2*x 0*x 3*z^7 + 2*x 0*x 3*z^5 - 2*x 0*x 3*z^4 + 2*x 0*x 3*z^3
      - 2*x 0*x 3*z + 2*x 0*x 3 + 2*x 0*x 4*z^12 - 2*x 0*x 4*z^11 + 2*x 0*x 4*z^8
      - 2*x 0*x 4*z^6 + 2*x 0*x 4*z^4 - 2*x 0*x 4*z + 2*x 0*x 4 + 4*x 1^2*z - 4*x 1^2
      + 2*x 1*x 2*z^5 - 2*x 1*x 2*z + 2*x 1*x 2 + 2*x 1*x 3*z^9 - 2*x 1*x 3*z^8
      + 2*x 1*x 3*z^7 - 2*x 1*x 3*z^6 + 2*x 1*x 3*z^5 - 2*x 1*x 3*z + 2*x 1*x 3
      + 2*x 1*x 4*z^13 - 2*x 1*x 4*z^12 + 2*x 1*x 4*z^10 - 2*x 1*x 4*z^9 + 2*x 1*x 4*z^8
      - 2*x 1*x 4*z^6 + 2*x 1*x 4*z^5 - 2*x 1*x 4*z + 2*x 1*x 4 + 4*x 2^2*z^6 - 4*x 2^2*z^5
      + 4*x 2^2*z - 4*x 2^2 + 2*x 2*x 3*z^10 - 2*x 2*x 3*z^6 + 2*x 2*x 3*z^5 - 2*x 2*x 3*z
      + 2*x 2*x 3 + 2*x 2*x 4*z^14 - 2*x 2*x 4*z^13 + 2*x 2*x 4*z^12 - 2*x 2*x 4*z^11
      + 2*x 2*x 4*z^10 - 2*x 2*x 4*z^6 + 2*x 2*x 4*z^5 - 2*x 2*x 4*z + 2*x 2*x 4
      + 4*x 3^2*z^11 - 4*x 3^2*z^10 + 4*x 3^2*z^6 - 4*x 3^2*z^5 + 4*x 3^2*z - 4*x 3^2
      + 2*x 3*x 4*z^15 - 2*x 3*x 4*z^11 + 2*x 3*x 4*z^10 - 2*x 3*x 4*z^6 + 2*x 3*x 4*z^5
      - 2*x 3*x 4*z + 2*x 3*x 4 + 4*x 4^2*z^16 - 4*x 4^2*z^15 + 4*x 4^2*z^11 - 4*x 4^2*z^10
      + 4*x 4^2*z^6 - 4*x 4^2*z^5 + 4*x 4^2*z - 4*x 4^2) * hz
  · linear_combination (15*x 0^2*x 1 + 15*x 0^2*x 2*z^4 - 15*x 0^2*x 2*z^3 + 15*x 0^2*x 2*z^2 - 15*x 0^2*x 2*z
      + 15*x 0^2*x 2 + 15*x 0^2*x 3*z^8 - 15*x 0^2*x 3*z^7 + 15*x 0^2*x 3*z^5
      - 15*x 0^2*x 3*z^4 + 15*x 0^2*x 3*z^3 - 15*x 0^2*x 3*z + 15*x 0^2*x 3
      + 15*x 0^2*x 4*z^12 - 15*x 0^2*x 4*z^11 + 15*x 0^2*x 4*z^8 - 15*x 0^2*x 4*z^6
      + 15*x 0^2*x 4*z^4 - 15*x 0^2*x 4*z + 15*x 0^2*x 4 + 3*x 0*x 1^2*z^4 + 3*x 0*x 1^2*z^3
      + 3*x 0*x 1^2*z^2 + 3*x 0*x 1^2*z + 3*x 0*x 1^2 + 6*x 0*x 1*x 2*z^8 + 6*x 0*x 1*x 2*z^6
      + 6*x 0*x 1*x 2*z^4 + 6*x 0*x 1*x 2*z^2 + 6*x 0*x 1*x 2 + 6*x 0*x 1*x 3*z^12
      + 6*x 0*x 1*x 3*z^9 + 6*x 0*x 1*x 3*z^6 + 6*x 0*x 1*x 3*z^3 + 6*x 0*x 1*x 3
      + 6*x 0*x 1*x 4*z^16 + 6*x 0*x 1*x 4*z^12 + 6*x 0*x 1*x 4*z^8 + 6*x 0*x 1*x 4*z^4
      + 6*x 0*x 1*x 4 + 3*x 0*x 2^2*z^12 - 3*x 0*x 2^2*z^11 + 6*x 0*x 2^2*z^10
      - 6*x 0*x 2^2*z^9 + 9*x 0*x 2^2*z^8 - 6*x 0*x 2^2*z^7 + 9*x 0*x 2^2*z^6
      - 6*x 0*x 2^2*z^5 + 9*x 0*x 2^2*z^4 - 6*x 0*x 2^2*z^3 + 6*x 0*x 2^2*z^2 - 3*x 0*x 2^2*z
      + 3*x 0*x 2^2 + 6*x 0*x 2*x 3*z^16 - 6*x 0*x 2*x 3*z^15 + 6*x 0*x 2*x 3*z^14
      + 6*x 0*x 2*x 3*z^11 + 6*x 0*x 2*x 3*z^8 + 6*x 0*x 2*x 3*z^5 + 6*x 0*x 2*x 3*z^2
      - 6*x 0*x 2*x 3*z + 6*x 0*x 2*x 3 + 6*x 0*x 2*x 4*z^20 - 6*x 0*x 2*x 4*z^19
      + 6*x 0*x 2*x 4*z^18 - 6*x 0*x 2*x 4*z^17 + 12*x 0*x 2*x 4*z^16 - 6*x 0*x 2*x 4*z^15
      + 6*x 0*x 2*x 4*z^14 - 6*x 0*x 2*x 4*z^13 + 12*x 0*x 2*x 4*z^12 - 6*x 0*x 2*x 4*z^11
      + 6*x 0*x 2*x 4*z^10 - 6*x 0*x 2*x 4*z^9 + 12*x 0*x 2*x 4*z^8 - 6*x 0*x 2*x 4*z^7
      + 6*x 0*x 2*x 4*z^6 - 6*x 0*x 2*x 4*z^5 + 12*x 0*x 2*x 4*z^4 - 6*x 0*x 2*x 4*z^3
      + 6*x 0*x 2*x 4*z^2 - 6*x 0*x 2*x 4*z + 6*x 0*x 2*x 4 + 3*x 0*x 3^2*z^20
      - 3*x 0*x 3^2*z^19 + 6*x 0*x 3^2*z^17 - 6*x 0*x 3^2*z^16 + 3*x 0*x 3^2*z^15
      + 6*x 0*x 3^2*z^14 - 9*x 0*x 3^2*z^13 + 6*x 0*x 3^2*z^12 + 6*x 0*x 3^2*z^11
      - 9*x 0*x 3^2*z^10 + 6*x 0*x 3^2*z^9 + 6*x 0*x 3^2*z^8 - 9*x 0*x 3^2*z^7
      + 6*x 0*x 3^2*z^6 + 3*x 0*x 3^2*z^5 - 6*x 0*x 3^2*z^4 + 6*x 0*x 3^2*z^3 - 3*x 0*x 3^2*z
      + 3*x 0*x 3^2 + 6*x 0*x 3*x 4*z^24 - 6*x 0*x 3*x 4*z^23 + 6*x 0*x 3*x 4*z^21
      + 6*x 0*x 3*x 4*z^16 + 6*x 0*x 3*x 4*z^12 + 6*x 0*x 3*x 4*z^8 + 6*x 0*x 3*x 4*z^3
      - 6*x 0*x 3*x 4*z + 6*x 0*x 3*x 4 + 3*x 0*x 4^2*z^28 - 3*x 0*x 4^2*z^27
      + 6*x 0*x 4^2*z^24 - 3*x 0*x 4^2*z^23 - 3*x 0*x 4^2*z^22 + 9*x 0*x 4^2*z^20
      - 3*x 0*x 4^2*z^19 - 3*x 0*x 4^2*z^18 - 3*x 0*x 4^2*z^17 + 12*x 0*x 4^2*z^16
      - 3*x 0*x 4^2*z^15 - 3*x 0*x 4^2*z^14 - 3*x 0*x 4^2*z^13 + 12*x 0*x 4^2*z^12
      - 3*x 0*x 4^2*z^11 - 3*x 0*x 4^2*z^10 - 3*x 0*x 4^2*z^9 + 9*x 0*x 4^2*z^8
      - 3*x 0*x 4^2*z^6 - 3*x 0*x 4^2*z^5 + 6*x 0*x 4^2*z^4 - 3*x 0*x 4^2*z + 3*x 0*x 4^2
      + 6*x 1^3*z^6 - 6*x 1^3*z^5 + 24*x 1^3*z - 24*x 1^3 + 9*x 1^2*x 2*z^10 - 3*x 1^2*x 2*z^9
      - 3*x 1^2*x 2*z^8 - 3*x 1^2*x 2*z^7 + 15*x 1^2*x 2*z^5 - 3*x 1^2*x 2*z + 3*x 1^2*x 2
      + 9*x 1^2*x 3*z^14 - 9*x 1^2*x 3*z^13 + 6*x 1^2*x 3*z^12 - 6*x 1^2*x 3*z^11
      + 3*x 1^2*x 3*z^10 + 12*x 1^2*x 3*z^9 - 15*x 1^2*x 3*z^8 + 15*x 1^2*x 3*z^7
      - 15*x 1^2*x 3*z^6 + 15*x 1^2*x 3*z^5 - 3*x 1^2*x 3*z + 3*x 1^2*x 3 + 9*x 1^2*x 4*z^18
      - 9*x 1^2*x 4*z^17 + 6*x 1^2*x 4*z^15 - 6*x 1^2*x 4*z^14 + 15*x 1^2*x 4*z^13
      - 12*x 1^2*x 4*z^12 - 3*x 1^2*x 4*z^11 + 15*x 1^2*x 4*z^10 - 15*x 1^2*x 4*z^9
      + 15*x 1^2*x 4*z^8 - 15*x 1^2*x 4*z^6 + 15*x 1^2*x 4*z^5 - 3*x 1^2*x 4*z + 3*x 1^2*x 4
      + 3*x 1*x 2^2*z^14 + 3*x 1*x 2^2*z^13 + 3*x 1*x 2^2*z^12 - 9*x 1*x 2^2*z^11
      + 3*x 1*x 2^2*z^9 + 3*x 1*x 2^2*z^8 + 3*x 1*x 2^2*z^7 + 3*x 1*x 2^2*z^6
      + 3*x 1*x 2^2*z^5 - 3*x 1*x 2^2*z + 3*x 1*x 2^2 + 6*x 1*x 2*x 3*z^18
      + 6*x 1*x 2*x 3*z^16 - 6*x 1*x 2*x 3*z^15 + 6*x 1*x 2*x 3*z^11 + 6*x 1*x 2*x 3*z^9
      + 6*x 1*x 2*x 3*z^7 + 6*x 1*x 2*x 3*z^5 - 6*x 1*x 2*x 3*z + 6*x 1*x 2*x 3
      + 6*x 1*x 2*x 4*z^22 + 6*x 1*x 2*x 4*z^16 - 6*x 1*x 2*x 4*z^15 + 6*x 1*x 2*x 4*z^14
      + 6*x 1*x 2*x 4*z^11 + 6*x 1*x 2*x 4*z^8 + 6*x 1*x 2*x 4*z^5 - 6*x 1*x 2*x 4*z
      + 6*x 1*x 2*x 4 + 3*x 1*x 3^2*z^22 - 3*x 1*x 3^2*z^21 + 6*x 1*x 3^2*z^20
      - 6*x 1*x 3^2*z^19 + 9*x 1*x 3^2*z^18 - 6*x 1*x 3^2*z^17 - 3*x 1*x 3^2*z^16
      + 6*x 1*x 3^2*z^15 - 6*x 1*x 3^2*z^14 + 9*x 1*x 3^2*z^13 - 6*x 1*x 3^2*z^12
      + 9*x 1*x 3^2*z^11 - 6*x 1*x 3^2*z^10 + 9*x 1*x 3^2*z^9 - 6*x 1*x 3^2*z^8
      + 6*x 1*x 3^2*z^7 - 3*x 1*x 3^2*z^6 + 3*x 1*x 3^2*z^5 - 3*x 1*x 3^2*z + 3*x 1*x 3^2
      + 6*x 1*x 3*x 4*z^26 - 6*x 1*x 3*x 4*z^25 + 6*x 1*x 3*x 4*z^24 + 6*x 1*x 3*x 4*z^21
      - 6*x 1*x 3*x 4*z^20 + 6*x 1*x 3*x 4*z^16 + 6*x 1*x 3*x 4*z^13 + 6*x 1*x 3*x 4*z^10
      + 6*x 1*x 3*x 4*z^7 - 6*x 1*x 3*x 4*z^6 + 6*x 1*x 3*x 4*z^5 - 6*x 1*x 3*x 4*z
      + 6*x 1*x 3*x 4 + 3*x 1*x 4^2*z^30 - 3*x 1*x 4^2*z^29 + 6*x 1*x 4^2*z^27
      - 6*x 1*x 4^2*z^26 + 3*x 1*x 4^2*z^25 + 6*x 1*x 4^2*z^24 - 9*x 1*x 4^2*z^23
      + 6*x 1*x 4^2*z^22 - 6*x 1*x 4^2*z^21 + 3*x 1*x 4^2*z^20 + 6*x 1*x 4^2*z^19
      - 9*x 1*x 4^2*z^18 + 6*x 1*x 4^2*z^17 + 6*x 1*x 4^2*z^16 - 9*x 1*x 4^2*z^15
      + 6*x 1*x 4^2*z^14 + 6*x 1*x 4^2*z^13 - 9*x 1*x 4^2*z^12 + 6*x 1*x 4^2*z^11
      + 3*x 1*x 4^2*z^10 - 6*x 1*x 4^2*z^9 + 6*x 1*x 4^2*z^8 - 3*x 1*x 4^2*z^6
      + 3*x 1*x 4^2*z^5 - 3*x 1*x 4^2*z + 3*x 1*x 4^2 + 6*x 2^3*z^16 - 6*x 2^3*z^15
      + 6*x 2^3*z^11 - 6*x 2^3*z^10 + 24*x 2^3*z^6 - 24*x 2^3*z^5 + 24*x 2^3*z - 24*x 2^3
      + 9*x 2^2*x 3*z^20 - 3*x 2^2*x 3*z^19 - 3*x 2^2*x 3*z^18 - 3*x 2^2*x 3*z^17
      + 9*x 2^2*x 3*z^15 - 3*x 2^2*x 3*z^14 - 3*x 2^2*x 3*z^13 - 3*x 2^2*x 3*z^12
      + 15*x 2^2*x 3*z^10 - 3*x 2^2*x 3*z^6 + 3*x 2^2*x 3*z^5 - 3*x 2^2*x 3*z + 3*x 2^2*x 3
      + 9*x 2^2*x 4*z^24 - 9*x 2^2*x 4*z^23 + 6*x 2^2*x 4*z^22 - 6*x 2^2*x 4*z^21
      + 3*x 2^2*x 4*z^20 + 6*x 2^2*x 4*z^19 - 9*x 2^2*x 4*z^18 + 6*x 2^2*x 4*z^17
      - 6*x 2^2*x 4*z^16 + 3*x 2^2*x 4*z^15 + 12*x 2^2*x 4*z^14 - 15*x 2^2*x 4*z^13
      + 15*x 2^2*x 4*z^12 - 15*x 2^2*x 4*z^11 + 15*x 2^2*x 4*z^10 - 3*x 2^2*x 4*z^6
      + 3*x 2^2*x 4*z^5 - 3*x 2^2*x 4*z + 3*x 2^2*x 4 + 3*x 2*x 3^2*z^24 + 3*x 2*x 3^2*z^23
      + 3*x 2*x 3^2*z^22 - 9*x 2*x 3^2*z^21 + 3*x 2*x 3^2*z^19 + 3*x 2*x 3^2*z^18
      + 3*x 2*x 3^2*z^17 - 9*x 2*x 3^2*z^16 + 3*x 2*x 3^2*z^14 + 3*x 2*x 3^2*z^13
      + 3*x 2*x 3^2*z^12 + 3*x 2*x 3^2*z^11 + 3*x 2*x 3^2*z^10 - 3*x 2*x 3^2*z^6
      + 3*x 2*x 3^2*z^5 - 3*x 2*x 3^2*z + 3*x 2*x 3^2 + 6*x 2*x 3*x 4*z^28
      + 6*x 2*x 3*x 4*z^26 - 6*x 2*x 3*x 4*z^25 + 6*x 2*x 3*x 4*z^21 - 6*x 2*x 3*x 4*z^20
      + 6*x 2*x 3*x 4*z^16 + 6*x 2*x 3*x 4*z^14 + 6*x 2*x 3*x 4*z^12 + 6*x 2*x 3*x 4*z^10
      - 6*x 2*x 3*x 4*z^6 + 6*x 2*x 3*x 4*z^5 - 6*x 2*x 3*x 4*z + 6*x 2*x 3*x 4
      + 3*x 2*x 4^2*z^32 - 3*x 2*x 4^2*z^31 + 6*x 2*x 4^2*z^30 - 6*x 2*x 4^2*z^29
      + 9*x 2*x 4^2*z^28 - 6*x 2*x 4^2*z^27 - 3*x 2*x 4^2*z^26 + 6*x 2*x 4^2*z^25
      - 6*x 2*x 4^2*z^24 + 9*x 2*x 4^2*z^23 - 6*x 2*x 4^2*z^22 - 3*x 2*x 4^2*z^21
      + 6*x 2*x 4^2*z^20 - 6*x 2*x 4^2*z^19 + 9*x 2*x 4^2*z^18 - 6*x 2*x 4^2*z^17
      + 9*x 2*x 4^2*z^16 - 6*x 2*x 4^2*z^15 + 9*x 2*x 4^2*z^14 - 6*x 2*x 4^2*z^13
      + 6*x 2*x 4^2*z^12 - 3*x 2*x 4^2*z^11 + 3*x 2*x 4^2*z^10 - 3*x 2*x 4^2*z^6
      + 3*x 2*x 4^2*z^5 - 3*x 2*x 4^2*z + 3*x 2*x 4^2 + 6*x 3^3*z^26 - 6*x 3^3*z^25
      + 6*x 3^3*z^21 - 6*x 3^3*z^20 + 6*x 3^3*z^16 - 6*x 3^3*z^15 + 24*x 3^3*z^11
      - 24*x 3^3*z^10 + 24*x 3^3*z^6 - 24*x 3^3*z^5 + 24*x 3^3*z - 24*x 3^3 + 9*x 3^2*x 4*z^30
      - 3*x 3^2*x 4*z^29 - 3*x 3^2*x 4*z^28 - 3*x 3^2*x 4*z^27 + 9*x 3^2*x 4*z^25
      - 3*x 3^2*x 4*z^24 - 3*x 3^2*x 4*z^23 - 3*x 3^2*x 4*z^22 + 9*x 3^2*x 4*z^20
      - 3*x 3^2*x 4*z^19 - 3*x 3^2*x 4*z^18 - 3*x 3^2*x 4*z^17 + 15*x 3^2*x 4*z^15
      - 3*x 3^2*x 4*z^11 + 3*x 3^2*x 4*z^10 - 3*x 3^2*x 4*z^6 + 3*x 3^2*x 4*z^5
      - 3*x 3^2*x 4*z + 3*x 3^2*x 4 + 3*x 3*x 4^2*z^34 + 3*x 3*x 4^2*z^33 + 3*x 3*x 4^2*z^32
      - 9*x 3*x 4^2*z^31 + 3*x 3*x 4^2*z^29 + 3*x 3*x 4^2*z^28 + 3*x 3*x 4^2*z^27
      - 9*x 3*x 4^2*z^26 + 3*x 3*x 4^2*z^24 + 3*x 3*x 4^2*z^23 + 3*x 3*x 4^2*z^22
      - 9*x 3*x 4^2*z^21 + 3*x 3*x 4^2*z^19 + 3*x 3*x 4^2*z^18 + 3*x 3*x 4^2*z^17
      + 3*x 3*x 4^2*z^16 + 3*x 3*x 4^2*z^15 - 3*x 3*x 4^2*z^11 + 3*x 3*x 4^2*z^10
      - 3*x 3*x 4^2*z^6 + 3*x 3*x 4^2*z^5 - 3*x 3*x 4^2*z + 3*x 3*x 4^2 + 6*x 4^3*z^36
      - 6*x 4^3*z^35 + 6*x 4^3*z^31 - 6*x 4^3*z^30 + 6*x 4^3*z^26 - 6*x 4^3*z^25
      + 6*x 4^3*z^21 - 6*x 4^3*z^20 + 24*x 4^3*z^16 - 24*x 4^3*z^15 + 24*x 4^3*z^11
      - 24*x 4^3*z^10 + 24*x 4^3*z^6 - 24*x 4^3*z^5 + 24*x 4^3*z - 24*x 4^3) * hz

/-- **The Bring constraints in resolvent form.** In an integral domain of characteristic zero,
for a root `z` of `1 + z + z² + z³ + z⁴`, the three power-sum constraints `p₁ = p₂ = p₃ = 0` hold
iff `W₀ = 0`, `W₁W₄ + W₂W₃ = 0` and `W₁²W₃ + W₂²W₁ + W₄²W₂ + W₃²W₄ = 0`. -/
theorem bring_constraints_resolvent5 [IsDomain R] [CharZero R] (z : R)
    (hz : 1 + z + z ^ 2 + z ^ 3 + z ^ 4 = 0) (x : Fin 5 → R) :
    (∑ j, x j = 0 ∧ ∑ j, x j ^ 2 = 0 ∧ ∑ j, x j ^ 3 = 0) ↔
    (resolvent5 z x 0 = 0 ∧
      resolvent5 z x 1 * resolvent5 z x 4 + resolvent5 z x 2 * resolvent5 z x 3 = 0 ∧
      resolvent5 z x 1 ^ 2 * resolvent5 z x 3 + resolvent5 z x 2 ^ 2 * resolvent5 z x 1 +
        resolvent5 z x 4 ^ 2 * resolvent5 z x 2 + resolvent5 z x 3 ^ 2 * resolvent5 z x 4 = 0) := by
  obtain ⟨h1, h2, h3⟩ := power_sums_resolvent5 z hz x
  set W0 := resolvent5 z x 0
  set Q := resolvent5 z x 1 * resolvent5 z x 4 + resolvent5 z x 2 * resolvent5 z x 3
  set C := resolvent5 z x 1 ^ 2 * resolvent5 z x 3 + resolvent5 z x 2 ^ 2 * resolvent5 z x 1 +
    resolvent5 z x 4 ^ 2 * resolvent5 z x 2 + resolvent5 z x 3 ^ 2 * resolvent5 z x 4
  have h2' : (2 : R) ≠ 0 := by exact_mod_cast (show (2 : ℕ) ≠ 0 by norm_num)
  have h3' : (3 : R) ≠ 0 := by exact_mod_cast (show (3 : ℕ) ≠ 0 by norm_num)
  have h5' : (5 : R) ≠ 0 := by exact_mod_cast (show (5 : ℕ) ≠ 0 by norm_num)
  have h25' : (25 : R) ≠ 0 := by exact_mod_cast (show (25 : ℕ) ≠ 0 by norm_num)
  constructor
  · rintro ⟨p1, p2, p3⟩
    have hW0 : W0 = 0 := h1.trans p1
    rw [hW0, p2] at h2
    rw [hW0, p3] at h3
    have hQ : Q = 0 := by
      have : (2 : R) * Q = 0 := by linear_combination h2
      exact (mul_eq_zero.mp this).resolve_left h2'
    have hC : C = 0 := by
      have : (3 : R) * C = 0 := by linear_combination h3
      exact (mul_eq_zero.mp this).resolve_left h3'
    exact ⟨hW0, hQ, hC⟩
  · rintro ⟨hW0, hQ, hC⟩
    refine ⟨h1.symm.trans hW0, ?_, ?_⟩
    · have : (5 : R) * ∑ j, x j ^ 2 = 0 := by rw [← h2, hW0, hQ]; ring
      exact (mul_eq_zero.mp this).resolve_left h5'
    · have : (25 : R) * ∑ j, x j ^ 3 = 0 := by rw [← h3, hW0, hQ, hC]; ring
      exact (mul_eq_zero.mp this).resolve_left h25'

end PowerSums

/-- **Over `ℂ`, with `ζ = e^(2πi/5)`.** The resolvent `w_k` of the statement is `W_k/√5`, and the
Bring constraints `p₁ = p₂ = p₃ = 0` are equivalent to `w₀ = 0`, `w₁w₄ + w₂w₃ = 0` and
`w₁²w₃ + w₄²w₂ + w₂²w₁ + w₃²w₄ = 0`. -/
theorem bring_constraints_lagrange_resolvent (x : Fin 5 → ℂ) :
    (∑ j, x j = 0 ∧ ∑ j, x j ^ 2 = 0 ∧ ∑ j, x j ^ 3 = 0) ↔
    (lagrangeResolvent x 0 = 0 ∧
      lagrangeResolvent x 1 * lagrangeResolvent x 4 + lagrangeResolvent x 2 * lagrangeResolvent x 3 = 0 ∧
      lagrangeResolvent x 1 ^ 2 * lagrangeResolvent x 3 + lagrangeResolvent x 4 ^ 2 * lagrangeResolvent x 2 +
        lagrangeResolvent x 2 ^ 2 * lagrangeResolvent x 1 +
        lagrangeResolvent x 3 ^ 2 * lagrangeResolvent x 4 = 0) := by
  have hprim : IsPrimitiveRoot ζ 5 := by
    unfold ζ
    simpa using Complex.isPrimitiveRoot_exp 5 (by norm_num)
  have hz : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0 := by
    have := hprim.geom_sum_eq_zero (by norm_num)
    simp [Finset.sum_range_succ, add_assoc] at this
    linear_combination this
  have hW : ∀ k : Fin 5, lagrangeResolvent x k =
      (1 / Complex.ofReal (Real.sqrt 5)) * resolvent5 ζ x k.val := by
    intro k
    unfold lagrangeResolvent resolvent5
    simp only [Fin.sum_univ_five]
    congr 1
    simp only [Fin.val_zero, Fin.val_one, Fin.val_two, mul_zero, pow_zero, one_mul, mul_one]
    norm_num
    ring_nf
  have hs : (1 / Complex.ofReal (Real.sqrt 5)) ≠ 0 := by simp
  have e0 : ((0 : Fin 5) : ℕ) = 0 := rfl
  have e1 : ((1 : Fin 5) : ℕ) = 1 := rfl
  have e2 : ((2 : Fin 5) : ℕ) = 2 := rfl
  have e3 : ((3 : Fin 5) : ℕ) = 3 := rfl
  have e4 : ((4 : Fin 5) : ℕ) = 4 := rfl
  rw [bring_constraints_resolvent5 ζ hz x]
  simp only [hW, e0, e1, e2, e3, e4]
  set s := (1 / Complex.ofReal (Real.sqrt 5))
  constructor
  · rintro ⟨a, b, c⟩
    refine ⟨by simp [a], ?_, ?_⟩
    · linear_combination s ^ 2 * b
    · linear_combination s ^ 3 * c
  · rintro ⟨a, b, c⟩
    refine ⟨?_, ?_, ?_⟩
    · simpa [hs] using a
    · have : s ^ 2 * (resolvent5 ζ x 1 * resolvent5 ζ x 4 + resolvent5 ζ x 2 * resolvent5 ζ x 3) = 0 := by
        linear_combination b
      exact (mul_eq_zero.mp this).resolve_left (pow_ne_zero 2 hs)
    · have : s ^ 3 * (resolvent5 ζ x 1 ^ 2 * resolvent5 ζ x 3 + resolvent5 ζ x 2 ^ 2 * resolvent5 ζ x 1 +
          resolvent5 ζ x 4 ^ 2 * resolvent5 ζ x 2 + resolvent5 ζ x 3 ^ 2 * resolvent5 ζ x 4) = 0 := by
        linear_combination c
      exact (mul_eq_zero.mp this).resolve_left (pow_ne_zero 3 hs)

end QOU.BringsSurface
