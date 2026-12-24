import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Jones positivity at finite level: the Temperley–Lieb weights and `TL₂`

The Markov trace on the Temperley–Lieb algebra `TL_n(δ)` decomposes over its Wedderburn
blocks. The block of through-degree `k` has weight `d_k / δ^n`, where `d_k` is the
Jones–Wenzl quantum dimension: `d₀ = 1`, `d₁ = δ`, `d_{k+2} = δ d_{k+1} - d_k` (the Chebyshev
recursion, `d_k = U_k(δ/2)`). The trace is a positive functional on `TL_n` exactly when the
weights of the blocks that occur are nonnegative (Jones 1983; Goodman–de la Harpe–Jones 1989,
§2.8; Wenzl 1987). This is the finite-level positivity that the RH remark
`rem:rh-fibre-functor-polarisation` compares with Weil positivity.

This file proves, over an ordered commutative ring and with no analysis:

* `tlWeight_ge`: for `δ ≥ 2` every weight satisfies `d_k ≥ k + 1`, so all are positive (the
  generic regime, `q > 0` real);
* `TL₂`, the algebra spanned by `1` and `e` with `e² = δ e`, its Markov trace
  `tr(1) = 1`, `tr(e) = δ⁻¹` (for `δ` a unit), and `tl2_trace_pos_iff`: for `δ > 0` a unit, the trace is positive,
  `tr(x x) ≥ 0` for all real `x` (here `e* = e`), **iff** `δ ≥ 1`, that is iff `d₂ = δ² - 1 ≥ 0`;
* `tl2_trace_degenerate`: at `δ = 1` (`q = e^{iπ/3}`, `d₂ = 0`) the element `1 - e` has
  `tr((1 - e)²) = 0`: the first negligible element of the tower appears exactly when the
  weight vanishes.

The values at roots of unity, `δ = 2 cos(π/m)`, are archimedean and live in
`QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights`: there `d_k > 0` for
`k ≤ m - 2`, `d_{m-1} = 0` and `d_m = -1`.

The general block decomposition of the Markov trace on `TL_n` is cited (Jones 1983,
Goodman–de la Harpe–Jones 1989), not reproved here.

