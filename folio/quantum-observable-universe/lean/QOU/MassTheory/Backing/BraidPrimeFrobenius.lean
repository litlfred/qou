import Mathlib.Tactic
import Mathlib.Tactic.NormNum.LegendreSymbol
import QOU.Arithmetic.BraidPrimeTests

/-!
# Braid prime tests are Frobenius tests (prop:braid-prime-tests-are-frobenius-tests)

This module bundles the assertions of the proposition into one theorem,
`braid_prime_tests_are_frobenius_tests`. Ring-first: no coordinate matrices.

* **Frobenius pseudoprimes.** For `N = 5461 = 43 · 127` and `N = 8321 = 53 · 157`:
  `N` is prime to `2 · 17`, the Jacobi symbol `(17/N)` is `+1` (Mathlib `jacobiSym`,
  evaluated by `norm_num`), `x^(N-1) = 1` in `(ℤ/N)[x]/(x² − 7x + 8)` (the kernel
  computations `frob_5461`, `frob_8321` of `QOU.Arithmetic.BraidPrimeTests`), and
  `2^(N-1) ≡ 1 (mod N)`.
* **Transfer to any root of `x² − 7x + 8`.** In every `ℤ/N`-algebra, an element `A`
  with `A² = 7A − 8` satisfies `A^(N-1) = 1` (`pow_eq_one_of_xPow`): by induction
  `A^e = u_e + v_e A`, where `(u_e, v_e)` are the coordinates of `x^e` computed by `xPow`.
  An integer matrix with characteristic polynomial `x² − 7x + 8`, reduced mod `N`, is
  such an element by Cayley–Hamilton; that specialisation is not stated here.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.

NOT proved here: the Cayley–Hamilton specialisation to `2 × 2` integer matrices and the
non-conjugacy in `B₃` of the two Stern–Brocot braids (their images under the integer
Burau representation have traces `40` and `36`); see
`rem:braid-prime-tests-interpretation` and bean qou-rpjz.
-/

namespace QOU.MassTheory.Backing.BraidPrimeFrobenius

open QOU.Arithmetic.BraidPrimeTests

/-- If `A² = 7A − 8` in a `ℤ/N`-algebra, then `A^e = u_e + v_e A`, where `(u_e, v_e)` are the
coordinates of `x^e` in `(ℤ/N)[x]/(x² − 7x + 8)` on the basis `{1, x}`, as computed by
`xPow`. -/
theorem pow_eq_xPow {N : ℕ} [NeZero N] {S : Type*} [Ring S] [Algebra (ZMod N) S] (A : S)
    (hA : A * A = (7 : ZMod N) • A - (8 : ZMod N) • (1 : S)) (e : ℕ) :
    A ^ e = ((xPow N e).1 : ZMod N) • (1 : S) + ((xPow N e).2 : ZMod N) • A := by
  induction e with
  | zero => simp [xPow]
  | succ e ih =>
    have hle : (xPow N e).2 % N ≤ N := (Nat.mod_lt _ (Nat.pos_of_ne_zero (NeZero.ne N))).le
    rw [pow_succ, ih, xPow, mulX]
    simp only [ZMod.natCast_mod, Nat.cast_mul, Nat.cast_sub hle, ZMod.natCast_self,
      Nat.cast_add, Nat.cast_ofNat, add_mul, smul_mul_assoc, one_mul, hA]
    module

/-- **Transfer step.** If `x^(N-1) = 1` in `(ℤ/N)[x]/(x² − 7x + 8)`, then every root `A` of
`x² − 7x + 8` in a `ℤ/N`-algebra satisfies `A^(N-1) = 1`. -/
theorem pow_eq_one_of_xPow {N : ℕ} [NeZero N] (hN : xPow N (N - 1) = (1, 0))
    {S : Type*} [Ring S] [Algebra (ZMod N) S] (A : S)
    (hA : A * A = (7 : ZMod N) • A - (8 : ZMod N) • (1 : S)) :
    A ^ (N - 1) = 1 := by
  rw [pow_eq_xPow A hA, hN]
  simp

/-! ## The bundled proposition -/

universe v in
/-- **Braid prime tests are Frobenius tests, with explicit pseudoprimes.**
`5461 = 43 · 127` and `8321 = 53 · 157` are prime to `2 · 17`, have Jacobi symbol
`(17/N) = +1`, satisfy `x^(N-1) = 1` in `(ℤ/N)[x]/(x² − 7x + 8)` and `2^(N-1) ≡ 1 (mod N)`;
every root of `x² − 7x + 8` in a `ℤ/N`-algebra satisfies `A^(N-1) = 1`; and the continued
fractions `[3; 1, 2, 3]` and `[1; 1, 2, 2, 3]` have the same digit sum `9`. -/
theorem braid_prime_tests_are_frobenius_tests :
    (5461 = 43 * 127 ∧ 8321 = 53 * 157) ∧
    (Nat.Coprime 5461 (2 * 17) ∧ Nat.Coprime 8321 (2 * 17)) ∧
    (jacobiSym 17 5461 = 1 ∧ jacobiSym 17 8321 = 1) ∧
    (xPow 5461 5460 = (1, 0) ∧ xPow 8321 8320 = (1, 0)) ∧
    (2 ^ 5460 % 5461 = 1 ∧ 2 ^ 8320 % 8321 = 1) ∧
    (∀ (S : Type v) [Ring S] [Algebra (ZMod 5461) S] (A : S),
      A * A = (7 : ZMod 5461) • A - (8 : ZMod 5461) • (1 : S) → A ^ 5460 = 1) ∧
    (∀ (S : Type v) [Ring S] [Algebra (ZMod 8321) S] (A : S),
      A * A = (7 : ZMod 8321) • A - (8 : ZMod 8321) • (1 : S) → A ^ 8320 = 1) ∧
    ([3, 1, 2, 3].sum = 9 ∧ [1, 1, 2, 2, 3].sum = 9) := by
  refine ⟨⟨composite_5461, composite_8321⟩, ⟨by norm_num, by norm_num⟩,
    ⟨by norm_num, by norm_num⟩, ⟨frob_5461, frob_8321⟩, ⟨by decide +kernel, by decide +kernel⟩,
    fun S _ _ A hA => pow_eq_one_of_xPow frob_5461 A hA,
    fun S _ _ A hA => pow_eq_one_of_xPow frob_8321 A hA, ⟨rfl, rfl⟩⟩

end QOU.MassTheory.Backing.BraidPrimeFrobenius
