/-
Copyright (c) 2026 Frederick Leitner. Released under CC BY 4.0.

# Deuteron descent split and the split channel of the master sum

Beans `qou-5m4f` (descent split vs the 37× transseries miss) and `qou-3q7t`
(the C_knot deficit). Audit:
`docs/audits/2026-12-05-deuteron-descent-split-and-split-channel.md`.

Three algebraic facts, all over a generic commutative ring, no field and no `ℝ`.

1. **Descent split for two strands.** `H₂(q)`, written as pairs `a + bσ` with
   `σ² = hσ + 1`, is commutative (`H2.mul_comm`). So every commutator vanishes
   (`H2.commutator_eq_zero`) and the commutator (cocentre) part of any
   deuteron mass element in `H₂(q)` is zero. In the centre–cocentre language
   of `conj:mass-categorical-descent`, `B^trans = 0` for the deuteron channel
   and the whole deuteron binding is descended. The deuteron word itself
   resolves as `σ³ = h + (1 + h²)σ` (`H2.sigma_cube`).

2. **Connected channel at an interface.** For any `R`-linear functional `tr`
   on an `R`-algebra that is multiplicative on split products and satisfies
   `tr(x s y) = z · tr x · tr y` on a connecting generator `s`, the interface
   letter `s + d` gives `tr(x(s+d)y) − d · tr x · tr y = z · tr x · tr y`
   (`connected_part_interface`). The `d` term is the split (unlinked) channel.
   Ocneanu–Markov traces have both properties (Jones 1987), so for them the
   split channel is exactly the product term and can be removed.

3. **The master sum is not split-multiplicative.** In convention D the Wenzl
   parameter is `Q^r = q⁴ = Q²` (`wenzl_parameter_conventionD`), so only
   two-row partitions carry weight. The master functional
   `Φₙ(x) = Σ_λ y_λ (−1)^{n(λ)} f^λ χ^λ(x)` evaluated on the identity
   (`χ^λ(1) = f^λ`) gives `Φ₃(1) = N₃/(1+Q)³` and `Φ₆(1) = N₆/(1+Q)⁶`, so
   `Φ₆(1) = Φ₃(1)²` is the polynomial identity `N₆ = N₃²`. At `q = 2`
   (`Q = 4`) `N₆ = −3023` and `N₃² = 25` (`masterPhi_not_split_multiplicative`,
   over `ℤ`). Six free strands are the split product of two free three-strand
   blocks, so `Φ` does not factor on the split channel.
-/
import Mathlib.Tactic

namespace QOU.MassTheory.DeuteronDescentSplit

/-! ## 1. `H₂(q)` is commutative: no commutator part -/

/-- An element `a + b σ` of the two-strand Hecke algebra `H₂(q)`,
with `σ² = h σ + 1`, `h = q − q⁻¹`. -/
@[ext] structure H2 (R : Type*) where
  a : R
  b : R

namespace H2

variable {R : Type*} [CommRing R] (h : R)

/-- Product in `H₂(q)`: `(a + bσ)(a' + b'σ) = aa' + bb' + (ab' + ba' + h bb')σ`,
using `σ² = hσ + 1`. -/
def mul (x y : H2 R) : H2 R :=
  ⟨x.a * y.a + x.b * y.b, x.a * y.b + x.b * y.a + h * x.b * y.b⟩

/-- Difference of two elements. -/
def sub (x y : H2 R) : H2 R := ⟨x.a - y.a, x.b - y.b⟩

/-- The zero element. -/
def zero : H2 R := ⟨0, 0⟩

/-- The generator `σ`. -/
def sigma : H2 R := ⟨0, 1⟩

/-- `H₂(q)` is commutative. -/
theorem mul_comm (x y : H2 R) : mul h x y = mul h y x := by
  ext <;> simp only [mul] <;> ring

/-- `H₂(q)` is associative (so it is a commutative algebra). -/
theorem mul_assoc (x y w : H2 R) : mul h (mul h x y) w = mul h x (mul h y w) := by
  ext <;> simp only [mul] <;> ring

/-- Every commutator in `H₂(q)` vanishes, so `[H₂, H₂] = 0` and the
centre–cocentre split sends every element to its central part. -/
theorem commutator_eq_zero (x y : H2 R) : sub (mul h x y) (mul h y x) = zero := by
  rw [mul_comm h x y]; ext <;> simp [sub, zero]

/-- The quadratic relation `σ² = 1 + hσ`. -/
theorem sigma_sq : mul h sigma sigma = (⟨1, h⟩ : H2 R) := by
  ext <;> simp [mul, sigma]

/-- The deuteron channel word resolves as `σ³ = h + (1 + h²)σ`: the
coefficient of `σ` is the trefoil Conway polynomial `∇₃(h) = 1 + h²`,
and the constant `h` is the split channel. -/
theorem sigma_cube :
    mul h (mul h sigma sigma) sigma = (⟨h, 1 + h ^ 2⟩ : H2 R) := by
  ext <;> simp [mul, sigma]; ring

end H2

/-! ## 2. Connected channel at an interface letter -/

