import QOU.MassTheory.NucleonAllPairs

/-!
# Three nucleons with all three pairs joined by `V³`: the trace is above the free value for `1 < q² ≤ 2`

Bean `qou-rf43`. `NucleonAllPairs.tr_all_pairs` gives the exact trace, over any commutative ring, with the bond from the
first to the third nucleon carried over the second. Here it is evaluated for the production proton and neutron words in
convention D, `h = q − q⁻¹` and `z = q³/(q² + 1)`, written without division.

* `excess_pp`, `excess_pn`, `excess_np`, `excess_nn`: bound minus free value, per trace of the first nucleon, in closed form. The
  labels are the second and the third nucleon; the first one enters by its trace only;
* `all_pairs_gt_free`: for `1 < q` and `q² ≤ 2` it is positive in all four cases. So `log (tr free / tr bound) < 0`, and
  the ruled logarithmic law does not bind any three production nucleons there.

The bound `q² ≤ 2` is not sharp: each case has one sign change, computed at `q ≈ 1.49` to `1.54` in
`docs/audits/2026-11-22-light-nuclei-a2-a3-gg-chain.md`, whose closed forms these agree with. The passage under the second
nucleon is not covered. No energy is claimed and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NucleonAllPairsSign

open QOU.MathlibExt.OcneanuTrace QOU.MassTheory.NucleonVertexBond QOU.MassTheory.NucleonTwoBonds
open QOU.MassTheory.NucleonAllPairs QOU.Machinery.H3 QOU.Mass.NucleonWordTraceClosedForm

section Ring

variable {R : Type*} [CommRing R] {h z q a : R}

theorem vert_six (h : R) : vert h 6 =
    ![h^10 + 3*h^8 - 4*h^4 + 1, h^11 + 4*h^9 + 3*h^7 - 3*h^5 - 2*h^3, -h^9 - 3*h^7 - h^5 + 2*h^3,
      h^8 + 3*h^6 + h^4 - 2*h^2, -h^10 - 4*h^8 - 3*h^6 + 3*h^4 + 2*h^2, 0] := by
  rw [vert, vert, vert, vert_three]
  funext i; fin_cases i <;> simp [mulσ₀, mulσ₁] <;> ring

/-- `long` behind `V³`, as a combination of the coordinates of the block. -/
theorem long_three (h z : R) (s : Fin 6 → R) : long h z (vert h 3) s =
    s 0 * (z*(-h^5*z + h^4*z^2 - h^4 + 1)) - s 1 * (z*(-h^4*z + h^3*z^2 - h^3 - z))
      - s 2 * (z*(-h^4*z + h^3*z^2 - h^3 - z))
      - s 3 * (z*(-h^7*z + h^6*z^2 - h^6 - 3*h^5*z + 3*h^4*z^2 - 3*h^4 - h^3*z + h^2*z^2 - h^2 - z^2))
      + s 4 * (z*(z - h)*(h^2*z + h + z))
      + s 5 * (z*(-h^6*z + h^5*z^2 - h^5 - 2*h^4*z + 2*h^3*z^2 - 2*h^3 + h*z^2 + z)) := by
  rw [long, vert_three]
  simp only [phi, theta, inv₀, inv₁, lmul₁, mulσ₀, mulσ₁, trM, TRM, Fin.sum_univ_six, Pi.add_apply,
    Pi.smul_apply, Pi.sub_apply, smul_eq_mul, at0, at1, at2, at3, at4, at5]
  ring

