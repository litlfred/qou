import QOU.MassTheory.NucleonAllPairsSign
import QOU.MassTheory.NucleonAllPairsUnder

/-!
# Three nucleons with all three pairs joined by `V³`, passage under: above the free value for `1 < q² ≤ 2`

Bean `qou-rf43`. The companion of `NucleonAllPairsSign` for the bond from the first to the third nucleon carried under the
second. The same convention D, the same production words and the same labels.

* `excessUnder_pp`, `excessUnder_pn`, `excessUnder_np`, `excessUnder_nn`: bound minus free value in closed form;
* `all_pairs_under_gt_free`: positive for `1 < q` and `q² ≤ 2` in all four cases.

With `NucleonAllPairsSign.all_pairs_gt_free` this covers both passages, so the ruled logarithmic law does not bind three
production nucleons with a `V³` bond on every pair there. The bound on `q` is not sharp. No energy is claimed and no
measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NucleonAllPairsUnderSign

open QOU.MathlibExt.OcneanuTrace QOU.MassTheory.NucleonVertexBond QOU.MassTheory.NucleonTwoBonds
open QOU.MassTheory.NucleonAllPairs QOU.MassTheory.NucleonAllPairsUnder
open QOU.Machinery.H3 QOU.Mass.NucleonWordTraceClosedForm
open QOU.MassTheory.NucleonAllPairsSign (mono vert_six r0_proton r1_proton r0_neutron r1_neutron)

section Ring

variable {R : Type*} [CommRing R] {h z q a : R}

/-- `longUnder` behind `V³`, as a combination of the coordinates of the block. -/
theorem longUnder_three (h z : R) (s : Fin 6 → R) : longUnder h z (vert h 3) s =
    s 0 * (z*(-h^5*z + h^4*z^2 - h^4 + 1)) - s 1 * (z*(-h^4*z + h^3*z^2 - h^3 - z))
      + s 2 * (h^7*z - 3*h^6*z^2 + h^6 + 2*h^5*z^3 - h^5*z - 2*h^4*z^2 + h^4 + h^3*z^3 - h^3*z + z^2)
      + s 3 * (-h^6*z + 3*h^5*z^2 - h^5 - 2*h^4*z^3 + h^4*z + 2*h^3*z^2 - h^3 - h^2*z^3 + h^2*z + z^3)
      + s 4 * (h^5*z^2 - h^4*z^3 + 2*h^4*z - 2*h^3*z^2 + h^3 + h^2*z^3 - h^2*z + z^3)
      + s 5 * (z^2*(h*z + 1)) := by
  rw [longUnder, vert_three]
  simp only [phi, psi, theta, lmul₁, mulσ₀, mulσ₁, trM, TRM, Fin.sum_univ_six, Pi.add_apply,
    Pi.smul_apply, Pi.sub_apply, smul_eq_mul, at0, at1, at2, at3, at4, at5]
  ring

