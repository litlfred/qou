import Mathlib.Tactic
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Algebra.Quaternion
import QOU.Arithmetic.BraidPrimeTests
import HeckeTemperleyLieb.BraidGroup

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

## Integer braid matrices and two Stern–Brocot braids
(prop:braid-prime-matrix-specialisation-and-b3-nonconjugacy)

Ring-first, with no coordinate matrices: the algebra of `2 × 2` matrices over a commutative
ring `R` is presented as the quaternion algebra `M2 R := ℍ[R, 0, 1, 1]` (`i² = i`, `j² = 1`,
`ij + ji = j`); `a + b i + c j + d k` is the matrix `[[a + b, c + d], [c, a]]`, with trace
`tr = 2a + b` and determinant `nrd = (a + b) a − c (c + d)`.

* `cayley_hamilton`: `x² = tr(x) x − nrd(x)` in `M2 R`.
* `reduce_pow_eq_one`: an integer `x` with `tr x = 7`, `nrd x = 8` has
  `x^(N-1) = 1` in `M2 (ℤ/N)` for `N = 5461, 8321`.
* `burauQ : B₃ →* (M2 ℤ)ˣ`, `σ₀ ↦ 1 + k`, `σ₁ ↦ 1 − j + k` (the integer Burau
  representation at `t = −1`); `tr_conj`: the trace is a conjugacy invariant.
* `braid_matrix_specialisation_and_nonconjugacy`: the Stern–Brocot braids of `37/10` and
  `41/24` have length `9`, Burau traces `40` and `36`, writhes `1` and `3`, and are not
  conjugate in `B₃`.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.

NOT proved here: that the braid tests are Frobenius tests for every `N`, the
Baillie–Wagstaff family membership, and the two-bridge-link volume reading
(`rem:braid-prime-tests-interpretation`).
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

/-! ## Integer braid matrices, ring-first -/

open Quaternion QOU.MathlibExt.Braid

/-- `ℍ[R, 0, 1, 1]`: the quaternion presentation of the `2 × 2` matrix algebra over `R`
(`i² = i`, `j² = 1`, `ij + ji = j`). The element `a + b i + c j + d k` is the matrix
`[[a + b, c + d], [c, a]]` (`i = E₁₁`, `j = E₁₂ + E₂₁`, `k = ij = E₁₂`). -/
abbrev M2 (R : Type*) [CommRing R] := ℍ[R, 0, 1, 1]

/-- The trace of `a + b i + c j + d k`, namely `2a + b`. -/
def tr {R : Type*} [CommRing R] (x : M2 R) : R := 2 * x.re + x.imI

/-- The determinant (reduced norm) of `a + b i + c j + d k`, namely `(a + b) a − c (c + d)`. -/
def nrd {R : Type*} [CommRing R] (x : M2 R) : R :=
  (x.re + x.imI) * x.re - x.imJ * (x.imJ + x.imK)

/-- The trace is cyclic. -/
theorem tr_mul_comm {R : Type*} [CommRing R] (x y : M2 R) : tr (x * y) = tr (y * x) := by
  simp [tr]; ring

/-- **Cayley–Hamilton** in `M2 R`: `x² = tr(x) x − nrd(x)`. -/
theorem cayley_hamilton {R : Type*} [CommRing R] (x : M2 R) :
    x * x = tr x • x - ((nrd x : R) : M2 R) := by
  ext <;> simp [tr, nrd] <;> ring

/-- The trace is invariant under conjugation by a unit. -/
theorem tr_conj {R : Type*} [CommRing R] (u : (M2 R)ˣ) (x : M2 R) :
    tr ((u : M2 R) * x * ((u⁻¹ : (M2 R)ˣ) : M2 R)) = tr x := by
  rw [tr_mul_comm, ← mul_assoc, Units.inv_mul, one_mul]

/-- Reduction of an integer element modulo `N`. -/
def reduce (N : ℕ) (x : M2 ℤ) : M2 (ZMod N) :=
  ⟨(x.re : ZMod N), (x.imI : ZMod N), (x.imJ : ZMod N), (x.imK : ZMod N)⟩

theorem tr_reduce (N : ℕ) (x : M2 ℤ) : tr (reduce N x) = ((tr x : ℤ) : ZMod N) := by
  simp [tr, reduce]

theorem nrd_reduce (N : ℕ) (x : M2 ℤ) : nrd (reduce N x) = ((nrd x : ℤ) : ZMod N) := by
  simp [nrd, reduce]

/-- **Cayley–Hamilton specialisation.** If `x^(N-1) = 1` in `(ℤ/N)[x]/(x² − 7x + 8)`, then
every integer `x ∈ M2 ℤ` of trace `7` and determinant `8` satisfies `x^(N-1) ≡ 1 (mod N)`. -/
theorem reduce_pow_eq_one {N : ℕ} [NeZero N] (hN : xPow N (N - 1) = (1, 0)) (x : M2 ℤ)
    (htr : tr x = 7) (hdet : nrd x = 8) : reduce N x ^ (N - 1) = 1 := by
  apply pow_eq_one_of_xPow hN
  rw [cayley_hamilton, tr_reduce, nrd_reduce, htr, hdet]
  ext <;> simp <;> rfl

/-! ## The Stern–Brocot braids in `B₃` -/

/-- `σ₀ ↦ 1 + k`, the matrix `[[1, 1], [0, 1]]`. -/
def gen0 : (M2 ℤ)ˣ := ⟨⟨1, 0, 0, 1⟩, ⟨1, 0, 0, -1⟩, by ext <;> simp, by ext <;> simp⟩

