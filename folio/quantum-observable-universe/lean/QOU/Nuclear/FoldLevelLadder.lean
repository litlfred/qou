import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Defs

/-!
# Fold levels, the Pauli ladder and the Casimir second difference: how the pieces fit

Pure structural algebra. No measured value appears. Everything here is a statement about
natural numbers, a generic commutative ring or a generic field, except the final section,
which needs an ordered field and is placed after the generic part (base-ring rule).

## What is proved

1. **Layer counts.** The tetrahedral fold layers have `2n(n+1)` sites and the cumulative
   closures are `4, 16, 40, 80, 140` (`foldClosure`, `three_mul_foldClosure`,
   `foldClosure_five`), with `3 * closure n = 2 n (n+1) (n+2)`.
2. **Second differences.** For `E : R → R` over a commutative ring, `sd E k T` is
   `E (k+T) + E (k-T) - 2 E k`. It vanishes for an affine `E` (`sd_affine`), equals
   `2 c T^2` for `c x^2` (`sd_quadratic`), and equals the constant `2` for the classical
   Casimir `T (T+1)` taken in the step `1` (`sd_classicalCasimir`).
3. **The flavour weight is log-linear.** `w t = x^(2 t)` obeys `w (t+1) w (t-1) = w t ^ 2`
   (`flavour_logLinear`): the exact second difference of `ln K` along an isobar is zero.
4. **The `q`-Casimir.** `qCasimirM x m = x^m + x^-m` with `m = 2T+1`. The second difference of
   a pure exponential is `y^(T-1) (y-1)^2` (`sd_exp`); consecutive second differences differ
   by the ratio `y = x^2` (`sd_exp_succ`), so for `y > 1` the second difference grows
   geometrically (`sd_exp_strictMono`), unlike the classical constant `2`.
5. **Linkage / collapse at a root of unity.** If `x^(2l) = 1`, then
   `qCasimir` takes equal values at `m` and `2l - m` (`qCasimir_linkage`). It is bar-even
   (`qCasimir_bar`).
6. **The ladder scaling.** Under a uniform layer spacing `ω` the product `A · d` at the layer
   closure `n` is `(2/3)(n+2) ω` (`closure_mul_spacing`), which grows like `A^(1/3)`. If
   `ω (n+2)` is constant (the saturating Fermi gas / radius law), it is constant
   (`closure_mul_spacing_flat`). The Fermi gas and the fold ladder are the same ladder with a
   different `ω (n)` (`FermiGasSpacing`, `UniformLayerSpacing`).
7. **Degenerate levels give no parabola.** Inside one layer the filling energy is affine, so its
   second difference is zero (`sd_affine`): a smooth symmetry term needs level splitting.

## What is NOT proved (named Conditional classes, no instance)

`UniformLayerSpacing` (the spacing per layer is independent of the layer) and `FermiGasSpacing`
(spacing times level count is constant) are Readings of the corpus; neither is derived.
The classical recoveries (`T(T+1)`, `A · d` of the Fermi gas) are remarked in the exposition.
-/

namespace QOU.Nuclear.FoldLevelLadder

/-! ### 1. Layer counts -/

/-- Cumulative number of sites in the first `n` tetrahedral layers. -/
def foldClosure : ℕ → ℕ
  | 0 => 0
  | n + 1 => foldClosure n + 2 * (n + 1) * (n + 2)

/-- Sites in layer `n` (`n ≥ 1`). -/
def layerSize (n : ℕ) : ℕ := 2 * n * (n + 1)

theorem foldClosure_succ (n : ℕ) :
    foldClosure (n + 1) = foldClosure n + layerSize (n + 1) := by
  simp only [foldClosure, layerSize]

/-- `3 · closure n = 2 n (n+1) (n+2)`: the closed form of the cumulative layer count. -/
theorem three_mul_foldClosure (n : ℕ) : 3 * foldClosure n = 2 * n * (n + 1) * (n + 2) := by
  induction n with
  | zero => simp [foldClosure]
  | succ n ih =>
    simp only [foldClosure]
    nlinarith [ih]

theorem foldClosure_five :
    foldClosure 1 = 4 ∧ foldClosure 2 = 16 ∧ foldClosure 3 = 40 ∧ foldClosure 4 = 80 ∧
      foldClosure 5 = 140 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-! ### 2. Second differences over a commutative ring -/