/-- For an `R`-linear functional `tr` that is multiplicative on the split
product `x y` and has `tr (x s y) = z · tr x · tr y` on the connecting
generator `s`, the interface letter `s + d` splits as
`tr (x (s + d) y) = z · tr x · tr y + d · tr x · tr y`. Removing the
split channel `d · tr x · tr y` leaves the connected part `z · tr x · tr y`. -/
theorem connected_part_interface {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (tr : A →+ R) (htr_smul : ∀ (r : R) (w : A), tr (r • w) = r * tr w)
    (x y s : A) (z d : R)
    (hsplit : tr (x * y) = tr x * tr y)
    (hcross : tr (x * s * y) = z * (tr x * tr y)) :
    tr (x * (s + algebraMap R A d) * y) - d * (tr x * tr y) = z * (tr x * tr y) := by
  have h1 : x * (s + algebraMap R A d) * y = x * s * y + d • (x * y) := by
    rw [mul_add, add_mul, Algebra.smul_def, ← Algebra.commutes d x, mul_assoc, mul_assoc]
  rw [h1, map_add, htr_smul, hcross, hsplit]
  ring

/-! ## 3. Convention-D weights and the master functional on the identity

Stated over a generic commutative ring with every quotient cleared, so no
division and no field is needed. -/

/-- In convention D (`z (q² + 1) = q³`, `z_w = q z`), the Wenzl parameter
`Q^r = z_w / (1 − Q + z_w)` with `Q = q²` equals `q⁴`, so `r = 2`. Cleared form:
`z_w (q² + 1) = q⁴` implies `z_w = q⁴ (1 − q² + z_w)`. -/
theorem wenzl_parameter_conventionD {R : Type*} [CommRing R] (q zw : R)
    (hzw : zw * (q ^ 2 + 1) = q ^ 4) :
    zw = q ^ 4 * (1 - q ^ 2 + zw) := by
  linear_combination (1 - q ^ 2) * hzw

/-- Principal specialisation `s_{(a,b)}(1, Q) = Q^b (1 + Q + ⋯ + Q^{a−b})` of a
two-row Schur function. -/
def s2 {R : Type*} [CommRing R] (Q : R) (a b : ℕ) : R :=
  Q ^ b * ∑ i ∈ Finset.range (a - b + 1), Q ^ i

/-- Normalisation at `n = 3`: `Σ_λ s_λ(1,Q) f^λ = (1 + Q)³`
(`f^{(3)} = 1`, `f^{(2,1)} = 2`). -/
theorem norm3 {R : Type*} [CommRing R] (Q : R) :
    s2 Q 3 0 + 2 * s2 Q 2 1 = (1 + Q) ^ 3 := by
  simp [s2, Finset.sum_range_succ]; ring

/-- Normalisation at `n = 6`: `Σ_λ s_λ(1,Q) f^λ = (1 + Q)⁶`
(`f = 1, 5, 9, 5` on `(6), (5,1), (4,2), (3,3)`). -/
theorem norm6 {R : Type*} [CommRing R] (Q : R) :
    s2 Q 6 0 + 5 * s2 Q 5 1 + 9 * s2 Q 4 2 + 5 * s2 Q 3 3 = (1 + Q) ^ 6 := by
  simp [s2, Finset.sum_range_succ]; ring

/-- Numerator of the master functional on the three-strand identity:
`Φ₃(1) = N₃ / (1+Q)³` with `N₃ = Σ_λ s_λ(1,Q) (−1)^{n(λ)} (f^λ)²`
(`n((3)) = 0`, `n((2,1)) = 1`). -/
def masterNum3 {R : Type*} [CommRing R] (Q : R) : R :=
  s2 Q 3 0 - 4 * s2 Q 2 1

/-- Numerator of the master functional on the six-strand identity:
`Φ₆(1) = N₆ / (1+Q)⁶`; `n = 0, 1, 2, 3` on `(6), (5,1), (4,2), (3,3)` and
`(f^λ)² = 1, 25, 81, 25`. -/
def masterNum6 {R : Type*} [CommRing R] (Q : R) : R :=
  s2 Q 6 0 - 25 * s2 Q 5 1 + 81 * s2 Q 4 2 - 25 * s2 Q 3 3

/-- `N₃ = 5` at `Q = 4` (`q = 2`), i.e. `Φ₃(1) = 5/125 = 1/25`. -/
theorem masterNum3_at_four : masterNum3 (4 : ℤ) = 5 := by
  decide

/-- `N₆ = −3023` at `Q = 4` (`q = 2`), i.e. `Φ₆(1) = −3023/15625`. -/
theorem masterNum6_at_four : masterNum6 (4 : ℤ) = -3023 := by
  decide

/-- **The master functional is not multiplicative on the split channel.**
Both `Φ₆(1)` and `Φ₃(1)²` have denominator `(1+Q)⁶`, so `Φ₆(1) = Φ₃(1)²` is the
identity `N₆ = N₃²`. It fails at `Q = 4`: `−3023 ≠ 25`. Hence it fails as an
identity of polynomials in `Q`, over any commutative ring of characteristic 0. -/
theorem masterPhi_not_split_multiplicative :
    masterNum6 (4 : ℤ) ≠ masterNum3 (4 : ℤ) ^ 2 := by
  rw [masterNum6_at_four, masterNum3_at_four]; decide

/-- The Markov normalisation, by contrast, is split-multiplicative on the
identity: the six-strand normaliser is the square of the three-strand one. -/
theorem markov_identity_split_multiplicative {R : Type*} [CommRing R] (Q : R) :
    s2 Q 6 0 + 5 * s2 Q 5 1 + 9 * s2 Q 4 2 + 5 * s2 Q 3 3
      = (s2 Q 3 0 + 2 * s2 Q 2 1) ^ 2 := by
  rw [norm6, norm3]; ring

end QOU.MassTheory.DeuteronDescentSplit
