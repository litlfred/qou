import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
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
* Section `Sandwich` (Addendum A, from the Yukawa/D thread): `Π_R(s) Π_L(s) = 0`, so every
  chirality sandwich `Π_L(s) X Π_R(s)` squares to zero (`sandwich_sq`) and satisfies
  `[s, Π_L X Π_R] = (q + q⁻¹) • Π_L X Π_R` (`sandwich_ad`): sandwiches are the charged root
  directions with respect to the Cartan `s`. Generic ring with a unit `q`.
* `wwgamma_reduces`: `τ (x * [s⁴, t⁴]) = f₄² · τ (x * [s, t])` for every linear `τ`. The nonzero
  value of the generator factor in the two-dimensional block is an exact computation in
  `computations/probes/gauge_self_coupling/`, not restated in Lean here (a concrete matrix
  representation over a field would be a new strangler crossing; a ring-first endomorphism version
  is future work).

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

omit [Algebra R A] in
/-- For any additive cyclic trace (a function `τ : A → R` with `τ (x − y) = τ x − τ y` and
`τ (x y) = τ (y x)`), the triple `τ (z * [x, y])` vanishes when `z` commutes with `x`. -/
theorem trace_mul_comm_vanish (τ : A → R) (hsub : ∀ x y : A, τ (x - y) = τ x - τ y)
    (hτ : ∀ x y : A, τ (x * y) = τ (y * x))
    (z x y : A) (hzx : Commute z x) : τ (z * (x * y - y * x)) = 0 := by
  have key : τ (z * x * y) = τ (z * y * x) := by
    rw [hzx.eq, mul_assoc, hτ]
  rw [mul_sub, hsub, ← mul_assoc, ← mul_assoc, key, sub_self]

omit [Algebra R A] in
/-- **W W Z vanishes for the single-pair Z word.** `τ (σ₀⁶ * [σ₀⁴, y]) = 0` for every `y` and every
cyclic trace. -/
theorem wwz_vanish (τ : A → R) (hsub : ∀ x y : A, τ (x - y) = τ x - τ y)
    (hτ : ∀ x y : A, τ (x * y) = τ (y * x)) (s y : A) :
    τ (s ^ 6 * (s ^ 4 * y - y * s ^ 4)) = 0 :=
  trace_mul_comm_vanish τ hsub hτ _ _ _ ((Commute.refl s).pow_pow 6 4)

end Generic

section Sandwich

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-! ### Chirality sandwiches are charged root vectors (Addendum A, P8)

`Π_L(s) = s + q⁻¹`, `Π_R(s) = q − s`. From the Hecke relation `Π_R Π_L = 0`, `s Π_L = q Π_L`,
`Π_R s = −q⁻¹ Π_R`, so every sandwich `Π_L X Π_R` squares to zero and is an eigenvector of
`ad s` with eigenvalue `q + q⁻¹`: a charged direction with respect to the Cartan `s`. -/

/-- Left chirality factor `s + q⁻¹`. -/
def piL (qi : R) (s : A) : A := s + qi • 1

/-- Right chirality factor `q − s`. -/
def piR (q : R) (s : A) : A := q • 1 - s

variable (q qi : R) (hqq : q * qi = 1) (s : A) (hs : s * s = (q - qi) • s + 1)
include hqq hs

theorem piR_mul_piL : piR q s * piL qi s = 0 := by
  have hu : (q * qi) • (1 : A) = 1 := by rw [hqq, one_smul]
  simp only [piR, piL, sub_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hs]
  calc _ = (q * qi) • (1 : A) - 1 := by module
    _ = 0 := by rw [hu, sub_self]

theorem s_mul_piL : s * piL qi s = q • piL qi s := by
  simp only [piL, mul_add, mul_smul_comm, mul_one, hs, smul_add, smul_smul, hqq]
  module

theorem piR_mul_s : piR q s * s = -qi • piR q s := by
  have hu : (q * qi) • (1 : A) = 1 := by rw [hqq, one_smul]
  simp only [piR, sub_mul, smul_mul_assoc, one_mul, hs, smul_sub, smul_smul]
  rw [← sub_eq_zero]
  calc _ = (q * qi) • (1 : A) - 1 := by module
    _ = 0 := by rw [hu, sub_self]

/-- **Sandwiches are nilpotent.** -/
theorem sandwich_sq (X : A) :
    (piL qi s * X * piR q s) * (piL qi s * X * piR q s) = 0 := by
  have := piR_mul_piL q qi hqq s hs
  calc (piL qi s * X * piR q s) * (piL qi s * X * piR q s)
      = piL qi s * X * (piR q s * piL qi s) * X * piR q s := by simp only [mul_assoc]
    _ = 0 := by rw [this]; simp

/-- **Sandwiches are `ad s`-eigenvectors with eigenvalue `q + q⁻¹`.** -/
theorem sandwich_ad (X : A) :
    s * (piL qi s * X * piR q s) - (piL qi s * X * piR q s) * s
      = (q + qi) • (piL qi s * X * piR q s) := by
  have hL := s_mul_piL q qi hqq s hs
  have hR := piR_mul_s q qi hqq s hs
  have e1 : s * (piL qi s * X * piR q s) = q • (piL qi s * X * piR q s) := by
    rw [← mul_assoc, ← mul_assoc, hL, smul_mul_assoc, smul_mul_assoc]
  have e2 : (piL qi s * X * piR q s) * s = -qi • (piL qi s * X * piR q s) := by
    rw [mul_assoc, hR, mul_smul_comm]
  rw [e1, e2]
  module

end Sandwich

section Triple

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **W W γ reduces to the generator triple.** For any `R`-linear `τ` (cyclic or not) and any `x`,
`τ (x * [s⁴, t⁴]) = f₄² · τ (x * [s, t])`. With `x = V = σ₀σ₁⁻¹` this is the W W γ vertex
(coefficient `φ₀₁`); its generator factor `τ (V * [σ₀, σ₁])` equals `−(q² + 1 + q⁻²)` in the
two-dimensional block trace (exact computation, `gauge_self_coupling_probe.py`; not restated here,
because a concrete 2×2 representation would add a strangler crossing). -/
theorem wwgamma_reduces (τ : A → R) (hsmul : ∀ (c : R) (x : A), τ (c • x) = c * τ x) (h : R) (s t x : A) (hs : s * s = h • s + 1)
    (ht : t * t = h • t + 1) :
    τ (x * (s ^ 4 * t ^ 4 - t ^ 4 * s ^ 4))
      = (coeffF h 4 * coeffF h 4) * τ (x * (s * t - t * s)) := by
  rw [bracket_pow h s t hs ht 3 3, mul_smul_comm, hsmul]

end Triple

end QOU.StandardModel.GaugeSelfCouplingBracket
