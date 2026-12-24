/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Top-Down Proton Mass Stage 4: Color-Singlet Plaquette Decoupling (`[CommRing R]`)

Pure ring-first (`[CommRing R]`) proof of Top-Down Proton Mass Stage 4 — no `ℝ`, no `ℂ`,
no `Field`, no `Matrix`, no `Classical`:

1. **Color-singlet lepton decoupling:** a color-singlet lepton (`e⁻`) transforms in the trivial
   representation of `SU_q(3)` (`holonomy = 1`), so its Wilson plaquette defect vanishes
   identically: `E_gluon(e⁻) = 0`.
2. **Three-arm `SU_q(3)` Y-junction trace:** on the three-quark proton (`uud`) Y-junction with
   quantum dimension `[3]_q = q² + 1 + q⁻²` (`q * q⁻¹ = 1`) and plaquette holonomy `c : R`,
   the four-plaquette trace yields `E_gluon(p) = 4 [3]_q (1 - c)`.
3. **Bar-evenness and positivity:** `[3]_q = (q - q⁻¹)² + 3` is bar-even (`q ↔ q⁻¹`), strictly
   positive (`≥ 3 > 0`) in any strictly ordered commutative ring, and therefore
   `E_gluon(p) > 0 = E_gluon(e⁻)` for every non-trivial holonomy `c < 1` (and `E_gluon(p) = 0 ↔ c = 1`
   whenever `4 [3]_q` is a non-zero-divisor).

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ProtonPlaquetteDecoupling

section CommRingLayer

variable {R : Type*} [CommRing R]

/-- Balanced color quantum dimension `[3]_q = q² + 1 + q⁻²` (with `qi = q⁻¹`). -/
def threeQ (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Single Wilson plaquette defect energy `dim * (1 - c)` for representation dimension `dim`
and holonomy trace ratio `c`. -/
def plaquetteDefect (dim c : R) : R := dim * (1 - c)

/-- Color-singlet lepton Wilson plaquette energy (`c = 1` on the trivial `SU_q(3)` module). -/
def leptonGluonEnergy (dim : R) : R := plaquetteDefect dim 1

/-- Three-arm `SU_q(3)` Y-junction Wilson plaquette energy `4 [3]_q (1 - c)`. -/
def protonYJunctionEnergy (q qi c : R) : R := 4 * threeQ q qi * (1 - c)

/-- Color-singlet lepton gluon energy vanishes identically: `E_gluon(e⁻) = 0`. -/
theorem lepton_gluon_energy_zero (dim : R) :
    leptonGluonEnergy dim = 0 := by
  unfold leptonGluonEnergy plaquetteDefect
  ring

/-- The proton Y-junction energy is four fundamental `[3]_q` plaquette defects. -/
theorem proton_y_junction_eq_four_plaquettes (q qi c : R) :
    protonYJunctionEnergy q qi c = 4 * plaquetteDefect (threeQ q qi) c := by
  unfold protonYJunctionEnergy plaquetteDefect
  ring

/-- Decomposition into the three quark-arm plaquettes plus the central Y-junction plaquette. -/
theorem proton_y_junction_arm_decomposition (q qi c : R) :
    protonYJunctionEnergy q qi c =
      plaquetteDefect (threeQ q qi) c +
      plaquetteDefect (threeQ q qi) c +
      plaquetteDefect (threeQ q qi) c +
      plaquetteDefect (threeQ q qi) c := by
  unfold protonYJunctionEnergy plaquetteDefect
  ring

/-- Bar-evenness of `[3]_q`: invariant under `q ↔ q⁻¹`. -/
theorem threeQ_bar_even (q qi : R) :
    threeQ qi q = threeQ q qi := by
  unfold threeQ
  ring

/-- Sum-of-squares form `[3]_q = (q - q⁻¹)² + 3` whenever `q * q⁻¹ = 1`. -/
theorem threeQ_eq_sq_add_three {q qi : R} (hq : q * qi = 1) :
    threeQ q qi = (q - qi) ^ 2 + 3 := by
  unfold threeQ
  linear_combination 2 * hq

/-- Proton gluon energy vanishes at trivial holonomy `c = 1`. -/
theorem proton_energy_at_trivial_holonomy (q qi : R) :
    protonYJunctionEnergy q qi 1 = 0 := by
  unfold protonYJunctionEnergy
  ring

/-- Over any integral domain where `4 [3]_q ≠ 0`, `E_gluon(p) = 0 ↔ c = 1`. -/
theorem proton_energy_eq_zero_iff [IsDomain R] {q qi c : R}
    (hdim : 4 * threeQ q qi ≠ 0) :
    protonYJunctionEnergy q qi c = 0 ↔ c = 1 := by
  unfold protonYJunctionEnergy
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h0 | h1
    · exact absurd h0 hdim
    · exact (sub_eq_zero.mp h1).symm
  · intro hc
    rw [hc]
    ring

end CommRingLayer

section OrderedCommRingLayer

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- In any strictly ordered commutative ring, `[3]_q ≥ 3 > 0` whenever `q * q⁻¹ = 1`. -/
theorem threeQ_pos {q qi : R} (hq : q * qi = 1) :
    0 < threeQ q qi := by
  rw [threeQ_eq_sq_add_three hq]
  have hsq : 0 ≤ (q - qi) ^ 2 := sq_nonneg (q - qi)
  have h3 : (0 : R) < 3 := by positivity
  exact add_pos_of_nonneg_of_pos hsq h3

/-- Strict positivity of the proton Y-junction gluon energy for any non-trivial holonomy `c < 1`. -/
theorem proton_energy_pos {q qi c : R} (hq : q * qi = 1) (hc : c < 1) :
    0 < protonYJunctionEnergy q qi c := by
  unfold protonYJunctionEnergy
  have h3 : 0 < threeQ q qi := threeQ_pos hq
  have h4 : (0 : R) < 4 := by positivity
  have h1c : 0 < 1 - c := sub_pos.mpr hc
  exact mul_pos (mul_pos h4 h3) h1c

/-- Strict proton–lepton gluon decoupling gap: `E_gluon(e⁻) = 0 < E_gluon(p)` for any `c < 1`. -/
theorem proton_strictly_exceeds_lepton {q qi c dim : R} (hq : q * qi = 1) (hc : c < 1) :
    leptonGluonEnergy dim < protonYJunctionEnergy q qi c := by
  rw [lepton_gluon_energy_zero]
  exact proton_energy_pos hq hc

end OrderedCommRingLayer

end QOU.Nuclear.ProtonPlaquetteDecoupling