section Generic

variable {R : Type*} [CommRing R]

/-- Symmetric second difference of `E` about `k` with step `T`. -/
def sd (E : R → R) (k T : R) : R := E (k + T) + E (k - T) - 2 * E k

theorem sd_affine (a b k T : R) : sd (fun x => a * x + b) k T = 0 := by
  simp only [sd]; ring

theorem sd_quadratic (c k T : R) : sd (fun x => c * x ^ 2) k T = 2 * c * T ^ 2 := by
  simp only [sd]; ring

/-- Classical isospin Casimir. -/
def classicalCasimir (T : R) : R := T * (T + 1)

/-- Step-one second difference of the classical Casimir is the constant `2`. -/
theorem sd_classicalCasimir (T : R) : sd classicalCasimir T 1 = 2 := by
  simp only [sd, classicalCasimir]; ring

end Generic

/-! ### 3 to 5. Flavour weight, `q`-Casimir, linkage over a field -/

section FieldPart

variable {F : Type*} [Field F]

/-- Flavour weight `K = q^H` on the weight `t`: `x^(2t)`. -/
def flavourWeight (x : F) (t : ℤ) : F := x ^ (2 * t)

/-- Log-linear: `w (t+1) w (t-1) = w t ^ 2`, i.e. the second difference of `ln K` is zero. -/
theorem flavour_logLinear {x : F} (hx : x ≠ 0) (t : ℤ) :
    flavourWeight x (t + 1) * flavourWeight x (t - 1) = flavourWeight x t ^ 2 := by
  simp only [flavourWeight]
  rw [← zpow_add₀ hx, ← zpow_natCast, ← zpow_mul]
  congr 1
  push_cast; ring

/-- Ratio of consecutive weights is the constant `x^2`. -/
theorem flavour_ratio {x : F} (hx : x ≠ 0) (t : ℤ) :
    flavourWeight x (t + 1) = x ^ 2 * flavourWeight x t := by
  simp only [flavourWeight]
  have : (2 : ℤ) * (t + 1) = 2 + 2 * t := by ring
  rw [this, zpow_add₀ hx]
  norm_cast

/-- `q`-Casimir of spin `T` (twice-spin variable `m = 2T + 1`): `x^m + x^-m`. -/
def qCasimirM (x : F) (m : ℤ) : F := x ^ m + x ^ (-m)

