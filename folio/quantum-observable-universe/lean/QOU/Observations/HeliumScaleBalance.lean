import QOU.Observations.RydbergContentLadder
import Mathlib.Tactic.LinearCombination

/-!
# Helium from the two-electron scale balance

Ring level, no field, no fractions. The one-scale balance of hydrogen
(`RydbergContentLadder.scaleEnergy`, `scaleEnergy_at_min`) is extended to two electrons in a
common `1s` orbital of scale `s`, around a nucleus of charge `Z`:

  `E(s) = 2τ / s² − (2Z − J) κ / s`,

where `J` is the Coulomb (Green-function) pairing of the two `1s` densities at unit scale.

* `laplaceMoment k b = k! · b^(k+1)`: the radial moment `∫₀^∞ r^k e^{−r/b} dr`, written with
  the reciprocal `b` of the exponent so that no division appears.
* `density_normalised`, `nuclear_moment`: the unit-scale `1s` density `ρ(r) = 4 r² e^{−2r}` has
  total `1`, and `⟨1/r⟩ = 1`, when `2h = 1`.
* `pairMoment_mul_eight`: the pairing `J = ∬ ρ(r₁) ρ(r₂) / max(r₁, r₂)` (Newton's shell theorem
  for the spherical average of the Green function) is `5/8`: `8 J = 5`.
* `helium_balance_min`: the minimum of `E(s)` is `−(2Z − J)² κ² / (8τ)`.
* `helium_balance_hartree`: with `8J = 5` and the Hartree unit `E_h = κ²/(2τ)`,
  `256 · E_min = −(16Z − 5)² · E_h`, i.e. `E_min = −(Z − 5/16)² E_h` (`−729/256 E_h` at `Z = 2`).

**What is an input.** The two-electron energy functional itself: kinetic term the aether quantum
pressure of each electron, attraction and repulsion the Green function of the same Laplacian
(`RydbergPressureGreen.PressureGreenCoulomb`, extended to a pair of like charges with sign `+`),
in three dimensions, with both electrons in one symmetric orbital (spin singlet). The reduction
of `J` to the moments below is the shell theorem and the integral `∫ r^k e^{−ar} = k!/a^{k+1}`;
the Lean starts from the moments. No measured value enters.

## References

- [hylleraas1929] E. A. Hylleraas, *Neue Berechnung der Energie des Heliums im Grundzustande*,
  Z. Phys. 54 (1929) 347 (the screened `1s²` value `Z − 5/16`).
- [bethesalpeter1957] H. A. Bethe and E. E. Salpeter, *Quantum Mechanics of One- and Two-Electron
  Atoms* (1957), §32.
-/

set_option autoImplicit false

namespace QOU.Observations.HeliumScaleBalance

open QOU.Observations.RydbergContentLadder

variable {K : Type*} [CommRing K]

/-- The radial Laplace moment `∫₀^∞ r^k e^{−r/b} dr = k! · b^(k+1)`. -/
def laplaceMoment (k : ℕ) (b : K) : K := (k.factorial : K) * b ^ (k + 1)

/-- The unit-scale `1s` density `4 r² e^{−2r}` has total `1` (here `h` is `1/2`). -/
theorem density_normalised (h : K) (h2 : 2 * h = 1) : 4 * laplaceMoment 2 h = 1 := by
  unfold laplaceMoment
  norm_num [Nat.factorial]
  linear_combination (4 * h ^ 2 + 2 * h + 1) * h2

/-- `⟨1/r⟩ = 4 ∫ r e^{−2r} dr = 1` at unit scale. -/
theorem nuclear_moment (h : K) (h2 : 2 * h = 1) : 4 * laplaceMoment 1 h = 1 := by
  unfold laplaceMoment
  norm_num [Nat.factorial]
  linear_combination (2 * h + 1) * h2

/-- **The electron–electron pairing** at unit scale,
`J = 2 ∫ ρ(R)/R dR − 2 ∫ ρ(R)/R · e^{−2R}(1 + 2R + 2R²) dR`,
from the shell theorem and `∫₀^R ρ = 1 − e^{−2R}(1 + 2R + 2R²)`. The first integral is
`4·M₁(1/2)`, the second `4·(M₁ + 2M₂ + 2M₃)(1/4)`. -/
def pairMoment (h : K) : K :=
  2 * (4 * laplaceMoment 1 h) -
    2 * (4 * (laplaceMoment 1 (h ^ 2) + 2 * laplaceMoment 2 (h ^ 2) + 2 * laplaceMoment 3 (h ^ 2)))

