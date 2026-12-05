import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.BraidKnot.MTowerPrefactor — algebraic & formal-series identities of the M_tower

Front F9 of epic `qou-mfx2` (PR #10489) and `qou-dk7p` §7c split.

* `radial_weights_cleared_geom` (`[CommRing R]`): `(1 - p²) Σ_{m < M} p^{2m+1} = p (1 - p^{2M})`.
* `radial_weights_powerSeries` (`[CommRing R]`, `PowerSeries R`): in `R⟦p⟧` (`p = q⁻¹`),
  `(1 - p²) · Σ_{m ≥ 0} p^{2m+1} = p`, i.e., multiplying by `h = p⁻¹(1 - p²) = q - q⁻¹`
  normalises the total Verma / radial weight to `1` without `ℝ` or `HasSum`.
* `markov_param_convD_units` (`[CommRing R]`, `q : Rˣ`, `q² + 1` a unit):
  `q − 1/(q + q⁻¹) = q³/(q² + 1)`.

The archimedean `HasSum` specialization on `ℝ` (`q > 1`) lives in
`QOU/Transcendental/QCalculus/MTowerPrefactorReal.lean`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MTowerPrefactor

/-- Cleared finite radial geometric identity over **every** `[CommRing R]`:
`(1 − p²) · Σ_{m < M} p^{2m+1} = p · (1 − p^{2M})`. -/
theorem radial_weights_cleared_geom {R : Type*} [CommRing R] (p : R) (M : ℕ) :
    (1 - p ^ 2) * (∑ m ∈ Finset.range M, p ^ (2 * m + 1)) = p * (1 - p ^ (2 * M)) := by
  induction M with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    ring

/-- Formal radial weight series $\sum_{m \ge 0} p^{2m+1} \in R⟦p⟧$ over `[CommRing R]`. -/
def formalRadialWeightSeries (R : Type*) [CommRing R] : PowerSeries R :=
  PowerSeries.mk fun d => if d % 2 = 1 then 1 else 0

/-- Formal Verma / radial normalization over **every** `[CommRing R]`:
$(1 - X^2) \cdot \sum_{m \ge 0} X^{2m+1} = X$ in `PowerSeries R` (`X = q⁻¹`). -/
theorem one_sub_sq_mul_formalRadialWeightSeries (R : Type*) [CommRing R] :
    (1 - PowerSeries.X ^ 2) * formalRadialWeightSeries R = PowerSeries.X := by
  ext d
  rw [sub_mul, one_mul, map_sub, PowerSeries.coeff_X_pow_mul', formalRadialWeightSeries,
    PowerSeries.coeff_mk, PowerSeries.coeff_X]
  by_cases hd2 : 2 ≤ d
  · rw [if_pos hd2, PowerSeries.coeff_mk]
    have hpar : (d - 2) % 2 = d % 2 := by omega
    have hd1 : d ≠ 1 := by omega
    rw [hpar, if_neg hd1, sub_self]
  · rw [if_neg hd2, sub_zero]
    rcases d with _ | _ | d
    · simp
    · simp
    · omega

/-- The convention-D Markov parameter over any `[CommRing R]` with `q : Rˣ` and
`q² + 1 = e` a unit: `q − 1/[2] = q³/(q² + 1)`, `[2] = q + q⁻¹` (then a unit too). -/
theorem markov_param_convD_units {R : Type*} [CommRing R] (q e : Rˣ)
    (he : (e : R) = (q : R) ^ 2 + 1) :
    (q : R) - Ring.inverse ((q : R) + ↑q⁻¹) = (q : R) ^ 3 * ↑e⁻¹ := by
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  have he' : (e : R) * ↑e⁻¹ = 1 := Units.mul_inv e
  have h1 : (q : R) + ↑q⁻¹ = ↑(e * q⁻¹) := by
    rw [Units.val_mul, he]; linear_combination (-(q : R)) * hq
  rw [h1, Ring.inverse_unit, mul_inv_rev, inv_inv, Units.val_mul]
  linear_combination (-(q : R)) * he' + ((q : R) * ↑e⁻¹) * he

end QOU.BraidKnot.MTowerPrefactor