/-- `σ₁ ↦ 1 − j + k`, the matrix `[[1, 0], [−1, 1]]`. -/
def gen1 : (M2 ℤ)ˣ := ⟨⟨1, 0, -1, 1⟩, ⟨1, 0, 1, -1⟩, by ext <;> simp, by ext <;> simp⟩

/-- Images of the Artin generators. -/
def burauGenQ : Fin 2 → (M2 ℤ)ˣ
  | 0 => gen0
  | 1 => gen1

theorem burauGenQ_relators :
    ∀ r ∈ braidRelators 2, (FreeGroup.lift burauGenQ) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · exfalso; have := i.isLt; have := j.isLt; omega
  · have hi : i = 0 := by ext; have := i.isLt; simp at h ⊢; omega
    subst hi
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
    ext <;> simp [burauGenQ, gen0, gen1]

/-- The integer Burau representation `B₃ → (M2 ℤ)ˣ` at `t = −1`. -/
def burauQ : BraidGroup 2 →* (M2 ℤ)ˣ := PresentedGroup.toGroup burauGenQ_relators

theorem burauQ_σ (i : Fin 2) : burauQ (σ i) = burauGenQ i := PresentedGroup.toGroup.of _

/-- The braid `σ₀³σ₁⁻¹σ₀²σ₁⁻³` of `37/10 = [3; 1, 2, 3]`. -/
def braid3710 : BraidGroup 2 := σ 0 ^ 3 * (σ 1)⁻¹ * σ 0 ^ 2 * (σ 1)⁻¹ ^ 3

/-- The braid `σ₀σ₁⁻¹σ₀²σ₁⁻²σ₀³` of `41/24 = [1; 1, 2, 2, 3]`. -/
def braid4124 : BraidGroup 2 := σ 0 * (σ 1)⁻¹ * σ 0 ^ 2 * (σ 1)⁻¹ ^ 2 * σ 0 ^ 3

/-- The image of `braid3710` is `3 + 34 i + 10 j + k`, the matrix `[[37, 11], [10, 3]]`. -/
theorem burauQ_braid3710 : ((burauQ braid3710 : (M2 ℤ)ˣ) : M2 ℤ) = ⟨3, 34, 10, 1⟩ := by
  simp only [braid3710, map_mul, map_inv, map_pow, burauQ_σ]
  ext <;> simp [burauGenQ, gen0, gen1, pow_succ]

/-- The image of `braid4124` is `24 − 12 i + 7 j + 34 k`, the matrix `[[12, 41], [7, 24]]`. -/
theorem burauQ_braid4124 : ((burauQ braid4124 : (M2 ℤ)ˣ) : M2 ℤ) = ⟨24, -12, 7, 34⟩ := by
  simp only [braid4124, map_mul, map_inv, map_pow, burauQ_σ]
  ext <;> simp [burauGenQ, gen0, gen1, pow_succ]

/-- The Burau trace is a conjugacy invariant of `B₃`. -/
theorem tr_burauQ_of_isConj {a b : BraidGroup 2} (h : IsConj a b) :
    tr (burauQ a : M2 ℤ) = tr (burauQ b : M2 ℤ) := by
  obtain ⟨c, rfl⟩ := isConj_iff.mp h
  simp only [map_mul, map_inv, Units.val_mul]
  exact (tr_conj (burauQ c) _).symm

/-- **Integer braid matrices and two non-conjugate braids of equal length.**
(1) Every integer `2 × 2` matrix (an element of `M2 ℤ`) of trace `7` and determinant `8`
satisfies `x^(N-1) ≡ 1 (mod N)` for `N = 5461` and `N = 8321`.
(2) The Stern–Brocot braids of `37/10` and `41/24` have the same length `9`, Burau traces
`40` and `36`, writhes `1` and `3`, and are not conjugate in `B₃`. -/
theorem braid_matrix_specialisation_and_nonconjugacy :
    (∀ x : M2 ℤ, tr x = 7 → nrd x = 8 →
      reduce 5461 x ^ 5460 = 1 ∧ reduce 8321 x ^ 8320 = 1) ∧
    ([3, 1, 2, 3].sum = 9 ∧ [1, 1, 2, 2, 3].sum = 9) ∧
    (tr (burauQ braid3710 : M2 ℤ) = 40 ∧ tr (burauQ braid4124 : M2 ℤ) = 36) ∧
    (exponentSum 2 braid3710 = Multiplicative.ofAdd 1 ∧
      exponentSum 2 braid4124 = Multiplicative.ofAdd 3) ∧
    ¬ IsConj braid3710 braid4124 := by
  have h1 : tr (burauQ braid3710 : M2 ℤ) = 40 := by rw [burauQ_braid3710]; rfl
  have h2 : tr (burauQ braid4124 : M2 ℤ) = 36 := by rw [burauQ_braid4124]; rfl
  refine ⟨fun x htr hdet => ⟨reduce_pow_eq_one frob_5461 x htr hdet,
    reduce_pow_eq_one frob_8321 x htr hdet⟩, ⟨rfl, rfl⟩, ⟨h1, h2⟩, ⟨?_, ?_⟩, ?_⟩
  · simp only [braid3710, map_mul, map_inv, map_pow, exponentSum_σ]; rfl
  · simp only [braid4124, map_mul, map_inv, map_pow, exponentSum_σ]; rfl
  · intro h
    have := tr_burauQ_of_isConj h
    rw [h1, h2] at this
    norm_num at this

end QOU.MassTheory.Backing.BraidPrimeFrobenius
