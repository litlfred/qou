/-
  Braid "prime tests" are Frobenius tests (prop:braid-prime-tests-are-frobenius-tests).

  Finite, exact facts, checked by the kernel:
  * `x^(N-1) = 1` in `(ℤ/N)[x]/(x² − 7x + 8)` for the composites
    `N = 5461 = 43·127` and `N = 8321 = 53·157`, which also pass the base-2
    Fermat test, so they are Frobenius pseudoprimes for `x² − 7x + 8`;
  * the Stern–Brocot braids of `37/10` and `41/24` have equal length but
    `SL₂(ℤ)` traces `40` and `36`.

  Core Lean only; no Mathlib, no `sorry`, no axioms beyond the kernel's.
-/


namespace QOU.Arithmetic.BraidPrimeTests

/-- Multiplication by `x` in `(ℤ/N)[x]/(x² − 7x + 8)` on the basis `{1, x}`:
`x · (a + b x) = −8 b + (a + 7 b) x`, since `x² = 7x − 8`. -/
def mulX (N : Nat) (v : Nat × Nat) : Nat × Nat :=
  ((N - v.2 % N) * 8 % N, (v.1 + 7 * v.2) % N)

/-- `x^e` in `(ℤ/N)[x]/(x² − 7x + 8)`, as its coordinates in the basis `{1, x}`. -/
def xPow (N : Nat) : Nat → Nat × Nat
  | 0 => (1, 0)
  | e + 1 => mulX N (xPow N e)

/-- Apply `mulX N` to `v` exactly `k` times. -/
def iterX (N : Nat) (v : Nat × Nat) : Nat → Nat × Nat
  | 0 => v
  | k + 1 => mulX N (iterX N v k)

theorem xPow_add (N e k : Nat) : xPow N (e + k) = iterX N (xPow N e) k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [← Nat.add_assoc, xPow, ih, iterX]

theorem frob_5461 : xPow 5461 5460 = (1, 0) := by
  have h : xPow 5461 2730 = (1, 0) := by decide +kernel
  rw [show 5460 = 2730 + 2730 from rfl, xPow_add, h]; decide +kernel

theorem frob_8321 : xPow 8321 8320 = (1, 0) := by
  have h : xPow 8321 4160 = (1, 0) := by decide +kernel
  rw [show 8320 = 4160 + 4160 from rfl, xPow_add, h]; decide +kernel
/-- `b^e mod N`, reducing after every multiplication. -/
def powMod (b N : Nat) : Nat → Nat
  | 0 => 1 % N
  | e + 1 => powMod b N e * b % N

theorem powMod_eq (b N e : Nat) : powMod b N e = b ^ e % N := by
  induction e with
  | zero => rfl
  | succ e ih => rw [powMod, ih, Nat.pow_succ, Nat.mod_mul_mod]

theorem fermat_5461 : 2 ^ 5460 % 5461 = 1 := by
  rw [← powMod_eq]; decide +kernel
theorem fermat_8321 : 2 ^ 8320 % 8321 = 1 := by
  rw [← powMod_eq]; decide +kernel
theorem composite_5461 : 5461 = 43 * 127 := by decide +kernel
theorem composite_8321 : 8321 = 53 * 157 := by decide +kernel

/-- `17` is a square modulo each prime factor, so the Jacobi symbol `(17/N)` is `+1`
for `N = 5461` and `N = 8321`, and the Frobenius condition is `x^(N-1) = 1`. -/
theorem seventeen_square_mod_factors :
    19 * 19 % 43 = 17 ∧ 12 * 12 % 127 = 17 ∧ 21 * 21 % 53 = 17 ∧ 71 * 71 % 157 = 17 := by
  decide +kernel

/-- A `2 × 2` integer matrix `((a, b), (c, d))`, stored as `(a, b, c, d)`. -/
abbrev M2 := Int × Int × Int × Int

def mul2 (A B : M2) : M2 :=
  (A.1 * B.1 + A.2.1 * B.2.2.1, A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1, A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)

def trace2 (A : M2) : Int := A.1 + A.2.2.2

/-- `R = ((1,1),(0,1))` and `L = ((1,0),(1,1))`: the images of `σ₁` and `σ₂⁻¹`
under `B₃ → SL₂(ℤ)`. -/
def matR : M2 := (1, 1, 0, 1)
def matL : M2 := (1, 0, 1, 1)

/-- The Stern–Brocot word `R^{a₁} L^{a₂} R^{a₃} ⋯` of a continued fraction. -/
def sbWord : List Nat → Bool → M2
  | [], _ => (1, 0, 0, 1)
  | a :: as, useR => mul2 (powM (if useR then matR else matL) a) (sbWord as (!useR))
where
  powM (X : M2) : Nat → M2
    | 0 => (1, 0, 0, 1)
    | n + 1 => mul2 X (powM X n)

/-- `37/10 = [3;1,2,3]` and `41/24 = [1;1,2,2,3]` have words of the same length `9`,
whose matrices carry the fractions in their first row and column. -/
theorem sbWord_values :
    sbWord [3, 1, 2, 3] true = (37, 11, 10, 3) ∧
    sbWord [1, 1, 2, 2, 3] true = (12, 41, 7, 24) := by decide +kernel

/-- Their traces differ, `40 ≠ 36`, so the two braids are not conjugate in `B₃`. -/
theorem sbWord_traces :
    trace2 (sbWord [3, 1, 2, 3] true) = 40 ∧
    trace2 (sbWord [1, 1, 2, 2, 3] true) = 36 := by decide +kernel

end QOU.Arithmetic.BraidPrimeTests
