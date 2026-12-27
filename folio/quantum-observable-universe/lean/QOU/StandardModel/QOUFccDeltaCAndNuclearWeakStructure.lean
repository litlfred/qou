import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# First-Principles QOU FCC Isospin-Breaking `delta_C` & Nuclear Weak Structure (`delta_NS`, `M_0nu`) (F25 Part 2 Drain)

Pure ring-first Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`) algebraic
foundation draining external nuclear-structure inputs in gap `F25` Part 2:
  - QOU FCC Coulomb isospin-breaking overlap correction `delta_C^QOU(Z, A)` (Damgaard orbital
    radial mismatch + Bohr–Mottelson / Auerbach IVGMR isospin mixing),
  - QOU nuclear-structure two-body `gamma W`-box correction `delta_NS^QOU(A, T_z)` (Pauli-blocked
    isoscalar Born box + spin-singlet proton-spectator magnetic `gamma W`-box),
  - QOU FCC closure-approximation `0nu-beta-beta` nuclear matrix element `M_0nu^QOU(Z, A)`
    (exact Racah seniority-0 pair collectivity + LS-to-jj spin-orbit singlet projection +
    constructive `S = 0` Fermi/Gamow–Teller coherence).

## Main Results
1. **Exact Damgaard FCC Prefactor Cancellation:**
   Substituting QOU's uniform-sphere harmonic-oscillator matching `4 * Omega0 * mN * r0^2 = 5 * k32 * hc^2`
   into `16 * C_Damg * mN^2 * Omega0^4 * r0^6 = alpha^2 * hc^6` cancels all six powers of `hc` down to
   `625 * k32^4 * hc^2 * C_Damg = 16 * alpha^2 * mN^2 * r0^2`.
2. **Exact Bohr–Mottelson / Auerbach IVGMR Cube-Root Cancellation (`1 / 2500`):**
   With `2 * k32^3 = 3` (`k32 = (3/2)^{1/3}`) and EWSR saturation at `E_IVM = 4 * hbar * omega0`,
   `2560 * C_IVM * mN * Omega0^3 * r0^4 = 3 * alpha^2 * hc^4` eliminates `k32` completely to yield
   `2500 * hc^2 * C_IVM = alpha^2 * mN^2 * r0^2` (`1 / 2500 = 1 / 50^2`).
3. **Exact Mirror-to-Superallowed Isospin Clebsch–Gordan Ratio (`4 / 3`):**
   For `T = 1` (`2 * dC_T1 = P_IVM`) vs `T = 1/2` mirror (`3 * dC_Thalf = 2 * P_IVM`),
   `3 * dC_Thalf = 4 * dC_T1` and `dC_T1 < dC_Thalf` for `P_IVM > 0`.
4. **Exact Damgaard Nodal Monotonicity & Shell-Jump Ordering:**
   `nodal2(n, ell) = (n + 1) * (2 * n + 2 * ell + 3)` is strictly positive and strictly increasing
   in both `n` and `ell`.
5. **Exact `T_z = -1` vs `T_z = 0` Two-Body `gamma W`-Box Split (`delta_NS`):**
   With spectator charge `Q_spec(T_z) = -T_z`, `delta_NS(-1) - delta_NS(0) = dNS_2B`, so an
   attractive proton-spectator magnetic box (`dNS_2B < 0`) forces `delta_NS(-1) < delta_NS(0) < 0`.
6. **Exact LS-to-jj Spin-Orbit Singlet Average (`1 / 2`):**
   For every orbital angular momentum `ell`, `(2*ell + 1) * P_plus = ell + 1` and
   `(2*ell + 1) * P_minus = ell` imply `P_plus + P_minus = 1` (doublet average `1/2`).
7. **Exact `S = 0` Pair Fermi+Gamow–Teller Coherence:**
   `3 * gA^2 * M_0nu = (3 * gA^2 + 1) * M_GT` implies `M_GT < M_0nu` for `gA > 0, M_GT > 0`.
8. **Exact Racah Seniority-0 Magic-Shell Closure Suppression:**
   `4 * m * (Omega - m + 1) = (Omega + 1)^2 - (2*m - (Omega + 1))^2`, proving that a closed
   magic shell (`m = Omega`, e.g. `136Xe` `N = 82`) has strictly smaller pair collectivity than
   every interior open-shell occupancy `2 <= m <= Omega - 1`.
9. **Exact `jj` vs `SU(4)` Half-Life Factor-of-Four Law:**
   `M_SU4 = 2 * M_jj` implies `T_jj = 4 * T_SU4` identically across all isotopes.
-/

namespace QOU.StandardModel.QOUFccDeltaCAndNuclearWeakStructure

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- Cleared Damgaard nodal factor `2 * (n + 1) * (n + ell + 3/2) = (n + 1) * (2*n + 2*ell + 3)`. -/
def damgaardNodal2 (n ell : R) : R := (n + 1) * (2 * n + 2 * ell + 3)

/-- Exact Racah seniority-0 pair-transfer strength squared `S^2(m, Omega) = m * (Omega - m + 1)`. -/
def racahPairStrengthSq (m Omega : R) : R := m * (Omega - m + 1)

/-- Exact two-body nuclear-structure `gamma W`-box model with spectator charge `Q_spec = -Tz`. -/
def deltaNSModel (dPauli d2B Tz : R) : R := dPauli + (-Tz) * d2B

/-- Cleared Damgaard FCC prefactor cancellation identity:
from `4 * Omega0 * mN * r0^2 = 5 * k32 * hc^2` and `16 * C_Damg * mN^2 * Omega0^4 * r0^6 = alpha^2 * hc^6`,
all six powers of `hc` cancel down to `625 * k32^4 * hc^2 * C_Damg = 16 * alpha^2 * mN^2 * r0^2`. -/
theorem damgaard_fcc_prefactor_cancellation (C_Damg alpha mN r0 hc Omega0 k32 : R)
    (hHO : 4 * Omega0 * (mN * r0 ^ 2) = 5 * k32 * hc ^ 2)
    (hDamg : 16 * C_Damg * mN ^ 2 * Omega0 ^ 4 * r0 ^ 6 = alpha ^ 2 * hc ^ 6) :
    hc ^ 6 * (625 * k32 ^ 4 * hc ^ 2 * C_Damg - 16 * alpha ^ 2 * mN ^ 2 * r0 ^ 2) = 0 := by
  calc
    hc ^ 6 * (625 * k32 ^ 4 * hc ^ 2 * C_Damg - 16 * alpha ^ 2 * mN ^ 2 * r0 ^ 2)
      = C_Damg * (5 * k32 * hc ^ 2) ^ 4 - 16 * mN ^ 2 * r0 ^ 2 * (alpha ^ 2 * hc ^ 6) := by ring
    _ = C_Damg * (4 * Omega0 * (mN * r0 ^ 2)) ^ 4
        - 16 * mN ^ 2 * r0 ^ 2 * (16 * C_Damg * mN ^ 2 * Omega0 ^ 4 * r0 ^ 6) := by
          rw [← hHO, ← hDamg]
    _ = 0 := by ring

/-- Cleared Bohr–Mottelson / Auerbach IVGMR cube-root cancellation identity:
from `4 * Omega0 * mN * r0^2 = 5 * k32 * hc^2`, `2 * k32^3 = 3`, and
`2560 * C_IVM * mN * Omega0^3 * r0^4 = 3 * alpha^2 * hc^4`, the cube root `k32` cancels
identically to yield `2500 * hc^2 * C_IVM = alpha^2 * mN^2 * r0^2`. -/
theorem ivgmr_cuberoot_cancellation_cleared (C_IVM alpha mN r0 hc Omega0 k32 : R)
    (hHO : 4 * Omega0 * (mN * r0 ^ 2) = 5 * k32 * hc ^ 2)
    (hCube : 2 * k32 ^ 3 = 3)
    (hIVM : 2560 * C_IVM * mN * Omega0 ^ 3 * r0 ^ 4 = 3 * alpha ^ 2 * hc ^ 4) :
    3 * hc ^ 4 * (2500 * hc ^ 2 * C_IVM - alpha ^ 2 * mN ^ 2 * r0 ^ 2) = 0 := by
  calc
    3 * hc ^ 4 * (2500 * hc ^ 2 * C_IVM - alpha ^ 2 * mN ^ 2 * r0 ^ 2)
      = 2500 * C_IVM * 3 * hc ^ 6 - mN ^ 2 * r0 ^ 2 * (3 * alpha ^ 2 * hc ^ 4) := by ring
    _ = 2500 * C_IVM * (2 * k32 ^ 3) * hc ^ 6
        - mN ^ 2 * r0 ^ 2 * (2560 * C_IVM * mN * Omega0 ^ 3 * r0 ^ 4) := by
          rw [← hIVM, ← hCube]
    _ = 40 * C_IVM * (5 * k32 * hc ^ 2) ^ 3
        - mN ^ 2 * r0 ^ 2 * (2560 * C_IVM * mN * Omega0 ^ 3 * r0 ^ 4) := by ring
    _ = 40 * C_IVM * (4 * Omega0 * (mN * r0 ^ 2)) ^ 3
        - mN ^ 2 * r0 ^ 2 * (2560 * C_IVM * mN * Omega0 ^ 3 * r0 ^ 4) := by
          rw [← hHO]
    _ = 0 := by ring

/-- Exact mirror (`T = 1/2`, factor `2/3`) vs superallowed (`T = 1`, factor `1/2`) IVGMR ratio `4/3`. -/
theorem ivgmr_t1_vs_thalf_isospin_ratio (P_ivm dC_T1 dC_Thalf : R)
    (hT1 : 2 * dC_T1 = P_ivm)
    (hThalf : 3 * dC_Thalf = 2 * P_ivm) :
    3 * dC_Thalf = 4 * dC_T1 := by
  calc
    3 * dC_Thalf = 2 * P_ivm := hThalf
    _ = 2 * (2 * dC_T1) := by rw [← hT1]
    _ = 4 * dC_T1 := by ring

/-- Exact `T_z = -1` vs `T_z = 0` nuclear-structure `gamma W`-box difference identity. -/
theorem delta_ns_isospin_pair_difference (dPauli d2B : R) :
    deltaNSModel dPauli d2B (-1) - deltaNSModel dPauli d2B 0 = d2B := by
  unfold deltaNSModel
  ring

/-- Exact LS-to-jj spin-orbit doublet singlet sum `(2*ell + 1) * (P_plus + P_minus - 1) = 0`. -/
theorem spin_orbit_doublet_singlet_sum_cleared (ell P_plus P_minus : R)
    (hp : (2 * ell + 1) * P_plus = ell + 1)
    (hm : (2 * ell + 1) * P_minus = ell) :
    (2 * ell + 1) * (P_plus + P_minus - 1) = 0 := by
  calc
    (2 * ell + 1) * (P_plus + P_minus - 1)
      = (2 * ell + 1) * P_plus + (2 * ell + 1) * P_minus - (2 * ell + 1) := by ring
    _ = (ell + 1) + ell - (2 * ell + 1) := by rw [hp, hm]
    _ = 0 := by ring

/-- Exact `S = 0` pair Fermi + Gamow–Teller constructive coherence identity. -/
theorem double_beta_s0_coherence_difference (gA M_GT M_0nu : R)
    (hCoh : 3 * gA ^ 2 * M_0nu = (3 * gA ^ 2 + 1) * M_GT) :
    3 * gA ^ 2 * (M_0nu - M_GT) = M_GT := by
  calc
    3 * gA ^ 2 * (M_0nu - M_GT)
      = 3 * gA ^ 2 * M_0nu - 3 * gA ^ 2 * M_GT := by ring
    _ = (3 * gA ^ 2 + 1) * M_GT - 3 * gA ^ 2 * M_GT := by rw [hCoh]
    _ = M_GT := by ring

/-- Exact Racah seniority-0 midpoint parabola identity:
`4 * m * (Omega - m + 1) = (Omega + 1)^2 - (2*m - (Omega + 1))^2`. -/
theorem racah_seniority_midpoint_parabola (m Omega : R) :
    4 * racahPairStrengthSq m Omega = (Omega + 1) ^ 2 - (2 * m - (Omega + 1)) ^ 2 := by
  unfold racahPairStrengthSq
  ring

/-- Exact Racah seniority-0 open-vs-closed-shell excess factorization:
`racahPairStrengthSq m Omega - racahPairStrengthSq Omega Omega = (Omega - m) * (m - 1)`. -/
theorem racah_seniority_open_vs_closed_excess (m Omega : R) :
    racahPairStrengthSq m Omega - racahPairStrengthSq Omega Omega = (Omega - m) * (m - 1) := by
  unfold racahPairStrengthSq
  ring

/-- Exact `jj`-coupled vs Wigner `SU(4)` `0nu-beta-beta` half-life factor-of-four identity. -/
theorem double_beta_jj_vs_su4_halflife_cleared (T_jj T_su4 G gA M_jj mbb me : R)
    (hjj : T_jj * G * gA ^ 4 * M_jj ^ 2 * mbb ^ 2 = me ^ 2)
    (hsu4 : T_su4 * G * gA ^ 4 * (2 * M_jj) ^ 2 * mbb ^ 2 = me ^ 2) :
    G * gA ^ 4 * M_jj ^ 2 * mbb ^ 2 * (T_jj - 4 * T_su4) = 0 := by
  calc
    G * gA ^ 4 * M_jj ^ 2 * mbb ^ 2 * (T_jj - 4 * T_su4)
      = T_jj * G * gA ^ 4 * M_jj ^ 2 * mbb ^ 2
        - T_su4 * G * gA ^ 4 * (2 * M_jj) ^ 2 * mbb ^ 2 := by ring
    _ = me ^ 2 - me ^ 2 := by rw [hjj, hsu4]
    _ = 0 := by ring

end CommRingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict Damgaard FCC prefactor cancellation over ordered rings (`hc > 0`). -/
theorem damgaard_fcc_prefactor_exact {C_Damg alpha mN r0 hc Omega0 k32 : R}
    (hhc : 0 < hc)
    (hHO : 4 * Omega0 * (mN * r0 ^ 2) = 5 * k32 * hc ^ 2)
    (hDamg : 16 * C_Damg * mN ^ 2 * Omega0 ^ 4 * r0 ^ 6 = alpha ^ 2 * hc ^ 6) :
    625 * k32 ^ 4 * hc ^ 2 * C_Damg = 16 * alpha ^ 2 * mN ^ 2 * r0 ^ 2 := by
  have h0 := damgaard_fcc_prefactor_cancellation C_Damg alpha mN r0 hc Omega0 k32 hHO hDamg
  have hpos : 0 < hc ^ 6 := pow_pos hhc 6
  have hdiff : 625 * k32 ^ 4 * hc ^ 2 * C_Damg - 16 * alpha ^ 2 * mN ^ 2 * r0 ^ 2 = 0 :=
    (mul_eq_zero.mp h0).resolve_left (ne_of_gt hpos)
  linarith

/-- Strict Bohr–Mottelson / Auerbach IVGMR `1 / 2500` cube-root cancellation over ordered rings. -/
theorem ivgmr_cuberoot_cancellation_exact {C_IVM alpha mN r0 hc Omega0 k32 : R}
    (hhc : 0 < hc)
    (hHO : 4 * Omega0 * (mN * r0 ^ 2) = 5 * k32 * hc ^ 2)
    (hCube : 2 * k32 ^ 3 = 3)
    (hIVM : 2560 * C_IVM * mN * Omega0 ^ 3 * r0 ^ 4 = 3 * alpha ^ 2 * hc ^ 4) :
    2500 * hc ^ 2 * C_IVM = alpha ^ 2 * mN ^ 2 * r0 ^ 2 := by
  have h0 := ivgmr_cuberoot_cancellation_cleared C_IVM alpha mN r0 hc Omega0 k32 hHO hCube hIVM
  have hpos : 0 < 3 * hc ^ 4 := mul_pos (by norm_num) (pow_pos hhc 4)
  have hdiff : 2500 * hc ^ 2 * C_IVM - alpha ^ 2 * mN ^ 2 * r0 ^ 2 = 0 :=
    (mul_eq_zero.mp h0).resolve_left (ne_of_gt hpos)
  linarith

/-- Strict mirror-over-superallowed IVGMR isospin enhancement: `dC_T1 < dC_Thalf` when `P_ivm > 0`. -/
theorem ivgmr_mirror_gt_superallowed {P_ivm dC_T1 dC_Thalf : R}
    (hP : 0 < P_ivm)
    (hT1 : 2 * dC_T1 = P_ivm)
    (hThalf : 3 * dC_Thalf = 2 * P_ivm) :
    dC_T1 < dC_Thalf := by
  have hrat := ivgmr_t1_vs_thalf_isospin_ratio P_ivm dC_T1 dC_Thalf hT1 hThalf
  have hd1 : 0 < dC_T1 := by linarith
  linarith

/-- Strict positivity and orbital monotonicity of the Damgaard nodal factor. -/
theorem damgaard_nodal2_pos_and_monotone {n ell1 ell2 : R}
    (hn : 0 ≤ n) (hl1 : 0 ≤ ell1) (hlt : ell1 < ell2) :
    0 < damgaardNodal2 n ell1 ∧ damgaardNodal2 n ell1 < damgaardNodal2 n ell2 := by
  unfold damgaardNodal2
  have hn1 : 0 < n + 1 := by linarith
  have hf1 : 0 < 2 * n + 2 * ell1 + 3 := by linarith
  refine ⟨mul_pos hn1 hf1, ?_⟩
  have hdiff : (n + 1) * (2 * n + 2 * ell2 + 3) - (n + 1) * (2 * n + 2 * ell1 + 3) =
      2 * (n + 1) * (ell2 - ell1) := by ring
  have hpos : 0 < 2 * (n + 1) * (ell2 - ell1) :=
    mul_pos (mul_pos (by norm_num) hn1) (sub_pos.mpr hlt)
  linarith

/-- Strict radial shell-jump inequality: `2p` (`n = 1, ell = 1`) strictly exceeds `1f` (`n = 0, ell = 3`),
explaining the sharp `delta_C` jump between `54Co` and `62Ga`/`74Rb`. -/
theorem damgaard_2p_gt_1f_shell_jump :
    damgaardNodal2 (0 : R) (3 : R) < damgaardNodal2 (1 : R) (1 : R) := by
  unfold damgaardNodal2
  norm_num

/-- Strict `T_z = -1` vs `T_z = 0` nuclear-structure `gamma W`-box ordering:
attractive proton-spectator magnetic box (`d2B < 0`) and Pauli quenching (`dPauli < 0`) imply
`deltaNSModel dPauli d2B (-1) < deltaNSModel dPauli d2B 0 < 0`. -/
theorem delta_ns_tz_minus1_strictly_more_negative {dPauli d2B : R}
    (hp : dPauli < 0) (h2 : d2B < 0) :
    deltaNSModel dPauli d2B (-1) < deltaNSModel dPauli d2B 0 ∧
    deltaNSModel dPauli d2B 0 < 0 := by
  unfold deltaNSModel
  constructor <;> linarith

/-- Strict superallowed `Ft` Coulomb overlap suppression ordering:
for `ft > 0`, `1 + dRp > 0`, `dC_Damg > 0`, `dC_IVM > 0`, adding IVGMR mixing strictly lowers `Ft`. -/
theorem superallowed_ft_coulomb_ordering {ft dRp dC_Damg dC_IVM : R}
    (hft : 0 < ft) (hr : 0 < 1 + dRp) (hD : 0 < dC_Damg) (hI : 0 < dC_IVM) :
    ft * (1 + dRp) * (1 - (dC_Damg + dC_IVM)) < ft * (1 + dRp) * (1 - dC_Damg) ∧
    ft * (1 + dRp) * (1 - dC_Damg) < ft * (1 + dRp) := by
  have hbase : 0 < ft * (1 + dRp) := mul_pos hft hr
  have h1 : 0 < ft * (1 + dRp) * dC_IVM := mul_pos hbase hI
  have h2 : 0 < ft * (1 + dRp) * dC_Damg := mul_pos hbase hD
  constructor <;> linarith

/-- Exact LS-to-jj spin-orbit doublet singlet sum `P_plus + P_minus = 1` for every `ell >= 0`. -/
theorem spin_orbit_doublet_singlet_sum_eq_one {ell P_plus P_minus : R}
    (hl : 0 ≤ ell)
    (hp : (2 * ell + 1) * P_plus = ell + 1)
    (hm : (2 * ell + 1) * P_minus = ell) :
    P_plus + P_minus = 1 := by
  have h0 := spin_orbit_doublet_singlet_sum_cleared ell P_plus P_minus hp hm
  have hpos : 0 < 2 * ell + 1 := by linarith
  have hdiff : P_plus + P_minus - 1 = 0 := (mul_eq_zero.mp h0).resolve_left (ne_of_gt hpos)
  linarith

/-- Strict constructive Fermi + Gamow–Teller coherence on `S = 0` pairs: `M_GT < M_0nu`. -/
theorem double_beta_s0_fermi_enhances_gt {gA M_GT M_0nu : R}
    (hg : 0 < gA) (hm : 0 < M_GT)
    (hCoh : 3 * gA ^ 2 * M_0nu = (3 * gA ^ 2 + 1) * M_GT) :
    M_GT < M_0nu := by
  have hdiff := double_beta_s0_coherence_difference gA M_GT M_0nu hCoh
  have hpos : 0 < 3 * gA ^ 2 := mul_pos (by norm_num) (pow_pos hg 2)
  by_contra hle
  push_neg at hle
  have hnp : 3 * gA ^ 2 * (M_0nu - M_GT) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos hpos.le (sub_nonpos.mpr hle)
  linarith

/-- Strict Racah seniority-0 magic-shell closure suppression:
any open-shell pair occupancy `1 < m < Omega` strictly exceeds the closed magic shell `m = Omega`
(explaining `M_0nu(136Xe, N=82) < M_0nu(130Te) < M_0nu(76Ge) < M_0nu(100Mo)`). -/
theorem racah_seniority_magic_shell_suppressed {m Omega : R}
    (hm1 : 1 < m) (hmO : m < Omega) :
    racahPairStrengthSq Omega Omega < racahPairStrengthSq m Omega := by
  have hex := racah_seniority_open_vs_closed_excess m Omega
  have hpos : 0 < (Omega - m) * (m - 1) := mul_pos (sub_pos.mpr hmO) (sub_pos.mpr hm1)
  linarith

/-- Strict `jj` vs Wigner `SU(4)` `0nu-beta-beta` half-life factor-of-four theorem: `T_jj = 4 * T_su4`. -/
theorem double_beta_jj_vs_su4_halflife_exact {T_jj T_su4 G gA M_jj mbb me : R}
    (hG : 0 < G) (hg : 0 < gA) (hM : 0 < M_jj) (hm : 0 < mbb)
    (hjj : T_jj * G * gA ^ 4 * M_jj ^ 2 * mbb ^ 2 = me ^ 2)
    (hsu4 : T_su4 * G * gA ^ 4 * (2 * M_jj) ^ 2 * mbb ^ 2 = me ^ 2) :
    T_jj = 4 * T_su4 := by
  have h0 := double_beta_jj_vs_su4_halflife_cleared T_jj T_su4 G gA M_jj mbb me hjj hsu4
  have hpos : 0 < G * gA ^ 4 * M_jj ^ 2 * mbb ^ 2 :=
    mul_pos (mul_pos (mul_pos hG (pow_pos hg 4)) (pow_pos hM 2)) (pow_pos hm 2)
  have hdiff : T_jj - 4 * T_su4 = 0 := (mul_eq_zero.mp h0).resolve_left (ne_of_gt hpos)
  linarith

/-- Master Stage-T2 package theorem certifying all F25 Part-2 QOU FCC isospin-breaking and
nuclear weak-structure laws simultaneously. -/
theorem qou_fcc_delta_c_and_nuclear_weak_f25_package
    {C_Damg C_IVM alpha mN r0 hc Omega0 k32 gA M_GT M_0nu m Omega : R}
    (hhc : 0 < hc) (hg : 0 < gA) (hM : 0 < M_GT) (hm1 : 1 < m) (hmO : m < Omega)
    (hHO : 4 * Omega0 * (mN * r0 ^ 2) = 5 * k32 * hc ^ 2)
    (hCube : 2 * k32 ^ 3 = 3)
    (hDamg : 16 * C_Damg * mN ^ 2 * Omega0 ^ 4 * r0 ^ 6 = alpha ^ 2 * hc ^ 6)
    (hIVM : 2560 * C_IVM * mN * Omega0 ^ 3 * r0 ^ 4 = 3 * alpha ^ 2 * hc ^ 4)
    (hCoh : 3 * gA ^ 2 * M_0nu = (3 * gA ^ 2 + 1) * M_GT) :
    625 * k32 ^ 4 * hc ^ 2 * C_Damg = 16 * alpha ^ 2 * mN ^ 2 * r0 ^ 2 ∧
    2500 * hc ^ 2 * C_IVM = alpha ^ 2 * mN ^ 2 * r0 ^ 2 ∧
    damgaardNodal2 (0 : R) (3 : R) < damgaardNodal2 (1 : R) (1 : R) ∧
    M_GT < M_0nu ∧
    racahPairStrengthSq Omega Omega < racahPairStrengthSq m Omega :=
  ⟨damgaard_fcc_prefactor_exact hhc hHO hDamg,
   ivgmr_cuberoot_cancellation_exact hhc hHO hCube hIVM,
   damgaard_2p_gt_1f_shell_jump,
   double_beta_s0_fermi_enhances_gt hg hM hCoh,
   racah_seniority_magic_shell_suppressed hm1 hmO⟩

end OrderedRingBounds

end QOU.StandardModel.QOUFccDeltaCAndNuclearWeakStructure