/-- Bound minus free value for the second block `s` and the third block `s'`, per trace of the first. -/
def excessUnder (h z : R) (s s' : Fin 6 → R) : R :=
  bond h z s 3 * bond h z s' 6 + two h z s' 3 3 * defectUnder h z 3 s - bond h z s 0 * bond h z s' 0

/-- Coefficient of a product in `excessUnder_eq`. -/
def c_a0b0 (h z : R) : R :=
  -h^4*(2*h^10*z^2 - 3*h^9*z^3 + 3*h^9*z + h^8*z^4 + h^8*z^2 + h^8 - 3*h^7*z^3 + 4*h^7*z - 3*h^6*z^2 + h^6 +
  6*h^5*z^3 - 6*h^5*z - 4*h^4*z^4 + 7*h^4*z^2 - 3*h^4 - 3*h^3*z - h^2 + 3*h*z - 5*z^2 + 3)

theorem c_a0b0_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a0b0 h z =
      -q^4*(q - 1)^4*(q + 1)^4*(q^26 - 3*q^24 + q^22 - 8*q^18 + 21*q^16 - 21*q^14 + 43*q^12 - 28*q^10 +
      35*q^8 - 21*q^6 + 13*q^4 - 6*q^2 + 1) := by
  have M := mono hq hz
  rw [c_a0b0]
  linear_combination
    (-2)*q^2*(q^2+1)^2*M 14 2 + (3)*q^3*(q^2+1)^1*M 13 3 + (-3)*q^3*(q^2+1)^3*M 13 1 + (-1)*q^4*(q^2+1)^0*M
    12 4 + (-1)*q^4*(q^2+1)^2*M 12 2 + (-1)*q^4*(q^2+1)^4*M 12 0 + (3)*q^5*(q^2+1)^1*M 11 3 +
    (-4)*q^5*(q^2+1)^3*M 11 1 + (3)*q^6*(q^2+1)^2*M 10 2 + (-1)*q^6*(q^2+1)^4*M 10 0 + (-6)*q^7*(q^2+1)^1*M
    9 3 + (6)*q^7*(q^2+1)^3*M 9 1 + (4)*q^8*(q^2+1)^0*M 8 4 + (-7)*q^8*(q^2+1)^2*M 8 2 + (3)*q^8*(q^2+1)^4*M
    8 0 + (3)*q^9*(q^2+1)^3*M 7 1 + (1)*q^10*(q^2+1)^4*M 6 0 + (-3)*q^11*(q^2+1)^3*M 5 1 +
    (5)*q^12*(q^2+1)^2*M 4 2 + (-3)*q^12*(q^2+1)^4*M 4 0

/-- Coefficient of a product in `excessUnder_eq`. -/
def c_a0b1 (h z : R) : R :=
  h^3*(2*h^10*z^2 - 4*h^9*z^3 + 3*h^9*z + 2*h^8*z^4 - 2*h^8*z^2 + h^8 - 2*h^7*z^3 + h^7*z + h^6*z^4 -
  3*h^6*z^2 + 4*h^5*z^3 - 6*h^5*z - 2*h^4*z^4 + 6*h^4*z^2 - 3*h^4 - h^3*z + h*z^3 + h*z - 2*z^2 + 2)

theorem c_a0b1_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a0b1 h z =
      q^5*(q - 1)^3*(q + 1)^3*(q^24 - 7*q^22 + 18*q^20 - 33*q^18 + 53*q^16 - 59*q^14 + 75*q^12 - 58*q^10 +
      54*q^8 - 32*q^6 + 18*q^4 - 7*q^2 + 1) := by
  have M := mono hq hz
  rw [c_a0b1]
  linear_combination
    (2)*q^3*(q^2+1)^2*M 13 2 + (-4)*q^4*(q^2+1)^1*M 12 3 + (3)*q^4*(q^2+1)^3*M 12 1 + (2)*q^5*(q^2+1)^0*M 11
    4 + (-2)*q^5*(q^2+1)^2*M 11 2 + (1)*q^5*(q^2+1)^4*M 11 0 + (-2)*q^6*(q^2+1)^1*M 10 3 +
    (1)*q^6*(q^2+1)^3*M 10 1 + (1)*q^7*(q^2+1)^0*M 9 4 + (-3)*q^7*(q^2+1)^2*M 9 2 + (4)*q^8*(q^2+1)^1*M 8 3
    + (-6)*q^8*(q^2+1)^3*M 8 1 + (-2)*q^9*(q^2+1)^0*M 7 4 + (6)*q^9*(q^2+1)^2*M 7 2 + (-3)*q^9*(q^2+1)^4*M 7
    0 + (-1)*q^10*(q^2+1)^3*M 6 1 + (1)*q^12*(q^2+1)^1*M 4 3 + (1)*q^12*(q^2+1)^3*M 4 1 +
    (-2)*q^13*(q^2+1)^2*M 3 2 + (2)*q^13*(q^2+1)^4*M 3 0

/-- Coefficient of a product in `excessUnder_eq`. -/
def c_a1b0 (h z : R) : R :=
  h^3*(2*h^10*z^2 - 3*h^9*z^3 + 3*h^9*z + h^8*z^4 + h^8*z^2 + h^8 - 3*h^7*z^3 + 4*h^7*z - h^6*z^2 + h^6 +
  5*h^5*z^3 - 3*h^5*z - 4*h^4*z^4 + 9*h^4*z^2 - 2*h^4 + h^3*z - 2*h^2*z^2 + 4*h*z^3 - h*z - z^2 + 1)

theorem c_a1b0_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a1b0 h z =
      q^5*(q - 1)^3*(q + 1)^3*(q^26 - 2*q^24 + 2*q^22 - 7*q^18 + 16*q^16 - 24*q^14 + 38*q^12 - 33*q^10 +
      35*q^8 - 23*q^6 + 14*q^4 - 6*q^2 + 1) := by
  have M := mono hq hz
  rw [c_a1b0]
  linear_combination
    (2)*q^3*(q^2+1)^2*M 13 2 + (-3)*q^4*(q^2+1)^1*M 12 3 + (3)*q^4*(q^2+1)^3*M 12 1 + (1)*q^5*(q^2+1)^0*M 11
    4 + (1)*q^5*(q^2+1)^2*M 11 2 + (1)*q^5*(q^2+1)^4*M 11 0 + (-3)*q^6*(q^2+1)^1*M 10 3 +
    (4)*q^6*(q^2+1)^3*M 10 1 + (-1)*q^7*(q^2+1)^2*M 9 2 + (1)*q^7*(q^2+1)^4*M 9 0 + (5)*q^8*(q^2+1)^1*M 8 3
    + (-3)*q^8*(q^2+1)^3*M 8 1 + (-4)*q^9*(q^2+1)^0*M 7 4 + (9)*q^9*(q^2+1)^2*M 7 2 + (-2)*q^9*(q^2+1)^4*M 7
    0 + (1)*q^10*(q^2+1)^3*M 6 1 + (-2)*q^11*(q^2+1)^2*M 5 2 + (4)*q^12*(q^2+1)^1*M 4 3 +
    (-1)*q^12*(q^2+1)^3*M 4 1 + (-1)*q^13*(q^2+1)^2*M 3 2 + (1)*q^13*(q^2+1)^4*M 3 0

/-- Coefficient of a product in `excessUnder_eq`. -/
def c_a1b1 (h z : R) : R :=
  -h^3*(2*h^9*z^2 - 4*h^8*z^3 + 3*h^8*z + 2*h^7*z^4 - 2*h^7*z^2 + h^7 - 2*h^6*z^3 + h^6*z + h^5*z^4 -
  h^5*z^2 + 2*h^4*z^3 - 3*h^4*z - 2*h^3*z^4 + 5*h^3*z^2 - 2*h^3 - h^2*z^3 - 3*h*z^2 + 3*z^3 - 3*z)

theorem c_a1b1_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a1b1 h z =
      -q^6*(q - 1)^3*(q + 1)^3*(q^22 - 5*q^20 + 10*q^18 - 22*q^16 + 24*q^14 - 39*q^12 + 32*q^10 - 33*q^8 +
      22*q^6 - 13*q^4 + 6*q^2 - 1) := by
  have M := mono hq hz
  rw [c_a1b1]
  linear_combination
    (-2)*q^4*(q^2+1)^2*M 12 2 + (4)*q^5*(q^2+1)^1*M 11 3 + (-3)*q^5*(q^2+1)^3*M 11 1 + (-2)*q^6*(q^2+1)^0*M
    10 4 + (2)*q^6*(q^2+1)^2*M 10 2 + (-1)*q^6*(q^2+1)^4*M 10 0 + (2)*q^7*(q^2+1)^1*M 9 3 +
    (-1)*q^7*(q^2+1)^3*M 9 1 + (-1)*q^8*(q^2+1)^0*M 8 4 + (1)*q^8*(q^2+1)^2*M 8 2 + (-2)*q^9*(q^2+1)^1*M 7 3
    + (3)*q^9*(q^2+1)^3*M 7 1 + (2)*q^10*(q^2+1)^0*M 6 4 + (-5)*q^10*(q^2+1)^2*M 6 2 + (2)*q^10*(q^2+1)^4*M
    6 0 + (1)*q^11*(q^2+1)^1*M 5 3 + (3)*q^12*(q^2+1)^2*M 4 2 + (-3)*q^13*(q^2+1)^1*M 3 3 +
    (3)*q^13*(q^2+1)^3*M 3 1

/-- Coefficient of a product in `excessUnder_eq`. -/
def c_lb0 (h z : R) : R :=
  -h^4*z*(h^2 + 2)*(-h^4 + h^3*z + 1)

theorem c_lb0_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_lb0 h z =
      -q^9*(q - 1)^4*(q + 1)^4*(q^2 + 1)^2*(q^4 + 1)*(2*q^6 - 2*q^4 + 3*q^2 - 1) := by
  have M := mono hq hz
  rw [c_lb0]
  linear_combination
    (1)*q^6*(q^2+1)^3*M 10 1 + (-1)*q^7*(q^2+1)^2*M 9 2 + (2)*q^8*(q^2+1)^3*M 8 1 + (-2)*q^9*(q^2+1)^2*M 7 2
    + (-1)*q^10*(q^2+1)^3*M 6 1 + (-2)*q^12*(q^2+1)^3*M 4 1

/-- Coefficient of a product in `excessUnder_eq`. -/
def c_lb1 (h z : R) : R :=
  h^5*z*(h^2 + 1)*(-h^2 + h*z - 1)

theorem c_lb1_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_lb1 h z =
      -q^10*(q - 1)^5*(q + 1)^5*(q^2 + 1)^2*(q^4 + 1)*(q^4 - q^2 + 1) := by
  have M := mono hq hz
  rw [c_lb1]
  linear_combination
    (-1)*q^7*(q^2+1)^3*M 9 1 + (1)*q^8*(q^2+1)^2*M 8 2 + (-2)*q^9*(q^2+1)^3*M 7 1 + (1)*q^10*(q^2+1)^2*M 6 2
    + (-1)*q^11*(q^2+1)^3*M 5 1

theorem longUnder_proton (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    4 * q ^ 14 * (q ^ 2 + 1) ^ 3 * longUnder h z (vert h 3) (coord h (protonWord h a)) =
      q^4*(q^4 + 1)*(2*q^22 - 7*q^20 + 18*q^18 - 34*q^16 + 51*q^14 - 56*q^12 + 61*q^10 - 56*q^8 + 42*q^6 -
      27*q^4 + 13*q^2 - 3) := by
  rw [longUnder_three, coord_proton]
  simp only [at0, at1, at2, at3, at4, at5]
  obtain rfl : h = -2 * a := by linear_combination ha
  have M := mono hq hz
  linear_combination
    (-3)*q^3*(q^2+1)^2*M 11 1 + (8)*q^4*(q^2+1)^1*M 10 2 + (-3)*q^4*(q^2+1)^3*M 10 0 + (-5)*q^5*(q^2+1)^0*M
    9 3 + (-6)*q^5*(q^2+1)^2*M 9 1 + (31)*q^6*(q^2+1)^1*M 8 2 + (-11)*q^6*(q^2+1)^3*M 8 0 +
    (-20)*q^7*(q^2+1)^0*M 7 3 + (10)*q^7*(q^2+1)^2*M 7 1 + (34)*q^8*(q^2+1)^1*M 6 2 + (-10)*q^8*(q^2+1)^3*M
    6 0 + (-24)*q^9*(q^2+1)^0*M 5 3 + (26)*q^9*(q^2+1)^2*M 5 1 + (1)*q^10*(q^2+1)^1*M 4 2 +
    (2)*q^10*(q^2+1)^3*M 4 0 + (-2)*q^11*(q^2+1)^0*M 3 3 + (3)*q^11*(q^2+1)^2*M 3 1 + (-1)*q^12*(q^2+1)^1*M
    2 2 + (6)*q^13*(q^2+1)^0*M 1 3 + (-2)*q^13*(q^2+1)^2*M 1 1 + (4)*q^14*(q^2+1)^1*M 0 2

theorem longUnder_neutron (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    4 * q ^ 14 * (q ^ 2 + 1) ^ 3 * longUnder h z (vert h 3) (coord h (neutronWord h a)) =
      q^4*(q^2 + 1)^2*(q^4 + 1)*(2*q^18 - 8*q^16 + 16*q^14 - 23*q^12 + 27*q^10 - 25*q^8 + 23*q^6 - 18*q^4 +
      9*q^2 - 2) := by
  rw [longUnder_three, coord_neutron]
  simp only [at0, at1, at2, at3, at4, at5]
  obtain rfl : h = -2 * a := by linear_combination ha
  have M := mono hq hz
  linear_combination
    (-2)*q^3*(q^2+1)^2*M 11 1 + (6)*q^4*(q^2+1)^1*M 10 2 + (-2)*q^4*(q^2+1)^3*M 10 0 + (-4)*q^5*(q^2+1)^0*M
    9 3 + (-7)*q^5*(q^2+1)^2*M 9 1 + (34)*q^6*(q^2+1)^1*M 8 2 + (-11)*q^6*(q^2+1)^3*M 8 0 +
    (-23)*q^7*(q^2+1)^0*M 7 3 + (11)*q^7*(q^2+1)^2*M 7 1 + (42)*q^8*(q^2+1)^1*M 6 2 + (-12)*q^8*(q^2+1)^3*M
    6 0 + (-30)*q^9*(q^2+1)^0*M 5 3 + (30)*q^9*(q^2+1)^2*M 5 1 + (7)*q^10*(q^2+1)^1*M 4 2 +
    (-7)*q^11*(q^2+1)^0*M 3 3 + (7)*q^11*(q^2+1)^2*M 3 1 + (-3)*q^12*(q^2+1)^1*M 2 2 + (4)*q^13*(q^2+1)^0*M
    1 3 + (-4)*q^13*(q^2+1)^2*M 1 1 + (4)*q^14*(q^2+1)^1*M 0 2

theorem excessUnder_eq (h z : R) (s s' : Fin 6 → R) : excessUnder h z s s' =
    c_a0b0 h z * red₀ z s * red₀ z s' + c_a0b1 h z * red₀ z s * red₁ h z s'
      + c_a1b0 h z * red₁ h z s * red₀ z s' + c_a1b1 h z * red₁ h z s * red₁ h z s'
      + c_lb0 h z * longUnder h z (vert h 3) s * red₀ z s' + c_lb1 h z * longUnder h z (vert h 3) s * red₁ h z s' := by
  have b3 : bond h z s 3 = red₀ z s + red₁ h z s * z + D h z * (h ^ 3 * (red₁ h z s - red₀ z s * h)) := by
    rw [← bond_zero, ← change_three]; ring
  have b6 : bond h z s' 6 = red₀ z s' * trM z h (vert h 6) + red₁ h z s' * trM z h (mulσ₁ h (vert h 6)) := rfl
  rw [excessUnder, defectUnder, two_three_three, b3, b6, bond_zero, bond_zero, vert_six]
  simp only [trM, TRM, mulσ₁, Fin.sum_univ_six, at0, at1, at2, at3, at4, at5, D, c_a0b0, c_a0b1, c_a1b0,
    c_a1b1, c_lb0, c_lb1]
  ring

theorem scaled (h z q : R) (s s' : Fin 6 → R) : 16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excessUnder h z s s' =
    (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a0b0 h z) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s))
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a0b1 h z) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s))
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a1b0 h z) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s))
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a1b1 h z) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s))
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_lb0 h z) * (4 * q ^ 14 * (q ^ 2 + 1) ^ 3 * longUnder h z (vert h 3) s)
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_lb1 h z) * (4 * q ^ 14 * (q ^ 2 + 1) ^ 3 * longUnder h z (vert h 3) s)
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s') := by
  rw [excessUnder_eq]; ring

