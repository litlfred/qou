import Mathlib.Tactic
import Mathlib.Tactic.NormNum.LegendreSymbol
import QOU.Arithmetic.BraidPrimeTests
import QOU.MassTheory.BorromeanWordForcing

/-!
# Braid prime tests are Frobenius tests (prop:braid-prime-tests-are-frobenius-tests)

This module bundles every assertion of the proposition into one theorem,
`braid_prime_tests_are_frobenius_tests`.

* **Frobenius pseudoprimes.** For `N = 5461 = 43 · 127` and `N = 8321 = 53 · 157`:
  `N` is prime to `2 · 17`, the Jacobi symbol `(17/N)` is `+1` (Mathlib `jacobiSym`,
  evaluated by `norm_num`), `x^(N-1) = 1` in `(ℤ/N)[x]/(x² − 7x + 8)` (the kernel
  computations `frob_5461`, `frob_8321` of `QOU.Arithmetic.BraidPrimeTests`), and
  `2^(N-1) ≡ 1 (mod N)`.
* **Cayley–Hamilton step.** For every integer `2 × 2` matrix `M` with trace `7` and
  determinant `8` (characteristic polynomial `x² − 7x + 8`), the reduction of `M`
  modulo `N` satisfies `M^(N-1) = 1` (`matrix_pow_eq_one_of_xPow`).
* **Non-conjugacy in `B₃`.** The Stern–Brocot braids
  `σ₀³σ₁⁻¹σ₀²σ₁⁻³` (of `37/10 = [3;1,2,3]`) and `σ₀σ₁⁻¹σ₀²σ₁⁻²σ₀³` (of
  `41/24 = [1;1,2,2,3]`), both of exponent length `9`, map under the integer Burau
  representation `burauNeg : B₃ → SL(2, ℤ)` to matrices of traces `40` and `36`;
  since the trace is a conjugacy invariant, the braids are not conjugate in `B₃`.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.

NOT proved: that the braid tests are Frobenius tests for *every* `N` (the
interpretation paragraph), the Baillie–Wagstaff family membership, and the
two-bridge-link volume reading; those are prose, not part of the proposition.
-/

namespace QOU.MassTheory.Backing.BraidPrimeFrobenius

open QOU.Arithmetic.BraidPrimeTests QOU.MathlibExt.Braid
  QOU.Mass.BorromeanWordForcing Matrix

/-! ## Cayley–Hamilton reduction to the polynomial computation -/

/-- Cayley–Hamilton for a `2 × 2` matrix over a commutative ring. -/
theorem mul_self_fin_two {R : Type*} [CommRing R] (A : Matrix (Fin 2) (Fin 2) R) :
    A * A = A.trace • A - A.det • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two, Matrix.det_fin_two] <;>
    ring

/-- If `A² = 7A − 8` in `M₂(ℤ/N)`, then `A^e = u_e + v_e A`, where `(u_e, v_e)` are the
coordinates of `x^e` in `(ℤ/N)[x]/(x² − 7x + 8)` on the basis `{1, x}`, as computed by
`xPow`. -/
theorem matrix_pow_eq_xPow {N : ℕ} [NeZero N] (A : Matrix (Fin 2) (Fin 2) (ZMod N))
    (hA : A * A = (7 : ZMod N) • A - (8 : ZMod N) • (1 : Matrix (Fin 2) (Fin 2) (ZMod N)))
    (e : ℕ) :
    A ^ e = ((xPow N e).1 : ZMod N) • (1 : Matrix (Fin 2) (Fin 2) (ZMod N)) +
      ((xPow N e).2 : ZMod N) • A := by
  induction e with
  | zero => simp [xPow]
  | succ e ih =>
    have hle : (xPow N e).2 % N ≤ N := (Nat.mod_lt _ (Nat.pos_of_ne_zero (NeZero.ne N))).le
    rw [pow_succ, ih, xPow, mulX]
    simp only [ZMod.natCast_mod, Nat.cast_mul, Nat.cast_sub hle, ZMod.natCast_self,
      Nat.cast_add, Nat.cast_ofNat, add_mul, smul_mul_assoc, one_mul, hA]
    module

/-- **Cayley–Hamilton step.** If `x^(N-1) = 1` in `(ℤ/N)[x]/(x² − 7x + 8)`, then every
integer `2 × 2` matrix with trace `7` and determinant `8` satisfies `M^(N-1) ≡ I (mod N)`. -/
theorem matrix_pow_eq_one_of_xPow {N : ℕ} [NeZero N] (hN : xPow N (N - 1) = (1, 0))
    (M : Matrix (Fin 2) (Fin 2) ℤ) (htr : M.trace = 7) (hdet : M.det = 8) :
    (M.map (Int.cast : ℤ → ZMod N)) ^ (N - 1) = 1 := by
  set A := M.map (Int.cast : ℤ → ZMod N)
  have htrA : A.trace = 7 := by
    have h := congrArg (Int.cast : ℤ → ZMod N) htr
    simp only [Matrix.trace_fin_two, A, Matrix.map_apply] at h ⊢
    push_cast at h; exact h
  have hdetA : A.det = 8 := by
    have h := congrArg (Int.cast : ℤ → ZMod N) hdet
    simp only [Matrix.det_fin_two, A, Matrix.map_apply] at h ⊢
    push_cast at h; exact h
  have hA : A * A = (7 : ZMod N) • A - (8 : ZMod N) • (1 : Matrix (Fin 2) (Fin 2) (ZMod N)) := by
    rw [mul_self_fin_two, htrA, hdetA]
  rw [matrix_pow_eq_xPow A hA, hN]
  simp

/-! ## The Stern–Brocot braids in `B₃` -/

