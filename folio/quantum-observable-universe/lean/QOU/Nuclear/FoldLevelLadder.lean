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

/-! ### 3 to 5. Flavour weight, `q`-Casimir, linkage (unit `x` of a commutative ring) -/

section UnitPart

variable {R : Type*} [CommRing R]

/-- Flavour weight `K = q^H` on the weight `t`: `x^(2t)`, for a unit `x`. -/
def flavourWeight (x : Rˣ) (t : ℤ) : R := ((x ^ (2 * t) : Rˣ) : R)

/-- Log-linear: `w (t+1) w (t-1) = w t ^ 2`, i.e. the second difference of `ln K` is zero. -/
theorem flavour_logLinear (x : Rˣ) (t : ℤ) :
    flavourWeight x (t + 1) * flavourWeight x (t - 1) = flavourWeight x t ^ 2 := by
  have h : x ^ (2 * (t + 1)) * x ^ (2 * (t - 1)) = (x ^ (2 * t)) ^ 2 := by
    rw [← zpow_add, ← zpow_natCast, ← zpow_mul]
    congr 1
    push_cast; ring
  simp only [flavourWeight]
  rw [← Units.val_mul, h, Units.val_pow_eq_pow_val]

/-- Ratio of consecutive weights is the constant `x^2`. -/
theorem flavour_ratio (x : Rˣ) (t : ℤ) :
    flavourWeight x (t + 1) = (x : R) ^ 2 * flavourWeight x t := by
  have h : x ^ (2 * (t + 1)) = x ^ 2 * x ^ (2 * t) := by
    have : (2 : ℤ) * (t + 1) = 2 + 2 * t := by ring
    rw [this, zpow_add]
    norm_cast
  simp only [flavourWeight]
  rw [h, Units.val_mul, Units.val_pow_eq_pow_val]

/-- `q`-Casimir of spin `T` (twice-spin variable `m = 2T + 1`): `x^m + x^-m`. -/
def qCasimirM (x : Rˣ) (m : ℤ) : R := ((x ^ m : Rˣ) : R) + ((x ^ (-m) : Rˣ) : R)