/-- **`J = 5/8`.** -/
theorem pairMoment_mul_eight (h : K) (h2 : 2 * h = 1) : pairMoment h * 8 = 5 := by
  unfold pairMoment laplaceMoment
  norm_num [Nat.factorial]
  -- with x = 2h: 16(x² − 1) − 4(x⁴ − 1) − 4(x⁶ − 1) − 3(x⁸ − 1) = 0
  linear_combination
    (16 * (1 + 2 * h) - 4 * (1 + 2 * h + (2 * h) ^ 2 + (2 * h) ^ 3)
      - 4 * (1 + 2 * h + (2 * h) ^ 2 + (2 * h) ^ 3 + (2 * h) ^ 4 + (2 * h) ^ 5)
      - 3 * (1 + 2 * h + (2 * h) ^ 2 + (2 * h) ^ 3 + (2 * h) ^ 4 + (2 * h) ^ 5 + (2 * h) ^ 6
        + (2 * h) ^ 7)) * h2

/-- The two-electron scale functional `2τ/s² − (2Z − J)κ/s`. -/
noncomputable def heliumEnergy (τ κ Z J s : K) : K := scaleEnergy (2 * τ) ((2 * Z - J) * κ) s

/-- **Minimum of the two-electron balance**, at `s = 4τ/((2Z − J)κ)`. -/
theorem helium_balance_min (τ κ Z J : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ)
    (hκ : IsUnit ((2 * Z - J) * κ)) :
    heliumEnergy τ κ Z J (2 * (2 * τ) * Ring.inverse ((2 * Z - J) * κ)) =
      -((2 * Z - J) * κ) ^ 2 * Ring.inverse (4 * (2 * τ)) :=
  scaleEnergy_at_min _ _ h2 (h2.mul hτ) hκ

/-- **Helium in Hartree units.** With `8J = 5` and `E_h = κ²/(2τ)`:
`256 · E_min = −(16Z − 5)² E_h`, that is `E_min = −(Z − 5/16)² E_h`. -/
theorem helium_balance_hartree (τ κ Z J : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ)
    (hκ : IsUnit ((2 * Z - J) * κ)) (hJ : J * 8 = 5) :
    256 * heliumEnergy τ κ Z J (2 * (2 * τ) * Ring.inverse ((2 * Z - J) * κ)) =
      -(16 * Z - 5) ^ 2 * (κ ^ 2 * Ring.inverse (2 * τ)) := by
  rw [helium_balance_min τ κ Z J h2 hτ hκ]
  have h8 := Ring.mul_inverse_cancel _ ((h2.mul h2).mul (h2.mul hτ))
  have h2' := Ring.mul_inverse_cancel _ (h2.mul hτ)
  rw [show (2 : K) * 2 * (2 * τ) = 4 * (2 * τ) by ring] at h8
  set I8 := Ring.inverse (4 * (2 * τ))
  set I2 := Ring.inverse (2 * τ)
  -- I2 = 4·I8, and 8(2Z − J) = 16Z − 5
  have hI : I2 = 4 * I8 := by linear_combination (-I2) * h8 + (4 * I8) * h2'
  rw [hI]
  have hz : 8 * (2 * Z - J) = 16 * Z - 5 := by linear_combination (-1 : K) * hJ
  rw [← hz]
  ring

/-- **Ionisation of the balance.** Against the hydrogen-like ion (`−Z² E_h/2`), the two-electron
balance at `J = 5/8` gives `256 · (E_ion − E_min) = ((16Z − 5)² − 128 Z²) · E_h`
(`217/256 E_h` at `Z = 2`). Stated as the ring identity behind it. -/
theorem helium_ionisation_numerator (Z : K) :
    (16 * Z - 5) ^ 2 - 128 * Z ^ 2 = 128 * Z ^ 2 - 160 * Z + 25 := by ring

end QOU.Observations.HeliumScaleBalance