/-- Bound minus free value for the second block `s` and the third block `s'`, per trace of the first. -/
def excess (h z : R) (s s' : Fin 6 → R) : R :=
  bond h z s 3 * bond h z s' 6 + two h z s' 3 3 * defectOver h z 3 s - bond h z s 0 * bond h z s' 0

/-- `h` and `z` against powers of `q`. -/
theorem mono (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (i j : ℕ) :
    (h * q) ^ i * (z * (q ^ 2 + 1)) ^ j = (q ^ 2 - 1) ^ i * (q ^ 3) ^ j := by rw [hq, hz]

/-- Coefficient of a product in `excess_eq`. -/
def c_a0b0 (h z : R) : R :=
  -h^4*(h^12*z^2 - 2*h^11*z^3 + h^11*z + h^10*z^4 + 3*h^10*z^2 - 7*h^9*z^3 + 5*h^9*z + 3*h^8*z^4 - 2*h^8*z^2
  + h^8 - 2*h^7*z^3 + 2*h^7*z - 4*h^6*z^2 + h^6 + 8*h^5*z^3 - 10*h^5*z - 4*h^4*z^4 + 9*h^4*z^2 - 3*h^4 -
  2*h^3*z - h^2 + 5*h*z - 5*z^2 + 3)

theorem c_a0b0_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a0b0 h z =
      -q^6*(q - 1)^4*(q + 1)^4*(q^24 - 5*q^22 + 11*q^20 - 23*q^18 + 37*q^16 - 43*q^14 + 59*q^12 - 42*q^10 +
      48*q^8 - 26*q^6 + 17*q^4 - 7*q^2 + 1) := by
  have M := mono hq hz
  rw [c_a0b0]
  linear_combination
    (-1)*q^0*(q^2+1)^2*M 16 2 + (2)*q^1*(q^2+1)^1*M 15 3 + (-1)*q^1*(q^2+1)^3*M 15 1 + (-1)*q^2*(q^2+1)^0*M
    14 4 + (-3)*q^2*(q^2+1)^2*M 14 2 + (7)*q^3*(q^2+1)^1*M 13 3 + (-5)*q^3*(q^2+1)^3*M 13 1 +
    (-3)*q^4*(q^2+1)^0*M 12 4 + (2)*q^4*(q^2+1)^2*M 12 2 + (-1)*q^4*(q^2+1)^4*M 12 0 + (2)*q^5*(q^2+1)^1*M
    11 3 + (-2)*q^5*(q^2+1)^3*M 11 1 + (4)*q^6*(q^2+1)^2*M 10 2 + (-1)*q^6*(q^2+1)^4*M 10 0 +
    (-8)*q^7*(q^2+1)^1*M 9 3 + (10)*q^7*(q^2+1)^3*M 9 1 + (4)*q^8*(q^2+1)^0*M 8 4 + (-9)*q^8*(q^2+1)^2*M 8 2
    + (3)*q^8*(q^2+1)^4*M 8 0 + (2)*q^9*(q^2+1)^3*M 7 1 + (1)*q^10*(q^2+1)^4*M 6 0 + (-5)*q^11*(q^2+1)^3*M 5
    1 + (5)*q^12*(q^2+1)^2*M 4 2 + (-3)*q^12*(q^2+1)^4*M 4 0

/-- Coefficient of a product in `excess_eq`. -/
def c_a0b1 (h z : R) : R :=
  h^3*(h^12*z^2 - 2*h^11*z^3 + h^11*z + h^10*z^4 + 3*h^10*z^2 - 7*h^9*z^3 + 5*h^9*z + 3*h^8*z^4 - 2*h^8*z^2
  + h^8 - 3*h^7*z^3 + h^7*z + h^6*z^4 - 2*h^6*z^2 + 4*h^5*z^3 - 8*h^5*z - 2*h^4*z^4 + 7*h^4*z^2 - 3*h^4 -
  2*h^3*z + h*z^3 + h*z - 2*z^2 + 2)

theorem c_a0b1_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a0b1 h z =
      q^9*(q - 1)^3*(q + 1)^3*(q^22 - 6*q^20 + 15*q^18 - 29*q^16 + 45*q^14 - 53*q^12 + 64*q^10 - 48*q^8 +
      48*q^6 - 24*q^4 + 15*q^2 - 4) := by
  have M := mono hq hz
  rw [c_a0b1]
  linear_combination
    (1)*q^1*(q^2+1)^2*M 15 2 + (-2)*q^2*(q^2+1)^1*M 14 3 + (1)*q^2*(q^2+1)^3*M 14 1 + (1)*q^3*(q^2+1)^0*M 13
    4 + (3)*q^3*(q^2+1)^2*M 13 2 + (-7)*q^4*(q^2+1)^1*M 12 3 + (5)*q^4*(q^2+1)^3*M 12 1 +
    (3)*q^5*(q^2+1)^0*M 11 4 + (-2)*q^5*(q^2+1)^2*M 11 2 + (1)*q^5*(q^2+1)^4*M 11 0 + (-3)*q^6*(q^2+1)^1*M
    10 3 + (1)*q^6*(q^2+1)^3*M 10 1 + (1)*q^7*(q^2+1)^0*M 9 4 + (-2)*q^7*(q^2+1)^2*M 9 2 +
    (4)*q^8*(q^2+1)^1*M 8 3 + (-8)*q^8*(q^2+1)^3*M 8 1 + (-2)*q^9*(q^2+1)^0*M 7 4 + (7)*q^9*(q^2+1)^2*M 7 2
    + (-3)*q^9*(q^2+1)^4*M 7 0 + (-2)*q^10*(q^2+1)^3*M 6 1 + (1)*q^12*(q^2+1)^1*M 4 3 + (1)*q^12*(q^2+1)^3*M
    4 1 + (-2)*q^13*(q^2+1)^2*M 3 2 + (2)*q^13*(q^2+1)^4*M 3 0

/-- Coefficient of a product in `excess_eq`. -/
def c_a1b0 (h z : R) : R :=
  h^3*(h^12*z^2 - 2*h^11*z^3 + h^11*z + h^10*z^4 + 3*h^10*z^2 - 7*h^9*z^3 + 5*h^9*z + 3*h^8*z^4 - h^8*z^2 +
  h^8 - 3*h^7*z^3 + 3*h^7*z - h^6*z^2 + h^6 + 5*h^5*z^3 - 5*h^5*z - 4*h^4*z^4 + 8*h^4*z^2 - 2*h^4 + h^3*z -
  4*h^2*z^2 + 4*h*z^3 - h*z - z^2 + 1)

theorem c_a1b0_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a1b0 h z =
      q^7*(q - 1)^3*(q + 1)^3*(q^24 - 4*q^22 + 10*q^20 - 21*q^18 + 33*q^16 - 45*q^14 + 55*q^12 - 48*q^10 +
      48*q^8 - 29*q^6 + 18*q^4 - 7*q^2 + 1) := by
  have M := mono hq hz
  rw [c_a1b0]
  linear_combination
    (1)*q^1*(q^2+1)^2*M 15 2 + (-2)*q^2*(q^2+1)^1*M 14 3 + (1)*q^2*(q^2+1)^3*M 14 1 + (1)*q^3*(q^2+1)^0*M 13
    4 + (3)*q^3*(q^2+1)^2*M 13 2 + (-7)*q^4*(q^2+1)^1*M 12 3 + (5)*q^4*(q^2+1)^3*M 12 1 +
    (3)*q^5*(q^2+1)^0*M 11 4 + (-1)*q^5*(q^2+1)^2*M 11 2 + (1)*q^5*(q^2+1)^4*M 11 0 + (-3)*q^6*(q^2+1)^1*M
    10 3 + (3)*q^6*(q^2+1)^3*M 10 1 + (-1)*q^7*(q^2+1)^2*M 9 2 + (1)*q^7*(q^2+1)^4*M 9 0 +
    (5)*q^8*(q^2+1)^1*M 8 3 + (-5)*q^8*(q^2+1)^3*M 8 1 + (-4)*q^9*(q^2+1)^0*M 7 4 + (8)*q^9*(q^2+1)^2*M 7 2
    + (-2)*q^9*(q^2+1)^4*M 7 0 + (1)*q^10*(q^2+1)^3*M 6 1 + (-4)*q^11*(q^2+1)^2*M 5 2 + (4)*q^12*(q^2+1)^1*M
    4 3 + (-1)*q^12*(q^2+1)^3*M 4 1 + (-1)*q^13*(q^2+1)^2*M 3 2 + (1)*q^13*(q^2+1)^4*M 3 0

/-- Coefficient of a product in `excess_eq`. -/
def c_a1b1 (h z : R) : R :=
  -h^3*(h^11*z^2 - 2*h^10*z^3 + h^10*z + h^9*z^4 + 3*h^9*z^2 - 7*h^8*z^3 + 5*h^8*z + 3*h^7*z^4 - h^7*z^2 +
  h^7 - 4*h^6*z^3 + 2*h^6*z + h^5*z^4 + h^5*z^2 + h^4*z^3 - 3*h^4*z - 2*h^3*z^4 + 6*h^3*z^2 - 2*h^3 -
  h^2*z^3 - 3*h*z^2 + 3*z^3 - 3*z)

theorem c_a1b1_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a1b1 h z =
      -q^10*(q - 1)^3*(q + 1)^3*(q^20 - 4*q^18 + 9*q^16 - 18*q^14 + 22*q^12 - 34*q^10 + 26*q^8 - 30*q^6 +
      17*q^4 - 11*q^2 + 4) := by
  have M := mono hq hz
  rw [c_a1b1]
  linear_combination
    (-1)*q^2*(q^2+1)^2*M 14 2 + (2)*q^3*(q^2+1)^1*M 13 3 + (-1)*q^3*(q^2+1)^3*M 13 1 + (-1)*q^4*(q^2+1)^0*M
    12 4 + (-3)*q^4*(q^2+1)^2*M 12 2 + (7)*q^5*(q^2+1)^1*M 11 3 + (-5)*q^5*(q^2+1)^3*M 11 1 +
    (-3)*q^6*(q^2+1)^0*M 10 4 + (1)*q^6*(q^2+1)^2*M 10 2 + (-1)*q^6*(q^2+1)^4*M 10 0 + (4)*q^7*(q^2+1)^1*M 9
    3 + (-2)*q^7*(q^2+1)^3*M 9 1 + (-1)*q^8*(q^2+1)^0*M 8 4 + (-1)*q^8*(q^2+1)^2*M 8 2 +
    (-1)*q^9*(q^2+1)^1*M 7 3 + (3)*q^9*(q^2+1)^3*M 7 1 + (2)*q^10*(q^2+1)^0*M 6 4 + (-6)*q^10*(q^2+1)^2*M 6
    2 + (2)*q^10*(q^2+1)^4*M 6 0 + (1)*q^11*(q^2+1)^1*M 5 3 + (3)*q^12*(q^2+1)^2*M 4 2 +
    (-3)*q^13*(q^2+1)^1*M 3 3 + (3)*q^13*(q^2+1)^3*M 3 1

/-- Coefficient of a product in `excess_eq`. -/
def c_lb0 (h z : R) : R :=
  -h^4*(-h + z)*(h^2 + 2)*(-h^4 + h^3*z + 1)

theorem c_lb0_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_lb0 h z =
      -q^5*(q - 1)^4*(q + 1)^4*(q^2 + 1)^2*(q^4 + 1)*(2*q^6 - 2*q^4 + 3*q^2 - 1) := by
  have M := mono hq hz
  rw [c_lb0]
  linear_combination
    (-1)*q^5*(q^2+1)^4*M 11 0 + (2)*q^6*(q^2+1)^3*M 10 1 + (-1)*q^7*(q^2+1)^2*M 9 2 + (-2)*q^7*(q^2+1)^4*M 9
    0 + (4)*q^8*(q^2+1)^3*M 8 1 + (-2)*q^9*(q^2+1)^2*M 7 2 + (1)*q^9*(q^2+1)^4*M 7 0 + (-1)*q^10*(q^2+1)^3*M
    6 1 + (2)*q^11*(q^2+1)^4*M 5 0 + (-2)*q^12*(q^2+1)^3*M 4 1

/-- Coefficient of a product in `excess_eq`. -/
def c_lb1 (h z : R) : R :=
  h^5*(-h + z)*(h^2 + 1)*(-h^2 + h*z - 1)

theorem c_lb1_eq (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 16 * (q ^ 2 + 1) ^ 4 * c_lb1 h z =
      -q^6*(q - 1)^5*(q + 1)^5*(q^2 + 1)^2*(q^4 + 1)*(q^4 - q^2 + 1) := by
  have M := mono hq hz
  rw [c_lb1]
  linear_combination
    (1)*q^6*(q^2+1)^4*M 10 0 + (-2)*q^7*(q^2+1)^3*M 9 1 + (1)*q^8*(q^2+1)^2*M 8 2 + (2)*q^8*(q^2+1)^4*M 8 0
    + (-3)*q^9*(q^2+1)^3*M 7 1 + (1)*q^10*(q^2+1)^2*M 6 2 + (1)*q^10*(q^2+1)^4*M 6 0 + (-1)*q^11*(q^2+1)^3*M
    5 1

theorem r0_proton (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z (coord h (protonWord h a)) =
      q*(q^4 + 1)^2*(q^10 - 4*q^8 + 7*q^6 - 5*q^4 + 3*q^2 - 1) := by
  rw [red₀_proton]
  obtain rfl : h = -2 * a := by linear_combination ha
  have M := mono hq hz
  linear_combination
    (1)*q^1*(q^2+1)^1*M 9 0 + (-1)*q^2*(q^2+1)^0*M 8 1 + (5)*q^3*(q^2+1)^1*M 7 0 + (-4)*q^4*(q^2+1)^0*M 6 1
    + (9)*q^5*(q^2+1)^1*M 5 0 + (-6)*q^6*(q^2+1)^0*M 4 1 + (5)*q^7*(q^2+1)^1*M 3 0 + (-2)*q^8*(q^2+1)^0*M 2
    1 + (-2)*q^9*(q^2+1)^1*M 1 0 + (4)*q^10*(q^2+1)^0*M 0 1

theorem r1_proton (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z (coord h (protonWord h a)) =
      (q - 1)*(q + 1)*(q^4 + 1)*(q^14 - 3*q^12 + 7*q^10 - 5*q^8 + 6*q^6 - 4*q^4 + 2*q^2 - 1) := by
  rw [red₁_proton]
  obtain rfl : h = -2 * a := by linear_combination ha
  have M := mono hq hz
  linear_combination
    (1)*q^0*(q^2+1)^1*M 10 0 + (-1)*q^1*(q^2+1)^0*M 9 1 + (6)*q^2*(q^2+1)^1*M 8 0 + (-5)*q^3*(q^2+1)^0*M 7 1
    + (13)*q^4*(q^2+1)^1*M 6 0 + (-9)*q^5*(q^2+1)^0*M 5 1 + (11)*q^6*(q^2+1)^1*M 4 0 + (-4)*q^7*(q^2+1)^0*M
    3 1 + (1)*q^8*(q^2+1)^1*M 2 0 + (6)*q^9*(q^2+1)^0*M 1 1

theorem long_proton (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    4 * q ^ 14 * (q ^ 2 + 1) ^ 3 * long h z (vert h 3) (coord h (protonWord h a)) =
      q^4*(q^4 + 1)*(q^26 - 4*q^24 + 11*q^22 - 21*q^20 + 31*q^18 - 38*q^16 + 47*q^14 - 46*q^12 + 40*q^10 -
      30*q^8 + 21*q^6 - 11*q^4 + 4*q^2 - 1) := by
  rw [long_three, coord_proton]
  simp only [at0, at1, at2, at3, at4, at5]
  obtain rfl : h = -2 * a := by linear_combination ha
  have M := mono hq hz
  linear_combination
    (1)*q^0*(q^2+1)^1*M 14 2 + (-1)*q^1*(q^2+1)^0*M 13 3 + (1)*q^1*(q^2+1)^2*M 13 1 + (8)*q^2*(q^2+1)^1*M 12
    2 + (-8)*q^3*(q^2+1)^0*M 11 3 + (8)*q^3*(q^2+1)^2*M 11 1 + (26)*q^4*(q^2+1)^1*M 10 2 +
    (-26)*q^5*(q^2+1)^0*M 9 3 + (26)*q^5*(q^2+1)^2*M 9 1 + (44)*q^6*(q^2+1)^1*M 8 2 + (-44)*q^7*(q^2+1)^0*M
    7 3 + (44)*q^7*(q^2+1)^2*M 7 1 + (38)*q^8*(q^2+1)^1*M 6 2 + (-38)*q^9*(q^2+1)^0*M 5 3 +
    (38)*q^9*(q^2+1)^2*M 5 1 + (11)*q^10*(q^2+1)^1*M 4 2 + (-10)*q^11*(q^2+1)^0*M 3 3 +
    (11)*q^11*(q^2+1)^2*M 3 1 + (-1)*q^12*(q^2+1)^1*M 2 2 + (6)*q^13*(q^2+1)^0*M 1 3 + (-2)*q^13*(q^2+1)^2*M
    1 1 + (4)*q^14*(q^2+1)^1*M 0 2

theorem r0_neutron (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z (coord h (neutronWord h a)) =
      q*(q^2 + 1)^2*(q^14 - 4*q^12 + 7*q^10 - 8*q^8 + 8*q^6 - 5*q^4 + 3*q^2 - 1) := by
  rw [red₀_neutron]
  obtain rfl : h = -2 * a := by linear_combination ha
  have M := mono hq hz
  linear_combination
    (1)*q^1*(q^2+1)^1*M 9 0 + (-1)*q^2*(q^2+1)^0*M 8 1 + (7)*q^3*(q^2+1)^1*M 7 0 + (-6)*q^4*(q^2+1)^0*M 6 1
    + (14)*q^5*(q^2+1)^1*M 5 0 + (-9)*q^6*(q^2+1)^0*M 4 1 + (7)*q^7*(q^2+1)^1*M 3 0 + (-3)*q^8*(q^2+1)^0*M 2
    1 + (-4)*q^9*(q^2+1)^1*M 1 0 + (4)*q^10*(q^2+1)^0*M 0 1

theorem r1_neutron (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z (coord h (neutronWord h a)) =
      (q - 1)*(q + 1)*(q^2 + 1)^2*(q^7 - q^6 - q^5 + q^4 + q^3 - q^2 + 1)*(q^7 + q^6 - q^5 - q^4 + q^3 + q^2
      - 1) := by
  rw [red₁_neutron]
  obtain rfl : h = -2 * a := by linear_combination ha
  have M := mono hq hz
  linear_combination
    (1)*q^0*(q^2+1)^1*M 10 0 + (-1)*q^1*(q^2+1)^0*M 9 1 + (8)*q^2*(q^2+1)^1*M 8 0 + (-7)*q^3*(q^2+1)^0*M 7 1
    + (20)*q^4*(q^2+1)^1*M 6 0 + (-14)*q^5*(q^2+1)^0*M 5 1 + (16)*q^6*(q^2+1)^1*M 4 0 + (-7)*q^7*(q^2+1)^0*M
    3 1 + (4)*q^9*(q^2+1)^0*M 1 1

theorem long_neutron (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    4 * q ^ 14 * (q ^ 2 + 1) ^ 3 * long h z (vert h 3) (coord h (neutronWord h a)) =
      q^4*(q^2 + 1)^2*(q^4 + 1)*(q^22 - 4*q^20 + 9*q^18 - 15*q^16 + 20*q^14 - 23*q^12 + 24*q^10 - 20*q^8 +
      15*q^6 - 9*q^4 + 4*q^2 - 1) := by
  rw [long_three, coord_neutron]
  simp only [at0, at1, at2, at3, at4, at5]
  obtain rfl : h = -2 * a := by linear_combination ha
  have M := mono hq hz
  linear_combination
    (1)*q^0*(q^2+1)^1*M 14 2 + (-1)*q^1*(q^2+1)^0*M 13 3 + (1)*q^1*(q^2+1)^2*M 13 1 + (10)*q^2*(q^2+1)^1*M
    12 2 + (-10)*q^3*(q^2+1)^0*M 11 3 + (10)*q^3*(q^2+1)^2*M 11 1 + (37)*q^4*(q^2+1)^1*M 10 2 +
    (-37)*q^5*(q^2+1)^0*M 9 3 + (37)*q^5*(q^2+1)^2*M 9 1 + (64)*q^6*(q^2+1)^1*M 8 2 + (-64)*q^7*(q^2+1)^0*M
    7 3 + (64)*q^7*(q^2+1)^2*M 7 1 + (52)*q^8*(q^2+1)^1*M 6 2 + (-52)*q^9*(q^2+1)^0*M 5 3 +
    (52)*q^9*(q^2+1)^2*M 5 1 + (15)*q^10*(q^2+1)^1*M 4 2 + (-15)*q^11*(q^2+1)^0*M 3 3 +
    (15)*q^11*(q^2+1)^2*M 3 1 + (-3)*q^12*(q^2+1)^1*M 2 2 + (4)*q^13*(q^2+1)^0*M 1 3 + (-4)*q^13*(q^2+1)^2*M
    1 1 + (4)*q^14*(q^2+1)^1*M 0 2

theorem excess_eq (h z : R) (s s' : Fin 6 → R) : excess h z s s' =
    c_a0b0 h z * red₀ z s * red₀ z s' + c_a0b1 h z * red₀ z s * red₁ h z s'
      + c_a1b0 h z * red₁ h z s * red₀ z s' + c_a1b1 h z * red₁ h z s * red₁ h z s'
      + c_lb0 h z * long h z (vert h 3) s * red₀ z s' + c_lb1 h z * long h z (vert h 3) s * red₁ h z s' := by
  have b3 : bond h z s 3 = red₀ z s + red₁ h z s * z + D h z * (h ^ 3 * (red₁ h z s - red₀ z s * h)) := by
    rw [← bond_zero, ← change_three]; ring
  have b6 : bond h z s' 6 = red₀ z s' * trM z h (vert h 6) + red₁ h z s' * trM z h (mulσ₁ h (vert h 6)) := rfl
  rw [excess, defectOver, two_three_three, b3, b6, bond_zero, bond_zero, vert_six]
  simp only [trM, TRM, mulσ₁, Fin.sum_univ_six, at0, at1, at2, at3, at4, at5, D, c_a0b0, c_a0b1, c_a1b0,
    c_a1b1, c_lb0, c_lb1]
  ring

theorem scaled (h z q : R) (s s' : Fin 6 → R) : 16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excess h z s s' =
    (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a0b0 h z) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s))
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a0b1 h z) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s))
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a1b0 h z) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s))
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_a1b1 h z) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s))
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_lb0 h z) * (4 * q ^ 14 * (q ^ 2 + 1) ^ 3 * long h z (vert h 3) s)
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₀ z s')
      + (q ^ 16 * (q ^ 2 + 1) ^ 4 * c_lb1 h z) * (4 * q ^ 14 * (q ^ 2 + 1) ^ 3 * long h z (vert h 3) s)
        * (4 * q ^ 10 * (q ^ 2 + 1) ^ 1 * red₁ h z s') := by
  rw [excess_eq]; ring

/-- The factor that fixes the sign, second nucleon `p`, third `p`, in `y = q² − 1`. -/
def Ppp (y : R) : R :=
  (24)*y^0 + (402)*y^1 + (2995)*y^2 + (13536)*y^3 + (42343)*y^4 + (98587)*y^5 + (178595)*y^6 + (258786)*y^7
  + (304431)*y^8 + (290939)*y^9 + (220572)*y^10 + (121140)*y^11 + (29018)*y^12 + (-30215)*y^13 +
  (-51333)*y^14 + (-45679)*y^15 + (-29706)*y^16 + (-15153)*y^17 + (-6189)*y^18 + (-2026)*y^19 + (-524)*y^20
  + (-103)*y^21 + (-14)*y^22 + (-1)*y^23

theorem excess_pp (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excess h z (coord h (protonWord h a)) (coord h (protonWord h a)) =
      q ^ 12 * (q ^ 2 + 1) ^ 2 * ((q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) ^ 2) * Ppp (q ^ 2 - 1) := by
  have a0 := r0_proton hq hz ha
  have a1 := r1_proton hq hz ha
  have l := long_proton hq hz ha
  rw [scaled, a0, a1, l, c_a0b0_eq hq hz, c_a0b1_eq hq hz, c_a1b0_eq hq hz, c_a1b1_eq hq hz,
    c_lb0_eq hq hz, c_lb1_eq hq hz, Ppp]
  ring

/-- The factor that fixes the sign, second nucleon `p`, third `n`, in `y = q² − 1`. -/
def Ppn (y : R) : R :=
  (2)*y^0 + (45)*y^1 + (354)*y^2 + (1549)*y^3 + (4529)*y^4 + (9762)*y^5 + (16464)*y^6 + (22534)*y^7 +
  (25441)*y^8 + (23525)*y^9 + (17037)*y^10 + (8300)*y^11 + (561)*y^12 + (-3888)*y^13 + (-4842)*y^14 +
  (-3697)*y^15 + (-2080)*y^16 + (-899)*y^17 + (-298)*y^18 + (-73)*y^19 + (-12)*y^20 + (-1)*y^21

theorem excess_pn (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excess h z (coord h (protonWord h a)) (coord h (neutronWord h a)) =
      q ^ 12 * (q ^ 2 + 1) ^ 4 * ((q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) ^ 2) * Ppn (q ^ 2 - 1) := by
  have a0 := r0_proton hq hz ha
  have a1 := r1_proton hq hz ha
  have l := long_proton hq hz ha
  have b0 := r0_neutron hq hz ha
  have b1 := r1_neutron hq hz ha
  rw [scaled, a0, a1, l, b0, b1, c_a0b0_eq hq hz, c_a0b1_eq hq hz, c_a1b0_eq hq hz, c_a1b1_eq hq hz,
    c_lb0_eq hq hz, c_lb1_eq hq hz, Ppn]
  ring

/-- The factor that fixes the sign, second nucleon `n`, third `p`, in `y = q² − 1`. -/
def Pnp (y : R) : R :=
  (4)*y^0 + (66)*y^1 + (446)*y^2 + (1748)*y^3 + (4638)*y^4 + (9149)*y^5 + (14351)*y^6 + (18782)*y^7 +
  (20895)*y^8 + (19232)*y^9 + (13211)*y^10 + (4409)*y^11 + (-3647)*y^12 + (-7865)*y^13 + (-7799)*y^14 +
  (-5357)*y^15 + (-2762)*y^16 + (-1094)*y^17 + (-333)*y^18 + (-76)*y^19 + (-12)*y^20 + (-1)*y^21

theorem excess_np (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excess h z (coord h (neutronWord h a)) (coord h (protonWord h a)) =
      q ^ 12 * (q ^ 2 + 1) ^ 4 * ((q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) ^ 2) * Pnp (q ^ 2 - 1) := by
  have a0 := r0_neutron hq hz ha
  have a1 := r1_neutron hq hz ha
  have l := long_neutron hq hz ha
  have b0 := r0_proton hq hz ha
  have b1 := r1_proton hq hz ha
  rw [scaled, a0, a1, l, b0, b1, c_a0b0_eq hq hz, c_a0b1_eq hq hz, c_a1b0_eq hq hz, c_a1b1_eq hq hz,
    c_lb0_eq hq hz, c_lb1_eq hq hz, Pnp]
  ring

/-- The factor that fixes the sign, second nucleon `n`, third `n`, in `y = q² − 1`. -/
def Pnn (y : R) : R :=
  (6)*y^0 + (52)*y^1 + (204)*y^2 + (494)*y^3 + (859)*y^4 + (1211)*y^5 + (1536)*y^6 + (1786)*y^7 + (1736)*y^8
  + (1172)*y^9 + (253)*y^10 + (-535)*y^11 + (-833)*y^12 + (-692)*y^13 + (-397)*y^14 + (-166)*y^15 +
  (-50)*y^16 + (-10)*y^17 + (-1)*y^18

theorem excess_nn (hq : h * q = q ^ 2 - 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h) :
    16 * q ^ 40 * (q ^ 2 + 1) ^ 8 * excess h z (coord h (neutronWord h a)) (coord h (neutronWord h a)) =
      q ^ 12 * (q ^ 2 + 1) ^ 6 * ((q ^ 2 - 1) ^ 5 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) ^ 2) * Pnn (q ^ 2 - 1) := by
  have a0 := r0_neutron hq hz ha
  have a1 := r1_neutron hq hz ha
  have l := long_neutron hq hz ha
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
    norm_num), ge 17 (by norm_num), ge 18 (by norm_num), ge 19 (by norm_num), ge 20 (by norm_num), ge 21 (by
    norm_num), ge 22 (by norm_num), ge 23 (by norm_num)]

theorem Ppn_pos {y : K} (h0 : 0 < y) (h1 : y ≤ 1) : 0 < Ppn y := by
  have le : ∀ i, i ≤ 13 → y ^ 13 ≤ y ^ i := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have ge : ∀ i, 13 ≤ i → y ^ i ≤ y ^ 13 := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have p : 0 < y ^ 13 := pow_pos h0 _
  rw [Ppn]
  linarith [le 0 (by norm_num), le 1 (by norm_num), le 2 (by norm_num), le 3 (by norm_num), le 4 (by norm_num), le 5
    (by norm_num), le 6 (by norm_num), le 7 (by norm_num), le 8 (by norm_num), le 9 (by norm_num), le 10 (by
    norm_num), le 11 (by norm_num), le 12 (by norm_num), ge 14 (by norm_num), ge 15 (by norm_num), ge 16 (by
    norm_num), ge 17 (by norm_num), ge 18 (by norm_num), ge 19 (by norm_num), ge 20 (by norm_num), ge 21 (by
    norm_num)]

theorem Pnp_pos {y : K} (h0 : 0 < y) (h1 : y ≤ 1) : 0 < Pnp y := by
  have le : ∀ i, i ≤ 12 → y ^ 12 ≤ y ^ i := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have ge : ∀ i, 12 ≤ i → y ^ i ≤ y ^ 12 := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have p : 0 < y ^ 12 := pow_pos h0 _
  rw [Pnp]
  linarith [le 0 (by norm_num), le 1 (by norm_num), le 2 (by norm_num), le 3 (by norm_num), le 4 (by norm_num), le 5
    (by norm_num), le 6 (by norm_num), le 7 (by norm_num), le 8 (by norm_num), le 9 (by norm_num), le 10 (by
    norm_num), le 11 (by norm_num), ge 13 (by norm_num), ge 14 (by norm_num), ge 15 (by norm_num), ge 16 (by
    norm_num), ge 17 (by norm_num), ge 18 (by norm_num), ge 19 (by norm_num), ge 20 (by norm_num), ge 21 (by
    norm_num)]

theorem Pnn_pos {y : K} (h0 : 0 < y) (h1 : y ≤ 1) : 0 < Pnn y := by
  have le : ∀ i, i ≤ 11 → y ^ 11 ≤ y ^ i := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have ge : ∀ i, 11 ≤ i → y ^ i ≤ y ^ 11 := fun i hi => pow_le_pow_of_le_one h0.le h1 hi
  have p : 0 < y ^ 11 := pow_pos h0 _
  rw [Pnn]
  linarith [le 0 (by norm_num), le 1 (by norm_num), le 2 (by norm_num), le 3 (by norm_num), le 4 (by norm_num), le 5
    (by norm_num), le 6 (by norm_num), le 7 (by norm_num), le 8 (by norm_num), le 9 (by norm_num), le 10 (by
    norm_num), ge 12 (by norm_num), ge 13 (by norm_num), ge 14 (by norm_num), ge 15 (by norm_num), ge 16 (by
    norm_num), ge 17 (by norm_num), ge 18 (by norm_num)]

variable {h z q a : K} (hq1 : 1 < q) (hq2 : q ^ 2 ≤ 2) (hq : h * q = q ^ 2 - 1)
  (hz : z * (q ^ 2 + 1) = q ^ 3) (ha : 2 * a = -h)

include hq1 hq2 hq hz ha in
/-- **Bound above free for every second and third production nucleon.** -/
theorem excess_pos {s s' : Fin 6 → K} (hs : s = coord h (protonWord h a) ∨ s = coord h (neutronWord h a))
    (hs' : s' = coord h (protonWord h a) ∨ s' = coord h (neutronWord h a)) : 0 < excess h z s s' := by
  have q0 : 0 < q := one_pos.trans hq1
  have y0 : 0 < q ^ 2 - 1 := by nlinarith
  have y1 : q ^ 2 - 1 ≤ 1 := by linarith
  have w : 0 < 16 * q ^ 40 * (q ^ 2 + 1) ^ 8 := by positivity
  refine (mul_pos_iff_of_pos_left w).mp ?_
  rcases hs with rfl | rfl <;> rcases hs' with rfl | rfl
  · rw [excess_pp hq hz ha]; have := Ppp_pos y0 y1; positivity
  · rw [excess_pn hq hz ha]; have := Ppn_pos y0 y1; positivity
  · rw [excess_np hq hz ha]; have := Pnp_pos y0 y1; positivity
  · rw [excess_nn hq hz ha]; have := Pnn_pos y0 y1; positivity

variable {A : Type*} [Ring A] [Algebra K A] (T : MarkovTrace K A) {n : ℕ}
  (hT : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
  (hfar : ∀ i j, i + 2 ≤ j → T.g i * T.g j = T.g j * T.g i)

include hq1 hq2 hq hz ha hT hbr hfar in
/-- **Three production nucleons with a `V³` bond on every pair have a larger trace than the free three**, for
`1 < q` and `q² ≤ 2`. `b₀` is the first nucleon, of positive trace. -/
theorem all_pairs_gt_free (hTz : T.z = z) {b₀ : A} (h0 : b₀ ∈ T.H n)
    (c1 : ∀ m, n + 1 ≤ m → Commute b₀ (T.g m)) (hpos : 0 < T.tr b₀) {s s' : Fin 6 → K}
    (hs : s = coord h (protonWord h a) ∨ s = coord h (neutronWord h a))
    (hs' : s' = coord h (protonWord h a) ∨ s' = coord h (neutronWord h a)) :
    T.tr (b₀ * (T.g n * T.ginv (n + 1)) ^ 0 * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.g n * T.g (n + 1) * T.g (n + 2) * (T.g (n + 3) * T.ginv (n + 4)) ^ 0
          * (T.ginv (n + 2) * T.ginv (n + 1) * T.ginv n))
        * (T.g (n + 3) * T.ginv (n + 4)) ^ 0 * emb (T.g (n + 4)) (T.g (n + 5)) s')
      < T.tr (b₀ * (T.g n * T.ginv (n + 1)) ^ 3 * emb (T.g (n + 1)) (T.g (n + 2)) s
        * (T.g n * T.g (n + 1) * T.g (n + 2) * (T.g (n + 3) * T.ginv (n + 4)) ^ 3
          * (T.ginv (n + 2) * T.ginv (n + 1) * T.ginv n))
        * (T.g (n + 3) * T.ginv (n + 4)) ^ 3 * emb (T.g (n + 4)) (T.g (n + 5)) s') := by
  have e := excess_pos hq1 hq2 hq hz ha hs hs'
  rw [excess] at e
  rw [tr_all_pairs h T hT hbr hfar h0 c1, tr_all_pairs h T hT hbr hfar h0 c1, two_zero_left, hTz]
  refine mul_lt_mul_of_pos_left ?_ hpos
  simp only [Nat.reduceAdd, zero_mul, add_zero]
  linarith

end Order

end QOU.MassTheory.NucleonAllPairsSign