Base ring (§7c): `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (positivity needs an
order); `δ⁻¹` is `Ring.inverse δ` with `δ` a unit where the trace needs it. Over an ordered
field every `δ > 0` is a unit, so the statements are the field ones. No `ℝ`.
-/

namespace TemperleyLieb.JonesPositivity

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The Jones–Wenzl weights `d_k(δ)`: `d₀ = 1`, `d₁ = δ`, `d_{k+2} = δ d_{k+1} - d_k`. -/
def tlWeight (δ : R) : ℕ → R
  | 0 => 1
  | 1 => δ
  | k + 2 => δ * tlWeight δ (k + 1) - tlWeight δ k

@[simp] lemma tlWeight_zero (δ : R) : tlWeight δ 0 = 1 := rfl
@[simp] lemma tlWeight_one (δ : R) : tlWeight δ 1 = δ := rfl
lemma tlWeight_succ_succ (δ : R) (k : ℕ) :
    tlWeight δ (k + 2) = δ * tlWeight δ (k + 1) - tlWeight δ k := rfl

/-- `d₂ = δ² - 1`. -/
lemma tlWeight_two (δ : R) : tlWeight δ 2 = δ ^ 2 - 1 := by
  rw [tlWeight_succ_succ]; simp; ring

/-- For `δ ≥ 2` the increments `d_{k+1} - d_k` are at least `1` and `d_k ≥ 0`. -/
lemma tlWeight_step (δ : R) (hδ : 2 ≤ δ) (k : ℕ) :
    1 ≤ tlWeight δ (k + 1) - tlWeight δ k ∧ (k + 2 : R) ≤ tlWeight δ (k + 1) := by
  induction k with
  | zero => simp; constructor <;> linarith
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    have hk : (0 : R) ≤ k := Nat.cast_nonneg k
    have hpos : 0 ≤ tlWeight δ (k + 1) := by linarith
    have hrec := tlWeight_succ_succ δ k
    have hm := mul_nonneg (sub_nonneg.2 hδ) hpos
    have key : 1 ≤ tlWeight δ (k + 2) - tlWeight δ (k + 1) := by
      rw [hrec]; nlinarith
    refine ⟨key, ?_⟩
    push_cast
    linarith

/-- **Generic regime: every weight is at least `k + 1`** for `δ ≥ 2` (that is `δ = q + q⁻¹`
with `q > 0`). In particular every block of `TL_n(δ)` has positive weight. -/
theorem tlWeight_ge (δ : R) (hδ : 2 ≤ δ) (k : ℕ) : (k + 1 : R) ≤ tlWeight δ k := by
  cases k with
  | zero => simp
  | succ k =>
    have := (tlWeight_step δ hδ k).2
    have hk : (0 : R) ≤ k := Nat.cast_nonneg k
    push_cast; linarith

theorem tlWeight_pos (δ : R) (hδ : 2 ≤ δ) (k : ℕ) : 0 < tlWeight δ k :=
  lt_of_lt_of_le (by positivity) (tlWeight_ge δ hδ k)

/-! ### The algebra `TL₂` -/

/-- An element `a·1 + b·e` of `TL₂(δ)`. -/
structure TL2 (R : Type*) where
  /-- coefficient of `1` -/
  a : R
  /-- coefficient of `e` -/
  b : R

namespace TL2

/-- Multiplication in `TL₂`: `e² = δ e`. -/
def mul (δ : R) (x y : TL2 R) : TL2 R := ⟨x.a * y.a, x.a * y.b + x.b * y.a + δ * x.b * y.b⟩

/-- The Markov trace: `tr(1) = 1`, `tr(e) = δ⁻¹` (`Ring.inverse δ`; for `δ` a unit this is
the inverse). -/
noncomputable def tr (δ : R) (x : TL2 R) : R := x.a + x.b * Ring.inverse δ

/-- The trace satisfies the Markov property `tr(e) = tr(1)/δ` and is a trace on `TL₂`
(which is commutative). -/
lemma tr_mul_comm (δ : R) (x y : TL2 R) : tr δ (mul δ x y) = tr δ (mul δ y x) := by
  simp only [tr, mul]; ring

/-- `tr(x x) = a² + 2ab δ⁻¹ + b²` (using `tr(e²) = δ tr(e) = 1`). -/
lemma tr_mul_self (δ : R) (hδ : IsUnit δ) (x : TL2 R) :
    tr δ (mul δ x x) = x.a ^ 2 + 2 * x.a * x.b * Ring.inverse δ + x.b ^ 2 := by
  have h : δ * Ring.inverse δ = 1 := Ring.mul_inverse_cancel δ hδ
  simp only [tr, mul]
  linear_combination x.b ^ 2 * h

/-- **Jones positivity on `TL₂`.** For `δ > 0` a unit, the Markov trace is positive,
`tr(x x) ≥ 0` for every `x = a + b e` with coefficients in `R` (`e* = e`), iff `δ ≥ 1`, that
is iff the weight `d₂ = δ² - 1` is nonnegative. -/
theorem tl2_trace_pos_iff (δ : R) (hδ : 0 < δ) (hu : IsUnit δ) :
    (∀ x : TL2 R, 0 ≤ tr δ (mul δ x x)) ↔ 0 ≤ tlWeight δ 2 := by
  rw [tlWeight_two]
  have h : δ * Ring.inverse δ = 1 := Ring.mul_inverse_cancel δ hu
  have hinv0 : 0 < Ring.inverse δ := by
    rcases lt_trichotomy (Ring.inverse δ) 0 with hn | hz | hp
    · have := mul_neg_of_pos_of_neg hδ hn; rw [h] at this; exact absurd this (by norm_num)
    · rw [hz, mul_zero] at h; exact absurd h (by norm_num)
    · exact hp
  constructor
  · intro hx
    have h1 := hx ⟨1, -1⟩
    rw [tr_mul_self δ hu] at h1
    simp only at h1
    nlinarith
  · intro hd x
    rw [tr_mul_self δ hu]
    have h1 : 1 ≤ δ := by nlinarith
    have hinv : Ring.inverse δ ≤ 1 := by nlinarith
    have e : x.a ^ 2 + 2 * x.a * x.b * Ring.inverse δ + x.b ^ 2 =
        (x.a + x.b * Ring.inverse δ) ^ 2 + x.b ^ 2 * (1 - Ring.inverse δ ^ 2) := by ring
    rw [e]
    have : 0 ≤ 1 - Ring.inverse δ ^ 2 := by nlinarith
    positivity

/-- **The negligible element at `d₂ = 0`.** At `δ = 1` the element `1 - e` has
`tr((1 - e)²) = 0`, so the trace form on `TL₂(1)` is degenerate. -/
theorem tl2_trace_degenerate : tr (1 : R) (mul 1 ⟨1, -1⟩ ⟨1, -1⟩) = 0 ∧ tlWeight (1 : R) 2 = 0 := by
  constructor
  · simp [tr, mul, Ring.inverse_one]
  · rw [tlWeight_two]; ring

end TL2

end TemperleyLieb.JonesPositivity
