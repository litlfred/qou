import Mathlib.Algebra.Algebra.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Gauge self-couplings as Lie brackets of gauge words (Reading B, scope a)

Beans `qou-cr2v` (W W γ, W W Z), `qou-v1me` (electroweak quartics), `qou-5e3y` (g g g, g g g g).
Preregistration: `computations/probes/gauge_self_coupling/PREREGISTRATION.md`.

**Reading B** (a Reading, not a theorem about particles): a gauge-boson word `X` acts on other
words by its bracket `[X, -]`, and the triple vertex of words `X, Y, Z` is `τ (X * [Y, Z])` for a
cyclic trace `τ`. The particle–word assignments (`W = σ⁴`, `Z = σ⁶`, gluon pair `σ²`, photon
`1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`) are the corpus ansatz, not proved here.

What is proved here, all over a generic commutative ring `R` (§7c) except the last section:

* `pow_succ_eq`: from the Hecke relation `s * s = h • s + 1`,
  `s ^ (n+1) = coeffF h (n+1) • s + coeffF h n`. So every single-pair word is affine in one letter.
* `bracket_pow`: `[s ^ (m+1), t ^ (n+1)] = (coeffF h (m+1) * coeffF h (n+1)) • [s, t]`.
  Every bracket of single-pair gauge words (W, Z, gluon pair, on adjacent pairs) is a scalar
  multiple of the one generator bracket `[σ₀, σ₁] = σ₀σ₁ − σ₁σ₀`.
* `trace_mul_comm_vanish`: for any cyclic trace, `τ (z * [x, y]) = 0` when `z` commutes with `x`.
  Hence (`wwz_vanish`) the triple `τ (σ₀⁶ * [σ₀⁴, y]) = 0` for every `y`: the knot word `Z = σ₀⁶`
  placed on a pair already used by a `W` gives no W W Z vertex under Reading B, for every cyclic
  trace. This is a scope-(b) exclusion inside Reading B, by cyclicity; it says nothing about a Z
  vertex object that is not a single-pair word.
* Last section, the two-dimensional (reflection) representation of `H₃(q)` over a field:
  `burau_triple`: `tr (V * [σ₀, σ₁]) = −(q² + 1 + q⁻²)`, with `V = σ₀ σ₁⁻¹`. Nonzero whenever
  `q⁴ + q² + 1 ≠ 0`, so the W W γ triple is nonzero under Reading B (coefficient `φ₀₁` of the
  neutral photon times `coeffF h 4 ^ 2`).

No measured value enters. Nothing here is wired.
-/

namespace QOU.StandardModel.GaugeSelfCouplingBracket

