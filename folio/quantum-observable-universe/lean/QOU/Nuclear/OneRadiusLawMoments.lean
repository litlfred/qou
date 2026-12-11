/-
One radius law, two moments of one density (bean qou-fcct, 2026-12-05).

A nucleus is one density: a uniform core of radius `R₀` folded with an
A-independent surface profile of second moment `s`. Then

* the second moment adds: `⟨r²⟩ = (3/5)R₀² + s` (`secondMoment`),
* the rms-equivalent sharp radius is `Q² = R₀² + (5/3)s` (`eqRadiusSq_eq`), so
  `Q² − R₀²` does not depend on the core (`eqRadiusSq_sub_core`),
* in coefficient form, with `t = (3/A)^{2/3} ∈ (0, 1]`, the Coulomb coefficient is
  `c(t)² = a² + (b² − a²)·t` where `a = c_fcc` and `b = c(3)`; it equals `b²` at
  `t = 1` (A = 3), tends to `a²` at `t = 0` (A → ∞), is strictly monotone in `t`
  when `a² < b²`, and stays between the two end points.

Pure algebra over an ordered field: no measured value, no `q₀` value, no physics
hypothesis. Which profile and which end points are used is the probe's business
(`computations/probes/one_radius_law/`).
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace QOU.Nuclear.OneRadiusLawMoments

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Second moment of a uniform ball of radius `R₀` folded with a profile of second moment `s`. -/
def secondMoment (R₀ s : R) : R := (3 / 5) * R₀ ^ 2 + s

/-- Square of the rms-equivalent sharp radius: `Q² = (5/3)⟨r²⟩`. -/
def eqRadiusSq (R₀ s : R) : R := (5 / 3) * secondMoment R₀ s

theorem eqRadiusSq_eq (R₀ s : R) : eqRadiusSq R₀ s = R₀ ^ 2 + (5 / 3) * s := by
  unfold eqRadiusSq secondMoment; ring

/-- The surface term of `Q²` is independent of the core radius. -/
theorem eqRadiusSq_sub_core (R₀ R₁ s : R) :
    eqRadiusSq R₀ s - R₀ ^ 2 = eqRadiusSq R₁ s - R₁ ^ 2 := by
  rw [eqRadiusSq_eq, eqRadiusSq_eq]; ring

/-- A sharp ball (`s = 0`) is its own equivalent radius. -/
theorem eqRadiusSq_sharp (R₀ : R) : eqRadiusSq R₀ 0 = R₀ ^ 2 := by
  rw [eqRadiusSq_eq]; ring

/-- Coefficient form: `c(t)² = a² + (b² − a²) t`. -/
def coeffSq (a b t : R) : R := a ^ 2 + (b ^ 2 - a ^ 2) * t

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem coeffSq_one (a b : R) : coeffSq a b 1 = b ^ 2 := by unfold coeffSq; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem coeffSq_zero (a b : R) : coeffSq a b 0 = a ^ 2 := by unfold coeffSq; ring

theorem coeffSq_strictMono {a b t₁ t₂ : R} (hab : a ^ 2 < b ^ 2) (ht : t₁ < t₂) :
    coeffSq a b t₁ < coeffSq a b t₂ := by
  unfold coeffSq
  have h : 0 < b ^ 2 - a ^ 2 := sub_pos.mpr hab
  nlinarith [mul_lt_mul_of_pos_left ht h]

theorem coeffSq_between {a b t : R} (hab : a ^ 2 ≤ b ^ 2) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    a ^ 2 ≤ coeffSq a b t ∧ coeffSq a b t ≤ b ^ 2 := by
  unfold coeffSq
  have h : 0 ≤ b ^ 2 - a ^ 2 := sub_nonneg.mpr hab
  constructor
  · nlinarith [mul_nonneg h h0]
  · nlinarith [mul_nonneg h (sub_nonneg.mpr h1)]

/-- The two forms agree: with core `R₀ = a·L` at `A`-scale `L` and surface `s`,
`Q² / L² = coeffSq a b t` exactly when `(5/3) s = (b² − a²) t L²`. -/
theorem eqRadiusSq_div_eq_coeffSq {a b t L s : R} (hL : L ≠ 0)
    (hs : (5 / 3) * s = (b ^ 2 - a ^ 2) * t * L ^ 2) :
    eqRadiusSq (a * L) s / L ^ 2 = coeffSq a b t := by
  rw [eqRadiusSq_eq, hs, div_eq_iff (pow_ne_zero 2 hL)]; unfold coeffSq; ring

end QOU.Nuclear.OneRadiusLawMoments
