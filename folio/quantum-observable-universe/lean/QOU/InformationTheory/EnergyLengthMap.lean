import QOU.InformationTheory.UnifiedClockScaleLayers

/-!
# The energy-to-length map

Statement over any commutative ring (zero empirical literals, zero `sorry`) of the
map that turns a model energy into a model length. It is the information-theoretic route
asked for in the energy-scale thread (owner, 2026-11-27): *"Derive the general map from model
energies to lengths, then read the radius off it."*

## What is proved

1. **The map is forced up to one constant (`scaleCovariant_eq_inv`).** Any map `L : K → K`
   that is covariant under energy rescaling, `L (c * E) = c⁻¹ * L E` for every unit `c`,
   has the form `L E = L 1 / E`. No other functional form is available.
2. **The constant is the Layer-I action–speed product (`comptonLength`).** With
   `ℏ_q = 1 - q⁻¹` and `c_q = (q - 1)⁻¹` from `UnifiedClockScaleLayers` /
   `ReebLengthTimeAndLightConeEntropy`, the map is `ℓ_q(E) = ℏ_q · c_q / E`, and
   `ℏ_q · c_q = q⁻¹` exactly (`hbarQ_mul_causalSpeed`), so `ℓ_q(E) = 1 / (q · E)`
   (`comptonLength_eq`).
3. **Planck normalisation (`comptonLength_planckEnergy`).** At the Layer-I Planck energy
   `E_P := ℏ_q · c_q / ℓ_P` with `ℓ_P = 1`, the map returns `ℓ_P = 1`. So the internal unit
   system fixes the constant; nothing is chosen.
4. **Ratios carry no `q` and no calibration (`comptonLength_ratio`,
   `comptonLength_calibration_cancels`).** `ℓ_q(E₁) / ℓ_q(E₂) = E₂ / E₁`, and a Layer-III lab
   unit `L_cal` multiplies every length and cancels from every ratio.
5. **Information-count reading (`mlLength_eq`).** If an energy `E` allows at most
   `κ · E · T / ℏ_q` distinguishable state changes in time `T` (a Margolus–Levitin-type count
   with a dimensionless constant `κ > 0`), and a signal crosses `c_q · T` in that time, then the
   length per distinguishable change is `ℓ_q(E) / κ`. The count supplies only the constant `κ`.
   Its value (`π/2` for Margolus–Levitin, `1` for the Compton convention) is a convention of
   the count and is carried as a parameter, not chosen against any target.
6. **Bound states need a second input (`BekensteinSaturationConjecture`).** A radius is not
   `ℓ_q(E)` alone. The Bekenstein form `R ≥ S · ℓ_q(E) / κ_B` relates radius, energy and an
   entropy `S`. That the *inequality* bounds the dimensionless ratio `R / ℓ_q(E)` from below is
   proved (`radius_ratio_ge_of_bekenstein`). That a ground state *saturates* it is **not**
   proved; it is isolated as the zero-instance Rule-13a conjecture class
   `BekensteinSaturationConjecture`, from which `R / ℓ_q(E) = S / κ_B` follows sorry-free
   (`radius_ratio_of_saturation`).

## What is not claimed

* No numerical value of `q` is used. Deriving `q₀` is out of scope and forbidden.
* No radius is fitted. Converting `ℓ_q(E)` to femtometres needs the measured reduced Compton
  length of the energy unit, and that enters only at the comparison boundary (Layer III).
* The measured proton radius is about four proton reduced Compton lengths. This is a known
  coincidence. No construction in this file was selected with that number in view.

-- Ref: [leitner2026] information-theory, rem:spacetime-length-distance-layers
-- Ref: [margolus1998] Margolus & Levitin, Physica D 120 (1998), 188–195.
-- Ref: [bekenstein1981] Bekenstein, Phys. Rev. D 23 (1981), 287–298.
-/

namespace QOU.InformationTheory.EnergyLengthMap

open QOU.InformationTheory.UnifiedClockScaleLayers

section GenericRing

variable {K : Type*} [CommRing K]

/-! ### 1. The functional form is forced -/

/-- A map from energies to lengths is **scale covariant** when rescaling the energy by a unit
`c` rescales the length by `c⁻¹`. -/
def ScaleCovariant (L : K → K) : Prop :=
  ∀ c E : K, IsUnit c → L (c * E) = Ring.inverse c * L E

/-- **The form is forced.** A scale-covariant map is `E ↦ L 1 / E` on units. -/
theorem scaleCovariant_eq_inv {L : K → K} (hL : ScaleCovariant L) {E : K} (hE : IsUnit E) :
    L E = L 1 * Ring.inverse E := by
  have h := hL E 1 hE
  rw [mul_one] at h
  rw [h, mul_comm]

/-- Conversely, every map `E ↦ C / E` is scale covariant. -/
theorem scaleCovariant_div (C : K) : ScaleCovariant (fun E : K => C * Ring.inverse E) := by
  intro c E hc
  simp only
  rw [Ring.mul_inverse_rev]
  ring

/-! ### 2. The constant is `ℏ_q · c_q` -/