section Generic

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Coefficients of `s ^ k` in the basis `s, 1` under `s * s = h • s + 1`
(`coeffF h k = (q^k − (−q⁻¹)^k)/(q + q⁻¹)` when `h = q − q⁻¹`). -/
def coeffF (h : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | (n + 2) => h * coeffF h (n + 1) + coeffF h n

/-- Every power of a Hecke letter is affine in the letter. -/
theorem pow_succ_eq (h : R) (s : A) (hs : s * s = h • s + 1) :
    ∀ n : ℕ, s ^ (n + 1) = coeffF h (n + 1) • s + algebraMap R A (coeffF h n)
  | 0 => by simp [coeffF]
  | (n + 1) => by
    rw [pow_succ', pow_succ_eq h s hs n]
    simp only [Algebra.algebraMap_eq_smul_one, mul_add, mul_smul_comm, mul_one, hs]
    simp only [coeffF]
    module

/-- The bracket of two affine elements is a scalar multiple of the bracket of their letters. -/
theorem comm_affine (s t : A) (a b c d : R) :
    (a • s + algebraMap R A b) * (c • t + algebraMap R A d)
      - (c • t + algebraMap R A d) * (a • s + algebraMap R A b) = (a * c) • (s * t - t * s) := by
  simp only [Algebra.algebraMap_eq_smul_one, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one]
  module

/-- **Brackets of single-pair words.** `[s^(m+1), t^(n+1)] = f_{m+1} f_{n+1} • [s, t]`. -/
theorem bracket_pow (h : R) (s t : A) (hs : s * s = h • s + 1) (ht : t * t = h • t + 1)
    (m n : ℕ) :
    s ^ (m + 1) * t ^ (n + 1) - t ^ (n + 1) * s ^ (m + 1)
      = (coeffF h (m + 1) * coeffF h (n + 1)) • (s * t - t * s) := by
  rw [pow_succ_eq h s hs m, pow_succ_eq h t ht n]
  exact comm_affine s t _ _ _ _

/-- For any cyclic trace, the triple `τ (z * [x, y])` vanishes when `z` commutes with `x`. -/
theorem trace_mul_comm_vanish (τ : A →ₗ[R] R) (hτ : ∀ x y : A, τ (x * y) = τ (y * x))
    (z x y : A) (hzx : Commute z x) : τ (z * (x * y - y * x)) = 0 := by
  have key : τ (z * x * y) = τ (z * y * x) := by
    rw [hzx.eq, mul_assoc, hτ]
  rw [mul_sub, map_sub, ← mul_assoc, ← mul_assoc, key, sub_self]

/-- **W W Z vanishes for the single-pair Z word.** `τ (σ₀⁶ * [σ₀⁴, y]) = 0` for every `y` and every
cyclic trace. -/
theorem wwz_vanish (τ : A →ₗ[R] R) (hτ : ∀ x y : A, τ (x * y) = τ (y * x)) (s y : A) :
    τ (s ^ 6 * (s ^ 4 * y - y * s ^ 4)) = 0 :=
  trace_mul_comm_vanish τ hτ _ _ _ ((Commute.refl s).pow_pow 6 4)

end Generic

section Reflection

variable {K : Type*} [Field K]

open Matrix

/-- `σ₀` in the two-dimensional reflection (reduced Burau) representation of `H₃(q)`. -/
def sig0 (q : K) : Matrix (Fin 2) (Fin 2) K := !![-q⁻¹, q; 0, q]

/-- `σ₁` in the two-dimensional reflection (reduced Burau) representation of `H₃(q)`. -/
def sig1 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; q⁻¹, -q⁻¹]

theorem sig0_quadratic (q : K) (hq : q ≠ 0) :
    sig0 q * sig0 q = (q - q⁻¹) • sig0 q + 1 := by
  rw [Matrix.one_fin_two]
  simp only [sig0, Matrix.mul_fin_two, Matrix.smul_of, Matrix.smul_cons, Matrix.smul_empty,
    smul_eq_mul, Matrix.of_add_of, Matrix.cons_add_cons, Matrix.empty_add_empty]
  congr 1
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> field_simp <;> ring

theorem sig1_quadratic (q : K) (hq : q ≠ 0) :
    sig1 q * sig1 q = (q - q⁻¹) • sig1 q + 1 := by
  rw [Matrix.one_fin_two]
  simp only [sig1, Matrix.mul_fin_two, Matrix.smul_of, Matrix.smul_cons, Matrix.smul_empty,
    smul_eq_mul, Matrix.of_add_of, Matrix.cons_add_cons, Matrix.empty_add_empty]
  congr 1
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> field_simp <;> ring

theorem sig_braid (q : K) (hq : q ≠ 0) :
    sig0 q * sig1 q * sig0 q = sig1 q * sig0 q * sig1 q := by
  simp only [sig0, sig1, Matrix.mul_fin_two]
  congr 1
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> field_simp <;> first | ring1 | simp

/-- The chiral vertex `V = σ₀ σ₁⁻¹ = σ₀ (σ₁ − h)`. -/
def chiralV (q : K) : Matrix (Fin 2) (Fin 2) K := sig0 q * (sig1 q - (q - q⁻¹) • 1)

theorem sig1_mul_inv (q : K) (hq : q ≠ 0) : sig1 q * (sig1 q - (q - q⁻¹) • 1) = 1 := by
  rw [mul_sub, sig1_quadratic q hq, mul_smul_comm, mul_one]
  exact add_sub_cancel_left _ _

/-- **Generator triple.** `tr (V * [σ₀, σ₁]) = −(q² + 1 + q⁻²)`. -/
theorem burau_triple (q : K) (hq : q ≠ 0) :
    trace (chiralV q * (sig0 q * sig1 q - sig1 q * sig0 q)) = -(q ^ 2 + 1 + q⁻¹ ^ 2) := by
  rw [chiralV, Matrix.one_fin_two]
  simp only [sig0, sig1, Matrix.mul_fin_two, Matrix.smul_of, Matrix.smul_cons, Matrix.smul_empty,
    smul_eq_mul, Matrix.of_sub_of, Matrix.cons_sub_cons, Matrix.empty_sub_empty,
    Matrix.trace_fin_two_of]
  field_simp
  ring

/-- **W W γ under Reading B.** With `W₀₁ = σ₀⁴`, `W₁₂ = σ₁⁴`:
`tr (V * [σ₀⁴, σ₁⁴]) = − f₄² (q² + 1 + q⁻²)`, `f₄ = coeffF h 4`. -/
theorem wwgamma_triple (q : K) (hq : q ≠ 0) :
    trace (chiralV q * (sig0 q ^ 4 * sig1 q ^ 4 - sig1 q ^ 4 * sig0 q ^ 4))
      = -(coeffF (q - q⁻¹) 4 * coeffF (q - q⁻¹) 4) * (q ^ 2 + 1 + q⁻¹ ^ 2) := by
  rw [bracket_pow (q - q⁻¹) (sig0 q) (sig1 q) (sig0_quadratic q hq) (sig1_quadratic q hq) 3 3,
    mul_smul_comm, trace_smul, burau_triple q hq, smul_eq_mul]
  ring

/-- The generator triple is nonzero away from the primitive 3rd and 6th roots of unity. -/
theorem burau_triple_ne_zero (q : K) (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    trace (chiralV q * (sig0 q * sig1 q - sig1 q * sig0 q)) ≠ 0 := by
  rw [burau_triple q hq]
  intro h0
  apply h3
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  have : q ^ 2 * (q ^ 2 + 1 + q⁻¹ ^ 2) = q ^ 4 + q ^ 2 + 1 := by field_simp
  rw [← this, neg_eq_zero.mp h0, mul_zero]

end Reflection

end QOU.StandardModel.GaugeSelfCouplingBracket
