import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The closure-trace factor of the axial coupling and a two-strand current

`T = [3]_q`. On the mirror-invariant nucleon, with covariant currents, the one-strand axial
coupling per unit of isospin charge is `g` with `T (T - 1) g = T² + 1`
(`NucleonCovariantAxial.axial_over_charge`). A covariant two-strand axial current (spin on one
strand, isospin on another) has the element `-1/T` per unit of charge, for each of the four braid transports
(exact symbolic check `computations/probes/nucleon_covariant_one_body/two_strand_check.py`). With strength `κ` the coupling is `gA`,
`T gA = T g - κ`.

* `factor_one_iff`: the coupling equals `g` exactly when `κ = 0` (given `T` is not a zero divisor).
* `every_value`: every value of `gA` occurs for some `κ`, so the factor is free once two-strand
  currents are allowed.
* `kappa_of_closure_factor`: the closure-trace factor `gA = g T/(T + 1)` (that is `T/[2]²`) needs
  `(T² - 1) κ = T² + 1`. This is what the factor would require, not a derivation of it.
Everything is over a commutative ring.
-/

set_option autoImplicit false

namespace QOU.StandardModel.AxialTwoStrandCurrent

variable {R : Type*} [CommRing R]

/-- The coupling equals the one-strand value exactly when the two-strand strength is zero. -/
theorem factor_one_iff (T g gA κ : R) (hT : ∀ c : R, T * c = 0 → c = 0)
    (h : T * gA = T * g - κ) : gA = g ↔ κ = 0 := by
  constructor
  · rintro rfl; linear_combination h
  · intro hk
    apply sub_eq_zero.1
    apply hT
    rw [hk] at h
    linear_combination h

/-- Every value of the coupling occurs for some two-strand strength. -/
theorem every_value (T g t : R) : ∃ κ : R, T * t = T * g - κ :=
  ⟨T * g - T * t, by ring⟩

/-- The closure-trace factor `T/(T + 1) = [3]/[2]²` needs `(T² - 1) κ = T² + 1`. -/
theorem kappa_of_closure_factor (T g gA κ : R) (hg : T * (T - 1) * g = T ^ 2 + 1)
    (hc : (T + 1) * gA = T * g) (h : T * gA = T * g - κ) :
    (T ^ 2 - 1) * κ = T ^ 2 + 1 := by
  linear_combination (T ^ 2 - 1) * h - (T - 1) * T * hc + hg

/-- **One element for two channels.** On the nucleon every (adjoint, adjoint) current is a multiple of
one operator (`prop:nucleon-q-tensor-element`), so the magnetic and the axial element per unit of
charge are the one-strand value less their own two-strand strengths. They are equal exactly when the
two strengths are equal. -/
theorem shared_iff_equal_strength (T g GM GA κM κA : R) (hT : ∀ c : R, T * c = 0 → c = 0)
    (hM : T * GM = T * g - κM) (hA : T * GA = T * g - κA) : GM = GA ↔ κM = κA := by
  constructor
  · rintro rfl; linear_combination hM - hA
  · intro hk
    apply sub_eq_zero.1
    apply hT
    rw [hk] at hM
    linear_combination hM - hA

/-- **The constant `5/3` away from `q² = 1`.** If the coupling per unit of charge is the constant `5/3`
at every `q`, the two-strand strength is `3 (T - 1) κ = -(2T + 1)(T - 3)`: zero at `T = 3`
(that is `q² = 1`) and nonzero otherwise when `2T + 1` and `T - 3` are not zero divisors. -/
theorem kappa_of_constant_five_thirds (T g G κ : R) (hg : T * (T - 1) * g = T ^ 2 + 1)
    (hG : 3 * G = 5) (h : T * G = T * g - κ) :
    3 * (T - 1) * κ = -((2 * T + 1) * (T - 3)) := by
  linear_combination 3 * (T - 1) * h + 3 * hg - T * (T - 1) * hG

end QOU.StandardModel.AxialTwoStrandCurrent
