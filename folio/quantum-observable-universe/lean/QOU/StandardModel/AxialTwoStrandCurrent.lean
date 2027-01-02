import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The closure-trace factor of the axial coupling and a two-strand current

`T = [3]_q`. On the mirror-invariant nucleon, with covariant currents, the one-strand axial
coupling per unit of isospin charge is `g` with `T (T - 1) g = T² + 1`
(`NucleonCovariantAxial.axial_over_charge`). A covariant two-strand axial current (spin on one
strand, isospin on another) has the element `-1/T` per unit of charge, for every transport
(exact symbolic check `computations/probes/nucleon_covariant_one_body/two_strand_check.py`). With strength `κ` the coupling is `gA`,
`T gA = T g - κ`.

* `factor_one_iff`: the coupling equals `g` exactly when `κ = 0` (given `T` is not a zero divisor).
* `every_value`: every value of `gA` occurs for some `κ`, so the factor is free once two-strand
  currents are allowed.
* `kappa_of_closure_factor`: the closure-trace factor `gA = g T/(T + 1)` (that is `T/[2]²`) needs
  `(T² - 1) κ = T² + 1`. This is what the factor would require, not a derivation of it.
Everything is over a commutative ring.
-/

namespace QOU.StandardModel.AxialTwoStrandCurrent

variable {R : Type*} [CommRing R]

theorem factor_one_iff (T g gA κ : R) (hT : ∀ c : R, T * c = 0 → c = 0)
    (h : T * gA = T * g - κ) : gA = g ↔ κ = 0 := by
  constructor
  · rintro rfl; linear_combination h
  · intro hk
    apply sub_eq_zero.1
    apply hT
    rw [hk] at h
    linear_combination h

theorem every_value (T g t : R) : ∃ κ : R, T * t = T * g - κ :=
  ⟨T * g - T * t, by ring⟩

theorem kappa_of_closure_factor (T g gA κ : R) (hg : T * (T - 1) * g = T ^ 2 + 1)
    (hc : (T + 1) * gA = T * g) (h : T * gA = T * g - κ) :
    (T ^ 2 - 1) * κ = T ^ 2 + 1 := by
  linear_combination (T ^ 2 - 1) * h - (T - 1) * T * hc + hg

end QOU.StandardModel.AxialTwoStrandCurrent
