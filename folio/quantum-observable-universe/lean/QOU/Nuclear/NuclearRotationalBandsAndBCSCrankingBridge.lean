/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Nuclear Wave-11: Rotational Bands (`R₄/₂ = 10/3`), BCS Inglis–Belyaev Superfluid
Moment of Inertia (`ℐ_irrot < ℐ_MB < ℐ_rig`), VMI Centrifugal Stretching, and
Mottelson–Valatin Coriolis Anti-Pairing Backbending

Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`
formalization (zero `ℝ`/`ℂ` imports, zero `[Field]`, zero `field_simp`, zero `Matrix`,
zero `Classical`, zero `noncomputable`, zero `sorry`, zero custom axioms) backing the
zero-fit Nuclear Wave-11 rotational-band, BCS Inglis–Belyaev superfluid moment of
inertia, Mariscotti–Scharff-Goldhaber–Buck VMI centrifugal stretching, and
Mottelson–Valatin Coriolis anti-pairing backbending bridge across rare-earth and
actinide benchmarks (`¹⁵⁴Sm`, `¹⁵⁸Gd`, `¹⁶⁶Er`, `¹⁷²Yb`, `²³²Th`, `²³⁸U`, plus
backbenders `¹⁵⁸Er`, `¹⁶²Er`).

-- Ref: [bohr-mottelson1975] A. Bohr and B. R. Mottelson, "Nuclear Structure, Vol. II: Nuclear Deformations", W. A. Benjamin (1975), Ch. 4 (axial-rotor spectrum `R₄/₂ = 10/3`, `R₆/₂ = 7`, `R₈/₂ = 12`, rigid vs irrotational inertia, Coriolis coupling).
-- Ref: [inglis1954] D. R. Inglis, "Particle Derivation of Nuclear Rotation Properties Associated with a Surface Wave", Phys. Rev. 96 (1954), 1059–1065 (cranking model yielding rigid-body inertia without pairing).
-- Ref: [belyaev1959] S. T. Belyaev, "Effect of Pairing Correlations on Nuclear Properties", Mat. Fys. Medd. Dan. Vid. Selsk. 31 (1959), no. 11 (BCS quasiparticle reduction of the cranking moment of inertia).
-- Ref: [migdal1959] A. B. Migdal, "Superfluidity and the moments of inertia of nuclei", Nucl. Phys. 13 (1959), 655–674 (closed-form superfluid interpolation `ℐ_MB = (1 - g) ℐ_rig + g ℐ_irrot` bridging irrotational flow and rigid rotation).
-- Ref: [mottelson-valatin1960] B. R. Mottelson and J. G. Valatin, "Effect of Nuclear Rotation on the Pairing Correlation", Phys. Rev. Lett. 5 (1960), 511–512 (Coriolis anti-pairing phase transition at critical angular frequency `ω_c`).
-- Ref: [mariscotti1969] M. A. J. Mariscotti, G. Scharff-Goldhaber, and B. Buck, "Phenomenological Analysis of Ground-State Bands in Even–Even Nuclei", Phys. Rev. 178 (1969), 1864–1887 (Variable Moment of Inertia cubic stationarity condition `2 C ℐ_J² (ℐ_J - ℐ₀) = J(J + 1)`).
-- Ref: [johnson1971] A. Johnson, H. Ryde, and J. Sztarkier, "Evidence for a 'Singularity' in the Nuclear Rotational Band Structure", Phys. Lett. B 34 (1971), 605–608 (discovery of backbending in rare-earth yrast bands).
-- Ref: [stephens-simon1972] F. S. Stephens and R. S. Simon, "Coriolis Effects in the Yrast States", Nucl. Phys. A 183 (1972), 257–284 (high-`j` `i₁₃/₂` neutron pair alignment mechanism for backbending).
-- Ref: [alaga1955] G. Alaga, K. Alder, A. Bohr, and B. R. Mottelson, "Intensity Rules for Beta and Gamma Transitions to Nuclear Rotational States", Dan. Mat. Fys. Medd. 29 (1955), no. 9 (`B(E2; 4⁺ → 2⁺) / B(E2; 2⁺ → 0⁺) = 10/7`).

## Contents

1. **Axial-Rotor Yrast Spectrum, Exact `R_{J/2}` Ratios, Second-Difference Constancy, & Vibrator Separation (§1):**
   Exact yrast ladder `E(J) = A_rot J(J + 1)` proving `3 E(4⁺) = 10 E(2⁺)`, `E(6⁺) = 7 E(2⁺)`,
   `E(8⁺) = 12 E(2⁺)`, `3 E(10⁺) = 55 E(2⁺)`, `E(12⁺) = 26 E(2⁺)`, exact `ΔJ = 2` gamma-ray
   spacing `E(J + 2) - E(J) = 2 A_rot (2 J + 3)`, exact constant second difference
   `E(J + 4) - 2 E(J + 2) + E(J) = 8 A_rot`, cleared Alaga rule `7 B(4→2) = 10 B(2→0)`,
   and strict separation from the harmonic vibrator (`10/3 - 2 = 4/3 > 0`).
2. **BCS Inglis–Belyaev / Migdal Superfluid Moment-of-Inertia Sandwich & Monotonicity (§2):**
   Strict Superfluid Sandwich Theorem `ℐ_irrot < ℐ_MB < ℐ_rig` for all `0 < g < 1`,
   exact boundary limits (`g = 0 ↦ ℐ_rig` above Coriolis anti-pairing; `g = 1 ↦ ℐ_irrot`
   in the strong-pairing limit), strict antitone monotonicity in the pairing factor `g`,
   and the exact half-gap midpoint `2 ℐ_MB = ℐ_rig + ℐ_irrot`.
3. **Mariscotti–Scharff-Goldhaber–Buck VMI Centrifugal Stretching & Series Softness (§3):**
   Exact VMI cubic stationarity polynomial `2 C ℐ_J² (ℐ_J - ℐ₀) = J(J + 1)` proving strict
   centrifugal stretching `ℐ₀ < ℐ_J` for every `J ≥ 2`, strict monotonicity `ℐ_{J₁} < ℐ_{J₂}`
   for `J₁ < J₂`, the exact polynomial energy-lowering identity
   `2 ℐ₀ ℐ_J (E_rig - E_VMI) = C ℐ_J (ℐ_J - ℐ₀)² (2 ℐ_J - ℐ₀) > 0`, and strict series-compliance
   softening `C_tot < C_β` and `C_tot < C_CAP` when Coriolis anti-pairing acts in series with
   quadrupole deformation stretching.
4. **Mottelson–Valatin Coriolis Anti-Pairing Transition & Backbending Criterion (§4):**
   Exact Routhian energy-balance crossover between superfluid (`ω² < ω_c²`) and unpaired
   rigid-body (`ω² > ω_c²`) phases, strict positivity of `ω_c²`, and the exact kinematic
   backbending jump theorem proving that any drop in `ΔE_γ(J + 2 → J) < ΔE_γ(J → J - 2)`
   forces a strict upward jump in the kinematic moment of inertia `ℐ⁽¹⁾`.
5. **Conditional Stage-`T2` Package (§5):**
   Bundled algebraic witnesses ready for composition with downstream nuclear-structure proofs.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NuclearRotationalBandsAndBCSCrankingBridge

/-! ## §1. Axial-Rotor Yrast Spectrum, Exact `R_{J/2}` Ratios, & Vibrator Separation -/

section AxialRotorSpectrum

variable {R : Type*} [CommRing R]

/-- Axial-rotor yrast energy `E(J) = A_rot * J * (J + 1)` for `K = 0` ground-state bands. -/
def rotationalEnergy (A_rot : R) (J : ℕ) : R :=
  A_rot * ((J : R) * ((J : R) + 1))

/-- **Exact cleared `R₄/₂ = 10/3` axial-rotor ratio:** `3 E(4⁺) = 10 E(2⁺)`. -/
theorem rotor_ratio_4_2_cleared (A_rot : R) :
    3 * rotationalEnergy A_rot 4 = 10 * rotationalEnergy A_rot 2 := by
  unfold rotationalEnergy
  push_cast
  ring

/-- **Exact `R₆/₂ = 7` axial-rotor ratio:** `E(6⁺) = 7 E(2⁺)`. -/
theorem rotor_ratio_6_2_exact (A_rot : R) :
    rotationalEnergy A_rot 6 = 7 * rotationalEnergy A_rot 2 := by
  unfold rotationalEnergy
  push_cast
  ring

/-- **Exact `R₈/₂ = 12` axial-rotor ratio:** `E(8⁺) = 12 E(2⁺)`. -/
theorem rotor_ratio_8_2_exact (A_rot : R) :
    rotationalEnergy A_rot 8 = 12 * rotationalEnergy A_rot 2 := by
  unfold rotationalEnergy
  push_cast
  ring

/-- **Exact cleared `R₁₀/₂ = 55/3` axial-rotor ratio:** `3 E(10⁺) = 55 E(2⁺)`. -/
theorem rotor_ratio_10_2_cleared (A_rot : R) :
    3 * rotationalEnergy A_rot 10 = 55 * rotationalEnergy A_rot 2 := by
  unfold rotationalEnergy
  push_cast
  ring

/-- **Exact `R₁₂/₂ = 26` axial-rotor ratio:** `E(12⁺) = 26 E(2⁺)`. -/
theorem rotor_ratio_12_2_exact (A_rot : R) :
    rotationalEnergy A_rot 12 = 26 * rotationalEnergy A_rot 2 := by
  unfold rotationalEnergy
  push_cast
  ring

/-- **Exact `ΔJ = 2` intraband E2 gamma-ray transition energy:**
`E(J + 2) - E(J) = 2 A_rot (2 J + 3)`. -/
theorem rotor_transition_energy_exact (A_rot : R) (J : ℕ) :
    rotationalEnergy A_rot (J + 2) - rotationalEnergy A_rot J =
      2 * A_rot * (2 * (J : R) + 3) := by
  unfold rotationalEnergy
  push_cast
  ring

/-- **Exact constant second-difference fingerprint of an axial rotor:**
`E(J + 4) - 2 E(J + 2) + E(J) = 8 A_rot`, independent of angular momentum `J`. -/
theorem rotor_second_difference_constant (A_rot : R) (J : ℕ) :
    rotationalEnergy A_rot (J + 4) - 2 * rotationalEnergy A_rot (J + 2) +
        rotationalEnergy A_rot J = 8 * A_rot := by
  unfold rotationalEnergy
  push_cast
  ring

/-- **Exact cleared Alaga rule for `K = 0` axial rotors:**
`B(E2; 4⁺ → 2⁺) / B(E2; 2⁺ → 0⁺) = 10/7`, cleared as `7 B42 = 10 B20`
from the squared Clebsch–Gordan coefficients `⟨4 0 2 0 | 2 0⟩² = 2/7` and
`⟨2 0 2 0 | 0 0⟩² = 1/5`. -/
theorem alaga_4_to_2_cleared (Q0_sq B20 B42 : R)
    (h20 : 5 * B20 = Q0_sq) (h42 : 7 * B42 = 2 * Q0_sq) :
    7 * B42 = 10 * B20 := by
  linear_combination h42 - 2 * h20

/-- **Exact cleared separation between axial rotor (`R₄/₂ = 10/3`) and harmonic
vibrator (`R₄/₂ = 2`):** `3 E_rot(4⁺) - 3 (2 E_rot(2⁺)) = 4 E_rot(2⁺) = 24 A_rot`. -/
theorem rotor_minus_vibrator_cleared (A_rot : R) :
    3 * rotationalEnergy A_rot 4 - 3 * (2 * rotationalEnergy A_rot 2) =
      4 * rotationalEnergy A_rot 2 := by
  unfold rotationalEnergy
  push_cast
  ring

end AxialRotorSpectrum

section AxialRotorOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict separation of axial rotors (`R₄/₂ = 10/3`) above harmonic vibrators (`R₄/₂ = 2`):**
for `A_rot > 0`, `3 E_rot(4⁺) > 6 E_rot(2⁺)` (i.e., `10/3 - 2 = 4/3 > 0`). -/
theorem rotor_strictly_above_vibrator (A_rot : R) (hA : 0 < A_rot) :
    3 * (2 * rotationalEnergy A_rot 2) < 3 * rotationalEnergy A_rot 4 := by
  have hsep := rotor_minus_vibrator_cleared A_rot
  have hE2 : 0 < rotationalEnergy A_rot 2 := by
    unfold rotationalEnergy
    push_cast
    linarith
  linarith

/-- **Strict positivity of every axial-rotor `ΔJ = 2` gamma-ray transition** for `A_rot > 0`. -/
theorem rotor_transition_energy_pos (A_rot : R) (J : ℕ) (hA : 0 < A_rot) :
    0 < rotationalEnergy A_rot (J + 2) - rotationalEnergy A_rot J := by
  rw [rotor_transition_energy_exact]
  have hJ : (0 : R) ≤ (J : R) := Nat.cast_nonneg J
  have hfac : (0 : R) < 2 * (J : R) + 3 := by linarith
  have h2A : (0 : R) < 2 * A_rot := by linarith
  exact mul_pos h2A hfac

end AxialRotorOrder

/-! ## §2. BCS Inglis–Belyaev / Migdal Superfluid Moment-of-Inertia Sandwich & Monotonicity -/

section MigdalBelyaevSuperfluid

variable {R : Type*} [CommRing R]

/-- Migdal–Belyaev superfluid moment of inertia: convex combination of rigid-body
inertia `I_rig` and irrotational hydrodynamical inertia `I_irrot` weighted by the
BCS pairing suppression factor `g ∈ [0, 1]`. -/
def migdalBelyaevInertia (I_rig I_irrot g : R) : R :=
  (1 - g) * I_rig + g * I_irrot

/-- **Exact zero-pairing (normal-fluid / post-CAP) limit (`g = 0`):**
full rigid-body rotation `ℐ_MB = ℐ_rig` is restored above the Mottelson–Valatin transition. -/
theorem migdalBelyaev_at_zero_pairing (I_rig I_irrot : R) :
    migdalBelyaevInertia I_rig I_irrot 0 = I_rig := by
  unfold migdalBelyaevInertia
  ring

/-- **Exact strong-pairing limit (`g = 1`):**
irrotational hydrodynamical flow `ℐ_MB = ℐ_irrot` is recovered as `Δ → ∞`. -/
theorem migdalBelyaev_at_strong_pairing (I_rig I_irrot : R) :
    migdalBelyaevInertia I_rig I_irrot 1 = I_irrot := by
  unfold migdalBelyaevInertia
  ring

/-- **Exact excess above irrotational flow:**
`ℐ_MB - ℐ_irrot = (1 - g) (ℐ_rig - ℐ_irrot)`. -/
theorem migdalBelyaev_sub_irrot (I_rig I_irrot g : R) :
    migdalBelyaevInertia I_rig I_irrot g - I_irrot = (1 - g) * (I_rig - I_irrot) := by
  unfold migdalBelyaevInertia
  ring

/-- **Exact deficit below rigid-body rotation:**
`ℐ_rig - ℐ_MB = g (ℐ_rig - ℐ_irrot)`. -/
theorem rig_sub_migdalBelyaev (I_rig I_irrot g : R) :
    I_rig - migdalBelyaevInertia I_rig I_irrot g = g * (I_rig - I_irrot) := by
  unfold migdalBelyaevInertia
  ring

/-- **Exact monotonicity difference identity:**
`ℐ_MB(g₁) - ℐ_MB(g₂) = (g₂ - g₁) (ℐ_rig - ℐ_irrot)`. -/
theorem migdalBelyaev_diff_in_g (I_rig I_irrot g₁ g₂ : R) :
    migdalBelyaevInertia I_rig I_irrot g₁ - migdalBelyaevInertia I_rig I_irrot g₂ =
      (g₂ - g₁) * (I_rig - I_irrot) := by
  unfold migdalBelyaevInertia
  ring

/-- **Exact half-gap midpoint (`2 g = 1`):** `2 ℐ_MB = ℐ_rig + ℐ_irrot`. -/
theorem migdalBelyaev_midpoint_half_sum (I_rig I_irrot g : R) (hg : 2 * g = 1) :
    2 * migdalBelyaevInertia I_rig I_irrot g = I_rig + I_irrot := by
  unfold migdalBelyaevInertia
  linear_combination (I_irrot - I_rig) * hg

end MigdalBelyaevSuperfluid

section MigdalBelyaevOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Superfluid Sandwich Theorem (Nuclear Wave-11):**
Whenever `0 < I_irrot < I_rig` and `0 < g < 1`, the Migdal–Belyaev superfluid moment
of inertia lies strictly between the irrotational and rigid-body bounds:
`I_irrot < ℐ_MB < I_rig`. -/
theorem migdalBelyaev_strict_sandwich (I_rig I_irrot g : R)
    (h_ord : I_irrot < I_rig) (hg0 : 0 < g) (hg1 : g < 1) :
    I_irrot < migdalBelyaevInertia I_rig I_irrot g ∧
      migdalBelyaevInertia I_rig I_irrot g < I_rig := by
  have hdiff : 0 < I_rig - I_irrot := by linarith
  have h1mg : 0 < 1 - g := by linarith
  have hlow : 0 < migdalBelyaevInertia I_rig I_irrot g - I_irrot := by
    rw [migdalBelyaev_sub_irrot]
    exact mul_pos h1mg hdiff
  have hhi : 0 < I_rig - migdalBelyaevInertia I_rig I_irrot g := by
    rw [rig_sub_migdalBelyaev]
    exact mul_pos hg0 hdiff
  exact ⟨by linarith, by linarith⟩

/-- **Strict antitone response to BCS pairing strength `g`:**
Whenever `I_irrot < I_rig` and `g₁ < g₂`, stronger pairing strictly lowers the moment
of inertia (`ℐ_MB(g₂) < ℐ_MB(g₁)`), while Coriolis anti-pairing reduction (`g₂ → g₁`)
strictly raises `ℐ_MB` toward `I_rig`. -/
theorem migdalBelyaev_strict_antitone_in_g (I_rig I_irrot g₁ g₂ : R)
    (h_ord : I_irrot < I_rig) (hg : g₁ < g₂) :
    migdalBelyaevInertia I_rig I_irrot g₂ < migdalBelyaevInertia I_rig I_irrot g₁ := by
  have hpos : 0 < migdalBelyaevInertia I_rig I_irrot g₁ -
      migdalBelyaevInertia I_rig I_irrot g₂ := by
    rw [migdalBelyaev_diff_in_g]
    exact mul_pos (by linarith) (by linarith)
  linarith

end MigdalBelyaevOrder

/-! ## §3. Mariscotti–Scharff-Goldhaber–Buck VMI Centrifugal Stretching & Series Softness -/

section VMICentrifugalStretching

variable {R : Type*} [CommRing R]

/-- Cleared VMI cubic stationarity polynomial:
`2 C ℐ_J² (ℐ_J - ℐ₀) - j₂ = 0`, where `j₂ = J(J + 1)`. -/
def vmiStationarityPoly (C I0 I_J j2 : R) : R :=
  2 * C * I_J ^ 2 * (I_J - I0) - j2

/-- **Exact cleared VMI energy-lowering polynomial identity:**
When `2 C ℐ_J² (ℐ_J - ℐ₀) = j₂`, the cleared difference between the rigid-rotor energy
`j₂ / (2 ℐ₀)` and the VMI energy `j₂ / (2 ℐ_J) + (C / 2) (ℐ_J - ℐ₀)²` factors as
`2 ℐ₀ ℐ_J (E_rig - E_VMI) = C ℐ_J (ℐ_J - ℐ₀)² (2 ℐ_J - ℐ₀)`. -/
theorem vmi_energy_lowering_cleared (C I0 I_J j2 : R)
    (hstat : vmiStationarityPoly C I0 I_J j2 = 0) :
    j2 * (I_J - I0) - C * I0 * I_J * (I_J - I0) ^ 2 =
      C * I_J * (I_J - I0) ^ 2 * (2 * I_J - I0) := by
  unfold vmiStationarityPoly at hstat
  linear_combination -(I_J - I0) * hstat

/-- **Exact cleared series-compliance identity** for two restoring modes (`C_β` quadrupole
deformation stretching and `C_CAP` Coriolis anti-pairing) acting in series:
`(C_β + C_CAP) C_tot = C_β C_CAP`. -/
theorem series_compliance_deficit_beta (C_beta C_cap C_tot : R)
    (hser : (C_beta + C_cap) * C_tot = C_beta * C_cap) :
    (C_beta + C_cap) * (C_beta - C_tot) = C_beta ^ 2 := by
  linear_combination -hser

theorem series_compliance_deficit_cap (C_beta C_cap C_tot : R)
    (hser : (C_beta + C_cap) * C_tot = C_beta * C_cap) :
    (C_beta + C_cap) * (C_cap - C_tot) = C_cap ^ 2 := by
  linear_combination -hser

end VMICentrifugalStretching

section VMIOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict centrifugal stretching theorem (`ℐ₀ < ℐ_J`):**
For any positive stiffness `C > 0`, positive spin eigenvalue `j₂ = J(J + 1) > 0`, and
positive VMI inertia `ℐ_J > 0` solving the stationarity cubic, `ℐ₀ < ℐ_J`. -/
theorem vmi_stretching_strict_pos (C I0 I_J j2 : R)
    (hC : 0 < C) (hIJ : 0 < I_J) (hj2 : 0 < j2)
    (hstat : vmiStationarityPoly C I0 I_J j2 = 0) :
    I0 < I_J := by
  have heq : 2 * C * I_J ^ 2 * (I_J - I0) = j2 := by
    unfold vmiStationarityPoly at hstat
    linarith
  have hcoef : 0 < 2 * C * I_J ^ 2 := by positivity
  by_contra hle
  push_neg at hle
  have hnonpos : 2 * C * I_J ^ 2 * (I_J - I0) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoef) (by linarith)
  linarith

/-- **Strict monotonicity of VMI moment of inertia with spin (`j₁ < j₂ ⟹ ℐ₁ < ℐ₂`):**
As angular momentum increases along the yrast band, centrifugal stretching strictly
increases the moment of inertia. -/
theorem vmi_inertia_strict_mono_in_spin (C I0 I1 I2 j1 j2 : R)
    (hC : 0 < C) (hI0 : 0 < I0) (hI1 : 0 < I1) (hI2 : 0 < I2)
    (hj1 : 0 < j1) (hj_ord : j1 < j2)
    (hs1 : vmiStationarityPoly C I0 I1 j1 = 0)
    (hs2 : vmiStationarityPoly C I0 I2 j2 = 0) :
    I1 < I2 := by
  have h1gt : I0 < I1 := vmi_stretching_strict_pos C I0 I1 j1 hC hI1 hj1 hs1
  have hdiff : 2 * C * (I2 - I1) * (I2 ^ 2 + I2 * I1 + I1 ^ 2 - I0 * (I2 + I1)) = j2 - j1 := by
    unfold vmiStationarityPoly at hs1 hs2
    linear_combination hs2 - hs1
  have hquad : 0 < I2 ^ 2 + I2 * I1 + I1 ^ 2 - I0 * (I2 + I1) := by
    have h1 : I0 * I1 < I1 ^ 2 := by nlinarith
    have h2 : I0 * I2 < I1 * I2 := by nlinarith
    have h3 : 0 < I2 ^ 2 := sq_pos_of_pos hI2
    linarith
  have hfac : 0 < 2 * C * (I2 ^ 2 + I2 * I1 + I1 ^ 2 - I0 * (I2 + I1)) :=
    mul_pos (by linarith) hquad
  by_contra hle
  push_neg at hle
  have hnonpos : (I2 - I1) * (2 * C * (I2 ^ 2 + I2 * I1 + I1 ^ 2 - I0 * (I2 + I1))) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hfac)
  have hrew : (I2 - I1) * (2 * C * (I2 ^ 2 + I2 * I1 + I1 ^ 2 - I0 * (I2 + I1))) = j2 - j1 := by
    linear_combination hdiff
  linarith

/-- **Strict VMI energy depression below the rigid-rotor spectrum:**
Whenever `C > 0`, `0 < I0 < I_J`, and VMI stationarity holds, the cleared energy gap
`2 ℐ₀ ℐ_J (E_rig - E_VMI)` is strictly positive. -/
theorem vmi_energy_strictly_below_rigid (C I0 I_J j2 : R)
    (hC : 0 < C) (hI0 : 0 < I0) (hIJ : 0 < I_J) (hj2 : 0 < j2)
    (hstat : vmiStationarityPoly C I0 I_J j2 = 0) :
    0 < j2 * (I_J - I0) - C * I0 * I_J * (I_J - I0) ^ 2 := by
  have hgt : I0 < I_J := vmi_stretching_strict_pos C I0 I_J j2 hC hIJ hj2 hstat
  rw [vmi_energy_lowering_cleared C I0 I_J j2 hstat]
  have h1 : 0 < I_J - I0 := by linarith
  have h2 : 0 < 2 * I_J - I0 := by linarith
  positivity

/-- **Series-compliance softening theorem (`C_tot < C_β` and `C_tot < C_CAP`):**
Coupling Coriolis anti-pairing (`C_CAP`) in series with quadrupole deformation
restoring stiffness (`C_β`) strictly softens the rotor below either mode alone. -/
theorem series_compliance_strict_softer (C_beta C_cap C_tot : R)
    (hB : 0 < C_beta) (hP : 0 < C_cap)
    (hser : (C_beta + C_cap) * C_tot = C_beta * C_cap) :
    C_tot < C_beta ∧ C_tot < C_cap := by
  have hsum : 0 < C_beta + C_cap := by linarith
  have hdb := series_compliance_deficit_beta C_beta C_cap C_tot hser
  have hdc := series_compliance_deficit_cap C_beta C_cap C_tot hser
  have hB2 : 0 < C_beta ^ 2 := sq_pos_of_pos hB
  have hP2 : 0 < C_cap ^ 2 := sq_pos_of_pos hP
  constructor
  · by_contra hle
    push_neg at hle
    have : (C_beta + C_cap) * (C_beta - C_tot) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hsum) (by linarith)
    linarith
  · by_contra hle
    push_neg at hle
    have : (C_beta + C_cap) * (C_cap - C_tot) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hsum) (by linarith)
    linarith

end VMIOrder

/-! ## §4. Mottelson–Valatin Coriolis Anti-Pairing Transition & Backbending Criterion -/

section MottelsonValatinBackbending

variable {R : Type*} [CommRing R]

/-- Mottelson–Valatin critical-frequency balance polynomial:
`g_F Δ² - (ℐ_rig - ℐ_MB) ω_c² = 0`, equating BCS pair-condensation energy
`(1/2) g_F Δ²` to the rotational kinetic gain `(1/2)(ℐ_rig - ℐ_MB) ω_c²`. -/
def mottelsonValatinBalance (g_F Delta_sq I_rig I_MB om_c_sq : R) : R :=
  g_F * Delta_sq - (I_rig - I_MB) * om_c_sq

/-- Twice the Routhian energy advantage of the superfluid phase over the unpaired
rigid-body phase at rotational frequency squared `om_sq`:
`2 (R_unpaired - R_superfluid) = g_F Δ² - (ℐ_rig - ℐ_MB) ω²`. -/
def routhianTwiceAdvantage (g_F Delta_sq I_rig I_MB om_sq : R) : R :=
  g_F * Delta_sq - (I_rig - I_MB) * om_sq

/-- **Exact Routhian crossover identity around `ω_c²`:**
`2 (R_unpaired - R_superfluid) = (ℐ_rig - ℐ_MB) (ω_c² - ω²)`. -/
theorem routhian_advantage_factorization (g_F Delta_sq I_rig I_MB om_c_sq om_sq : R)
    (hbal : mottelsonValatinBalance g_F Delta_sq I_rig I_MB om_c_sq = 0) :
    routhianTwiceAdvantage g_F Delta_sq I_rig I_MB om_sq =
      (I_rig - I_MB) * (om_c_sq - om_sq) := by
  unfold mottelsonValatinBalance at hbal
  unfold routhianTwiceAdvantage
  linear_combination hbal

end MottelsonValatinBackbending

section MottelsonValatinOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Existence of a positive Mottelson–Valatin critical frequency (`ω_c² > 0`):**
Whenever `g_F > 0`, `Δ² > 0`, and BCS pairing suppresses `ℐ_MB < ℐ_rig`, the critical
squared rotational frequency `ω_c²` is strictly positive. -/
theorem mottelsonValatin_critical_freq_pos (g_F Delta_sq I_rig I_MB om_c_sq : R)
    (hg : 0 < g_F) (hD : 0 < Delta_sq) (hord : I_MB < I_rig)
    (hbal : mottelsonValatinBalance g_F Delta_sq I_rig I_MB om_c_sq = 0) :
    0 < om_c_sq := by
  have heq : (I_rig - I_MB) * om_c_sq = g_F * Delta_sq := by
    unfold mottelsonValatinBalance at hbal
    linarith
  have hrhs : 0 < g_F * Delta_sq := mul_pos hg hD
  have hdiff : 0 < I_rig - I_MB := by linarith
  by_contra hle
  push_neg at hle
  have : (I_rig - I_MB) * om_c_sq ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hdiff) hle
  linarith

/-- **Mottelson–Valatin Pairing-Collapse Phase Crossover:**
Below `ω_c²` the superfluid phase is strictly favored (`R_unpaired > R_superfluid`),
while above `ω_c²` Coriolis anti-pairing strictly favors the unpaired rigid-body phase
(`R_unpaired < R_superfluid`). -/
theorem mottelsonValatin_phase_crossover (g_F Delta_sq I_rig I_MB om_c_sq om_lo om_hi : R)
    (hord : I_MB < I_rig)
    (hbal : mottelsonValatinBalance g_F Delta_sq I_rig I_MB om_c_sq = 0)
    (hlo : om_lo < om_c_sq) (hhi : om_c_sq < om_hi) :
    0 < routhianTwiceAdvantage g_F Delta_sq I_rig I_MB om_lo ∧
      routhianTwiceAdvantage g_F Delta_sq I_rig I_MB om_hi < 0 := by
  have hdiff : 0 < I_rig - I_MB := by linarith
  constructor
  · rw [routhian_advantage_factorization g_F Delta_sq I_rig I_MB om_c_sq om_lo hbal]
    exact mul_pos hdiff (by linarith)
  · rw [routhian_advantage_factorization g_F Delta_sq I_rig I_MB om_c_sq om_hi hbal]
    exact mul_neg_of_pos_of_neg hdiff (by linarith)

/-- **Exact Kinematic Backbending Jump Theorem:**
If an yrast `ΔJ = 2` transition gamma energy drops (`0 < dE_next < dE_prev`) while
spin increases (`J ≥ 2`), the cleared kinematic moment of inertia
`2 ℐ⁽¹⁾(J) / ħ² = (4 J - 2) / dE_prev` strictly jumps upward to
`2 ℐ⁽¹⁾(J + 2) / ħ² = (4 J + 6) / dE_next` (`(4 J - 2) dE_next < (4 J + 6) dE_prev`),
producing the classic S-shaped backbending curve. -/
theorem backbending_gamma_drop_forces_inertia_jump (dE_prev dE_next : R) (J : ℕ)
    (hJ : 1 ≤ J) (hnext : 0 < dE_next) (hdrop : dE_next < dE_prev) :
    (4 * (J : R) - 2) * dE_next < (4 * (J : R) + 6) * dE_prev := by
  have hJ_ge : (1 : R) ≤ (J : R) := by exact_mod_cast hJ
  have h1 : (0 : R) < 4 * (J : R) - 2 := by linarith
  have h2 : (4 * (J : R) - 2) * dE_next < (4 * (J : R) - 2) * dE_prev :=
    mul_lt_mul_of_pos_left hdrop h1
  have h3 : (0 : R) < 8 * dE_prev := by linarith
  linarith

end MottelsonValatinOrder

/-! ## §5. Conditional Stage-`T2` Package -/

/-- Bundled Stage-`T2` algebraic invariants for Nuclear Wave-11 rotational bands,
BCS Inglis–Belyaev superfluid inertia, VMI centrifugal stretching, and
Mottelson–Valatin Coriolis anti-pairing backbending. -/
structure NuclearRotationalBandsAndBCSCrankingPackage
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A_rot I_rig I_irrot g C_beta C_cap C_tot I0 I_J j2 g_F Delta_sq om_c_sq : R) : Prop where
  rotor_4_2 : 3 * rotationalEnergy A_rot 4 = 10 * rotationalEnergy A_rot 2
  rotor_6_2 : rotationalEnergy A_rot 6 = 7 * rotationalEnergy A_rot 2
  rotor_8_2 : rotationalEnergy A_rot 8 = 12 * rotationalEnergy A_rot 2
  rotor_vs_vib : 3 * (2 * rotationalEnergy A_rot 2) < 3 * rotationalEnergy A_rot 4
  superfluid_sandwich :
    I_irrot < migdalBelyaevInertia I_rig I_irrot g ∧
      migdalBelyaevInertia I_rig I_irrot g < I_rig
  vmi_stretch : I0 < I_J
  vmi_below_rigid : 0 < j2 * (I_J - I0) - C_tot * I0 * I_J * (I_J - I0) ^ 2
  series_soft : C_tot < C_beta ∧ C_tot < C_cap
  mv_freq_pos : 0 < om_c_sq

/-- Conditional Stage-`T2` constructor assembling all Nuclear Wave-11 rotational-band,
BCS superfluid inertia, VMI stretching, and Coriolis anti-pairing theorems. -/
theorem nuclearRotationalBandsAndBCSCrankingPackage_mk
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {A_rot I_rig I_irrot g C_beta C_cap C_tot I0 I_J j2 g_F Delta_sq om_c_sq : R}
    (hA : 0 < A_rot)
    (h_ord : I_irrot < I_rig) (hg0 : 0 < g) (hg1 : g < 1)
    (hB : 0 < C_beta) (hP : 0 < C_cap) (hC : 0 < C_tot)
    (hser : (C_beta + C_cap) * C_tot = C_beta * C_cap)
    (hI0 : 0 < I0) (hIJ : 0 < I_J) (hj2 : 0 < j2)
    (hstat : vmiStationarityPoly C_tot I0 I_J j2 = 0)
    (hgF : 0 < g_F) (hD : 0 < Delta_sq)
    (hbal : mottelsonValatinBalance g_F Delta_sq I_rig
      (migdalBelyaevInertia I_rig I_irrot g) om_c_sq = 0) :
    NuclearRotationalBandsAndBCSCrankingPackage R
      A_rot I_rig I_irrot g C_beta C_cap C_tot I0 I_J j2 g_F Delta_sq om_c_sq := by
  have hsand := migdalBelyaev_strict_sandwich I_rig I_irrot g h_ord hg0 hg1
  exact {
    rotor_4_2 := rotor_ratio_4_2_cleared A_rot
    rotor_6_2 := rotor_ratio_6_2_exact A_rot
    rotor_8_2 := rotor_ratio_8_2_exact A_rot
    rotor_vs_vib := rotor_strictly_above_vibrator A_rot hA
    superfluid_sandwich := hsand
    vmi_stretch := vmi_stretching_strict_pos C_tot I0 I_J j2 hC hIJ hj2 hstat
    vmi_below_rigid := vmi_energy_strictly_below_rigid C_tot I0 I_J j2 hC hI0 hIJ hj2 hstat
    series_soft := series_compliance_strict_softer C_beta C_cap C_tot hB hP hser
    mv_freq_pos := mottelsonValatin_critical_freq_pos g_F Delta_sq I_rig
      (migdalBelyaevInertia I_rig I_irrot g) om_c_sq hgF hD hsand.2 hbal
  }

end QOU.Nuclear.NuclearRotationalBandsAndBCSCrankingBridge