/-- Layer-I causal speed `c_q = (q - 1)⁻¹` (Lieb–Robinson cone slope). -/
noncomputable def causalSpeed (q : K) : K := Ring.inverse (q - 1)

/-- The exact Layer-I identity `ℏ_q · c_q = q⁻¹`. -/
theorem hbarQ_mul_causalSpeed {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    hbarQ q * causalSpeed q = Ring.inverse q := by
  unfold causalSpeed
  linear_combination Ring.inverse q * Ring.inverse (q - 1) * mul_hbarQ hq
    + Ring.inverse q * Ring.mul_inverse_cancel _ hq1
    - hbarQ q * Ring.inverse (q - 1) * Ring.mul_inverse_cancel q hq

/-- **The energy-to-length map** `ℓ_q(E) = ℏ_q · c_q / E`. -/
noncomputable def comptonLength (q E : K) : K := hbarQ q * causalSpeed q * Ring.inverse E

/-- `ℓ_q(E) = 1 / (q · E)`. -/
theorem comptonLength_eq {q : K} (E : K) (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    comptonLength q E = Ring.inverse (q * E) := by
  unfold comptonLength
  rw [hbarQ_mul_causalSpeed hq hq1, Ring.mul_inverse_rev, mul_comm]

/-- The map is scale covariant, so by `scaleCovariant_eq_inv` it is the unique such map with
constant `ℏ_q · c_q`. -/
theorem comptonLength_scaleCovariant (q : K) : ScaleCovariant (comptonLength q) := by
  intro c E hc
  exact scaleCovariant_div (hbarQ q * causalSpeed q) c E hc

/-- The length of a unit energy is a unit. -/
theorem comptonLength_isUnit {q E : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) (hE : IsUnit E) :
    IsUnit (comptonLength q E) := by
  rw [comptonLength_eq E hq hq1]
  exact (hq.mul hE).ringInverse

/-! ### 3. Planck normalisation -/

/-- Layer-I Planck length, `ℓ_P = 1` (`normalisedCircuitLength`). -/
def planckLength : K := 1

/-- Layer-I Planck energy `E_P = ℏ_q · c_q / ℓ_P`. -/
noncomputable def planckEnergy (q : K) : K :=
  hbarQ q * causalSpeed q * Ring.inverse planckLength

/-- `E_P = q⁻¹`. -/
theorem planckEnergy_eq {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    planckEnergy q = Ring.inverse q := by
  unfold planckEnergy planckLength
  rw [Ring.inverse_one, mul_one, hbarQ_mul_causalSpeed hq hq1]

/-- **The map sends the Planck energy to the Planck length.** The constant of the map is fixed
by the internal unit system, not chosen. -/
theorem comptonLength_planckEnergy {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    comptonLength q (planckEnergy q) = planckLength := by
  rw [comptonLength_eq _ hq hq1, planckEnergy_eq hq hq1, Ring.mul_inverse_cancel q hq,
    Ring.inverse_one]
  rfl

/-! ### 4. Ratios -/

/-- **Length ratios are energy ratios inverted**, with no `q` left. -/
theorem comptonLength_ratio {q E₁ E₂ : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (h₂ : IsUnit E₂) :
    comptonLength q E₁ * Ring.inverse (comptonLength q E₂) = E₂ * Ring.inverse E₁ := by
  rw [comptonLength_eq _ hq hq1, comptonLength_eq _ hq hq1,
    QOU.Core.RingInverse.inverse_inverse_of_isUnit (hq.mul h₂), Ring.mul_inverse_rev]
  linear_combination E₂ * Ring.inverse E₁ * Ring.mul_inverse_cancel q hq

/-- **A lab unit cancels.** Multiplying every model length by a unit calibration `L_cal` leaves
every ratio unchanged. -/
theorem comptonLength_calibration_cancels {q E₁ E₂ Lcal : K} (hL : IsUnit Lcal) :
    (Lcal * comptonLength q E₁) * Ring.inverse (Lcal * comptonLength q E₂) =
      comptonLength q E₁ * Ring.inverse (comptonLength q E₂) := by
  rw [Ring.mul_inverse_rev]
  linear_combination comptonLength q E₁ * Ring.inverse (comptonLength q E₂)
    * Ring.mul_inverse_cancel _ hL

/-- **Lengths in the CAL-1 unit.** Every model length is a multiple of the length of the unit
energy: `ℓ_q(E) = (E_unit / E) · ℓ_q(E_unit)`. With `E_unit` the CAL-1 energy (`m_e c²`),
`ℓ_q(E_unit)` is the reduced Compton length of the unit, the only place a measured length
enters, and the multiplier `E_unit / E` is a ratio of model energies. -/
theorem comptonLength_in_unit {q E Eu : K} (hu : IsUnit Eu) :
    comptonLength q E = (Eu * Ring.inverse E) * comptonLength q Eu := by
  unfold comptonLength
  linear_combination -(hbarQ q * causalSpeed q * Ring.inverse E) * Ring.mul_inverse_cancel _ hu

/-! ### 5. The information-count reading -/

/-- Length per distinguishable state change: in time `T` an energy `E` allows
`κ · E · T / ℏ_q` changes, and a signal crosses `c_q · T`. -/
noncomputable def mlLength (κ q E T : K) : K :=
  (causalSpeed q * T) * Ring.inverse (κ * E * T * Ring.inverse (hbarQ q))

/-- **The count supplies only a constant.** The length per distinguishable change is
`ℓ_q(E) / κ`, independent of `T`. -/
theorem mlLength_eq {κ q E T : K} (hT : IsUnit T) (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    mlLength κ q E T = comptonLength q E * Ring.inverse κ := by
  unfold mlLength comptonLength
  rw [Ring.mul_inverse_rev, QOU.Core.RingInverse.inverse_inverse_of_isUnit (hbarQ_isUnit hq hq1),
    Ring.mul_inverse_rev, Ring.mul_inverse_rev]
  linear_combination causalSpeed q * hbarQ q * Ring.inverse κ * Ring.inverse E
    * Ring.mul_inverse_cancel _ hT

end GenericRing

/-! ### 6. Bound states: the Bekenstein form -/

section OrderedRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The Bekenstein-form inequality: a region of radius `R` holding a state of energy `E` and
entropy `S` satisfies `R ≥ S · ℓ_q(E) / κ_B`. Carried as a hypothesis, not asserted. -/
def BekensteinBound (κB q E S R : K) : Prop := S * comptonLength q E * Ring.inverse κB ≤ R

/-- **The dimensionless radius is bounded below by the entropy.** -/
theorem radius_ratio_ge_of_bekenstein {κB q E S R : K}
    (hℓ : 0 < comptonLength q E) (hu : IsUnit (comptonLength q E))
    (h : BekensteinBound κB q E S R) :
    S * Ring.inverse κB ≤ R * Ring.inverse (comptonLength q E) := by
  unfold BekensteinBound at h
  have hi := (QOU.Core.RingInverse.inverse_pos_of_pos hℓ hu).le
  calc S * Ring.inverse κB
      = S * comptonLength q E * Ring.inverse κB * Ring.inverse (comptonLength q E) := by
        linear_combination -(S * Ring.inverse κB) * Ring.mul_inverse_cancel _ hu
    _ ≤ R * Ring.inverse (comptonLength q E) := mul_le_mul_of_nonneg_right h hi

/-- **Rule-13a conjecture class (zero instances).** A ground state of energy `E` and entropy
`S` saturates the Bekenstein form. No instance is constructed anywhere; the class names the
missing principle so that its consequences can be stated sorry-free. -/
class BekensteinSaturationConjecture (κB q E S R : K) : Prop where
  saturates : R = S * comptonLength q E * Ring.inverse κB

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Under saturation, the dimensionless radius is the entropy over `κ_B`. -/
theorem radius_ratio_of_saturation {κB q E S R : K}
    (hℓ : IsUnit (comptonLength q E)) [h : BekensteinSaturationConjecture κB q E S R] :
    R * Ring.inverse (comptonLength q E) = S * Ring.inverse κB := by
  rw [h.saturates]
  linear_combination S * Ring.inverse κB * Ring.mul_inverse_cancel _ hℓ

end OrderedRing

/-! ### 7. The isospin Casimir gap is `[3]_q`

On spin `j`, `h²C = q^(2j+1) + q^-(2j+1)` with `h = q - q⁻¹`. The gap of the quantum Casimir
`C` between isospin `3/2` and `1/2` on three strands is exactly `[3]_q = q² + 1 + q⁻²`,
with classical value `3 = 15/4 - 3/4`. It is positive for `q > 0`, so the isospin-`3/2`
state lies above the isospin-`1/2` state. -/

section CasimirGap

variable {K : Type*} [CommRing K]

/-- The gap of `h²C` between `2j + 1 = 4` and `2j + 1 = 2`. -/
noncomputable def casimirGapH2 (q : K) : K :=
  (q ^ 4 + Ring.inverse q ^ 4) - (q ^ 2 + Ring.inverse q ^ 2)

/-- **`Δ(h²C) = [3]_q · h²`.** -/
theorem casimirGapH2_eq {q : K} (hq : IsUnit q) :
    casimirGapH2 q = (q ^ 2 + 1 + Ring.inverse q ^ 2) * (q - Ring.inverse q) ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  unfold casimirGapH2
  generalize Ring.inverse q = u at *
  linear_combination (2 * q ^ 2 + 2 * u ^ 2 - 2 * q * u) * e

/-- **The Casimir gap is `[3]_q`.** -/
theorem casimirGap_eq_qint3 {q : K} (hq : IsUnit q) (hh : IsUnit (q - Ring.inverse q)) :
    casimirGapH2 q * Ring.inverse (q - Ring.inverse q) ^ 2
      = q ^ 2 + 1 + Ring.inverse q ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hh
  rw [casimirGapH2_eq hq]
  generalize Ring.inverse (q - Ring.inverse q) = v at *
  linear_combination (q ^ 2 + 1 + Ring.inverse q ^ 2) * ((q - Ring.inverse q) * v + 1) * e

end CasimirGap

end QOU.InformationTheory.EnergyLengthMap
