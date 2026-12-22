/-
Copyright (c) 2026 QOU authors. Released under CC BY 4.0.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The Lane (virial) coefficient of a contact force

The Hartree-Fock energy density of a zero-range force `t (1 + x P_σ) δ(r)` in spin-saturated
matter with proton and neutron densities `ρ_p`, `ρ_n` is

  `H = (t/2) [ (1 + x/2) ρ² - (x + 1/2) (ρ_p² + ρ_n²) ]`

(the `t₀` part of the Skyrme functional).
-- Ref: [vautherin-brink1972] https://doi.org/10.1103/PhysRevC.5.626

This file derives, as ring identities, the two facts the corpus uses
(computations/probes/bulk_terms_site_geometry RESULTS.md §18, arm L1):

* `contactFunctional_split`: with asymmetry `δ = (ρ_n - ρ_p)/ρ`, the energy per nucleon is
  `(3/8) t ρ - (1/8) t (2x + 1) ρ δ²`, a volume part and a `δ²` (Lane) part;
* `lane_coeff_of_volume`: if the volume energy per nucleon is `-a_vol = (3/5) ε_F + (3/8) t ρ`,
  the Lane coefficient `c = -(1/8) t (2x + 1) ρ` satisfies `15 c = (2x + 1)(5 a_vol + 3 ε_F)`,
  i.e. `c = ((2x + 1)/3)(a_vol + (3/5) ε_F)`.

Everything is stated without division, over any commutative ring: densities enter through
`p = 2 ρ_p = ρ (1 - δ)` and `n = 2 ρ_n = ρ (1 + δ)`, and every equation is multiplied out.
The contact-force functional itself is the hypothesis; it is not derived here from the
strand cells.
-/

namespace QOU.Nuclear.WignerContactLane

variable {R : Type*} [CommRing R]

/-- `16 H` for the contact functional, written with `p = 2 ρ_p`, `n = 2 ρ_n`. -/
def contactH16 (t x ρ p n : R) : R :=
  t * ((8 + 4 * x) * ρ ^ 2 - (2 * x + 1) * (p ^ 2 + n ^ 2))

/-- The contact functional splits into a volume part and a `δ²` part:
`16 H = ρ (6 t ρ) - ρ (2 t (2x + 1) ρ) δ²` when `p = ρ (1 - δ)`, `n = ρ (1 + δ)`. -/
theorem contactFunctional_split (t x ρ δ : R) :
    contactH16 t x ρ (ρ * (1 - δ)) (ρ * (1 + δ)) =
      ρ * (6 * t * ρ) - ρ * (2 * t * (2 * x + 1) * ρ) * δ ^ 2 := by
  unfold contactH16; ring

/-- The Lane coefficient in terms of the volume energy. Hypotheses, multiplied out:
`hvol : 40 a_vol = -(24 ε_F + 15 t ρ)` (volume energy per nucleon `-a_vol = (3/5) ε_F + (3/8) t ρ`)
and `hc : 8 c = -(t (2x + 1) ρ)` (the `δ²` coefficient of `contactFunctional_split`, per nucleon).
Conclusion: `8 (15 c) = 8 ((2x + 1)(5 a_vol + 3 ε_F))`. -/
theorem lane_coeff_of_volume (t x ρ a eF c : R)
    (hvol : 40 * a = -(24 * eF + 15 * t * ρ)) (hc : 8 * c = -(t * (2 * x + 1) * ρ)) :
    8 * (15 * c) = 8 * ((2 * x + 1) * (5 * a + 3 * eF)) := by
  linear_combination (15 : R) * hc - (2 * x + 1) * hvol

/-- Over a domain of characteristic zero the factor 8 cancels:
`15 c = (2x + 1)(5 a_vol + 3 ε_F)`. For the pure Wigner force (`x = 0`) this is the corpus
arm-L1 value `c = (a_vol + (9/5) a_kin)/3` with `a_kin = ε_F/3`. -/
theorem lane_coeff_of_volume' [IsDomain R] [CharZero R] (t x ρ a eF c : R)
    (hvol : 40 * a = -(24 * eF + 15 * t * ρ)) (hc : 8 * c = -(t * (2 * x + 1) * ρ)) :
    15 * c = (2 * x + 1) * (5 * a + 3 * eF) :=
  mul_left_cancel₀ (by norm_num : (8 : R) ≠ 0) (lane_coeff_of_volume t x ρ a eF c hvol hc)

end QOU.Nuclear.WignerContactLane