/-- The braid `σ₀³σ₁⁻¹σ₀²σ₁⁻³` of `37/10 = [3; 1, 2, 3]`. -/
def braid3710 : BraidGroup 2 := σ 0 ^ 3 * (σ 1)⁻¹ * σ 0 ^ 2 * (σ 1)⁻¹ ^ 3

/-- The braid `σ₀σ₁⁻¹σ₀²σ₁⁻²σ₀³` of `41/24 = [1; 1, 2, 2, 3]`. -/
def braid4124 : BraidGroup 2 := σ 0 * (σ 1)⁻¹ * σ 0 ^ 2 * (σ 1)⁻¹ ^ 2 * σ 0 ^ 3

theorem burauNeg_braid3710 :
    ((burauNeg braid3710 : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![37, 11; 10, 3] := by
  simp only [braid3710, map_mul, map_inv, map_pow, burauNeg_σ]
  ext k l
  fin_cases k <;> fin_cases l <;>
    simp [burauGen, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_inv,
      Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.adjugate_fin_two, pow_succ]

theorem burauNeg_braid4124 :
    ((burauNeg braid4124 : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![12, 41; 7, 24] := by
  simp only [braid4124, map_mul, map_inv, map_pow, burauNeg_σ]
  ext k l
  fin_cases k <;> fin_cases l <;>
    simp [burauGen, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_inv,
      Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.adjugate_fin_two, pow_succ]

/-- The trace of the `SL(2, ℤ)` image is a conjugacy invariant of `B₃`. -/
theorem trace_burauNeg_of_isConj {a b : BraidGroup 2} (h : IsConj a b) :
    ((burauNeg a : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ).trace =
      ((burauNeg b : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ).trace := by
  obtain ⟨c, rfl⟩ := isConj_iff.mp h
  simp only [map_mul, map_inv, Matrix.SpecialLinearGroup.coe_mul,
    Matrix.SpecialLinearGroup.coe_inv]
  have hc : (Matrix.adjugate ((burauNeg c : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
      Matrix (Fin 2) (Fin 2) ℤ)) * ((burauNeg c : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
      Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
    rw [Matrix.adjugate_mul, (burauNeg c).2, one_smul]
  rw [Matrix.trace_mul_cycle, hc, Matrix.one_mul]

/-! ## The bundled proposition -/

/-- **Braid prime tests are Frobenius tests, with explicit pseudoprimes.**
(1) `5461 = 43 · 127` and `8321 = 53 · 157` are odd, prime to `17`, have Jacobi symbol
`(17/N) = +1`, satisfy `x^(N-1) = 1` in `(ℤ/N)[x]/(x² − 7x + 8)` and `2^(N-1) ≡ 1 (mod N)`,
and every integer `2 × 2` matrix with trace `7` and determinant `8` has `M^(N-1) ≡ I (mod N)`.
(2) The Stern–Brocot braids of `37/10` and `41/24` have the same exponent length `9`, their
`SL(2, ℤ)` images have traces `40` and `36`, and they are not conjugate in `B₃`. -/
theorem braid_prime_tests_are_frobenius_tests :
    -- (1) Frobenius and Fermat pseudoprimes
    (5461 = 43 * 127 ∧ 8321 = 53 * 157) ∧
    (Nat.Coprime 5461 (2 * 17) ∧ Nat.Coprime 8321 (2 * 17)) ∧
    (jacobiSym 17 5461 = 1 ∧ jacobiSym 17 8321 = 1) ∧
    (xPow 5461 5460 = (1, 0) ∧ xPow 8321 8320 = (1, 0)) ∧
    (2 ^ 5460 % 5461 = 1 ∧ 2 ^ 8320 % 8321 = 1) ∧
    (∀ M : Matrix (Fin 2) (Fin 2) ℤ, M.trace = 7 → M.det = 8 →
      (M.map (Int.cast : ℤ → ZMod 5461)) ^ 5460 = 1 ∧
      (M.map (Int.cast : ℤ → ZMod 8321)) ^ 8320 = 1) ∧
    -- (2) equal length, different closure
    ([3, 1, 2, 3].sum = 9 ∧ [1, 1, 2, 2, 3].sum = 9) ∧
    ((burauNeg braid3710 : Matrix (Fin 2) (Fin 2) ℤ).trace = 40 ∧
      (burauNeg braid4124 : Matrix (Fin 2) (Fin 2) ℤ).trace = 36) ∧
    ¬ IsConj braid3710 braid4124 := by
  have htr1 : (burauNeg braid3710 : Matrix (Fin 2) (Fin 2) ℤ).trace = 40 := by
    rw [burauNeg_braid3710]; simp [Matrix.trace_fin_two]
  have htr2 : (burauNeg braid4124 : Matrix (Fin 2) (Fin 2) ℤ).trace = 36 := by
    rw [burauNeg_braid4124]; simp [Matrix.trace_fin_two]
  refine ⟨⟨composite_5461, composite_8321⟩, ⟨by norm_num, by norm_num⟩,
    ⟨by norm_num, by norm_num⟩, ⟨frob_5461, frob_8321⟩, ⟨by decide +kernel, by decide +kernel⟩,
    fun M htr hdet => ⟨matrix_pow_eq_one_of_xPow frob_5461 M htr hdet,
      matrix_pow_eq_one_of_xPow frob_8321 M htr hdet⟩,
    ⟨rfl, rfl⟩, ⟨htr1, htr2⟩, ?_⟩
  intro h
  have := trace_burauNeg_of_isConj h
  rw [htr1, htr2] at this
  norm_num at this

end QOU.MassTheory.Backing.BraidPrimeFrobenius
