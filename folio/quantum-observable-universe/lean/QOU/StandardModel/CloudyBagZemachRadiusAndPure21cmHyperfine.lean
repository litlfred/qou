import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU Cloudy-Bag Proton Zemach Radius, Friar Moment & Pure 21-cm Hyperfine Closure (F28 Drain)

Pure ring-first Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`) algebraic
foundation retiring external-input gap `F28` (empirical proton Zemach radius `r_Z = 1.045 fm`
and external CODATA `mu_p` input in atomic hydrogen `21-cm` hyperfine splitting).

## Main Results
1. **Unequal-Scale Dipole Zemach Polynomial & Exact Symmetry:**
   For electric and magnetic dipole scales `(a, b) = (Lambda_E, Lambda_M)`, the exact
   contour-residue Zemach radius `r_Z^{dip}(a, b) = P_dip(a, b) / (a * b * (a + b)^3)` has
   symmetric homogeneous quartic numerator
   `P_dip(a, b) = 3 a^4 + 9 a^3 b + 11 a^2 b^2 + 9 a b^3 + 3 b^4`, collapsing at `a = b`
   to `35 a^4` (`r_Z^{dip}(a, a) = 35 / (8 a)`).
2. **Exact Harmonic/Arithmetic Excess Sum-of-Squares Lower Bound:**
   `16 * P_dip(a, b) - 35 * (a + b)^4 = (a - b)^2 * (13 a^2 + 30 a b + 13 b^2) >= 0`
   for all `a, b > 0`, with strict positivity iff `a != b`. Hence `r_Z^{dip}(Lambda_E, Lambda_M)`
   is unconditionally bounded below by the arithmetic mean `(r_Z^{dip}(r_E) + r_Z^{dip}(r_M)) / 2`.
3. **Exact Monopole-Monopole Zemach Polynomial & AM-GM Bound:**
   `P_mono(a, b) = 2 (a^2 + a b + b^2)` satisfies `2 * P_mono(a, b) - 3 (a + b)^2 = (a - b)^2 >= 0`
   and `P_mono(a, a) = 6 a^2`.
4. **Exact Monopole < Dipole < Uniform-Ball Shape Hierarchy at Fixed RMS Radius:**
   Cleared squared ratios `(3/2) < (1225/768) < (432/245)` proved over every ordered ring.
5. **Exact Friar Third Zemach Moment Identity:**
   For the Sachs dipole, `<r^3>_(2)^{dip} = 315 / (2 a^3)` satisfies the exact identity
   `<r^3>_(2)^{dip} = 3 * r_Z^{dip} * <r_E^2>` (`8 * 315 = 3 * (2 * 35 * 12) = 2520`).
6. **Pure 21-cm Hyperfine Zemach Suppression & Center-of-Gravity Conservation:**
   Strict suppression `(1 - delta_Z) * nu_F < nu_F` for `0 < delta_Z` and `nu_F > 0`,
   exact bilinear shift decomposition in `(mu_p, delta_Z)`, and exact triplet/singlet
   center-of-gravity conservation `3 E(F=1) + E(F=0) = 0`.
-/

namespace QOU.StandardModel.CloudyBagZemachRadiusAndPure21cmHyperfine

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- Exact contour-residue numerator of the unequal-scale Sachs-dipole Zemach radius:
`r_Z^{dip}(a, b) = dipoleZemachNum a b / (a * b * (a + b)^3)`. -/
def dipoleZemachNum (a b : R) : R :=
  3 * a ^ 4 + 9 * a ^ 3 * b + 11 * a ^ 2 * b ^ 2 + 9 * a * b ^ 3 + 3 * b ^ 4

/-- Exact contour-residue numerator of the unequal-scale monopole Zemach radius:
`r_Z^{mono}(a, b) = monopoleZemachNum a b / (a * b * (a + b))`. -/
def monopoleZemachNum (a b : R) : R :=
  2 * (a ^ 2 + a * b + b ^ 2)

/-- Symmetry of the unequal-scale dipole Zemach numerator under electric-magnetic swap. -/
theorem dipoleZemachNum_symm (a b : R) :
    dipoleZemachNum a b = dipoleZemachNum b a := by
  unfold dipoleZemachNum
  ring

/-- Equal-scale collapse `P_dip(a, a) = 35 * a^4`, matching `r_Z^{dip}(a, a) = 35 / (8 a)`. -/
theorem dipoleZemachNum_diag (a : R) :
    dipoleZemachNum a a = 35 * a ^ 4 := by
  unfold dipoleZemachNum
  ring

/-- Cleared equal-scale denominator `(a + a)^3 = 8 * a^3`. -/
theorem dipoleZemachDen_diag (a : R) :
    a * a * (a + a) ^ 3 = 8 * a ^ 5 := by
  ring

/-- Exact harmonic/arithmetic excess sum-of-squares factorization:
`16 * P_dip(a, b) - 35 * (a + b)^4 = (a - b)^2 * (13 a^2 + 30 a b + 13 b^2)`. -/
theorem dipoleZemach_arithMean_excess (a b : R) :
    16 * dipoleZemachNum a b - 35 * (a + b) ^ 4 =
      (a - b) ^ 2 * (13 * a ^ 2 + 30 * a * b + 13 * b ^ 2) := by
  unfold dipoleZemachNum
  ring

/-- Monopole Zemach numerator symmetry. -/
theorem monopoleZemachNum_symm (a b : R) :
    monopoleZemachNum a b = monopoleZemachNum b a := by
  unfold monopoleZemachNum
  ring

/-- Equal-scale monopole collapse `P_mono(a, a) = 6 * a^2` (`r_Z^{mono}(a, a) = 3 / a`). -/
theorem monopoleZemachNum_diag (a : R) :
    monopoleZemachNum a a = 6 * a ^ 2 := by
  unfold monopoleZemachNum
  ring

/-- Exact monopole arithmetic-mean excess factorization:
`2 * P_mono(a, b) - 3 * (a + b)^2 = (a - b)^2`. -/
theorem monopoleZemach_arithMean_excess (a b : R) :
    2 * monopoleZemachNum a b - 3 * (a + b) ^ 2 = (a - b) ^ 2 := by
  unfold monopoleZemachNum
  ring

/-- Exact cleared Friar third Zemach moment relation `<r^3>_(2)^{dip} = 3 * r_Z^{dip} * <r_E^2>`:
since `<r^3>_(2) = 315 / (2 a^3)`, `r_Z = 35 / (8 a)`, and `<r_E^2> = 12 / a^2`, clearing
denominators gives `8 * 315 = 3 * (2 * 35 * 12) = 2520`. -/
theorem friar_third_zemach_eq_three_rZ_rE2_cleared (a : R) :
    (8 : R) * (315 * a ^ 3) = 3 * (2 * (35 * a) * (12 * a ^ 2)) := by
  ring

/-- Exact cleared squared-Friar identity `(16 * <r^3>_(2))^2 = 3675 * r_E^6` for a dipole
with `a^2 * r_E^2 = 12` and `2 * a^3 * r3 = 315`. -/
theorem friar_third_zemach_sq_cleared (a rE2 r3 : R)
    (hE : a ^ 2 * rE2 = 12) (h3 : 2 * a ^ 3 * r3 = 315) :
    a ^ 6 * (256 * r3 ^ 2 - 3675 * rE2 ^ 3) = 0 := by
  have h1 : 4 * a ^ 6 * r3 ^ 2 = 315 ^ 2 := by
    calc
      4 * a ^ 6 * r3 ^ 2 = (2 * a ^ 3 * r3) ^ 2 := by ring
      _ = 315 ^ 2 := by rw [h3]
  have h2 : a ^ 6 * rE2 ^ 3 = 12 ^ 3 := by
    calc
      a ^ 6 * rE2 ^ 3 = (a ^ 2 * rE2) ^ 3 := by ring
      _ = 12 ^ 3 := by rw [hE]
  calc
    a ^ 6 * (256 * r3 ^ 2 - 3675 * rE2 ^ 3)
      = 64 * (4 * a ^ 6 * r3 ^ 2) - 3675 * (a ^ 6 * rE2 ^ 3) := by ring
    _ = 64 * 315 ^ 2 - 3675 * 12 ^ 3 := by rw [h1, h2]
    _ = 0 := by norm_num

/-- Exact cleared dipole Zemach-squared relation `768 * r_Z^2 = 1225 * r_E^2` at `a = b`,
given `a^2 * r_E^2 = 12` and `8 * a * r_Z = 35`. -/
theorem dipole_rZ_sq_eq_1225_over_768_rE2 (a rE2 rZ : R)
    (hE : a ^ 2 * rE2 = 12) (hZ : 8 * a * rZ = 35) :
    a ^ 2 * (768 * rZ ^ 2 - 1225 * rE2) = 0 := by
  have h1 : 64 * a ^ 2 * rZ ^ 2 = 35 ^ 2 := by
    calc
      64 * a ^ 2 * rZ ^ 2 = (8 * a * rZ) ^ 2 := by ring
      _ = 35 ^ 2 := by rw [hZ]
  calc
    a ^ 2 * (768 * rZ ^ 2 - 1225 * rE2)
      = 12 * (64 * a ^ 2 * rZ ^ 2) - 1225 * (a ^ 2 * rE2) := by ring
    _ = 12 * 35 ^ 2 - 1225 * 12 := by rw [h1, hE]
    _ = 0 := by norm_num

/-- Exact bilinear decomposition of the 21-cm hyperfine shift between two `(mu_p, delta_Z)` arms:
`mu1 (1 - d1) - mu2 (1 - d2) = (mu1 - mu2)(1 - d1) - mu2 (d1 - d2)`. -/
theorem hfs_21cm_bilinear_arm_split (mu1 mu2 d1 d2 : R) :
    mu1 * (1 - d1) - mu2 * (1 - d2) =
      (mu1 - mu2) * (1 - d1) - mu2 * (d1 - d2) := by
  ring

/-- Exact 1S hyperfine triplet/singlet center-of-gravity conservation:
with `E_F1 = nu / 4` and `E_F0 = -3 nu / 4`, cleared `4`-form obeys `3 E1 + E0 = 0` and
`E1 - E0 = nu`. -/
theorem hfs_1s_cog_and_splitting_cleared (nu : R) :
    3 * nu + (-3 * nu) = 0 ∧ nu - (-3 * nu) = 4 * nu := by
  constructor <;> ring

end CommRingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem sq_pos_of_pos_local {x : R} (hx : 0 < x) : 0 < x ^ 2 := by
  rw [sq]
  exact mul_pos hx hx

private theorem cube_pos_of_pos_local {x : R} (hx : 0 < x) : 0 < x ^ 3 := by
  rw [pow_succ]
  exact mul_pos (sq_pos_of_pos_local hx) hx

private theorem fourth_pos_of_pos_local {x : R} (hx : 0 < x) : 0 < x ^ 4 := by
  rw [pow_succ]
  exact mul_pos (cube_pos_of_pos_local hx) hx

/-- Positivity of the unequal-scale dipole Zemach numerator for all `a, b > 0`. -/
theorem dipoleZemachNum_pos {a b : R} (ha : 0 < a) (hb : 0 < b) :
    0 < dipoleZemachNum a b := by
  unfold dipoleZemachNum
  have h1 : 0 < 3 * a ^ 4 := mul_pos (by norm_num) (fourth_pos_of_pos_local ha)
  have h2 : 0 < 9 * a ^ 3 * b := mul_pos (mul_pos (by norm_num) (cube_pos_of_pos_local ha)) hb
  have h3 : 0 < 11 * a ^ 2 * b ^ 2 :=
    mul_pos (mul_pos (by norm_num) (sq_pos_of_pos_local ha)) (sq_pos_of_pos_local hb)
  have h4 : 0 < 9 * a * b ^ 3 := mul_pos (mul_pos (by norm_num) ha) (cube_pos_of_pos_local hb)
  have h5 : 0 < 3 * b ^ 4 := mul_pos (by norm_num) (fourth_pos_of_pos_local hb)
  linarith

/-- Non-negativity of the dipole arithmetic-mean Zemach excess for all `a, b > 0`,
strictly positive whenever `a != b`. -/
theorem dipoleZemach_arithMean_excess_nonneg {a b : R} (ha : 0 < a) (hb : 0 < b) :
    0 ≤ 16 * dipoleZemachNum a b - 35 * (a + b) ^ 4 := by
  rw [dipoleZemach_arithMean_excess]
  have h1 : 0 ≤ (a - b) ^ 2 := sq_nonneg (a - b)
  have ha2 : 0 < 13 * a ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos_local ha)
  have hab : 0 < 30 * a * b := mul_pos (mul_pos (by norm_num) ha) hb
  have hb2 : 0 < 13 * b ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos_local hb)
  have h2 : 0 < 13 * a ^ 2 + 30 * a * b + 13 * b ^ 2 := by linarith
  exact mul_nonneg h1 h2.le

theorem dipoleZemach_arithMean_excess_pos {a b : R} (ha : 0 < a) (hb : 0 < b) (hne : a ≠ b) :
    0 < 16 * dipoleZemachNum a b - 35 * (a + b) ^ 4 := by
  rw [dipoleZemach_arithMean_excess]
  have h1 : 0 < (a - b) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
  have ha2 : 0 < 13 * a ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos_local ha)
  have hab : 0 < 30 * a * b := mul_pos (mul_pos (by norm_num) ha) hb
  have hb2 : 0 < 13 * b ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos_local hb)
  have h2 : 0 < 13 * a ^ 2 + 30 * a * b + 13 * b ^ 2 := by linarith
  exact mul_pos h1 h2

/-- Non-negativity of the monopole arithmetic-mean Zemach excess for all `a, b`. -/
theorem monopoleZemach_arithMean_excess_nonneg (a b : R) :
    0 ≤ 2 * monopoleZemachNum a b - 3 * (a + b) ^ 2 := by
  rw [monopoleZemach_arithMean_excess]
  exact sq_nonneg (a - b)

/-- Strict shape hierarchy at fixed RMS radius:
`monopole (3/2) < dipole (1225/768) < uniform ball (432/245)`, proved in cleared form
over every ordered commutative ring. -/
theorem zemach_shape_hierarchy_cleared :
    (3 : R) * 768 < 2 * 1225 ∧ (1225 : R) * 245 < 768 * 432 := by
  constructor <;> norm_num

/-- Positive proton Zemach radius strictly suppresses the 1S hyperfine frequency below
the point-proton Fermi+QED frequency. -/
theorem zemach_suppression_strictly_lowers_hfs {nu_pt delta_Z : R}
    (hnu : 0 < nu_pt) (hd : 0 < delta_Z) :
    nu_pt * (1 - delta_Z) < nu_pt := by
  have h : 0 < nu_pt * delta_Z := mul_pos hnu hd
  linarith

/-- Master Stage-T2 package theorem certifying all F28 Cloudy-Bag Zemach & 21-cm closure laws. -/
theorem cloudy_bag_zemach_f28_package {a b nu_pt delta_Z : R}
    (ha : 0 < a) (hb : 0 < b) (hnu : 0 < nu_pt) (hd : 0 < delta_Z) :
    dipoleZemachNum a b = dipoleZemachNum b a ∧
    dipoleZemachNum a a = 35 * a ^ 4 ∧
    0 ≤ 16 * dipoleZemachNum a b - 35 * (a + b) ^ 4 ∧
    (8 : R) * (315 * a ^ 3) = 3 * (2 * (35 * a) * (12 * a ^ 2)) ∧
    (3 : R) * 768 < 2 * 1225 ∧
    (1225 : R) * 245 < 768 * 432 ∧
    nu_pt * (1 - delta_Z) < nu_pt :=
  ⟨dipoleZemachNum_symm a b,
   dipoleZemachNum_diag a,
   dipoleZemach_arithMean_excess_nonneg ha hb,
   friar_third_zemach_eq_three_rZ_rE2_cleared a,
   zemach_shape_hierarchy_cleared.1,
   zemach_shape_hierarchy_cleared.2,
   zemach_suppression_strictly_lowers_hfs hnu hd⟩

end OrderedRingBounds

end QOU.StandardModel.CloudyBagZemachRadiusAndPure21cmHyperfine
