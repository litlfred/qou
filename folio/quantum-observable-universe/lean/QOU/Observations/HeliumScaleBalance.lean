import QOU.Observations.RydbergContentLadder
import Mathlib.Tactic.LinearCombination

/-!
# Helium from the two-electron scale balance

Ring level, no field, no fractions. The one-scale balance of hydrogen
(`RydbergContentLadder.scaleEnergy`, `scaleEnergy_at_min`) is extended to two electrons in a
common `1s` orbital of scale `s`, around a nucleus of charge `Z`:

  `E(s) = 2τ / s² − (2Z − J) κ / s`,

where `J` is the Coulomb (Green-function) pairing of the two `1s` densities at unit scale.

* `OneSMoments`: the radial moments `M = ∫₀^∞ r^k e^{−ar} dr`, given by `a^(k+1) · M = k!`
  (no division, no `1/2`).
* `density_normalised`, `nuclear_moment`: the unit-scale `1s` density `ρ(r) = 4 r² e^{−2r}` has
  total `1`, and `⟨1/r⟩ = 1`.
* `pairMoment_mul_eight`: the pairing `J = ∬ ρ(r₁) ρ(r₂) / max(r₁, r₂)` (Newton's shell theorem
  for the spherical average of the Green function) is `5/8`: `8 J = 5`.
* `helium_balance_min`: the minimum of `E(s)` is `−(2Z − J)² κ² / (8τ)`.
* `helium_balance_hartree`: with `8J = 5` and the Hartree unit `E_h = κ²/(2τ)`,
  `256 · E_min = −(16Z − 5)² · E_h`, i.e. `E_min = −(Z − 5/16)² E_h` (`−729/256 E_h` at `Z = 2`).
* `helium_balance_of_moments`: the same with `J` the pairing computed from the moments.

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

/-- **Radial Laplace moments, without division.** `M` is the moment
`∫₀^∞ r^k e^{−a r} dr` exactly when `a^(k+1) · M = k!`; the five moments used below are taken
as data with these defining identities (`a = 2` for one density, `a = 4` for the product of two). -/
structure OneSMoments (K : Type*) [CommRing K] where
  /-- `∫ r e^{−2r}` -/
  m1a2 : K
  /-- `∫ r² e^{−2r}` -/
  m2a2 : K
  /-- `∫ r e^{−4r}` -/
  m1a4 : K
  /-- `∫ r² e^{−4r}` -/
  m2a4 : K
  /-- `∫ r³ e^{−4r}` -/
  m3a4 : K
  h1a2 : 2 ^ 2 * m1a2 = 1
  h2a2 : 2 ^ 3 * m2a2 = 2
  h1a4 : 4 ^ 2 * m1a4 = 1
  h2a4 : 4 ^ 3 * m2a4 = 2
  h3a4 : 4 ^ 4 * m3a4 = 6

variable (M : OneSMoments K)

/-- The unit-scale `1s` density `4 r² e^{−2r}` has total `1`. -/
theorem density_normalised (h2 : IsUnit (2 : K)) : 4 * M.m2a2 = 1 := by
  apply h2.mul_left_cancel
  linear_combination M.h2a2

/-- `⟨1/r⟩ = 4 ∫ r e^{−2r} dr = 1` at unit scale. -/
theorem nuclear_moment : 4 * M.m1a2 = 1 := by
  linear_combination M.h1a2

/-- **The electron–electron pairing** at unit scale,
`J = 2 ∫ ρ(R)/R dR − 2 ∫ ρ(R)/R · e^{−2R}(1 + 2R + 2R²) dR`,
from the shell theorem and `∫₀^R ρ = 1 − e^{−2R}(1 + 2R + 2R²)`. The first integral is
`4·M₁(a = 2)`, the second `4·(M₁ + 2M₂ + 2M₃)(a = 4)`. -/
def pairMoment : K :=
  2 * (4 * M.m1a2) - 2 * (4 * (M.m1a4 + 2 * M.m2a4 + 2 * M.m3a4))