/-- Bar involution `x ↦ x⁻¹` leaves the `q`-Casimir unchanged. -/
theorem qCasimir_bar (x : Rˣ) (m : ℤ) : qCasimirM (R := R) x⁻¹ m = qCasimirM x m := by
  simp only [qCasimirM, inv_zpow', zpow_neg, inv_inv]
  ring

/-- Linkage at a root of unity: if `x^(2l) = 1` then `m` and `2l - m` share a Casimir value. -/
theorem qCasimir_linkage (x : Rˣ) (l : ℕ) (h : x ^ (2 * l) = 1) (m : ℤ) :
    qCasimirM (R := R) x (2 * l - m) = qCasimirM x m := by
  have h1 : x ^ ((2 : ℤ) * l) = 1 := by exact_mod_cast h
  simp only [qCasimirM]
  have e1 : x ^ ((2 : ℤ) * l - m) = x ^ (-m) := by
    rw [sub_eq_add_neg, zpow_add, h1, one_mul]
  have e2 : x ^ (-((2 : ℤ) * l - m)) = x ^ m := by
    have : -((2 : ℤ) * l - m) = m + -(2 * l) := by ring
    rw [this, zpow_add, zpow_neg, h1, inv_one, mul_one]
  rw [e1, e2]; ring

/-- Second difference of a pure exponential: `y^(T+1) + y^(T-1) - 2 y^T = y^(T-1) (y-1)^2`. -/
theorem sd_exp (y : Rˣ) (T : ℤ) :
    ((y ^ (T + 1) : Rˣ) : R) + ((y ^ (T - 1) : Rˣ) : R) - 2 * ((y ^ T : Rˣ) : R) =
      ((y ^ (T - 1) : Rˣ) : R) * ((y : R) - 1) ^ 2 := by
  have h1 : y ^ (T + 1) = y ^ (T - 1) * y ^ 2 := by
    rw [← zpow_natCast, ← zpow_add]; congr 1; push_cast; ring
  have h2 : y ^ T = y ^ (T - 1) * y := by
    rw [← zpow_add_one]; congr 1; ring
  rw [h1, h2]
  simp only [Units.val_mul, Units.val_pow_eq_pow_val]
  ring

/-- Consecutive second differences of an exponential differ by the ratio `y`. -/
theorem sd_exp_succ (y : Rˣ) (T : ℤ) :
    ((y ^ (T + 1 + 1) : Rˣ) : R) + ((y ^ (T + 1 - 1) : Rˣ) : R) - 2 * ((y ^ (T + 1) : Rˣ) : R) =
      (y : R) * (((y ^ (T + 1) : Rˣ) : R) + ((y ^ (T - 1) : Rˣ) : R) - 2 * ((y ^ T : Rˣ) : R)) := by
  rw [sd_exp, sd_exp]
  have h : y ^ (T + 1 - 1) = y ^ (T - 1) * y := by
    rw [← zpow_add_one]; congr 1; ring
  rw [h, Units.val_mul]
  ring

end UnitPart

/-! ### 6. Ladder scaling (division-free: the spacing `d` is given by `d * (n (n+1)) = ω`) -/

section Ladder

variable {R : Type*} [CommRing R]

/-- Conditional (Reading, no instance): the single-particle spacing per layer is a fixed `ω`,
independent of the layer. This is the oscillator ladder with a layer-independent `ħω`. -/
class UniformLayerSpacing (ω : R) : Prop where
  nontrivial : ∃ r : R, r * ω ≠ 0

/-- Conditional (Reading, no instance): spacing times `(n+2)` is a constant `c`, which is the
saturating Fermi gas with the radius law `ħω ∝ 1/(n+2)`. -/
class FermiGasSpacing (ω : ℕ → R) (c : R) : Prop where
  flat : ∀ n : ℕ, ω n * ((n : R) + 2) = c

/-- `A · d` at the closure `n`: if the level spacing `d` satisfies `d · n (n+1) = ω` (`n (n+1)`
states per species and layer gap `ω`) then `3 · closure · d = 2 (n+2) ω`, hence
`A · d = (2/3)(n+2) ω`. At fixed `ω` it grows like `n`, i.e. like `A^(1/3)`. -/
theorem closure_mul_spacing (ω d : R) (n : ℕ) (hd : d * ((n : R) * ((n : R) + 1)) = ω) :
    3 * ((foldClosure n : R) * d) = 2 * ((n : R) + 2) * ω := by
  have h3 : (3 : R) * (foldClosure n : R) = 2 * n * (n + 1) * (n + 2) := by
    have := congrArg (Nat.cast : ℕ → R) (three_mul_foldClosure n)
    push_cast at this
    exact this
  linear_combination d * h3 + 2 * ((n : R) + 2) * hd

/-- If `ω (n+2)` is constant `c`, then `3 · A · d = 2 c`: flat, the Fermi-gas saturation. -/
theorem closure_mul_spacing_flat {ω : ℕ → R} {c : R} [h : FermiGasSpacing ω c] (n : ℕ) (d : R)
    (hd : d * ((n : R) * ((n : R) + 1)) = ω n) :
    3 * ((foldClosure n : R) * d) = 2 * c := by
  rw [closure_mul_spacing (ω n) d n hd, ← h.flat n]
  ring

end Ladder

/-! ### 7. Ordered part: growth of the `q`-Casimir second difference -/

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A unit above `1` has every integer power positive. -/
theorem unit_zpow_pos {y : Rˣ} (hy : 1 < (y : R)) (k : ℤ) : 0 < ((y ^ k : Rˣ) : R) := by
  have h0 : 0 < (y : R) := by linarith
  have hinv : 0 < ((y⁻¹ : Rˣ) : R) := by
    have h1 : (y : R) * ((y⁻¹ : Rˣ) : R) = 1 := by rw [← Units.val_mul]; simp
    by_contra hneg
    have : (y : R) * ((y⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h0.le (not_lt.mp hneg)
    rw [h1] at this; linarith
  cases k with
  | ofNat n => simpa using pow_pos h0 n
  | negSucc n =>
    rw [zpow_negSucc, ← inv_pow]
    simpa using pow_pos hinv (n + 1)

/-- For `y > 1` the step-one second difference of `y^T` is positive. -/
theorem sd_exp_pos {y : Rˣ} (hy : 1 < (y : R)) (T : ℤ) :
    0 < ((y ^ (T + 1) : Rˣ) : R) + ((y ^ (T - 1) : Rˣ) : R) - 2 * ((y ^ T : Rˣ) : R) := by
  rw [sd_exp]
  have h1 : 0 < (y : R) - 1 := by linarith
  exact mul_pos (unit_zpow_pos hy _) (pow_pos h1 2)

/-- For `y > 1` the second difference grows strictly with `T` (ratio `y > 1`). -/
theorem sd_exp_strictMono {y : Rˣ} (hy : 1 < (y : R)) (T : ℤ) :
    ((y ^ (T + 1) : Rˣ) : R) + ((y ^ (T - 1) : Rˣ) : R) - 2 * ((y ^ T : Rˣ) : R) <
      ((y ^ (T + 1 + 1) : Rˣ) : R) + ((y ^ (T + 1 - 1) : Rˣ) : R) - 2 * ((y ^ (T + 1) : Rˣ) : R) := by
  rw [sd_exp_succ]
  have h := sd_exp_pos hy T
  nlinarith

end Ordered

/-! ### `prop:fold-level-ladder-scaling`, bundled -/

section Bundle
variable {R : Type*} [CommRing R]

/-- **`prop:fold-level-ladder-scaling`, the identities of parts 1–5 over a
commutative ring.** (1) `3 · cl n = 2n(n+1)(n+2)` and the closures `4, 16, 40,
80, 140`; (2) `3 · cl n · d = 2(n+2) ω` when `d · n(n+1) = ω`; (3) the second
difference is `0`, `2cT²` and `2` for affine, `c x²` and the Casimir `T(T+1)`;
(4) the flavour weight is log-linear; (5) the step-one second difference of a
pure power `y^T` is `y^(T−1)(y−1)²` and grows by the factor `y`, and the
`q`-Casimir `x^m + x^(−m)` is bar-even and linked at a root of unity. The
strict growth for `y > 1` is `sd_exp_strictMono` (ordered ring). -/
theorem fold_level_ladder_scaling :
    (∀ n : ℕ, 3 * foldClosure n = 2 * n * (n + 1) * (n + 2)) ∧
    (foldClosure 1 = 4 ∧ foldClosure 2 = 16 ∧ foldClosure 3 = 40 ∧ foldClosure 4 = 80 ∧
      foldClosure 5 = 140) ∧
    (∀ (ω d : R) (n : ℕ), d * ((n : R) * ((n : R) + 1)) = ω →
      3 * ((foldClosure n : R) * d) = 2 * ((n : R) + 2) * ω) ∧
    ((∀ a b k T : R, sd (fun x => a * x + b) k T = 0) ∧
      (∀ c k T : R, sd (fun x => c * x ^ 2) k T = 2 * c * T ^ 2) ∧
      (∀ T : R, sd classicalCasimir T 1 = 2)) ∧
    (∀ (x : Rˣ) (t : ℤ),
      flavourWeight x (t + 1) * flavourWeight x (t - 1) = flavourWeight x t ^ 2) ∧
    ((∀ (y : Rˣ) (T : ℤ),
        ((y ^ (T + 1) : Rˣ) : R) + ((y ^ (T - 1) : Rˣ) : R) - 2 * ((y ^ T : Rˣ) : R) =
          ((y ^ (T - 1) : Rˣ) : R) * ((y : R) - 1) ^ 2) ∧
      (∀ (y : Rˣ) (T : ℤ),
        ((y ^ (T + 1 + 1) : Rˣ) : R) + ((y ^ (T + 1 - 1) : Rˣ) : R) -
            2 * ((y ^ (T + 1) : Rˣ) : R) =
          (y : R) * (((y ^ (T + 1) : Rˣ) : R) + ((y ^ (T - 1) : Rˣ) : R) -
            2 * ((y ^ T : Rˣ) : R))) ∧
      (∀ (x : Rˣ) (m : ℤ), qCasimirM (R := R) x⁻¹ m = qCasimirM x m) ∧
      (∀ (x : Rˣ) (l : ℕ), x ^ (2 * l) = 1 → ∀ m : ℤ,
        qCasimirM (R := R) x (2 * l - m) = qCasimirM x m)) :=
  ⟨three_mul_foldClosure, foldClosure_five, closure_mul_spacing,
    ⟨sd_affine, sd_quadratic, sd_classicalCasimir⟩, flavour_logLinear,
    ⟨sd_exp, sd_exp_succ, qCasimir_bar, qCasimir_linkage⟩⟩

end Bundle

end QOU.Nuclear.FoldLevelLadder
