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
import BraidKnotOctonion.lagrange_resolvent_transform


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

/-! ## The Bring-surface case over a commutative ring

The declarations above work over `ℂ` with the explicit root `e^(2πi/5)`.  The
statement's `n = 5` content is ring-level: it needs only a root `z` of the
cyclotomic polynomial `1 + z + z² + z³ + z⁴` (any primitive fifth root of unity)
and `2, 3, 5` invertible.  The resolvents are the library transform
`lagrangeResolventTransform 5 s z` with an invertible normalisation `s` (the
statement's `s = 1/√5`).  Two power-sum identities, each an ideal-membership
certificate in `(Φ₅(z))`, carry everything:

* `5 p₂ = W₀² + 2 (W₁W₄ + W₂W₃)`;
* `25 p₃ = W₀³ + 6 W₀ (W₁W₄ + W₂W₃) + 3 (W₁²W₃ + W₂²W₁ + W₄²W₂ + W₃²W₄)`,

for the unnormalised resolvents `W_k = Σ_j z^(kj) x_j`, while `W₀ = p₁`. -/

section BringRing

variable {R : Type*} [CommRing R]

/-- The unnormalised resolvents, written out. -/
theorem bring_resolvent_explicit (z : R) (x : Fin 5 → R) :
    lagrangeResolventTransform 5 1 z x 0 = x 0 + x 1 + x 2 + x 3 + x 4 ∧
    lagrangeResolventTransform 5 1 z x 1 = x 0 + z * x 1 + z ^ 2 * x 2 + z ^ 3 * x 3 + z ^ 4 * x 4 ∧
    lagrangeResolventTransform 5 1 z x 2
      = x 0 + z ^ 2 * x 1 + z ^ 4 * x 2 + z ^ 6 * x 3 + z ^ 8 * x 4 ∧
    lagrangeResolventTransform 5 1 z x 3
      = x 0 + z ^ 3 * x 1 + z ^ 6 * x 2 + z ^ 9 * x 3 + z ^ 12 * x 4 ∧
    lagrangeResolventTransform 5 1 z x 4
      = x 0 + z ^ 4 * x 1 + z ^ 8 * x 2 + z ^ 12 * x 3 + z ^ 16 * x 4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [lagrangeResolventTransform, Fin.sum_univ_five]

/-- **Power sums in resolvent coordinates** (unnormalised, `s = 1`). -/
theorem bring_power_sums_resolvent (z : R) (hz : 1 + z + z ^ 2 + z ^ 3 + z ^ 4 = 0)
    (x : Fin 5 → R) :
    let W := lagrangeResolventTransform 5 1 z x
    W 0 = ∑ j, x j ∧
    5 * ∑ j, x j ^ 2 = W 0 ^ 2 + 2 * (W 1 * W 4 + W 2 * W 3) ∧
    25 * ∑ j, x j ^ 3 = W 0 ^ 3 + 6 * W 0 * (W 1 * W 4 + W 2 * W 3)
      + 3 * (W 1 ^ 2 * W 3 + W 2 ^ 2 * W 1 + W 4 ^ 2 * W 2 + W 3 ^ 2 * W 4) := by
  intro W
  obtain ⟨h0, h1, h2, h3, h4⟩ := bring_resolvent_explicit z x
  refine ⟨?_, ?_, ?_⟩
  · simp only [W, Fin.sum_univ_five, h0]
  · simp only [W, Fin.sum_univ_five, h0, h1, h2, h3, h4]
    linear_combination (-(2*x 0*x 1 + 2*x 0*x 2*z^2 + 2*x 0*x 2 + 2*x 0*x 3 + 2*x 0*x 4 - 4*x 1^2 + 2*x 1*x 2 + 2*x 1*x 3 + 2*x 1*x 4 - 4*x 2^2 + 2*x 2*x 3 + 2*x 2*x 4*z^14 + 2*x 2*x 4 - 4*x 3^2 + 2*x 3*x 4 + 4*x 4^2*z^16 - 4*x 4^2 + z^15*(2*x 3*x 4 - 4*x 4^2) + z^13*(2*x 1*x 4 - 2*x 2*x 4) + z^12*(2*x 0*x 4 - 2*x 1*x 4 + 2*x 2*x 4) + z^11*(-2*x 0*x 4 - 2*x 2*x 4 + 4*x 3^2 - 2*x 3*x 4 + 4*x 4^2) + z^10*(2*x 1*x 4 + 2*x 2*x 3 + 2*x 2*x 4 - 4*x 3^2 + 2*x 3*x 4 - 4*x 4^2) + z^9*(2*x 1*x 3 - 2*x 1*x 4) + z^8*(2*x 0*x 3 + 2*x 0*x 4 - 2*x 1*x 3 + 2*x 1*x 4) + z^7*(-2*x 0*x 3 + 2*x 1*x 3) + z^6*(-2*x 0*x 4 - 2*x 1*x 3 - 2*x 1*x 4 + 4*x 2^2 - 2*x 2*x 3 - 2*x 2*x 4 + 4*x 3^2 - 2*x 3*x 4 + 4*x 4^2) + z^5*(2*x 0*x 3 + 2*x 1*x 2 + 2*x 1*x 3 + 2*x 1*x 4 - 4*x 2^2 + 2*x 2*x 3 + 2*x 2*x 4 - 4*x 3^2 + 2*x 3*x 4 - 4*x 4^2) + z^4*(2*x 0*x 2 - 2*x 0*x 3 + 2*x 0*x 4) + z^3*(-2*x 0*x 2 + 2*x 0*x 3) + z*(-2*x 0*x 2 - 2*x 0*x 3 - 2*x 0*x 4 + 4*x 1^2 - 2*x 1*x 2 - 2*x 1*x 3 - 2*x 1*x 4 + 4*x 2^2 - 2*x 2*x 3 - 2*x 2*x 4 + 4*x 3^2 - 2*x 3*x 4 + 4*x 4^2))) * hz
  · simp only [W, Fin.sum_univ_five, h0, h1, h2, h3, h4]
    linear_combination (-(15*x 0^2*x 1 + 15*x 0^2*x 2 + 15*x 0^2*x 3 + 15*x 0^2*x 4 + 3*x 0*x 1^2 + 6*x 0*x 1*x 2 + 6*x 0*x 1*x 3 + 6*x 0*x 1*x 4 + 3*x 0*x 2^2 + 6*x 0*x 2*x 3 + 6*x 0*x 2*x 4 + 3*x 0*x 3^2 + 6*x 0*x 3*x 4 + 3*x 0*x 4^2 - 24*x 1^3 + 3*x 1^2*x 2 + 3*x 1^2*x 3 + 3*x 1^2*x 4 + 3*x 1*x 2^2 + 6*x 1*x 2*x 3 + 6*x 1*x 2*x 4 + 3*x 1*x 3^2 + 6*x 1*x 3*x 4 + 3*x 1*x 4^2 - 24*x 2^3 + 3*x 2^2*x 3 + 3*x 2^2*x 4 + 3*x 2*x 3^2 + 6*x 2*x 3*x 4 + 3*x 2*x 4^2 - 24*x 3^3 + 3*x 3^2*x 4 + 3*x 3*x 4^2*z^34 + 3*x 3*x 4^2*z^33 + 3*x 3*x 4^2 + 6*x 4^3*z^36 - 6*x 4^3*z^35 - 24*x 4^3 + z^32*(3*x 2*x 4^2 + 3*x 3*x 4^2) + z^31*(-3*x 2*x 4^2 - 9*x 3*x 4^2 + 6*x 4^3) + z^30*(3*x 1*x 4^2 + 6*x 2*x 4^2 + 9*x 3^2*x 4 - 6*x 4^3) + z^29*(-3*x 1*x 4^2 - 6*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^28*(3*x 0*x 4^2 + 6*x 2*x 3*x 4 + 9*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^27*(-3*x 0*x 4^2 + 6*x 1*x 4^2 - 6*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^26*(6*x 1*x 3*x 4 - 6*x 1*x 4^2 + 6*x 2*x 3*x 4 - 3*x 2*x 4^2 + 6*x 3^3 - 9*x 3*x 4^2 + 6*x 4^3) + z^25*(-6*x 1*x 3*x 4 + 3*x 1*x 4^2 - 6*x 2*x 3*x 4 + 6*x 2*x 4^2 - 6*x 3^3 + 9*x 3^2*x 4 - 6*x 4^3) + z^24*(6*x 0*x 3*x 4 + 6*x 0*x 4^2 + 6*x 1*x 3*x 4 + 6*x 1*x 4^2 + 9*x 2^2*x 4 + 3*x 2*x 3^2 - 6*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^23*(-6*x 0*x 3*x 4 - 3*x 0*x 4^2 - 9*x 1*x 4^2 - 9*x 2^2*x 4 + 3*x 2*x 3^2 + 9*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^22*(-3*x 0*x 4^2 + 6*x 1*x 2*x 4 + 3*x 1*x 3^2 + 6*x 1*x 4^2 + 6*x 2^2*x 4 + 3*x 2*x 3^2 - 6*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^21*(6*x 0*x 3*x 4 - 3*x 1*x 3^2 + 6*x 1*x 3*x 4 - 6*x 1*x 4^2 - 6*x 2^2*x 4 - 9*x 2*x 3^2 + 6*x 2*x 3*x 4 - 3*x 2*x 4^2 + 6*x 3^3 - 9*x 3*x 4^2 + 6*x 4^3) + z^20*(6*x 0*x 2*x 4 + 3*x 0*x 3^2 + 9*x 0*x 4^2 + 6*x 1*x 3^2 - 6*x 1*x 3*x 4 + 3*x 1*x 4^2 + 9*x 2^2*x 3 + 3*x 2^2*x 4 - 6*x 2*x 3*x 4 + 6*x 2*x 4^2 - 6*x 3^3 + 9*x 3^2*x 4 - 6*x 4^3) + z^19*(-6*x 0*x 2*x 4 - 3*x 0*x 3^2 - 3*x 0*x 4^2 - 6*x 1*x 3^2 + 6*x 1*x 4^2 - 3*x 2^2*x 3 + 6*x 2^2*x 4 + 3*x 2*x 3^2 - 6*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^18*(6*x 0*x 2*x 4 - 3*x 0*x 4^2 + 9*x 1^2*x 4 + 6*x 1*x 2*x 3 + 9*x 1*x 3^2 - 9*x 1*x 4^2 - 3*x 2^2*x 3 - 9*x 2^2*x 4 + 3*x 2*x 3^2 + 9*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^17*(-6*x 0*x 2*x 4 + 6*x 0*x 3^2 - 3*x 0*x 4^2 - 9*x 1^2*x 4 - 6*x 1*x 3^2 + 6*x 1*x 4^2 - 3*x 2^2*x 3 + 6*x 2^2*x 4 + 3*x 2*x 3^2 - 6*x 2*x 4^2 - 3*x 3^2*x 4 + 3*x 3*x 4^2) + z^16*(6*x 0*x 1*x 4 + 6*x 0*x 2*x 3 + 12*x 0*x 2*x 4 - 6*x 0*x 3^2 + 6*x 0*x 3*x 4 + 12*x 0*x 4^2 + 6*x 1*x 2*x 3 + 6*x 1*x 2*x 4 - 3*x 1*x 3^2 + 6*x 1*x 3*x 4 + 6*x 1*x 4^2 + 6*x 2^3 - 6*x 2^2*x 4 - 9*x 2*x 3^2 + 6*x 2*x 3*x 4 + 9*x 2*x 4^2 + 6*x 3^3 + 3*x 3*x 4^2 + 24*x 4^3) + z^15*(-6*x 0*x 2*x 3 - 6*x 0*x 2*x 4 + 3*x 0*x 3^2 - 3*x 0*x 4^2 + 6*x 1^2*x 4 - 6*x 1*x 2*x 3 - 6*x 1*x 2*x 4 + 6*x 1*x 3^2 - 9*x 1*x 4^2 - 6*x 2^3 + 9*x 2^2*x 3 + 3*x 2^2*x 4 - 6*x 2*x 4^2 - 6*x 3^3 + 15*x 3^2*x 4 + 3*x 3*x 4^2 - 24*x 4^3) + z^14*(6*x 0*x 2*x 3 + 6*x 0*x 2*x 4 + 6*x 0*x 3^2 - 3*x 0*x 4^2 + 9*x 1^2*x 3 - 6*x 1^2*x 4 + 3*x 1*x 2^2 + 6*x 1*x 2*x 4 - 6*x 1*x 3^2 + 6*x 1*x 4^2 - 3*x 2^2*x 3 + 12*x 2^2*x 4 + 3*x 2*x 3^2 + 6*x 2*x 3*x 4 + 9*x 2*x 4^2) + z^13*(-6*x 0*x 2*x 4 - 9*x 0*x 3^2 - 3*x 0*x 4^2 - 9*x 1^2*x 3 + 15*x 1^2*x 4 + 3*x 1*x 2^2 + 9*x 1*x 3^2 + 6*x 1*x 3*x 4 + 6*x 1*x 4^2 - 3*x 2^2*x 3 - 15*x 2^2*x 4 + 3*x 2*x 3^2 - 6*x 2*x 4^2) + z^12*(15*x 0^2*x 4 + 6*x 0*x 1*x 3 + 6*x 0*x 1*x 4 + 3*x 0*x 2^2 + 12*x 0*x 2*x 4 + 6*x 0*x 3^2 + 6*x 0*x 3*x 4 + 12*x 0*x 4^2 + 6*x 1^2*x 3 - 12*x 1^2*x 4 + 3*x 1*x 2^2 - 6*x 1*x 3^2 - 9*x 1*x 4^2 - 3*x 2^2*x 3 + 15*x 2^2*x 4 + 3*x 2*x 3^2 + 6*x 2*x 3*x 4 + 6*x 2*x 4^2) + z^11*(-15*x 0^2*x 4 - 3*x 0*x 2^2 + 6*x 0*x 2*x 3 - 6*x 0*x 2*x 4 + 6*x 0*x 3^2 - 3*x 0*x 4^2 - 6*x 1^2*x 3 - 3*x 1^2*x 4 - 9*x 1*x 2^2 + 6*x 1*x 2*x 3 + 6*x 1*x 2*x 4 + 9*x 1*x 3^2 + 6*x 1*x 4^2 + 6*x 2^3 - 15*x 2^2*x 4 + 3*x 2*x 3^2 - 3*x 2*x 4^2 + 24*x 3^3 - 3*x 3^2*x 4 - 3*x 3*x 4^2 + 24*x 4^3) + z^10*(6*x 0*x 2^2 + 6*x 0*x 2*x 4 - 9*x 0*x 3^2 - 3*x 0*x 4^2 + 9*x 1^2*x 2 + 3*x 1^2*x 3 + 15*x 1^2*x 4 - 6*x 1*x 3^2 + 6*x 1*x 3*x 4 + 3*x 1*x 4^2 - 6*x 2^3 + 15*x 2^2*x 3 + 15*x 2^2*x 4 + 3*x 2*x 3^2 + 6*x 2*x 3*x 4 + 3*x 2*x 4^2 - 24*x 3^3 + 3*x 3^2*x 4 + 3*x 3*x 4^2 - 24*x 4^3) + z^9*(6*x 0*x 1*x 3 - 6*x 0*x 2^2 - 6*x 0*x 2*x 4 + 6*x 0*x 3^2 - 3*x 0*x 4^2 - 3*x 1^2*x 2 + 12*x 1^2*x 3 - 15*x 1^2*x 4 + 3*x 1*x 2^2 + 6*x 1*x 2*x 3 + 9*x 1*x 3^2 - 6*x 1*x 4^2) + z^8*(15*x 0^2*x 3 + 15*x 0^2*x 4 + 6*x 0*x 1*x 2 + 6*x 0*x 1*x 4 + 9*x 0*x 2^2 + 6*x 0*x 2*x 3 + 12*x 0*x 2*x 4 + 6*x 0*x 3^2 + 6*x 0*x 3*x 4 + 9*x 0*x 4^2 - 3*x 1^2*x 2 - 15*x 1^2*x 3 + 15*x 1^2*x 4 + 3*x 1*x 2^2 + 6*x 1*x 2*x 4 - 6*x 1*x 3^2 + 6*x 1*x 4^2) + z^7*(-15*x 0^2*x 3 - 6*x 0*x 2^2 - 6*x 0*x 2*x 4 - 9*x 0*x 3^2 - 3*x 1^2*x 2 + 15*x 1^2*x 3 + 3*x 1*x 2^2 + 6*x 1*x 2*x 3 + 6*x 1*x 3^2 + 6*x 1*x 3*x 4) + z^6*(-15*x 0^2*x 4 + 6*x 0*x 1*x 2 + 6*x 0*x 1*x 3 + 9*x 0*x 2^2 + 6*x 0*x 2*x 4 + 6*x 0*x 3^2 - 3*x 0*x 4^2 + 6*x 1^3 - 15*x 1^2*x 3 - 15*x 1^2*x 4 + 3*x 1*x 2^2 - 3*x 1*x 3^2 - 6*x 1*x 3*x 4 - 3*x 1*x 4^2 + 24*x 2^3 - 3*x 2^2*x 3 - 3*x 2^2*x 4 - 3*x 2*x 3^2 - 6*x 2*x 3*x 4 - 3*x 2*x 4^2 + 24*x 3^3 - 3*x 3^2*x 4 - 3*x 3*x 4^2 + 24*x 4^3) + z^5*(15*x 0^2*x 3 - 6*x 0*x 2^2 + 6*x 0*x 2*x 3 - 6*x 0*x 2*x 4 + 3*x 0*x 3^2 - 3*x 0*x 4^2 - 6*x 1^3 + 15*x 1^2*x 2 + 15*x 1^2*x 3 + 15*x 1^2*x 4 + 3*x 1*x 2^2 + 6*x 1*x 2*x 3 + 6*x 1*x 2*x 4 + 3*x 1*x 3^2 + 6*x 1*x 3*x 4 + 3*x 1*x 4^2 - 24*x 2^3 + 3*x 2^2*x 3 + 3*x 2^2*x 4 + 3*x 2*x 3^2 + 6*x 2*x 3*x 4 + 3*x 2*x 4^2 - 24*x 3^3 + 3*x 3^2*x 4 + 3*x 3*x 4^2 - 24*x 4^3) + z^4*(15*x 0^2*x 2 - 15*x 0^2*x 3 + 15*x 0^2*x 4 + 3*x 0*x 1^2 + 6*x 0*x 1*x 2 + 6*x 0*x 1*x 4 + 9*x 0*x 2^2 + 12*x 0*x 2*x 4 - 6*x 0*x 3^2 + 6*x 0*x 4^2) + z^3*(-15*x 0^2*x 2 + 15*x 0^2*x 3 + 3*x 0*x 1^2 + 6*x 0*x 1*x 3 - 6*x 0*x 2^2 - 6*x 0*x 2*x 4 + 6*x 0*x 3^2 + 6*x 0*x 3*x 4) + z^2*(15*x 0^2*x 2 + 3*x 0*x 1^2 + 6*x 0*x 1*x 2 + 6*x 0*x 2^2 + 6*x 0*x 2*x 3 + 6*x 0*x 2*x 4) + z*(-15*x 0^2*x 2 - 15*x 0^2*x 3 - 15*x 0^2*x 4 + 3*x 0*x 1^2 - 3*x 0*x 2^2 - 6*x 0*x 2*x 3 - 6*x 0*x 2*x 4 - 3*x 0*x 3^2 - 6*x 0*x 3*x 4 - 3*x 0*x 4^2 + 24*x 1^3 - 3*x 1^2*x 2 - 3*x 1^2*x 3 - 3*x 1^2*x 4 - 3*x 1*x 2^2 - 6*x 1*x 2*x 3 - 6*x 1*x 2*x 4 - 3*x 1*x 3^2 - 6*x 1*x 3*x 4 - 3*x 1*x 4^2 + 24*x 2^3 - 3*x 2^2*x 3 - 3*x 2^2*x 4 - 3*x 2*x 3^2 - 6*x 2*x 3*x 4 - 3*x 2*x 4^2 + 24*x 3^3 - 3*x 3^2*x 4 - 3*x 3*x 4^2 + 24*x 4^3))) * hz

/-- **The Bring constraints in resolvent coordinates.**  For a primitive fifth
root of unity `z` (a root of `Φ₅`), an invertible normalisation `s`, and `2, 3, 5`
invertible, the three power-sum constraints `p₁ = p₂ = p₃ = 0` hold exactly when
the resolvents `w = lagrangeResolventTransform 5 s z x` satisfy the linear
projection `w₀ = 0`, the quadric `w₁w₄ + w₂w₃ = 0` and the cubic
`w₁²w₃ + w₄²w₂ + w₂²w₁ + w₃²w₄ = 0`. -/
theorem bring_constraints_resolvent (z s : R) (hz : 1 + z + z ^ 2 + z ^ 3 + z ^ 4 = 0)
    (hs : IsUnit s) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (h5 : IsUnit (5 : R))
    (x : Fin 5 → R) :
    let w := lagrangeResolventTransform 5 s z x
    (∑ j, x j = 0 ∧ ∑ j, x j ^ 2 = 0 ∧ ∑ j, x j ^ 3 = 0) ↔
      (w 0 = 0 ∧ w 1 * w 4 + w 2 * w 3 = 0 ∧
        w 1 ^ 2 * w 3 + w 4 ^ 2 * w 2 + w 2 ^ 2 * w 1 + w 3 ^ 2 * w 4 = 0) := by
  intro w
  set W := lagrangeResolventTransform 5 1 z x with hW
  have hscale : ∀ k, w k = s * W k := by
    intro k; simp [w, W, lagrangeResolventTransform]
  obtain ⟨hp1, hp2, hp3⟩ := bring_power_sums_resolvent z hz x
  have hQ : w 1 * w 4 + w 2 * w 3 = s ^ 2 * (W 1 * W 4 + W 2 * W 3) := by
    simp only [hscale]; ring
  have hC : w 1 ^ 2 * w 3 + w 4 ^ 2 * w 2 + w 2 ^ 2 * w 1 + w 3 ^ 2 * w 4
      = s ^ 3 * (W 1 ^ 2 * W 3 + W 2 ^ 2 * W 1 + W 4 ^ 2 * W 2 + W 3 ^ 2 * W 4) := by
    simp only [hscale]; ring
  rw [hscale 0, hQ, hC, hs.mul_right_eq_zero, (hs.pow 2).mul_right_eq_zero,
    (hs.pow 3).mul_right_eq_zero]
  constructor
  · rintro ⟨e1, e2, e3⟩
    have hW0 : W 0 = 0 := hp1.trans e1
    refine ⟨hW0, ?_, ?_⟩
    · rw [← h2.mul_right_eq_zero]
      linear_combination -hp2 + 5 * e2 - W 0 * hW0
    · rw [← h3.mul_right_eq_zero]
      linear_combination -hp3 + 25 * e3
        - (W 0 ^ 2 + 6 * (W 1 * W 4 + W 2 * W 3)) * hW0
  · rintro ⟨e1, e2, e3⟩
    refine ⟨hp1.symm.trans e1, ?_, ?_⟩
    · rw [← h5.mul_right_eq_zero]
      linear_combination hp2 + W 0 * e1 + 2 * e2
    · have h25 : IsUnit (25 : R) := by
        have : (25 : R) = 5 * 5 := by norm_num
        rw [this]; exact h5.mul h5
      rw [← h25.mul_right_eq_zero]
      linear_combination hp3 + (W 0 ^ 2 + 6 * (W 1 * W 4 + W 2 * W 3)) * e1 + 3 * e3

/-- **`prop:lagrange-resolvent-transform`, both parts.**  (1) For every `n > 0`,
normalisation `s` and `n`-th root of unity `ζ`, the cyclic shift acts on the
resolvent `w_k` by the phase `ζ^((n − k) mod n) = ζ^(−k)`.  (2) For `n = 5` the
three Bring power-sum constraints become `w₀ = 0`, the quadric and the cubic
(`bring_constraints_resolvent`). -/
theorem lagrange_resolvent_transform_bring :
    (∀ (n : ℕ) (hn : 0 < n) (s ζ : R), ζ ^ n = 1 → ∀ (x : Fin n → R) (k : Fin n),
      lagrangeResolventTransform n s ζ (cyclicShift n hn x) k
        = ζ ^ ((n - k.val) % n) * lagrangeResolventTransform n s ζ x k) ∧
    (∀ (z s : R), 1 + z + z ^ 2 + z ^ 3 + z ^ 4 = 0 → IsUnit s → IsUnit (2 : R) →
      IsUnit (3 : R) → IsUnit (5 : R) → ∀ x : Fin 5 → R,
      let w := lagrangeResolventTransform 5 s z x
      ((∑ j, x j = 0 ∧ ∑ j, x j ^ 2 = 0 ∧ ∑ j, x j ^ 3 = 0) ↔
        (w 0 = 0 ∧ w 1 * w 4 + w 2 * w 3 = 0 ∧
          w 1 ^ 2 * w 3 + w 4 ^ 2 * w 2 + w 2 ^ 2 * w 1 + w 3 ^ 2 * w 4 = 0))) :=
  ⟨fun n hn s ζ hζ x k => lagrange_resolvent_transform n hn s ζ hζ x k,
   fun z s hz hs h2 h3 h5 x => bring_constraints_resolvent z s hz hs h2 h3 h5 x⟩

end BringRing

end QOU.BringsSurface
