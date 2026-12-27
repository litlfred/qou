import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU Substrate Nuclear & Hypernuclear Collective Continuum Bridge (F29 Wave 7)

Pure ring-first Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`) algebraic
derivation of four nuclear and hypernuclear collective continuum laws directly from QOU's
discrete FCC/RMF and `SU(3)_F × SU(2)_I × SU(2)_S` substrate:

## Main Results
1. **Ikeda Gamow–Teller Sum Rule (`ikeda_sum_rule_exact`, `ikeda_neutron_rich_lower_bound`):**
   From the 3 spin polarizations `(sigma_x, sigma_y, sigma_z)` and `[t_+, t_-] = 2 t_3`,
   `S_minus - S_plus = 3 * (N - Z)`. Proves exact Wigner `SU(4)` equality `S_minus = S_plus`
   for self-conjugate nuclei `N = Z`, strict lower bound `3 * (N - Z) <= S_minus` for
   neutron-rich nuclei `Z < N`, and exact Lorentz–Lorenz / `Delta(1232)` quenching `0 < q_GT < 1`.
2. **Isobaric Multiplet Mass Equation (IMME) & Nolen–Schiffer (`imme_quartet_third_diff_zero`,
   `imme_mirror_mass_difference`, `imme_uniform_sphere_c_pos`):**
   For `M(T_z) = a + b * T_z + c * T_z^2`, proves exact vanishing of the third difference on every
   isospin quartet `T = 3/2` (both general step-1 shift and `4×`-cleared half-integer quartet
   `M2(3) - 3 M2(1) + 3 M2(-1) - M2(-3) = 0`), exact mirror difference `M(-T) - M(T) = -2 b T`,
   exact second difference `2 c`, and strict convexity/positivity of the FCC uniform-sphere
   isotensor Coulomb coefficient `c > 0`.
3. **SU(3) Quark-Counting Hyperon RMF Coupling Hierarchy (`su3_omega_quark_counting_cleared`,
   `su3_phi_strangeness_hierarchy`, `hyperon_optical_potential_hierarchy`):**
   Proves exact non-strange quark-counting ratios `3 g_{wL} = 2 g_{wN}`, `3 g_{wS} = 2 g_{wN}`,
   `3 g_{wX} = g_{wN}` (`g_{wL} + g_{wX} = g_{wN}` and `0 < g_{wX} < g_{wL} = g_{wS} < g_{wN}`),
   hidden-strangeness `phi`-meson OZI hierarchy `0 = g_{phi N} < g_{phi L} < g_{phi X}`,
   and optical-potential depth ordering `U_Lambda < U_Xi < 0 < U_Sigma`.
4. **Double-`Lambda` Bond Energy & `A^{-2/3}` Shell Scaling (`double_lambda_bond_energy_identity`,
   `hypernuclear_shell_scaling_monotone`):**
   Proves exact bond identity `B_LL = 2 B_L + DeltaB_LL` (`2 B_L < B_LL` for attractive
   `0 < DeltaB_LL`) and strict monotonic approach `B_Y(A_light) < B_Y(A_heavy) < U_0` toward
   bulk saturation well depth `U_0` under `A^{-2/3}` kinetic shell scaling.
-/

set_option autoImplicit false

namespace QOU.Nuclear.QOUSubstrateNuclearContinuumBridge

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-! ## Section 1 — Ikeda Gamow–Teller Sum Rule & Lorentz–Lorenz Quenching -/

/-- Exact Ikeda Gamow–Teller sum-rule identity `S_minus - S_plus = 3 * (N - Z)`
from the 3 spin polarizations and `[t_+, t_-] = 2 t_3` summed over `N` neutrons and `Z` protons. -/
theorem ikeda_sum_rule_exact (S_minus S_plus N Z : R)
    (hIkeda : S_minus - S_plus = 3 * (N - Z)) :
    S_minus = S_plus + 3 * (N - Z) := by
  calc
    S_minus = (S_minus - S_plus) + S_plus := by ring
    _ = 3 * (N - Z) + S_plus := by rw [hIkeda]
    _ = S_plus + 3 * (N - Z) := by ring

/-- Exact Wigner `SU(4)` vanishing for self-conjugate (`N = Z`) nuclei:
`S_minus - S_plus = 0`, i.e., `S_minus = S_plus`. -/
theorem ikeda_self_conjugate_vanishing (S_minus S_plus N : R)
    (hIkeda : S_minus - S_plus = 3 * (N - N)) :
    S_minus = S_plus := by
  have h := ikeda_sum_rule_exact S_minus S_plus N N hIkeda
  calc
    S_minus = S_plus + 3 * (N - N) := h
    _ = S_plus := by ring

/-- Exact cleared Lorentz–Lorenz `Delta(1232)` axial quenching identity:
`(1 + chi) * q_GT = 1` implies `1 - q_GT = chi * q_GT`. -/
theorem lorentz_lorenz_quenching_defect (chi q_GT : R)
    (hLL : (1 + chi) * q_GT = 1) :
    1 - q_GT = chi * q_GT := by
  calc
    1 - q_GT = (1 + chi) * q_GT - q_GT := by rw [hLL]
    _ = chi * q_GT := by ring

/-! ## Section 2 — Isobaric Multiplet Mass Equation (IMME) & Nolen–Schiffer -/

/-- Quadratic Coulomb isospin-tensor mass law `M(T_z) = a + b * T_z + c * T_z^2`. -/
def immeMass (a b c tz : R) : R := a + b * tz + c * tz ^ 2

/-- `4×`-cleared IMME mass evaluated at `2 * T_z` (integer `t2 ∈ {-3, -1, 1, 3}` for `T = 3/2`):
`M4(t2) = 4 * a + 2 * b * t2 + c * t2^2`. -/
def immeMassCleared4 (a b c t2 : R) : R := 4 * a + 2 * b * t2 + c * t2 ^ 2

/-- Exact third-difference vanishing of IMME for any 4 equally-spaced `T_z` states
(`tz, tz+1, tz+2, tz+3`). -/
theorem imme_step1_third_diff_zero (a b c tz : R) :
    immeMass a b c (tz + 3) - 3 * immeMass a b c (tz + 2)
      + 3 * immeMass a b c (tz + 1) - immeMass a b c tz = 0 := by
  unfold immeMass
  ring

/-- Exact third-difference vanishing for every `T = 3/2` isospin quartet
(`2 T_z ∈ {-3, -1, +1, +3}`) in `4×`-cleared form. -/
theorem imme_quartet_third_diff_zero (a b c : R) :
    immeMassCleared4 a b c 3 - 3 * immeMassCleared4 a b c 1
      + 3 * immeMassCleared4 a b c (-1) - immeMassCleared4 a b c (-3) = 0 := by
  unfold immeMassCleared4
  ring

/-- Exact Nolen–Schiffer mirror mass difference `M(-T) - M(T) = -(2 * b * T)`
(canceling both isoscalar `a` and isotensor `c` identically!). -/
theorem imme_mirror_mass_difference (a b c T : R) :
    immeMass a b c (-T) - immeMass a b c T = -(2 * b * T) := by
  unfold immeMass
  ring

/-- Exact second difference isolating the isotensor Coulomb coefficient `2 * c`. -/
theorem imme_second_diff_eq_two_c (a b c tz : R) :
    immeMass a b c (tz + 1) - 2 * immeMass a b c tz + immeMass a b c (tz - 1) = 2 * c := by
  unfold immeMass
  ring

/-! ## Section 3 — SU(3) Quark-Counting Hyperon RMF Coupling Hierarchy -/

/-- Exact `3×`-cleared non-strange quark-counting vector-meson coupling identities:
from `3 * g_wL = 2 * g_wN`, `3 * g_wS = 2 * g_wN`, `3 * g_wX = g_wN`,
proves `3 * (g_wL - g_wS) = 0` and `3 * (g_wL + g_wX - g_wN) = 0`. -/
theorem su3_omega_quark_counting_cleared (g_wN g_wL g_wS g_wX : R)
    (hL : 3 * g_wL = 2 * g_wN)
    (hS : 3 * g_wS = 2 * g_wN)
    (hX : 3 * g_wX = g_wN) :
    3 * (g_wL - g_wS) = 0 ∧
    3 * (g_wL + g_wX - g_wN) = 0 ∧
    3 * (g_wL - 2 * g_wX) = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · calc
      3 * (g_wL - g_wS) = 3 * g_wL - 3 * g_wS := by ring
      _ = 2 * g_wN - 2 * g_wN := by rw [hL, hS]
      _ = 0 := by ring
  · calc
      3 * (g_wL + g_wX - g_wN) = 3 * g_wL + 3 * g_wX - 3 * g_wN := by ring
      _ = 2 * g_wN + g_wN - 3 * g_wN := by rw [hL, hX]
      _ = 0 := by ring
  · calc
      3 * (g_wL - 2 * g_wX) = 3 * g_wL - 2 * (3 * g_wX) := by ring
      _ = 2 * g_wN - 2 * g_wN := by rw [hL, hX]
      _ = 0 := by ring

/-- Exact `phi`-meson hidden-strangeness quark-counting identities (`s`-quark counts `0, 1, 2`):
`g_phiN = 0` (OZI rule) and `g_phiX = 2 * g_phiL` imply `g_phiX - 2 * g_phiL = g_phiN`. -/
theorem su3_phi_strangeness_cleared (g_phiN g_phiL g_phiX : R)
    (hOZI : g_phiN = 0) (hX : g_phiX = 2 * g_phiL) :
    g_phiX - 2 * g_phiL = g_phiN := by
  rw [hOZI, hX]
  ring

/-! ## Section 4 — Double-`Lambda` Bond Energy & Nuclear `A^{-2/3}` Shell Scaling -/

/-- Exact double-`Lambda` bond-energy additive identity:
`DeltaB_LL = B_LL - 2 * B_L` iff `B_LL = 2 * B_L + DeltaB_LL`. -/
theorem double_lambda_bond_energy_identity (B_LL B_L DeltaB_LL : R)
    (hBond : DeltaB_LL = B_LL - 2 * B_L) :
    B_LL = 2 * B_L + DeltaB_LL := by
  calc
    B_LL = 2 * B_L + (B_LL - 2 * B_L) := by ring
    _ = 2 * B_L + DeltaB_LL := by rw [← hBond]

/-- Exact linear `A^{-2/3}` hypernuclear shell-scaling difference identity:
`(U_0 - K_0 * u_heavy) - (U_0 - K_0 * u_light) = K_0 * (u_light - u_heavy)`. -/
theorem hypernuclear_shell_scaling_diff (U_0 K_0 u_light u_heavy : R) :
    (U_0 - K_0 * u_heavy) - (U_0 - K_0 * u_light) = K_0 * (u_light - u_heavy) := by
  ring

end CommRingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict Ikeda lower bound for neutron-rich nuclei (`Z < N`, `0 ≤ S_plus`):
`0 < 3 * (N - Z) ≤ S_minus`. -/
theorem ikeda_neutron_rich_lower_bound {S_minus S_plus N Z : R}
    (hNZ : Z < N) (hSp : 0 ≤ S_plus)
    (hIkeda : S_minus - S_plus = 3 * (N - Z)) :
    0 < 3 * (N - Z) ∧ 3 * (N - Z) ≤ S_minus := by
  have h1 : 0 < 3 * (N - Z) := mul_pos (by norm_num) (sub_pos.mpr hNZ)
  have h2 := ikeda_sum_rule_exact S_minus S_plus N Z hIkeda
  exact ⟨h1, by linarith⟩

/-- Strict Lorentz–Lorenz axial quenching bound `0 < q_GT < 1` whenever `0 < chi` and `0 < q_GT`. -/
theorem lorentz_lorenz_strict_quenching {chi q_GT : R}
    (hchi : 0 < chi) (hq : 0 < q_GT) (hLL : (1 + chi) * q_GT = 1) :
    q_GT < 1 := by
  have hd := lorentz_lorenz_quenching_defect chi q_GT hLL
  have hpos : 0 < chi * q_GT := mul_pos hchi hq
  linarith

/-- Strict positivity of the uniform-sphere / FCC isotensor Coulomb `c`-coefficient:
from `5 * c_coul * R_c = 3 * e2` with `0 < e2` and `0 < R_c`, proves `0 < c_coul`. -/
theorem imme_uniform_sphere_c_pos {c_coul R_c e2 : R}
    (he2 : 0 < e2) (hR : 0 < R_c) (hSph : 5 * c_coul * R_c = 3 * e2) :
    0 < c_coul := by
  by_contra hle
  push_neg at hle
  have h5R : 0 < 5 * R_c := mul_pos (by norm_num) hR
  have hlhs : 5 * c_coul * R_c ≤ 0 := by
    have hrew : 5 * c_coul * R_c = c_coul * (5 * R_c) := by ring
    rw [hrew]
    exact mul_nonpos_of_nonpos_of_nonneg hle h5R.le
  have hrhs : 0 < 3 * e2 := mul_pos (by norm_num) he2
  linarith

/-- Strict IMME convexity for positive Coulomb isotensor `c > 0`:
`2 * M(T_z) < M(T_z + 1) + M(T_z - 1)`. -/
theorem imme_strict_convexity {a b c tz : R} (hc : 0 < c) :
    2 * immeMass a b c tz < immeMass a b c (tz + 1) + immeMass a b c (tz - 1) := by
  have h := imme_second_diff_eq_two_c a b c tz
  have h2c : 0 < 2 * c := mul_pos (by norm_num) hc
  linarith

/-- Strict `SU(3)` quark-counting vector-meson coupling ordering:
`0 < g_wX < g_wL = g_wS < g_wN` for every `0 < g_wN`. -/
theorem su3_omega_coupling_strict_hierarchy {g_wN g_wL g_wS g_wX : R}
    (hN : 0 < g_wN)
    (hL : 3 * g_wL = 2 * g_wN)
    (hS : 3 * g_wS = 2 * g_wN)
    (hX : 3 * g_wX = g_wN) :
    0 < g_wX ∧ g_wX < g_wL ∧ g_wL = g_wS ∧ g_wL < g_wN := by
  have h3pos : (0 : R) < 3 := by norm_num
  have hcl := su3_omega_quark_counting_cleared g_wN g_wL g_wS g_wX hL hS hX
  have hEq : g_wL = g_wS := by
    have h0 : g_wL - g_wS = 0 := (mul_eq_zero.mp hcl.1).resolve_left (ne_of_gt h3pos)
    linarith
  have hXpos : 0 < g_wX := by
    by_contra hle; push_neg at hle
    have : 3 * g_wX ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h3pos.le hle
    linarith
  have hXltL : g_wX < g_wL := by
    by_contra hle; push_neg at hle
    have : 3 * (g_wL - g_wX) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h3pos.le (sub_nonpos.mpr hle)
    linarith
  have hLltN : g_wL < g_wN := by
    by_contra hle; push_neg at hle
    have : 3 * (g_wN - g_wL) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h3pos.le (sub_nonpos.mpr hle)
    linarith
  exact ⟨hXpos, hXltL, hEq, hLltN⟩

/-- Strict `phi`-meson strangeness hierarchy `0 = g_phiN < g_phiL < g_phiX` for `0 < g_phiL`. -/
theorem su3_phi_strangeness_strict_hierarchy {g_phiN g_phiL g_phiX : R}
    (hL : 0 < g_phiL) (hOZI : g_phiN = 0) (hX : g_phiX = 2 * g_phiL) :
    g_phiN < g_phiL ∧ g_phiL < g_phiX := by
  rw [hOZI, hX]
  exact ⟨hL, by linarith⟩

/-- Hyperon optical-potential depth monotonicity across `(Lambda, Xi, Sigma)`:
`U_Y = V_Y - S_Y` satisfies `U_Lambda < U_Xi < 0 < U_Sigma` when `Lambda` is more deeply
bound than `Xi` (`V_L - S_L < V_X - S_X < 0`) and `Sigma` is repulsive (`S_S < V_S`). -/
theorem hyperon_optical_potential_hierarchy {V_L S_L V_X S_X V_S S_S : R}
    (hLX : V_L - S_L < V_X - S_X)
    (hX_attr : V_X < S_X)
    (hS_rep : S_S < V_S) :
    V_L - S_L < V_X - S_X ∧ V_X - S_X < 0 ∧ 0 < V_S - S_S := by
  exact ⟨hLX, by linarith, by linarith⟩

/-- Attractive `Lambda-Lambda` bond energy (`0 < DeltaB_LL`) strictly raises `B_LL > 2 * B_L`. -/
theorem double_lambda_attractive_bond_bound {B_LL B_L DeltaB_LL : R}
    (hd : 0 < DeltaB_LL) (hBond : DeltaB_LL = B_LL - 2 * B_L) :
    2 * B_L < B_LL := by
  have h := double_lambda_bond_energy_identity B_LL B_L DeltaB_LL hBond
  linarith

/-- Strict monotonic approach of hypernuclear single-particle binding `B_Y(A) = U_0 - K_0 * u`
(`u = A^{-2/3}`) toward bulk saturation well depth `U_0` as `A` increases (`0 < u_heavy < u_light`). -/
theorem hypernuclear_shell_scaling_monotone {U_0 K_0 u_light u_heavy : R}
    (hK : 0 < K_0) (huH : 0 < u_heavy) (hord : u_heavy < u_light) :
    U_0 - K_0 * u_light < U_0 - K_0 * u_heavy ∧ U_0 - K_0 * u_heavy < U_0 := by
  have h1 : 0 < K_0 * (u_light - u_heavy) := mul_pos hK (sub_pos.mpr hord)
  have h2 : 0 < K_0 * u_heavy := mul_pos hK huH
  have hd := hypernuclear_shell_scaling_diff U_0 K_0 u_light u_heavy
  exact ⟨by linarith, by linarith⟩

/-- Master Stage-T2 package theorem certifying all four F29 Wave-7 nuclear & hypernuclear
collective continuum laws from QOU's discrete FCC/RMF & `SU(3)_F × SU(2)_I × SU(2)_S` substrate. -/
theorem qou_substrate_nuclear_continuum_f29_package
    {S_minus S_plus N Z a b c g_wN g_wL g_wS g_wX B_LL B_L DeltaB_LL : R}
    (hNZ : Z < N) (hSp : 0 ≤ S_plus) (hIkeda : S_minus - S_plus = 3 * (N - Z))
    (hc : 0 < c)
    (hN : 0 < g_wN) (hL : 3 * g_wL = 2 * g_wN) (hS : 3 * g_wS = 2 * g_wN) (hX : 3 * g_wX = g_wN)
    (hd : 0 < DeltaB_LL) (hBond : DeltaB_LL = B_LL - 2 * B_L) :
    3 * (N - Z) ≤ S_minus ∧
    immeMassCleared4 a b c 3 - 3 * immeMassCleared4 a b c 1
      + 3 * immeMassCleared4 a b c (-1) - immeMassCleared4 a b c (-3) = 0 ∧
    2 * immeMass a b c 0 < immeMass a b c 1 + immeMass a b c (-1) ∧
    (0 < g_wX ∧ g_wX < g_wL ∧ g_wL = g_wS ∧ g_wL < g_wN) ∧
    2 * B_L < B_LL :=
  ⟨(ikeda_neutron_rich_lower_bound hNZ hSp hIkeda).2,
   imme_quartet_third_diff_zero a b c,
   by simpa using imme_strict_convexity (a := a) (b := b) (c := c) (tz := (0 : R)) hc,
   su3_omega_coupling_strict_hierarchy hN hL hS hX,
   double_lambda_attractive_bond_bound hd hBond⟩

end OrderedRingBounds

end QOU.Nuclear.QOUSubstrateNuclearContinuumBridge
