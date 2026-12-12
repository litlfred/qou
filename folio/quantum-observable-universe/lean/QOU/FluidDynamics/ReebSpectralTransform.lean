import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Spectral transform and duality of the Reeb-lattice response (conjecture class)

Issue #13844, preregistration `docs/audits/diatomic/2026-12-12-spectral-transform-preregistration.md`.
Generic commutative ring `R` with `q * qi = 1`; no division, no measured value.

* **Transform.** `T f = ∑ f x · Xˣ` (formal power series); the inverse is coefficient extraction
  (`coeff_transform`).
* **Symbol.** The second-difference operator on the dilation lattice has symbol
  `q z² − 2 z + qi = qi (q z − 1)²` (`symbol_eq`): a double zero at `z = qi`, and its value
  at `z = 1` is the pressure `q + qi − 2`.
* **Response.** The unit-hit response `(1 − qX)⁻²` has coefficients `(p + 1) q^p`
  (`double_pole_response`); with the Reeb weight `q^p` stripped the shell profile is linear
  in `p`.
* **Duality.** Inverting the weight (`q ↔ qi`, Tait/Kron inversion) exchanges the symbols
  (`symbol_dual`).
* **Conjecture class** `BackscatterLengthIsCompton`: the unit step of the lattice is the reduced
  Compton length of CAL-1. Open: no instance.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ReebSpectralTransform

open PowerSeries

variable {R : Type*} [CommRing R]

/-- Spectral transform of a lattice signal. -/
noncomputable def transform (f : ℕ → R) : PowerSeries R := PowerSeries.mk f

/-- Inverse transform: coefficient extraction. -/
theorem coeff_transform (f : ℕ → R) (x : ℕ) : coeff x (transform f) = f x := by
  simp [transform]

/-- Symbol of the dilation-lattice second difference (times `z`). -/
def symbol (q qi z : R) : R := q * z ^ 2 - 2 * z + qi

/-- The symbol has a double zero at `z = qi`: `q z² − 2 z + qi = qi (q z − 1)²`. -/
theorem symbol_eq (q qi z : R) (h : q * qi = 1) : symbol q qi z = qi * (q * z - 1) ^ 2 := by
  unfold symbol
  linear_combination (-(q * z ^ 2 - 2 * z)) * h

/-- At `z = 1` the symbol is the bulk pressure `q + qi − 2`. -/
theorem symbol_one (q qi : R) : symbol q qi 1 = q + qi - 2 := by
  unfold symbol; ring

/-- Duality: with inverted weight the double zero moves from `qi` to `q`. -/
theorem symbol_dual (q qi z : R) (h : q * qi = 1) :
    symbol qi q z = q * (qi * z - 1) ^ 2 :=
  symbol_eq qi q z (by rw [mul_comm]; exact h)

/-- The response series `∑ (p+1) q^p Xᵖ`. -/
noncomputable def response (q : R) : PowerSeries R := PowerSeries.mk fun p => ((p : R) + 1) * q ^ p

/-- It is the inverse of `(1 − qX)²`. -/
theorem double_pole_response (q : R) :
    (1 - C q * X) ^ 2 * response q = 1 := by
  ext n
  rcases n with _ | _ | n
  · simp [response, sq, mul_sub, sub_mul, coeff_one]
  · simp [response, sq, mul_sub, sub_mul, coeff_one, coeff_succ_X_mul, coeff_C_mul]
    ring
  · have : (1 - C q * X) ^ 2 = 1 - C (2 * q) * X + C (q ^ 2) * X ^ 2 := by
      simp only [map_mul, map_ofNat, map_pow]; ring
    rw [this]
    simp [sub_mul, add_mul, mul_assoc, coeff_C_mul, coeff_succ_X_mul, coeff_X_pow_mul', response]
    push_cast
    ring

/-- Conjecture: the unit step of the lattice is the reduced Compton length of CAL-1, so a bond
length is `|Q| · ƛ_C · profile`. `compton` is carried as data; no value is assumed. -/
class BackscatterLengthIsCompton (R : Type*) [CommRing R] (q qi : R) where
  compton : R
  profile : ℕ → R
  conj : q * qi = 1
  unit_profile : profile 1 = 1
  length : ℕ → R
  length_eq : ∀ p, length p = (q + qi - 2) * compton * profile p

theorem unit_length {q qi : R} [BackscatterLengthIsCompton R q qi] :
    BackscatterLengthIsCompton.length (q := q) (qi := qi) 1
      = (q + qi - 2) * BackscatterLengthIsCompton.compton (q := q) (qi := qi) := by
  rw [BackscatterLengthIsCompton.length_eq, BackscatterLengthIsCompton.unit_profile (q := q) (qi := qi)]
  ring

end QOU.FluidDynamics.ReebSpectralTransform