/-- Bar involution `x ↦ x⁻¹` leaves the `q`-Casimir unchanged. -/
theorem qCasimir_bar (x : F) (m : ℤ) : qCasimirM x⁻¹ m = qCasimirM x m := by
  simp only [qCasimirM, inv_zpow', zpow_neg, inv_inv]
  ring

/-- Linkage at a root of unity: if `x^(2l) = 1` then `m` and `2l - m` share a Casimir value. -/
theorem qCasimir_linkage {x : F} (hx : x ≠ 0) (l : ℕ) (h : x ^ (2 * l) = 1) (m : ℤ) :
    qCasimirM x (2 * l - m) = qCasimirM x m := by
  have h1 : x ^ ((2 : ℤ) * l) = 1 := by exact_mod_cast h
  simp only [qCasimirM]
  have e1 : x ^ ((2 : ℤ) * l - m) = x ^ (-m) := by
    rw [sub_eq_add_neg, zpow_add₀ hx, h1, one_mul]
  have e2 : x ^ (-((2 : ℤ) * l - m)) = x ^ m := by
    have : -((2 : ℤ) * l - m) = m + -(2 * l) := by ring
    rw [this, zpow_add₀ hx, zpow_neg, h1, inv_one, mul_one]
  rw [e1, e2]; ring

/-- Second difference of a pure exponential: `y^(T+1) + y^(T-1) - 2 y^T = y^(T-1) (y-1)^2`. -/
theorem sd_exp {y : F} (hy : y ≠ 0) (T : ℤ) :
    y ^ (T + 1) + y ^ (T - 1) - 2 * y ^ T = y ^ (T - 1) * (y - 1) ^ 2 := by
  have h1 : y ^ (T + 1) = y ^ (T - 1) * y ^ 2 := by
    rw [← zpow_natCast, ← zpow_add₀ hy]; congr 1; push_cast; ring
  have h2 : y ^ T = y ^ (T - 1) * y := by
    rw [← zpow_add_one₀ hy]; congr 1; ring
  rw [h1, h2]; ring

/-- Consecutive second differences of an exponential differ by the ratio `y`. -/
theorem sd_exp_succ {y : F} (hy : y ≠ 0) (T : ℤ) :
    y ^ (T + 1 + 1) + y ^ (T + 1 - 1) - 2 * y ^ (T + 1) =
      y * (y ^ (T + 1) + y ^ (T - 1) - 2 * y ^ T) := by
  rw [sd_exp hy, sd_exp hy]
  have h : y ^ (T + 1 - 1) = y ^ (T - 1) * y := by
    rw [← zpow_add_one₀ hy]; congr 1; ring
  rw [h]; ring

end FieldPart

/-! ### 6. Ladder scaling -/

section Ladder

variable {R : Type*} [Field R] [CharZero R]

/-- Conditional (Reading, no instance): the single-particle spacing per layer is a fixed `ω`,
independent of the layer. This is the oscillator ladder with a layer-independent `ħω`. -/
class UniformLayerSpacing (ω : R) : Prop where
  pos : ω ≠ 0

/-- Conditional (Reading, no instance): spacing times `(n+2)` is a constant `c`, which is the
saturating Fermi gas with the radius law `ħω ∝ 1/(n+2)`. -/
class FermiGasSpacing (ω : ℕ → R) (c : R) : Prop where
  flat : ∀ n : ℕ, ω n * ((n : R) + 2) = c

/-- Level spacing at layer `n` for `n(n+1)` states per species and layer energy gap `ω`. -/
noncomputable def levelSpacing (ω : R) (n : ℕ) : R := ω / ((n : R) * ((n : R) + 1))

/-- `A · d` at the closure `n`: `3 · closure · spacing = 2 (n+2) ω`, hence `A · d = (2/3)(n+2) ω`.
At fixed `ω` it grows like `n`, i.e. like `A^(1/3)`. -/
theorem closure_mul_spacing (ω : R) {n : ℕ} (hn : 1 ≤ n) :
    3 * ((foldClosure n : R) * levelSpacing ω n) = 2 * ((n : R) + 2) * ω := by
  have h3 : (3 : R) * (foldClosure n : R) = 2 * n * (n + 1) * (n + 2) := by
    exact_mod_cast three_mul_foldClosure n
  have hn0 : (n : R) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  have hn1 : (n : R) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  simp only [levelSpacing]
  field_simp
  linear_combination ω * h3

/-- If `ω (n+2)` is constant `c`, then `3 · A · d = 2 c`: flat, the Fermi-gas saturation. -/
theorem closure_mul_spacing_flat {ω : ℕ → R} {c : R} [h : FermiGasSpacing ω c] {n : ℕ}
    (hn : 1 ≤ n) :
    3 * ((foldClosure n : R) * levelSpacing (ω n) n) = 2 * c := by
  rw [closure_mul_spacing (ω n) hn, ← h.flat n]
  ring

end Ladder

/-! ### 7. Ordered-field part: growth of the `q`-Casimir second difference -/

section Ordered

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- For `y > 1` the step-one second difference of `y^T` is positive. -/
theorem sd_exp_pos {y : F} (hy : 1 < y) (T : ℤ) :
    0 < y ^ (T + 1) + y ^ (T - 1) - 2 * y ^ T := by
  have hy0 : y ≠ 0 := by intro h; rw [h] at hy; linarith
  rw [sd_exp hy0]
  have h1 : 0 < y - 1 := by linarith
  have h0 : 0 < y := by linarith
  exact mul_pos (zpow_pos h0 _) (pow_pos h1 2)

/-- For `y > 1` the second difference grows strictly with `T` (ratio `y > 1`). -/
theorem sd_exp_strictMono {y : F} (hy : 1 < y) (T : ℤ) :
    y ^ (T + 1) + y ^ (T - 1) - 2 * y ^ T <
      y ^ (T + 1 + 1) + y ^ (T + 1 - 1) - 2 * y ^ (T + 1) := by
  have hy0 : y ≠ 0 := by intro h; rw [h] at hy; linarith
  rw [sd_exp_succ hy0]
  have h := sd_exp_pos hy T
  nlinarith

end Ordered

end QOU.Nuclear.FoldLevelLadder
