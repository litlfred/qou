import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# N47 Brueckner Short-Range Correlation (SRC) Screening & Non-Circular Nuclear Matter EOS Bridge

Pure Stage-`T2` (exact ordered commutative ring arithmetic, zero `sorry`, zero custom axioms,
zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`) formal bridge backing
`computations/nuclear/n47_brueckner_src_and_nuclear_eos_probe.py`:

1. **Part 1 — Brueckner / Bethe–Goldstone Short-Range Correlation Renormalization (`Z_V^{SRC}`):**
   - Exact cleared Bethe–Goldstone exponential healing defect law
     `(1 + ξ)^2 Z_exp = 1 + 2 ξ`, proving `0 < Z_exp < 1`, strict monotonic screening
     `ξ_1 < ξ_2 → Z_exp(ξ_2) < Z_exp(ξ_1)` (short-range ω is screened more strongly than
     longer-range σ at the same core scale `r_c = ħc / M_N`), and exact rational lock
     `4 Z_exp(1) = 3` at `r_c = ħc / m_ω`.
   - Exact squared Bethe–Goldstone probability factor
     `(1 + ξ)^2 (2 + ξ)^2 Z_BG2 = 4 + 12 ξ + 6 ξ^2` (identical cancellation of `ξ^3` and `ξ^4`!),
     proving `0 < Z_BG2 < Z_exp < 1`.
   - Exact multiplicative Pauli–Fock × SRC factorization `Z_tot = Z_PF * Z_SRC` (`4 Z_PF = 3`),
     yielding `4 Z_tot = 3 Z_SRC`, `0 < Z_tot < Z_PF < 1`, and exact additive deficit split
     `4 (1 - Z_tot) = 1 + 3 (1 - Z_SRC)`.

2. **Part 2 — Non-Circular Relativistic Nuclear Matter EOS (`K_∞, J, L_sym, Δr_np`):**
   - Exact relativistic symmetry energy `J = J_kin + J_pot` with `6 E_F* J_kin = k_F^2` and
     Sakurai–KSRF1 `g_ρ`-cancellation `8 m_ρ^2 J_pot = g_ρ^2 ρ_B ∧ m_ρ^2 = 2 g_ρ^2 f_π^2 →
     16 f_π^2 J_pot = ρ_B`, exact `9 : 1` vector-to-isovector ratio `9 C_ρ^2 = C_V^2`, and
     relativistic kinetic enhancement `M* < M_N → J_kin^free < J_kin*`.
   - Exact thermodynamic incompressibility identity `K_curv = K_therm - 18 P_ρ` (coinciding
     at saturation `P_ρ = 0`) and linear-ρ slope identity `L_sym = L_kin + 3 J_pot > L_kin`.
   - Exact Myers–Swiatecki–Centelles droplet neutron skin positivity & Coulomb ordering
     `0 < f_skin < 1`, `0 < Δr_bulk`, and `Δr_MSC = Δr_bulk - Δr_Coul < Δr_bulk`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.N47BruecknerSRCAndNuclearEOSBridge

/-! ## Part 1: Brueckner Short-Range Correlation Renormalization -/

/-- Exact Bethe–Goldstone exponential healing SRC law `(1 + ξ)^2 Z_exp = 1 + 2 ξ`:
for any `ξ > 0`:
1. Exact cleared defect `(1 + ξ)^2 (1 - Z_exp) = ξ^2`;
2. Strict screening bounds `0 < Z_exp < 1`;
3. Strict monotonicity: for `0 < ξ_1 < ξ_2`, `Z_exp(ξ_2) < Z_exp(ξ_1)` (shorter-range ω
   is strictly more screened than longer-range σ at identical core scale `r_c`). -/
theorem bethe_goldstone_exp_src_bounds_and_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (xi1 xi2 Z1 Z2 : R)
    (hxi1 : 0 < xi1) (hlt : xi1 < xi2)
    (hZ1 : (1 + xi1) ^ 2 * Z1 = 1 + 2 * xi1)
    (hZ2 : (1 + xi2) ^ 2 * Z2 = 1 + 2 * xi2) :
    (1 + xi1) ^ 2 * (1 - Z1) = xi1 ^ 2 ∧
    0 < Z1 ∧ Z1 < 1 ∧
    0 < Z2 ∧ Z2 < 1 ∧
    Z2 < Z1 := by
  have hxi2 : 0 < xi2 := lt_trans hxi1 hlt
  have h1p1_pos : 0 < 1 + xi1 := by linarith
  have h1p2_pos : 0 < 1 + xi2 := by linarith
  have hden1_pos : 0 < (1 + xi1) ^ 2 := sq_pos_of_pos h1p1_pos
  have hden2_pos : 0 < (1 + xi2) ^ 2 := sq_pos_of_pos h1p2_pos
  have hdef1 : (1 + xi1) ^ 2 * (1 - Z1) = xi1 ^ 2 := by
    have h1 : (1 + xi1) ^ 2 * (1 - Z1) = (1 + xi1) ^ 2 - (1 + xi1) ^ 2 * Z1 := by ring
    rw [h1, hZ1]; ring
  have hdef2 : (1 + xi2) ^ 2 * (1 - Z2) = xi2 ^ 2 := by
    have h2 : (1 + xi2) ^ 2 * (1 - Z2) = (1 + xi2) ^ 2 - (1 + xi2) ^ 2 * Z2 := by ring
    rw [h2, hZ2]; ring
  have hZ1_pos : 0 < Z1 := by
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden1_pos) hle
    linarith
  have hZ2_pos : 0 < Z2 := by
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden2_pos) hle
    linarith
  have hZ1_lt1 : Z1 < 1 := by
    have hsq : 0 < xi1 ^ 2 := sq_pos_of_pos hxi1
    by_contra hge; push_neg at hge
    have : (1 + xi1) ^ 2 * (1 - Z1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden1_pos) (by linarith)
    linarith
  have hZ2_lt1 : Z2 < 1 := by
    have hsq : 0 < xi2 ^ 2 := sq_pos_of_pos hxi2
    by_contra hge; push_neg at hge
    have : (1 + xi2) ^ 2 * (1 - Z2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden2_pos) (by linarith)
    linarith
  have hmono : Z2 < Z1 := by
    have hnum_pos : 0 < (xi2 - xi1) * (xi1 + xi2 + 2 * xi1 * xi2) := by
      have ha : 0 < xi2 - xi1 := sub_pos.mpr hlt
      have hprod : 0 < xi1 * xi2 := mul_pos hxi1 hxi2
      have hb : 0 < xi1 + xi2 + 2 * xi1 * xi2 := by linarith
      exact mul_pos ha hb
    have hdiff_id :
        (1 + xi1) ^ 2 * (1 + xi2) ^ 2 * (Z1 - Z2) =
        (xi2 - xi1) * (xi1 + xi2 + 2 * xi1 * xi2) := by
      calc
        (1 + xi1) ^ 2 * (1 + xi2) ^ 2 * (Z1 - Z2)
            = (1 + xi2) ^ 2 * ((1 + xi1) ^ 2 * Z1) - (1 + xi1) ^ 2 * ((1 + xi2) ^ 2 * Z2) := by ring
        _ = (1 + xi2) ^ 2 * (1 + 2 * xi1) - (1 + xi1) ^ 2 * (1 + 2 * xi2) := by rw [hZ1, hZ2]
        _ = (xi2 - xi1) * (xi1 + xi2 + 2 * xi1 * xi2) := by ring
    have hprod_den : 0 < (1 + xi1) ^ 2 * (1 + xi2) ^ 2 := mul_pos hden1_pos hden2_pos
    by_contra hge; push_neg at hge
    have : (1 + xi1) ^ 2 * (1 + xi2) ^ 2 * (Z1 - Z2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hprod_den) (by linarith)
    linarith
  exact ⟨hdef1, hZ1_pos, hZ1_lt1, hZ2_pos, hZ2_lt1, hmono⟩

/-- At the exact ω Compton core `ξ = 1` (`r_c = ħc / m_ω`), `Z_exp(1) = 3/4` (`4 Z_exp = 3`). -/
theorem bethe_goldstone_exp_at_omega_compton_core
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Z1 : R)
    (hZ1 : (1 + (1 : R)) ^ 2 * Z1 = 1 + 2 * 1) :
    4 * Z1 = 3 := by
  linarith

/-- Exact squared Bethe–Goldstone probability factor
`Z_BG2(ξ) = 1 - 2 ξ^2 / (1 + ξ)^2 + ξ^2 / (2 + ξ)^2`:
proves identical cancellation of `ξ^3` and `ξ^4` leaving numerator `4 + 12 ξ + 6 ξ^2`,
strict bounds `0 < Z_BG2 < Z_exp < 1` for every `ξ > 0`. -/
theorem bethe_goldstone_squared_src_strict_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (xi Z_exp Z_bg2 : R)
    (hxi : 0 < xi)
    (hZexp : (1 + xi) ^ 2 * Z_exp = 1 + 2 * xi)
    (hZbg2 : (1 + xi) ^ 2 * (2 + xi) ^ 2 * Z_bg2 =
      (1 + xi) ^ 2 * (2 + xi) ^ 2 - 2 * xi ^ 2 * (2 + xi) ^ 2 + xi ^ 2 * (1 + xi) ^ 2) :
    (1 + xi) ^ 2 * (2 + xi) ^ 2 * Z_bg2 = 4 + 12 * xi + 6 * xi ^ 2 ∧
    0 < Z_bg2 ∧ Z_bg2 < Z_exp ∧ Z_exp < 1 := by
  have hsimp : (1 + xi) ^ 2 * (2 + xi) ^ 2 * Z_bg2 = 4 + 12 * xi + 6 * xi ^ 2 := by
    rw [hZbg2]; ring
  have h1p : 0 < (1 + xi) ^ 2 := sq_pos_of_pos (by linarith)
  have h2p : 0 < (2 + xi) ^ 2 := sq_pos_of_pos (by linarith)
  have hden : 0 < (1 + xi) ^ 2 * (2 + xi) ^ 2 := mul_pos h1p h2p
  have hxi2 : 0 < xi ^ 2 := sq_pos_of_pos hxi
  have hxi3 : 0 < xi ^ 3 := pow_pos hxi 3
  have hbg_pos : 0 < Z_bg2 := by
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  have hbg_lt_exp : Z_bg2 < Z_exp := by
    have hdiff : (1 + xi) ^ 2 * (2 + xi) ^ 2 * (Z_exp - Z_bg2) = 3 * xi ^ 2 + 2 * xi ^ 3 := by
      calc
        (1 + xi) ^ 2 * (2 + xi) ^ 2 * (Z_exp - Z_bg2)
            = (2 + xi) ^ 2 * ((1 + xi) ^ 2 * Z_exp) - (1 + xi) ^ 2 * (2 + xi) ^ 2 * Z_bg2 := by ring
        _ = (2 + xi) ^ 2 * (1 + 2 * xi) - (4 + 12 * xi + 6 * xi ^ 2) := by rw [hZexp, hsimp]
        _ = 3 * xi ^ 2 + 2 * xi ^ 3 := by ring
    by_contra hge; push_neg at hge
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (sub_nonpos.mpr hge)
    linarith
  have hexp_lt1 : Z_exp < 1 := by
    have hdef : (1 + xi) ^ 2 * (1 - Z_exp) = xi ^ 2 := by
      have h1 : (1 + xi) ^ 2 * (1 - Z_exp) = (1 + xi) ^ 2 - (1 + xi) ^ 2 * Z_exp := by ring
      rw [h1, hZexp]; ring
    by_contra hge; push_neg at hge
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1p) (sub_nonpos.mpr hge)
    linarith
  exact ⟨hsimp, hbg_pos, hbg_lt_exp, hexp_lt1⟩

/-- Exact multiplicative Pauli–Fock × Brueckner SRC vector renormalization factorization:
for `Z_PF = 3/4` (`4 Z_PF = 3`), `0 < Z_SRC < 1`, and `Z_tot = Z_PF * Z_SRC`:
1. `4 Z_tot = 3 Z_SRC`;
2. `0 < Z_tot < Z_PF < 1` and `Z_tot < Z_SRC`;
3. Exact additive deficit decomposition `4 (1 - Z_tot) = 1 + 3 (1 - Z_SRC)`. -/
theorem pauli_fock_src_multiplicative_factorization
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Z_PF Z_SRC Z_tot : R)
    (hPF : 4 * Z_PF = 3)
    (hSRC_pos : 0 < Z_SRC) (hSRC_lt1 : Z_SRC < 1)
    (htot : Z_tot = Z_PF * Z_SRC) :
    4 * Z_tot = 3 * Z_SRC ∧
    0 < Z_tot ∧ Z_tot < Z_PF ∧ Z_PF < 1 ∧ Z_tot < Z_SRC ∧
    4 * (1 - Z_tot) = 1 + 3 * (1 - Z_SRC) := by
  have h4tot : 4 * Z_tot = 3 * Z_SRC := by
    calc
      4 * Z_tot = (4 * Z_PF) * Z_SRC := by rw [htot]; ring
      _ = 3 * Z_SRC := by rw [hPF]
  refine ⟨h4tot, by linarith, by linarith, by linarith, by linarith, by linarith⟩

/-! ## Part 2: Non-Circular Relativistic Nuclear Matter EOS (`K_∞, J, L_sym, Δr_np`) -/

/-- Exact relativistic symmetry energy `J = J_kin + J_pot`, Sakurai–KSRF1 `g_ρ`-cancellation
(`16 f_π^2 J_pot = ρ_B`), exact `9 : 1` vector-to-isovector ratio (`9 C_ρ^2 = C_V^2`),
and relativistic kinetic enhancement (`M* < M_N → J_kin_free < J_kin_star`). -/
theorem relativistic_symmetry_energy_and_ksrf1_grho_cancellation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (k_F M_N M_star E_F_free E_F_star J_kin_free J_kin_star J_pot J_tot : R)
    (g_rho m_rho f_pi rho_B C_V_sq C_rho_sq : R)
    (hkF : 0 < k_F) (hMs : 0 < M_star) (hMlt : M_star < M_N)
    (hEFf : 0 < E_F_free) (hEFs : 0 < E_F_star)
    (hdisp_f : E_F_free ^ 2 = k_F ^ 2 + M_N ^ 2)
    (hdisp_s : E_F_star ^ 2 = k_F ^ 2 + M_star ^ 2)
    (hJf : 6 * E_F_free * J_kin_free = k_F ^ 2)
    (hJs : 6 * E_F_star * J_kin_star = k_F ^ 2)
    (hgrho : g_rho ≠ 0) (hfpi : 0 < f_pi) (hrho : 0 < rho_B)
    (hksrf : m_rho ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2)
    (hJpot : 8 * m_rho ^ 2 * J_pot = g_rho ^ 2 * rho_B)
    (hJtot : J_tot = J_kin_star + J_pot)
    (hCV : 2 * C_V_sq * f_pi ^ 2 = 9 * M_N ^ 2)
    (hCrho : 2 * C_rho_sq * f_pi ^ 2 = M_N ^ 2) :
    16 * f_pi ^ 2 * J_pot = rho_B ∧
    9 * C_rho_sq = C_V_sq ∧
    0 < J_kin_star ∧ 0 < J_pot ∧ J_kin_star < J_tot ∧
    J_kin_free < J_kin_star := by
  have hg2_pos : 0 < g_rho ^ 2 := sq_pos_of_ne_zero hgrho
  have hf2_pos : 0 < f_pi ^ 2 := sq_pos_of_pos hfpi
  have hcancel : 16 * f_pi ^ 2 * J_pot = rho_B := by
    have hmul : (16 * f_pi ^ 2 * J_pot - rho_B) * g_rho ^ 2 = 0 := by
      calc
        (16 * f_pi ^ 2 * J_pot - rho_B) * g_rho ^ 2
            = 8 * (2 * g_rho ^ 2 * f_pi ^ 2) * J_pot - g_rho ^ 2 * rho_B := by ring
        _ = 8 * m_rho ^ 2 * J_pot - g_rho ^ 2 * rho_B := by rw [← hksrf]
        _ = 0 := by rw [hJpot]; ring
    rcases lt_trichotomy (16 * f_pi ^ 2 * J_pot) rho_B with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hg2_pos; linarith
    · exact heq
    · have := mul_pos (sub_pos.mpr hgt) hg2_pos; linarith
  have h9to1 : 9 * C_rho_sq = C_V_sq := by
    have hmul : (9 * C_rho_sq - C_V_sq) * (2 * f_pi ^ 2) = 0 := by
      calc
        (9 * C_rho_sq - C_V_sq) * (2 * f_pi ^ 2)
            = 9 * (2 * C_rho_sq * f_pi ^ 2) - 2 * C_V_sq * f_pi ^ 2 := by ring
        _ = 9 * M_N ^ 2 - 9 * M_N ^ 2 := by rw [hCrho, hCV]
        _ = 0 := by ring
    have h2f2 : 0 < 2 * f_pi ^ 2 := mul_pos (by norm_num) hf2_pos
    rcases lt_trichotomy (9 * C_rho_sq) C_V_sq with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) h2f2; linarith
    · exact heq
    · have := mul_pos (sub_pos.mpr hgt) h2f2; linarith
  have hk2 : 0 < k_F ^ 2 := sq_pos_of_pos hkF
  have hJs_pos : 0 < J_kin_star := by
    have h6e : 0 < 6 * E_F_star := mul_pos (by norm_num) hEFs
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h6e) hle
    linarith
  have hJpot_pos : 0 < J_pot := by
    have h16f : 0 < 16 * f_pi ^ 2 := mul_pos (by norm_num) hf2_pos
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h16f) hle
    linarith
  have hEF_lt : E_F_star < E_F_free := by
    have hMN_pos : 0 < M_N := lt_trans hMs hMlt
    have hMsq : M_star ^ 2 < M_N ^ 2 := by
      have h1 : 0 < (M_N - M_star) * (M_N + M_star) :=
        mul_pos (sub_pos.mpr hMlt) (add_pos hMN_pos hMs)
      have h2 : M_N ^ 2 - M_star ^ 2 = (M_N - M_star) * (M_N + M_star) := by ring
      linarith
    have hEsq : E_F_star ^ 2 < E_F_free ^ 2 := by linarith
    by_contra hge; push_neg at hge
    have h1 : 0 ≤ (E_F_star - E_F_free) * (E_F_star + E_F_free) :=
      mul_nonneg (sub_nonneg.mpr hge) (le_of_lt (add_pos hEFs hEFf))
    have h2 : E_F_star ^ 2 - E_F_free ^ 2 = (E_F_star - E_F_free) * (E_F_star + E_F_free) := by ring
    linarith
  have hJ_enh : J_kin_free < J_kin_star := by
    have hprod_eq : E_F_free * J_kin_free = E_F_star * J_kin_star := by linarith
    have hmul : E_F_star * (J_kin_star - J_kin_free) = (E_F_free - E_F_star) * J_kin_free := by
      linarith
    have hJf_pos : 0 < J_kin_free := by
      have h6f : 0 < 6 * E_F_free := mul_pos (by norm_num) hEFf
      by_contra hle; push_neg at hle
      have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h6f) hle
      linarith
    have hrhs : 0 < (E_F_free - E_F_star) * J_kin_free :=
      mul_pos (sub_pos.mpr hEF_lt) hJf_pos
    by_contra hge; push_neg at hge
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hEFs) (sub_nonpos.mpr hge)
    linarith
  exact ⟨hcancel, h9to1, hJs_pos, hJpot_pos, by linarith, hJ_enh⟩

/-- Exact thermodynamic incompressibility identity (`K_curv = K_therm - 18 P_ρ`, coinciding
at saturation `P_ρ = 0`) and linear-ρ potential symmetry-slope enhancement (`L_sym = L_kin + 3 J_pot`). -/
theorem eos_incompressibility_and_symmetry_slope_identities
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (K_therm K_curv P_rho L_kin J_pot L_sym : R)
    (hK : K_curv = K_therm - 18 * P_rho)
    (hL : L_sym = L_kin + 3 * J_pot)
    (hJpot : 0 < J_pot) :
    (P_rho = 0 → K_curv = K_therm) ∧
    L_kin < L_sym := by
  refine ⟨fun hP => by rw [hK, hP]; ring, by linarith⟩

/-- Myers–Swiatecki–Centelles droplet neutron skin positivity & Coulomb ordering:
for any neutron-rich nucleus (`0 < Z < N`), `x_sv > 0`, `(1 + x_sv) f_skin = x_sv`:
1. `0 < f_skin < 1`;
2. Bulk skin `dr_bulk > 0` and Coulomb shift `dr_coul > 0`;
3. Coulomb-corrected skin satisfies `dr_msc = dr_bulk - dr_coul < dr_bulk` strictly. -/
theorem droplet_neutron_skin_bounds_and_coulomb_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x_sv f_skin s_fac r_m iso dr_bulk dr_coul dr_msc : R)
    (hx : 0 < x_sv) (hs : 0 < s_fac) (hrm : 0 < r_m) (hiso : 0 < iso)
    (hC_pos : 0 < dr_coul)
    (hf : (1 + x_sv) * f_skin = x_sv)
    (hb : 3 * dr_bulk = 2 * s_fac * r_m * f_skin * iso)
    (hm : dr_msc = dr_bulk - dr_coul) :
    0 < f_skin ∧ f_skin < 1 ∧ 0 < dr_bulk ∧ dr_msc < dr_bulk := by
  have h1x : 0 < 1 + x_sv := by linarith
  have hf_pos : 0 < f_skin := by
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1x) hle
    linarith
  have hf_lt1 : f_skin < 1 := by
    have hdef : (1 + x_sv) * (1 - f_skin) = 1 := by
      have h1 : (1 + x_sv) * (1 - f_skin) = (1 + x_sv) - (1 + x_sv) * f_skin := by ring
      rw [h1, hf]; ring
    by_contra hge; push_neg at hge
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1x) (sub_nonpos.mpr hge)
    linarith
  have h3b_pos : 0 < 2 * s_fac * r_m * f_skin * iso :=
    mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) hs) hrm) hf_pos) hiso
  have hb_pos : 0 < dr_bulk := by linarith
  exact ⟨hf_pos, hf_lt1, hb_pos, by linarith⟩

/-! ## Master Package Theorem -/

/-- Master Stage-`T2` package uniting:
1. Monotonic Bethe–Goldstone SRC screening (`0 < Z_V^SRC < Z_S^SRC < 1`) and Pauli–Fock × SRC
   factorization (`4 Z_tot = 3 Z_V^SRC`, `4 (1 - Z_tot) = 1 + 3 (1 - Z_V^SRC)`);
2. Non-circular Sakurai–KSRF1 symmetry energy (`16 f_π^2 J_pot = ρ_B`, `9 C_ρ^2 = C_V^2`,
   relativistic enhancement `J_kin_free < J_kin_star`) and positive droplet skin (`dr_msc < dr_bulk`). -/
theorem n47_brueckner_src_and_eos_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    -- Part 1
    (xi_s xi_v Z_S_src Z_V_src Z_PF Z_V_tot : R)
    (hxis : 0 < xi_s) (hxi_lt : xi_s < xi_v)
    (hZS : (1 + xi_s) ^ 2 * Z_S_src = 1 + 2 * xi_s)
    (hZV : (1 + xi_v) ^ 2 * Z_V_src = 1 + 2 * xi_v)
    (hPF : 4 * Z_PF = 3)
    (hZtot : Z_V_tot = Z_PF * Z_V_src)
    -- Part 2
    (k_F M_N M_star E_F_free E_F_star J_kin_free J_kin_star J_pot J_tot : R)
    (g_rho m_rho f_pi rho_B C_V_sq C_rho_sq : R)
    (hkF : 0 < k_F) (hMs : 0 < M_star) (hMlt : M_star < M_N)
    (hEFf : 0 < E_F_free) (hEFs : 0 < E_F_star)
    (hdisp_f : E_F_free ^ 2 = k_F ^ 2 + M_N ^ 2)
    (hdisp_s : E_F_star ^ 2 = k_F ^ 2 + M_star ^ 2)
    (hJf : 6 * E_F_free * J_kin_free = k_F ^ 2)
    (hJs : 6 * E_F_star * J_kin_star = k_F ^ 2)
    (hgrho : g_rho ≠ 0) (hfpi : 0 < f_pi) (hrho : 0 < rho_B)
    (hksrf : m_rho ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2)
    (hJpot : 8 * m_rho ^ 2 * J_pot = g_rho ^ 2 * rho_B)
    (hJtot : J_tot = J_kin_star + J_pot)
    (hCV : 2 * C_V_sq * f_pi ^ 2 = 9 * M_N ^ 2)
    (hCrho : 2 * C_rho_sq * f_pi ^ 2 = M_N ^ 2)
    -- Part 2b (droplet skin)
    (x_sv f_skin s_fac r_m iso dr_bulk dr_coul dr_msc : R)
    (hx : 0 < x_sv) (hs : 0 < s_fac) (hrm : 0 < r_m) (hiso : 0 < iso) (hC_pos : 0 < dr_coul)
    (hf : (1 + x_sv) * f_skin = x_sv)
    (hb : 3 * dr_bulk = 2 * s_fac * r_m * f_skin * iso)
    (hm : dr_msc = dr_bulk - dr_coul) :
    (0 < Z_V_src ∧ Z_V_src < Z_S_src ∧ Z_S_src < 1 ∧ 4 * Z_V_tot = 3 * Z_V_src) ∧
    (16 * f_pi ^ 2 * J_pot = rho_B ∧ 9 * C_rho_sq = C_V_sq ∧ J_kin_free < J_kin_star) ∧
    (0 < dr_bulk ∧ dr_msc < dr_bulk) := by
  have h1 := bethe_goldstone_exp_src_bounds_and_monotonicity xi_s xi_v Z_S_src Z_V_src hxis hxi_lt hZS hZV
  have h2 := pauli_fock_src_multiplicative_factorization Z_PF Z_V_src Z_V_tot hPF h1.2.2.2.1 h1.2.2.2.2.1 hZtot
  have h3 := relativistic_symmetry_energy_and_ksrf1_grho_cancellation
    k_F M_N M_star E_F_free E_F_star J_kin_free J_kin_star J_pot J_tot
    g_rho m_rho f_pi rho_B C_V_sq C_rho_sq
    hkF hMs hMlt hEFf hEFs hdisp_f hdisp_s hJf hJs hgrho hfpi hrho hksrf hJpot hJtot hCV hCrho
  have h4 := droplet_neutron_skin_bounds_and_coulomb_ordering
    x_sv f_skin s_fac r_m iso dr_bulk dr_coul dr_msc hx hs hrm hiso hC_pos hf hb hm
  exact ⟨⟨h1.2.2.2.1, h1.2.2.2.2.2, h1.2.2.1, h2.1⟩, ⟨h3.1, h3.2.1, h3.2.2.2.2.2⟩, ⟨h4.2.2.1, h4.2.2.2⟩⟩

end QOU.Nuclear.N47BruecknerSRCAndNuclearEOSBridge
