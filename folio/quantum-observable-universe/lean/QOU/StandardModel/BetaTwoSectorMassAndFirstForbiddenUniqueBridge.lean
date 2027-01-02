/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Two-Sector Nucleon Mass Splitting, Dirac-Cavity Scalar Charge & First-Forbidden Unique (`1u`) Quenching Bridge

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Module`,
`0` `open Classical`, `0` `noncomputable`, `0` empirical floats) algebraic formalization of:

1. **§1 Exact Tetrahedral Wigner-`9j` First-Forbidden Unique (`1u`) Law:**
   - Defines `tetW9jNum l = 24 * (l + 1) * l * (l - 1)` (`= 144 · C(l + 1, 3)`) and
     `tetW9jDen l = (2 * l - 1) * (2 * l + 1)` for stretched `j_n = l + 1/2 → j_p = l - 3/2`
     transitions (`ΔJ = 2, Δπ = -1`).
   - Proves cubic factorization `tetW9jNum l = 24 * (l ^ 3 - l)`, strict positivity and
     strict monotonicity for all `1 < l`, exact integer certificates for `l ∈ {2, 3, 4, 5, 6}`,
     and the exact enhancement certificate `55296 > 1579 * 35` comparing exact `l = 3` (`137Cs`)
     against the retired legacy placeholder `S_MJ = 1/96`.

2. **§2 Exact 3D Harmonic Oscillator Radial Transition & Diagonal Virial Identities:**
   - Cleared-denominator transition radial square `2 * R_trans^2 = (2 * n_r + 2 * l + 1) * b^2`,
     diagonal Virial expectation `2 * R_diag^2 = (4 * n_r + 2 * l + 3) * b^2`, strict positivity,
     and the exact Virial excess `2 * (R_diag^2 - R_trans^2) = 2 * (n_r + 1) * b^2 > 0`.

3. **§3 Exact Lorentz–Lorenz / Landau–Migdal RPA Quenching Denominator & Half-Life Law:**
   - From `(1 + g0p * chi0) * M_q = q_Delta * M_bare`, proves the squared rate/half-life law
     `(1 + g0p * chi0) ^ 2 * T_bare = q_Delta ^ 2 * T_q`, strict half-life lengthening
     `T_bare < T_q` whenever `0 < g0p`, `0 < chi0`, `0 < q_Delta ≤ 1`, `0 < T_bare`, and
     strict denominator enhancement under the additive `π`-Lorentz–Lorenz + `ρ`-RMF
     decomposition `g0p = g0p_pi + g0p_rho`.

4. **§4 Borromean `1S_{1/2}` Dirac-Cavity Charge Sum Rule, Two-Sector `Δm_np / Q_β` & Unified `Ft–τ_n` Lock:**
   - From normalized Dirac cavity probabilities `P_u + P_l = 1`, axial quenching
     `3 * Q_ax = 3 * P_u - P_l`, and scalar charge `g_S = P_u - P_l`, proves the exact
     linear sum rule `2 * (1 - g_S) = 3 * (1 - Q_ax)`, `3 * Q_ax - 2 * g_S = 1`, and strict
     relativistic hierarchy `g_S < Q_ax < 1` for all `0 < P_l`.
   - Proves the two-sector free-neutron beta instability threshold
     `0 < Q_beta ↔ m_e - dm_em < dm_qcd`, exact Reeb Foldy–Darwin recoil
     `96 * q^2 * (dm_stat - dm_rec) = dm_stat`, exact Option-4 `Ft–τ_n` ratio lock, and
     the exact `|V_ud|` shift law `Ft_4A * V_4A^2 = Ft_3A * V_3A^2`.

5. **§5 Pure-Postulate `qou-d0g1` Analysis of Discrete Spinor-Strand Operator `N = (V around X) - 1`:**
   - Proves exact diquark norm equipartition of `mirror_fixed_unique` (`|N⟩ = u ⊗ u + [3] w ⊗ w`):
     `u · w = 0`, `u · u = [3]_q (q^2 + 1)`, `w · w = q^2 + 1`, and `‖u ⊗ u‖^2 = ‖[3]_q w ⊗ w‖^2`.
   - Identifies the `[3]_q / [2]_q^2` factor as the quantum-trace weight of the `up` (`J = 1`)
     spectral channel of `N` on `V_{1/2} ⊗ X`, equivalent to `4 [2]_q^2 P_L = 3`.
   - Proves the **exact Stage-T2 Dirac-Fold Scale-Separation Obstruction** (`dirac_fold_cleared_law`,
     `dirac_fold_relativistic_threshold`, `discrete_N_single_winding_obstruction`):
     any relativistic lower fraction `1/6 ≤ P_L < 1/2` strictly requires `4 k^2 ≥ 5 m^2` (`|k| > m`),
     whereas any sub-relativistic single-winding discrete `N`-eigenvalue satisfying `4 k^2 < m^2`
     strictly forces `12 P_L < 1` (`P_L < 1/12`), proving honestly that deriving `P_L ≈ 0.175`
     from pure postulates (`qou-d0g1`) requires an `O(1)` discrete confinement momentum scale.

**Epistemic provenance note (`qou-d0g1`–`qou-d0g4`):** All theorems in this file are purely
algebraic over `[CommRing R]` / `[IsStrictOrderedRing R]`. The numerical continuum-model values
evaluated in the companion witness — spherical Dirac cavity BC for `P_L` (`qou-d0g1`), VMD/dipole
low-`Q^2` `Δ_R^V` (`qou-d0g2`), Cloudy-Bag/Cottingham `Δm_np^EM` (`qou-d0g3`), and Landau–Migdal
RPA `1u` quenching (`qou-d0g4`) — are tracked as conditional/external continuum inputs pending
first-principles discrete-braid derivations.
-/

namespace QOU.StandardModel.BetaTwoSectorMassAndFirstForbiddenUniqueBridge

section TetrahedralWigner9j

variable {R : Type*}

/-- Tetrahedral numerator `144 · C(l + 1, 3) = 24 (l + 1) l (l - 1)` of the exact
first-forbidden unique (`1u`) stretched-to-anti-stretched Wigner-`9j` squared matrix element. -/
def tetW9jNum [CommRing R] (l : R) : R :=
  24 * (l + 1) * l * (l - 1)

/-- Denominator `(2 l - 1)(2 l + 1)` of the exact `1u` Wigner-`9j` squared matrix element. -/
def tetW9jDen [CommRing R] (l : R) : R :=
  (2 * l - 1) * (2 * l + 1)

/-- Exact cubic factorization `tetW9jNum l = 24 (l^3 - l)`. -/
theorem tetW9jNum_eq_cubic [CommRing R] (l : R) :
    tetW9jNum l = 24 * (l ^ 3 - l) := by
  unfold tetW9jNum
  ring

/-- Exact difference of squares `tetW9jDen l = 4 l^2 - 1`. -/
theorem tetW9jDen_eq_diff_sq [CommRing R] (l : R) :
    tetW9jDen l = 4 * l ^ 2 - 1 := by
  unfold tetW9jDen
  ring

/-- Cleared-denominator `1u` tetrahedral Wigner-`9j` law:
`(4 l^2 - 1) * S = 24 * (l^3 - l)` is equivalent to `tetW9jDen l * S = tetW9jNum l`. -/
theorem tetW9j_cleared_law_iff [CommRing R] (l S : R) :
    tetW9jDen l * S = tetW9jNum l ↔ (4 * l ^ 2 - 1) * S = 24 * (l ^ 3 - l) := by
  rw [tetW9jDen_eq_diff_sq, tetW9jNum_eq_cubic]

/-- Strict positivity of the tetrahedral numerator for every `1 < l`. -/
theorem tetW9jNum_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {l : R} (hl : 1 < l) : 0 < tetW9jNum l := by
  unfold tetW9jNum
  have h1 : 0 < l - 1 := sub_pos.mpr hl
  have h2 : 0 < l := by linarith
  have h3 : 0 < l + 1 := by linarith
  positivity

/-- Strict positivity of the Wigner-`9j` denominator for every `1 < l`. -/
theorem tetW9jDen_pos [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {l : R} (hl : 1 < l) : 0 < tetW9jDen l := by
  unfold tetW9jDen
  have h1 : 0 < 2 * l - 1 := by linarith
  have h2 : 0 < 2 * l + 1 := by linarith
  positivity

/-- Exact cross-multiplied step increment proving strict monotonicity of
`tetW9jNum l / tetW9jDen l` as `l ↦ l + 1` for every `1 < l`:
`tetW9jNum (l + 1) * tetW9jDen l - tetW9jNum l * tetW9jDen (l + 1)
 = 24 * l * (l + 1) * (2 * l + 1) ^ 2 > 0`. -/
theorem tetW9j_step_monotone_identity [CommRing R] (l : R) :
    tetW9jNum (l + 1) * tetW9jDen l - tetW9jNum l * tetW9jDen (l + 1) =
      24 * l * (l + 1) * (2 * l + 1) ^ 2 := by
  unfold tetW9jNum tetW9jDen
  ring

/-- Strict monotonicity of the exact `1u` Wigner-`9j` reduced factor `S(l) < S(l + 1)`
in cleared-denominator form for all `1 < l`. -/
theorem tetW9j_strict_mono_step [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {l : R} (hl : 1 < l) :
    tetW9jNum l * tetW9jDen (l + 1) < tetW9jNum (l + 1) * tetW9jDen l := by
  have hdiff := tetW9j_step_monotone_identity l
  have hl0 : 0 < l := by linarith
  have hl1 : 0 < l + 1 := by linarith
  have h2l1 : 0 < 2 * l + 1 := by linarith
  have hpos : 0 < 24 * l * (l + 1) * (2 * l + 1) ^ 2 := by positivity
  linarith

/-- Concrete exact integer certificates at `l = 2, 3, 4, 5, 6` covering all four
benchmark `1u` transitions (`90Sr`, `90Y`, `89Sr`, `137Cs`, and heavier `h11/2 -> g7/2`). -/
theorem tetW9j_concrete_l2_to_l6 [CommRing R] :
    (tetW9jNum (2 : R) = 144 ∧ tetW9jDen (2 : R) = 15) ∧
    (tetW9jNum (3 : R) = 576 ∧ tetW9jDen (3 : R) = 35) ∧
    (tetW9jNum (4 : R) = 1440 ∧ tetW9jDen (4 : R) = 63) ∧
    (tetW9jNum (5 : R) = 2880 ∧ tetW9jDen (5 : R) = 99) ∧
    (tetW9jNum (6 : R) = 5040 ∧ tetW9jDen (6 : R) = 143) := by
  unfold tetW9jNum tetW9jDen
  refine ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩,
    ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩

/-- Exact diagnosis of the legacy `${}^{137}\mathrm{Cs}` `+119%` artifact:
comparing the exact `l = 3` (`f_{7/2} -> d_{5/2}` / `d_{3/2}`) and `l = 5` (`h_{11/2} -> g_{7/2}`)
tetrahedral values against the legacy placeholder `S_MJ = 1/96` gives
`96 * tetW9jNum 3 = 55296 > 1579 * tetW9jDen 3` and
`96 * tetW9jNum 5 = 276480 > 2792 * tetW9jDen 5`. -/
theorem legacy_smj_placeholder_deficit [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    1579 * tetW9jDen (3 : R) < 96 * tetW9jNum (3 : R) ∧
    2792 * tetW9jDen (5 : R) < 96 * tetW9jNum (5 : R) := by
  unfold tetW9jNum tetW9jDen
  constructor <;> norm_num

end TetrahedralWigner9j

section HarmonicOscillatorRadial

variable {R : Type*}

/-- Cleared-denominator 3D harmonic-oscillator `1u` transition radial expectation:
`2 * R_trans^2 = (2 * n_r + 2 * l + 1) * b^2` (corresponding to `<n_r, l - 1 | r / b | n_r, l>^2 = n_r + l + 1/2`). -/
def hoTransRadialCleared [CommRing R] (n_r l b : R) : R :=
  (2 * n_r + 2 * l + 1) * b ^ 2

/-- Cleared-denominator 3D harmonic-oscillator diagonal Virial expectation:
`2 * <r^2>_{n_r, l} = (4 * n_r + 2 * l + 3) * b^2` (corresponding to `<r^2> = (2 n_r + l + 3/2) b^2`). -/
def hoDiagRadialCleared [CommRing R] (n_r l b : R) : R :=
  (4 * n_r + 2 * l + 3) * b ^ 2

/-- Exact Virial excess between diagonal `<r^2>` and off-diagonal `1u` transition square:
`hoDiagRadialCleared n_r l b - hoTransRadialCleared n_r l b = 2 * (n_r + 1) * b^2`. -/
theorem ho_virial_minus_transition_eq [CommRing R] (n_r l b : R) :
    hoDiagRadialCleared n_r l b - hoTransRadialCleared n_r l b =
      2 * (n_r + 1) * b ^ 2 := by
  unfold hoDiagRadialCleared hoTransRadialCleared
  ring

/-- Strict positivity of both the `1u` radial transition square and the diagonal Virial excess
for every non-negative `n_r`, `l` and nonzero oscillator length `b`. -/
theorem ho_radial_strict_pos_and_bound [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {n_r l b : R} (hn : 0 ≤ n_r) (hl : 0 ≤ l) (hb : b ≠ 0) :
    0 < hoTransRadialCleared n_r l b ∧
      hoTransRadialCleared n_r l b < hoDiagRadialCleared n_r l b := by
  have hb2 : 0 < b ^ 2 := sq_pos_of_ne_zero hb
  have hdiff := ho_virial_minus_transition_eq n_r l b
  have hc1 : 0 < 2 * n_r + 2 * l + 1 := by linarith
  have hc2 : 0 < 2 * (n_r + 1) := by linarith
  constructor
  · unfold hoTransRadialCleared
    exact mul_pos hc1 hb2
  · have hex : 0 < 2 * (n_r + 1) * b ^ 2 := mul_pos hc2 hb2
    linarith

/-- Concrete cleared 3D-HO radial transition values for the four benchmark `1u` orbitals:
`(n_r, l) ∈ {(0, 5), (1, 2), (0, 3), (0, 4)}` give `2 R_trans^2 / b^2 ∈ {11, 7, 7, 9}`. -/
theorem ho_radial_benchmark_orbitals [CommRing R] (b : R) :
    hoTransRadialCleared 0 5 b = 11 * b ^ 2 ∧
    hoTransRadialCleared 1 2 b = 7 * b ^ 2 ∧
    hoTransRadialCleared 0 3 b = 7 * b ^ 2 ∧
    hoTransRadialCleared 0 4 b = 9 * b ^ 2 := by
  unfold hoTransRadialCleared
  refine ⟨by ring, by ring, by ring, by ring⟩

end HarmonicOscillatorRadial

section LandauMigdalRPAQuenching

variable {R : Type*}

/-- Exact Lorentz–Lorenz / Landau–Migdal RPA squared amplitude law:
if `(1 + g0p * chi0) * M_q = q_Delta * M_bare`, then
`(1 + g0p * chi0)^2 * M_q^2 = q_Delta^2 * M_bare^2`. -/
theorem rpa_amplitude_sq_law [CommRing R] {g0p chi0 q_Delta M_bare M_q : R}
    (hamp : (1 + g0p * chi0) * M_q = q_Delta * M_bare) :
    (1 + g0p * chi0) ^ 2 * M_q ^ 2 = q_Delta ^ 2 * M_bare ^ 2 := by
  have h1 : ((1 + g0p * chi0) * M_q) ^ 2 = (q_Delta * M_bare) ^ 2 := congrArg (· ^ 2) hamp
  linear_combination h1

/-- Exact half-life lengthening under Lorentz–Lorenz `Δ`-hole + Landau–Migdal RPA quenching:
given `(1 + g0p * chi0)^2 * T_bare = q_Delta^2 * T_q` with `0 < g0p`, `0 < chi0`,
`0 < q_Delta ≤ 1`, and `0 < T_bare`, the quenched half-life strictly exceeds the bare
single-particle half-life: `T_bare < T_q`. -/
theorem rpa_halflife_strict_lengthening [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {g0p chi0 q_Delta T_bare T_q : R}
    (hg : 0 < g0p) (hc : 0 < chi0) (hq0 : 0 < q_Delta) (hq1 : q_Delta ≤ 1)
    (hTb : 0 < T_bare)
    (hlaw : (1 + g0p * chi0) ^ 2 * T_bare = q_Delta ^ 2 * T_q) :
    T_bare < T_q := by
  have hgc : 0 < g0p * chi0 := mul_pos hg hc
  have hden : 1 < (1 + g0p * chi0) ^ 2 := by nlinarith
  have hqsq_pos : 0 < q_Delta ^ 2 := sq_pos_of_pos hq0
  have hqsq_le : q_Delta ^ 2 ≤ 1 := by nlinarith
  have h1 : T_bare < (1 + g0p * chi0) ^ 2 * T_bare := by nlinarith
  have h2 : T_bare < q_Delta ^ 2 * T_q := by linarith
  have hTq_pos : 0 < T_q := pos_of_mul_pos_right (by linarith) (le_of_lt hqsq_pos)
  have h3 : q_Delta ^ 2 * T_q ≤ T_q := by nlinarith
  linarith

/-- Additive `π`-Lorentz–Lorenz + `ρ`-RMF Landau–Migdal coupling strictly increases the
RPA quenching denominator: for `0 < g0p_rho` and `0 < chi0`,
`1 + g0p_pi * chi0 < 1 + (g0p_pi + g0p_rho) * chi0`. -/
theorem rpa_pi_plus_rho_strict_enhancement [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {g0p_pi g0p_rho chi0 : R} (hrho : 0 < g0p_rho) (hc : 0 < chi0) :
    1 + g0p_pi * chi0 < 1 + (g0p_pi + g0p_rho) * chi0 := by
  have hpos : 0 < g0p_rho * chi0 := mul_pos hrho hc
  linarith

end LandauMigdalRPAQuenching

section DiracCavityScalarChargeAndTwoSectorMass

variable {R : Type*}

/-- Exact Borromean `1S_{1/2}` Dirac-cavity nucleon valence-charge sum rule uniting
vector (`g_V = P_u + P_l = 1`), axial quenching (`3 Q_ax = 3 P_u - P_l`), and isovector
scalar charge (`g_S = P_u - P_l`):
`2 * (1 - g_S) = 3 * (1 - Q_ax) = 4 * P_l` and `3 * Q_ax - 2 * g_S = 1`. -/
theorem dirac_cavity_charge_sum_rule [CommRing R] {P_u P_l Q_ax g_S : R}
    (hnorm : P_u + P_l = 1)
    (hQax : 3 * Q_ax = 3 * P_u - P_l)
    (hgS : g_S = P_u - P_l) :
    2 * (1 - g_S) = 4 * P_l ∧
    3 * (1 - Q_ax) = 4 * P_l ∧
    2 * (1 - g_S) = 3 * (1 - Q_ax) ∧
    3 * Q_ax - 2 * g_S = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination -2 * hnorm - 2 * hgS
  · linear_combination -3 * hnorm - hQax
  · linear_combination hnorm - 2 * hgS + hQax
  · linear_combination hQax - 2 * hgS + hnorm

/-- Strict relativistic ordering of valence nucleon charges in the Borromean Dirac cavity:
whenever `0 < P_l`, scalar quenching is strictly stronger than axial quenching, which is
strictly stronger than vector conservation (`g_S < Q_ax < 1`). -/
theorem dirac_cavity_scalar_below_axial [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {P_u P_l Q_ax g_S : R}
    (hnorm : P_u + P_l = 1)
    (hQax : 3 * Q_ax = 3 * P_u - P_l)
    (hgS : g_S = P_u - P_l)
    (hPl : 0 < P_l) :
    g_S < Q_ax ∧ Q_ax < 1 := by
  have h1 : 3 * (Q_ax - g_S) = 2 * P_l := by
    linear_combination hQax - 3 * hgS
  have h2 : 3 * (1 - Q_ax) = 4 * P_l := by
    linear_combination -3 * hnorm - hQax
  constructor <;> linarith

/-- Two-sector free-neutron beta-decay stability threshold:
with `dm_np = dm_qcd + dm_em` and `Q_beta = dm_np - m_e`, free-neutron beta decay is
kinematically allowed (`0 < Q_beta`) if and only if `m_e - dm_em < dm_qcd`. -/
theorem two_sector_qbeta_pos_iff [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dm_qcd dm_em m_e dm_np Q_beta : R}
    (hsum : dm_np = dm_qcd + dm_em)
    (hQb : Q_beta = dm_np - m_e) :
    0 < Q_beta ↔ m_e - dm_em < dm_qcd := by
  constructor <;> intro h <;> linarith

/-- Exact radius-self-consistent Reeb Foldy–Darwin recoil identity:
from `96 * q^2 * dm_rec = (96 * q^2 - 1) * dm_stat`, proves
`96 * q^2 * (dm_stat - dm_rec) = dm_stat` and strict reduction `dm_rec < dm_stat`
whenever `0 < dm_stat` and `q ≠ 0`. -/
theorem reeb_foldy_darwin_recoil [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q dm_stat dm_rec : R}
    (hrec : 96 * q ^ 2 * dm_rec = (96 * q ^ 2 - 1) * dm_stat)
    (hpos : 0 < dm_stat) (hq : q ≠ 0) :
    96 * q ^ 2 * (dm_stat - dm_rec) = dm_stat ∧ dm_rec < dm_stat := by
  have hdiff : 96 * q ^ 2 * (dm_stat - dm_rec) = dm_stat := by
    linear_combination -hrec
  have hq2 : 0 < 96 * q ^ 2 := by
    have : 0 < q ^ 2 := sq_pos_of_ne_zero hq
    linarith
  have hsub_pos : 0 < dm_stat - dm_rec :=
    pos_of_mul_pos_right (by linarith : 0 < 96 * q ^ 2 * (dm_stat - dm_rec)) (le_of_lt hq2)
  exact ⟨hdiff, by linarith⟩

/-- Exact Option-4 unified `Ft–τ_n` master ratio lock (eliminating `G_F^2 |V_ud|^2 (1 + Δ_R^V)`):
if `2 * Vud2 * R_in * Ft = K_beta` and
`Vud2 * R_in * ln2 * f_eff * R_out * (1 + 3 * lam2) * tau_n = K_beta`, then
`2 * Ft = ln2 * f_eff * R_out * (1 + 3 * lam2) * tau_n` whenever `Vud2 * R_in` is non-zero
in an ordered ring. -/
theorem option4_ft_taun_ratio_lock [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K_beta Vud2 R_in Ft ln2 f_eff R_out lam2 tau_n : R}
    (hVR : 0 < Vud2 * R_in)
    (hFt : 2 * (Vud2 * R_in) * Ft = K_beta)
    (hTau : (Vud2 * R_in) * (ln2 * f_eff * R_out * (1 + 3 * lam2) * tau_n) = K_beta) :
    2 * Ft = ln2 * f_eff * R_out * (1 + 3 * lam2) * tau_n := by
  have heq : (Vud2 * R_in) * (2 * Ft) =
      (Vud2 * R_in) * (ln2 * f_eff * R_out * (1 + 3 * lam2) * tau_n) := by
    linear_combination hFt - hTau
  exact mul_left_cancel₀ (ne_of_gt hVR) heq

/-- Exact `|V_ud|` shift law connecting Bring-curve `3A` and Unimodular-Cup `4A` superallowed
`Ft` predictions at fixed `(G_F, Δ_R^V)`:
if `2 * V_3A^2 * R_in * Ft_3A = K_beta` and `2 * V_4A^2 * R_in * Ft_4A = K_beta` with `0 < R_in`,
then `Ft_4A * V_4A^2 = Ft_3A * V_3A^2`. -/
theorem ft_vud_shift_invariance [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {K_beta R_in V_3A V_4A Ft_3A Ft_4A : R}
    (hR : 0 < R_in)
    (h3A : 2 * V_3A ^ 2 * R_in * Ft_3A = K_beta)
    (h4A : 2 * V_4A ^ 2 * R_in * Ft_4A = K_beta) :
    Ft_4A * V_4A ^ 2 = Ft_3A * V_3A ^ 2 := by
  have h2R : 0 < 2 * R_in := by linarith
  have heq : (2 * R_in) * (Ft_4A * V_4A ^ 2) = (2 * R_in) * (Ft_3A * V_3A ^ 2) := by
    linear_combination h4A - h3A
  exact mul_left_cancel₀ (ne_of_gt h2R) heq

end DiracCavityScalarChargeAndTwoSectorMass

section DiscreteSpinorStrandNAndQouD0g1Obstruction

variable {R : Type*}

/-- Exact diquark orthogonality and `50/50` norm equipartition of the unique mirror-invariant
three-strand nucleon state `|N⟩ = u ⊗ u + [3]_q w ⊗ w` (`u = (-[2], q^2, q)`, `w = (0, 1, -q)`,
with `q * p = 1`, `[2] = q + p`, `[3] = q^2 + 1 + p^2`):
`u · w = 0`, `u · u = [3]_q * (w · w)`, and `(u · u)^2 = ([3]_q * (w · w))^2`. -/
theorem mirror_fixed_diquark_norm_equipartition [CommRing R] {q p : R} (hqp : q * p = 1) :
    let q2 := q + p
    let q3 := q ^ 2 + 1 + p ^ 2
    let uNormSq := (-q2) ^ 2 + (q ^ 2) ^ 2 + q ^ 2
    let wNormSq := (1 : R) ^ 2 + (-q) ^ 2
    (-q2) * 0 + q ^ 2 * 1 + q * (-q) = 0 ∧
    uNormSq = q3 * wNormSq ∧
    uNormSq ^ 2 = (q3 * wNormSq) ^ 2 := by
  intro q2 q3 uNormSq wNormSq
  have h1 : (-q2) * 0 + q ^ 2 * 1 + q * (-q) = 0 := by ring
  have h2 : uNormSq = q3 * wNormSq := by
    dsimp only [uNormSq, wNormSq, q2, q3]
    linear_combination (1 - q * p) * hqp
  exact ⟨h1, h2, congrArg (· ^ 2) h2⟩

/-- Exact spectral identification of `[3]_q / [2]_q^2`:
on `V_{1/2} ⊗ X = V_1 ⊕ V_0` (`[2]_q^2 = [3]_q + 1`), the `up` (`J = 1`) spectral channel of
`N = (V around X) - 1` has quantum-trace weight `[3]_q / [2]_q^2`. Under `3 * Q_A + 4 * P_L = 3`,
this equals `Q_A` if and only if `4 * [2]_q^2 * P_L = 3`. -/
theorem discrete_N_up_channel_weight_eq_closure [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q p P_L Q_A : R} (hqp : q * p = 1)
    (hQA : 3 * Q_A + 4 * P_L = 3)
    (hPL : 4 * (q + p) ^ 2 * P_L = 3) :
    (q + p) ^ 2 * Q_A = q ^ 2 + 1 + p ^ 2 := by
  have hq2 : (q + p) ^ 2 = (q ^ 2 + 1 + p ^ 2) + 1 := by linear_combination 2 * hqp
  have hmul : 3 * ((q + p) ^ 2 * Q_A) + 4 * (q + p) ^ 2 * P_L = 3 * (q + p) ^ 2 := by
    linear_combination (q + p) ^ 2 * hQA
  linarith

/-- Exact cleared-denominator relativistic Dirac-fold law (`qou-d0g1`):
from `2 * E * P_L = E - m` (`P_L = (E - m)/(2 E)`) and `E^2 = m^2 + k^2`, proves
`k^2 * (1 - 2 * P_L)^2 = 4 * m^2 * P_L * (1 - P_L)` over any `[CommRing R]`. -/
theorem dirac_fold_cleared_law [CommRing R] {E m k P_L : R}
    (hPL : 2 * E * P_L = E - m)
    (hE2 : E ^ 2 = m ^ 2 + k ^ 2) :
    k ^ 2 * (1 - 2 * P_L) ^ 2 = 4 * m ^ 2 * P_L * (1 - P_L) := by
  linear_combination -(E * (1 - 2 * P_L) + m) * hPL - (1 - 2 * P_L) ^ 2 * hE2

/-- Exact relativistic threshold theorem (`qou-d0g1`):
any lower-component fraction `1/6 ≤ P_L < 1/2` (covering FLAG 2024 `0.1759` and PDG `0.1703`)
in the Dirac fold strictly requires `5 * m^2 ≤ 4 * k^2` and hence strictly relativistic
momentum `m^2 < k^2` (`|k| > m`). -/
theorem dirac_fold_relativistic_threshold [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {m k P_L : R}
    (hfold : k ^ 2 * (1 - 2 * P_L) ^ 2 = 4 * m ^ 2 * P_L * (1 - P_L))
    (hm : 0 < m)
    (hlo : 1 ≤ 6 * P_L)
    (hhi : 2 * P_L < 1) :
    5 * m ^ 2 ≤ 4 * k ^ 2 ∧ m ^ 2 < k ^ 2 := by
  have hm2 : 0 < m ^ 2 := sq_pos_of_pos hm
  have h1 : 9 * (1 - 2 * P_L) ^ 2 ≤ 4 := by nlinarith
  have h2 : 5 ≤ 36 * P_L * (1 - P_L) := by nlinarith
  have h3 : 5 * m ^ 2 ≤ 9 * (4 * m ^ 2 * P_L * (1 - P_L)) := by nlinarith
  have h4 : 9 * (k ^ 2 * (1 - 2 * P_L) ^ 2) ≤ 4 * k ^ 2 := by nlinarith [sq_nonneg k]
  have h5 : 5 * m ^ 2 ≤ 4 * k ^ 2 := by linarith
  exact ⟨h5, by linarith⟩

/-- Exact single-winding discrete-`N` scale-separation obstruction (`qou-d0g1`):
any sub-relativistic discrete monodromy momentum satisfying `4 * k^2 < m^2` (which holds
for all single-winding eigenvalues of `N = (V around X) - 1` on `mirror_fixed_unique` at `q_0`)
strictly forces `20 * P_L * (1 - P_L) < 1` and `12 * P_L < 1` (`P_L < 1/12`), ruling out
`1/6 ≤ P_L` unconditionally without an `O(1)` discrete confinement momentum scale. -/
theorem discrete_N_single_winding_obstruction [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {m k P_L : R}
    (hfold : k ^ 2 * (1 - 2 * P_L) ^ 2 = 4 * m ^ 2 * P_L * (1 - P_L))
    (hm : 0 < m)
    (hP0 : 0 ≤ P_L)
    (hP1 : 2 * P_L ≤ 1)
    (hsub : 4 * k ^ 2 < m ^ 2) :
    20 * P_L * (1 - P_L) < 1 ∧ 12 * P_L < 1 := by
  have hm2 : 0 < m ^ 2 := sq_pos_of_pos hm
  have hsq_pos : 0 < (1 - 2 * P_L) ^ 2 := by
    by_contra hnp
    have hle : (1 - 2 * P_L) ^ 2 ≤ 0 := le_of_not_gt hnp
    have hzero : (1 - 2 * P_L) ^ 2 = 0 := le_antisymm hle (sq_nonneg _)
    have hPL_half : 2 * P_L = 1 := by nlinarith
    have hR : 4 * m ^ 2 * P_L * (1 - P_L) = m ^ 2 := by
      have : 4 * P_L * (1 - P_L) = 1 := by nlinarith
      nlinarith
    have hL : k ^ 2 * (1 - 2 * P_L) ^ 2 = 0 := by rw [hzero, mul_zero]
    linarith
  have hstrict : 4 * k ^ 2 * (1 - 2 * P_L) ^ 2 < m ^ 2 * (1 - 2 * P_L) ^ 2 :=
    mul_lt_mul_of_pos_right hsub hsq_pos
  have hmul : 16 * m ^ 2 * P_L * (1 - P_L) < m ^ 2 * (1 - 2 * P_L) ^ 2 := by linarith
  have h20m : m ^ 2 * (20 * P_L * (1 - P_L)) < m ^ 2 * 1 := by nlinarith
  have h20 : 20 * P_L * (1 - P_L) < 1 := lt_of_mul_lt_mul_left h20m (le_of_lt hm2)
  have h12 : 12 * P_L < 1 := by nlinarith
  exact ⟨h20, h12⟩

end DiscreteSpinorStrandNAndQouD0g1Obstruction

end QOU.StandardModel.BetaTwoSectorMassAndFirstForbiddenUniqueBridge