/-- **`J = 5/8`**, with the denominator cleared: `8 J = 5` when `2` is a unit. -/
theorem pairMoment_mul_eight (h2 : IsUnit (2 : K)) : pairMoment M * 8 = 5 := by
  have h16 : IsUnit (16 : K) := by
    have := (h2.pow 4); norm_num at this; exact this
  apply h16.mul_left_cancel
  unfold pairMoment
  linear_combination (256 : K) * M.h1a2 - 64 * M.h1a4 - 32 * M.h2a4 - 8 * M.h3a4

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

/-- **Helium from the moments.** The balance with `J` the `1s` pairing of `OneSMoments`:
`256 · E_min = −(16Z − 5)² E_h`. -/
theorem helium_balance_of_moments (τ κ Z : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ)
    (hκ : IsUnit ((2 * Z - pairMoment M) * κ)) :
    256 * heliumEnergy τ κ Z (pairMoment M) (2 * (2 * τ) * Ring.inverse ((2 * Z - pairMoment M) * κ)) =
      -(16 * Z - 5) ^ 2 * (κ ^ 2 * Ring.inverse (2 * τ)) :=
  helium_balance_hartree τ κ Z _ h2 hτ hκ (pairMoment_mul_eight M h2)

/-- **It is the minimum.** Over an ordered ring, for every scale `s > 0`, the two-electron
balance is at least `−(2Z − J)² κ² / (8τ)`, the value attained in `helium_balance_min`. -/
theorem helium_balance_ge {K' : Type*} [CommRing K'] [LinearOrder K'] [IsStrictOrderedRing K']
    (τ κ Z J s : K') (hτ : 0 < τ) (h8 : IsUnit (4 * (2 * τ))) (hs : IsUnit s) :
    -((2 * Z - J) * κ) ^ 2 * Ring.inverse (4 * (2 * τ)) ≤ heliumEnergy τ κ Z J s :=
  scaleEnergy_ge _ _ _ (by positivity) h8 hs

/-- **Helium, bundled.** With the moments of `OneSMoments`: `8J = 5`, the balance is bounded
below by its value at the critical scale for every `s > 0`, and that value is
`−(16Z − 5)² E_h / 256`. -/
theorem helium_scale_balance_statement {K' : Type*} [CommRing K'] [LinearOrder K']
    [IsStrictOrderedRing K'] (M : OneSMoments K') (τ κ Z : K') (hτ : 0 < τ)
    (hτu : IsUnit τ) (h2 : IsUnit (2 : K')) (hκ : IsUnit ((2 * Z - pairMoment M) * κ)) :
    pairMoment M * 8 = 5 ∧
    (∀ s : K', 0 < s → IsUnit s →
      heliumEnergy τ κ Z (pairMoment M) (2 * (2 * τ) * Ring.inverse ((2 * Z - pairMoment M) * κ))
        ≤ heliumEnergy τ κ Z (pairMoment M) s) ∧
    256 * heliumEnergy τ κ Z (pairMoment M)
        (2 * (2 * τ) * Ring.inverse ((2 * Z - pairMoment M) * κ)) =
      -(16 * Z - 5) ^ 2 * (κ ^ 2 * Ring.inverse (2 * τ)) := by
  have h4 : IsUnit (4 : K') := by
    have := h2.mul h2; rwa [show (2 : K') * 2 = 4 by norm_num] at this
  have h8 : IsUnit (4 * (2 * τ)) := h4.mul (h2.mul hτu)
  refine ⟨pairMoment_mul_eight M h2, fun s _ hs => ?_, helium_balance_of_moments M τ κ Z h2 hτu hκ⟩
  rw [helium_balance_min τ κ Z _ h2 hτu hκ]
  exact helium_balance_ge τ κ Z _ s hτ h8 hs

end QOU.Observations.HeliumScaleBalance