/-- The factor that fixes the sign, second nucleon `p`, third `p`, in `y = q² − 1`. -/
def Ppp (y : R) : R :=
  (24)*y^0 + (354)*y^1 + (2263)*y^2 + (8688)*y^3 + (23040)*y^4 + (45491)*y^5 + (69917)*y^6 + (85949)*y^7 +
  (85628)*y^8 + (68844)*y^9 + (43020)*y^10 + (18164)*y^11 + (1408)*y^12 + (-5664)*y^13 + (-5975)*y^14 +
  (-3704)*y^15 + (-1615)*y^16 + (-506)*y^17 + (-110)*y^18 + (-15)*y^19 + (-1)*y^20

theorem excessUnder_pp (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excessUnder h z (coord h (protonWord h a)) (coord h (protonWord h a)) =
      q ^ 16 * (q ^ 2 + 1) ^ 2 * ((q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) ^ 2) * Ppp (q ^ 2 - 1) := by
  have a0 := r0_proton hq hz ha
  have a1 := r1_proton hq hz ha
  have l := longUnder_proton hq hz ha
  rw [scaled, a0, a1, l, c_a0b0_eq hq hz, c_a0b1_eq hq hz, c_a1b0_eq hq hz, c_a1b1_eq hq hz,
    c_lb0_eq hq hz, c_lb1_eq hq hz, Ppp]
  ring

/-- The factor that fixes the sign, second nucleon `p`, third `n`, in `y = q² − 1`. -/
def Ppn (y : R) : R :=
  (2)*y^0 + (41)*y^1 + (270)*y^2 + (976)*y^3 + (2375)*y^4 + (4300)*y^5 + (6135)*y^6 + (7132)*y^7 +
  (6812)*y^8 + (5225)*y^9 + (2972)*y^10 + (931)*y^11 + (-272)*y^12 + (-597)*y^13 + (-438)*y^14 + (-200)*y^15
  + (-60)*y^16 + (-11)*y^17 + (-1)*y^18

theorem excessUnder_pn (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excessUnder h z (coord h (protonWord h a)) (coord h (neutronWord h a)) =
      q ^ 16 * (q ^ 2 + 1) ^ 4 * ((q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) ^ 2) * Ppn (q ^ 2 - 1) := by
  have a0 := r0_proton hq hz ha
  have a1 := r1_proton hq hz ha
  have l := longUnder_proton hq hz ha
  have b0 := r0_neutron hq hz ha
  have b1 := r1_neutron hq hz ha
  rw [scaled, a0, a1, l, b0, b1, c_a0b0_eq hq hz, c_a0b1_eq hq hz, c_a1b0_eq hq hz, c_a1b1_eq hq hz,
    c_lb0_eq hq hz, c_lb1_eq hq hz, Ppn]
  ring

/-- The factor that fixes the sign, second nucleon `n`, third `p`, in `y = q² − 1`. -/
def Pnp (y : R) : R :=
  (4)*y^0 + (58)*y^1 + (326)*y^2 + (1046)*y^3 + (2296)*y^4 + (3857)*y^5 + (5369)*y^6 + (6454)*y^7 +
  (6618)*y^8 + (5439)*y^9 + (3154)*y^10 + (789)*y^11 + (-640)*y^12 + (-936)*y^13 + (-622)*y^14 + (-262)*y^15
  + (-72)*y^16 + (-12)*y^17 + (-1)*y^18

theorem excessUnder_np (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excessUnder h z (coord h (neutronWord h a)) (coord h (protonWord h a)) =
      q ^ 16 * (q ^ 2 + 1) ^ 4 * ((q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) ^ 2) * Pnp (q ^ 2 - 1) := by
  have a0 := r0_neutron hq hz ha
  have a1 := r1_neutron hq hz ha
  have l := longUnder_neutron hq hz ha
  have b0 := r0_proton hq hz ha
  have b1 := r1_proton hq hz ha
  rw [scaled, a0, a1, l, b0, b1, c_a0b0_eq hq hz, c_a0b1_eq hq hz, c_a1b0_eq hq hz, c_a1b1_eq hq hz,
    c_lb0_eq hq hz, c_lb1_eq hq hz, Pnp]
  ring

/-- The factor that fixes the sign, second nucleon `n`, third `n`, in `y = q² − 1`. -/
def Pnn (y : R) : R :=
  (6)*y^0 + (40)*y^1 + (120)*y^2 + (229)*y^3 + (333)*y^4 + (433)*y^5 + (538)*y^6 + (577)*y^7 + (455)*y^8 +
  (204)*y^9 + (-17)*y^10 + (-101)*y^11 + (-78)*y^12 + (-33)*y^13 + (-8)*y^14 + (-1)*y^15

theorem excessUnder_nn (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excessUnder h z (coord h (neutronWord h a)) (coord h (neutronWord h a)) =
      q ^ 16 * (q ^ 2 + 1) ^ 6 * ((q ^ 2 - 1) ^ 5 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) ^ 2) * Pnn (q ^ 2 - 1) := by
  have a0 := r0_neutron hq hz ha
  have a1 := r1_neutron hq hz ha
  have l := longUnder_neutron hq hz ha
  rw [scaled, a0, a1, l, c_a0b0_eq hq hz, c_a0b1_eq hq hz, c_a1b0_eq hq hz, c_a1b1_eq hq hz,
    c_lb0_eq hq hz, c_lb1_eq hq hz, Pnn]
  ring

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem Ppp_pos {y : K} (h0 : 0 < y) (h1 : y ≤ 1) : 0 < Ppp y := by
  have le : ∀ i, i ≤ 13 → y ^ 13 ≤ y ^ i := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have ge : ∀ i, 13 ≤ i → y ^ i ≤ y ^ 13 := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have p : 0 < y ^ 13 := pow_pos h0 _
  rw [Ppp]
  linarith [le 0 (by norm_num), le 1 (by norm_num), le 2 (by norm_num), le 3 (by norm_num), le 4 (by norm_num), le 5
    (by norm_num), le 6 (by norm_num), le 7 (by norm_num), le 8 (by norm_num), le 9 (by norm_num), le 10 (by
    norm_num), le 11 (by norm_num), le 12 (by norm_num), ge 14 (by norm_num), ge 15 (by norm_num), ge 16 (by
    norm_num), ge 17 (by norm_num), ge 18 (by norm_num), ge 19 (by norm_num), ge 20 (by norm_num)]

theorem Ppn_pos {y : K} (h0 : 0 < y) (h1 : y ≤ 1) : 0 < Ppn y := by
  have le : ∀ i, i ≤ 12 → y ^ 12 ≤ y ^ i := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have ge : ∀ i, 12 ≤ i → y ^ i ≤ y ^ 12 := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have p : 0 < y ^ 12 := pow_pos h0 _
  rw [Ppn]
  linarith [le 0 (by norm_num), le 1 (by norm_num), le 2 (by norm_num), le 3 (by norm_num), le 4 (by norm_num), le 5
    (by norm_num), le 6 (by norm_num), le 7 (by norm_num), le 8 (by norm_num), le 9 (by norm_num), le 10 (by
    norm_num), le 11 (by norm_num), ge 13 (by norm_num), ge 14 (by norm_num), ge 15 (by norm_num), ge 16 (by
    norm_num), ge 17 (by norm_num), ge 18 (by norm_num)]

theorem Pnp_pos {y : K} (h0 : 0 < y) (h1 : y ≤ 1) : 0 < Pnp y := by
  have le : ∀ i, i ≤ 12 → y ^ 12 ≤ y ^ i := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have ge : ∀ i, 12 ≤ i → y ^ i ≤ y ^ 12 := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have p : 0 < y ^ 12 := pow_pos h0 _
  rw [Pnp]
  linarith [le 0 (by norm_num), le 1 (by norm_num), le 2 (by norm_num), le 3 (by norm_num), le 4 (by norm_num), le 5
    (by norm_num), le 6 (by norm_num), le 7 (by norm_num), le 8 (by norm_num), le 9 (by norm_num), le 10 (by
    norm_num), le 11 (by norm_num), ge 13 (by norm_num), ge 14 (by norm_num), ge 15 (by norm_num), ge 16 (by
    norm_num), ge 17 (by norm_num), ge 18 (by norm_num)]

theorem Pnn_pos {y : K} (h0 : 0 < y) (h1 : y ≤ 1) : 0 < Pnn y := by
  have le : ∀ i, i ≤ 10 → y ^ 10 ≤ y ^ i := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have ge : ∀ i, 10 ≤ i → y ^ i ≤ y ^ 10 := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have p : 0 < y ^ 10 := pow_pos h0 _
  rw [Pnn]
  linarith [le 0 (by norm_num), le 1 (by norm_num), le 2 (by norm_num), le 3 (by norm_num), le 4 (by norm_num), le 5
    (by norm_num), le 6 (by norm_num), le 7 (by norm_num), le 8 (by norm_num), le 9 (by norm_num), ge 11 (by
    norm_num), ge 12 (by norm_num), ge 13 (by norm_num), ge 14 (by norm_num), ge 15 (by norm_num)]

variable {h z q a : K} (hq1 : 1 < q) (hq2 : q ^ 2 ≤ 2) (hq : h * q = q ^ 2 - 1)
  (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h)

include hq1 hq2 hq hz ha in
/-- **Bound above free for every second and third production nucleon.** -/
theorem excessUnder_pos {s s' : Fin 6 → K} (hs : s = coord h (protonWord h a) ∨ s = coord h (neutronWord h a))
    (hs' : s' = coord h (protonWord h a) ∨ s' = coord h (neutronWord h a)) : 0 < excessUnder h z s s' := by
  have q0 : 0 < q := one_pos.trans hq1
  have y0 : 0 < q ^ 2 - 1 := by nlinarith
  have y1 : q ^ 2 - 1 ≤ 1 := by linarith
  have w : 0 < 16 * q ^ 40 * (q ^ 2 + 1) ^ 8 := by positivity
  refine (mul_pos_iff_of_pos_left w).mp ?_
  rcases hs with rfl | rfl <;> rcases hs' with rfl | rfl
  · rw [excessUnder_pp hq hz ha]; have := Ppp_pos y0 y1; positivity
  · rw [excessUnder_pn hq hz ha]; have := Ppn_pos y0 y1; positivity
  · rw [excessUnder_np hq hz ha]; have := Pnp_pos y0 y1; positivity
  · rw [excessUnder_nn hq hz ha]; have := Pnn_pos y0 y1; positivity

variable {A : Type*} [Ring A] [Algebra K A] (T : MarkovTrace K A) {n : ℕ}
  (hT : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
  (hfar : ∀ i j, i + 2 ≤ j → T.g i * T.g j = T.g j * T.g i)

include hq1 hq2 hq hz ha hT hbr hfar in
/-- **Three production nucleons with a `V³` bond on every pair have a larger trace than the free three**, for
`1 < q` and `q² ≤ 2`. `b₀` is the first nucleon, of positive trace. -/
theorem all_pairs_under_gt_free (hTz : T.z = z) {b₀ : A} (h0 : b₀ ∈ T.H n)
    (c1 : ∀ m, n + 1 ≤ m → Commute b₀ (T.g m)) (hpos : 0 < T.tr b₀) {s s' : Fin 6 → K}
    (hs : s = coord h (protonWord h a) ∨ s = coord h (neutronWord h a))
    (hs' : s' = coord h (protonWord h a) ∨ s' = coord h (neutronWord h a)) :
    T.tr (b₀ * (T.g n * T.ginv (n + 1)) ^ 0 * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.ginv n * T.ginv (n + 1) * T.ginv (n + 2) * (T.g (n + 3) * T.ginv (n + 4)) ^ 0
          * (T.g (n + 2) * T.g (n + 1) * T.g n))
        * (T.g (n + 3) * T.ginv (n + 4)) ^ 0 * emb (T.g (n + 4)) (T.g (n + 5)) s')
      < T.tr (b₀ * (T.g n * T.ginv (n + 1)) ^ 3 * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.ginv n * T.ginv (n + 1) * T.ginv (n + 2) * (T.g (n + 3) * T.ginv (n + 4)) ^ 3
          * (T.g (n + 2) * T.g (n + 1) * T.g n))
        * (T.g (n + 3) * T.ginv (n + 4)) ^ 3 * emb (T.g (n + 4)) (T.g (n + 5)) s') := by
  have e := excessUnder_pos hq1 hq2 hq hz ha hs hs'
  rw [excessUnder] at e
  rw [tr_all_pairs_under h T hT hbr hfar h0 c1, tr_all_pairs_under h T hT hbr hfar h0 c1, two_zero_left, hTz]
  refine mul_lt_mul_of_pos_left ?_ hpos
  simp only [Nat.reduceAdd, zero_mul, add_zero]
  linarith

end Order

end QOU.MassTheory.NucleonAllPairsUnderSign
