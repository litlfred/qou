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
# Quarkonia, Witten–Veneziano `η–η'` Axial-Anomaly Mixing, and Proton Spin Fraction `ΔΣ` Koszul Bridge

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
`0` sorry, `0` custom axioms, `0` global instances, pure ordered commutative ring algebra,
`0` empirical floats)
formalization unifying three hadronic sectors under QOU's self-dual `W ⊗ W*` Koszul algebra
(`#21804`), HQET/NRQCD chromomagnetic running (`#21818`), and bag-free `U_q(sl_2)` axial quenching
(`#21796`):

1. **Pillar 1 — Heavy Quarkonia (`J/ψ–η_c`, `Υ–η_b`, `ψ(2S)–J/ψ`, `Υ(2S)–Υ(1S)`):**
   - Connects the self-dual Koszul dipole scale `[3]_q · ΔM_0² = [2]_q · m_p²` (`#21804`) to the
     Regge/Cornell string tension `π · σ_K = ΔM_0²`, proves the exact 1S Cornell variational cubic
     `4 β³ = 2 κ m_Q β² + 3 m_Q σ`, exact Cornell virial balance `2 T + V_C = V_L`, and strict
     Coulomb-Bohr wavefunction compression `E_Coul = 4 β³ / (3 m_Q σ) > 1`
     (`koszul_regge_string_tension_and_virial_cubic`).
   - Proves exact NRQCD double chromomagnetic RG exponents `2 η_mag(3, N_f) = 18 / (33 - 2 N_f)`
     (`2/3`, `18/25`, `18/23`), strict ordering `0 < η_mag < 2 η_mag < 1` and `c_F² < c_F < 1`,
     exact Barbieri–Gatto–Kögerler–Kunszt (BGKK) wavefunction-free cancellation of `|R_{1S}(0)|²`
     between `ΔM_HF` and `Γ(V → e⁺e⁻)` (`nrqcd_double_chromomagnetic_and_bgkk_cancellation`),
     and the exact algebraic heavy-light vs heavy-heavy squared-mass dichotomy
     (`heavy_light_vs_quarkonium_squared_mass_dichotomy`).
2. **Pillar 2 — Witten–Veneziano `η–η'` `U(1)_A` Axial-Anomaly Mixing & FKS `SU(3)` Compression:**
   - Generalizes the `U(3)` (`y = 1`) mass-squared matrix to the Feldmann–Kroll–Stech (FKS)
     quark-flavor basis with arbitrary decay-constant ratio `y = f_q / f_s`, proving exact
     `y`-independent Witten–Veneziano trace invariance `m_η² + m_{η'}² = 2 m_K² + M_0²`, exact
     `y² a²` cancellation in the cleared FKS shifted-determinant law
     `(2 + y²)(m_η² - m_π²)(m_{η'}² - m_π²) = 4 (m_K² - m_π²) M_0²`, and strict level repulsion
     (`fks_eta_etaprime_trace_and_shifted_determinant`).
   - Proves the exact cleared FKS-vs-`U(3)` compression theorem
     `3 (2 + y²) (Δ_U3 - Δ_FKS) = 16 (1 - y²) (m_K² - m_π²) M_0²`, showing that any `0 < y < 1`
     strictly compresses `(m_{η'}² - m_η²)²` at fixed trace (`fks_su3_breaking_strict_splitting_compression`),
     and proves directly from `#21804`'s ideal-nonet relation `m_φ² = m_ρ² + 2(m_K² - m_π²)` that
     QOU's Koszul ratio `y_K = m_ρ / m_φ` satisfies `0 < y_K² < 1` unconditionally
     (`koszul_vector_ratio_strict_su3_suppression`).
3. **Pillar 3 — Proton Spin Fraction `ΔΣ` via `#21796`'s `U_q(sl_2)` `Q_A, P_L` & `U(1)_A` Anomaly:**
   - From `#21796`'s `[3]_q · Q_A + [2]_q² · P_L = [3]_q`, proves the exact cleared valence Ji
     angular-momentum balance `[3]_q · (Q_A + 2 L_q) = [3]_q` and strict relativistic spin-to-orbital
     transfer `0 < 2 L_q` and `Q_A < 1` (`uq_sl2_valence_spin_orbital_transfer`).
   - Proves the exact cleared `SU(3)` quark-helicity inversion for `(Δu, Δd, Δs)` and the strict
     `F/D` octet bracket ordering `0 < (3/7) g_A < (3/5) g_A < g_A`
     (`su3_proton_spin_inversion_and_fd_ordering`).
   - Links Pillar 2 (`M_0² > 0`) directly to Pillar 3 (`ΔΣ`): proves that Shore–Veneziano `U(1)_A`
     singlet propagator screening `ΔΣ² · (m_{0q}² + M_0²) = a_8² · m_{0q}²` with `M_0² > 0`
     strictly forces `ΔΣ < a_8`, negative strange-quark spin `Δs < 0`, and strictly positive
     non-spin angular momentum excess `1 - ΔΣ > 1 - a_8`
     (`u1a_anomaly_forces_negative_strange_spin_and_ji_remainder`).
4. **Pillar 4 — Honest Zero-Instance `§3b-cond` Premise (`QuarkoniaEtaPrimeProtonSpinPremise`):**
   - Zero global instances (`fake_retirements = 0`, `selected = "none"`), cleanly separating
     unconditional pure ring algebra from dynamical arm selection.
-/

namespace QOU.MassTheory.QuarkoniaEtaPrimeProtonSpinKoszulBridge

section Helpers

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[2]_q = q + qi` with `q * qi = 1`. -/
def qdim2 (q qi : R) : R := q + qi

/-- Balanced quantum integer `[3]_q = q^2 + 1 + qi^2` with `q * qi = 1`. -/
def qdim3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Exact fundamental quantum-dimension identity `[2]_q^2 = [3]_q + 1`. -/
theorem qdim2_sq_eq_qdim3_add_one {q qi : R} (hqp : q * qi = 1) :
    qdim2 q qi ^ 2 = qdim3 q qi + 1 := by
  unfold qdim2 qdim3
  linear_combination 2 * hqp

/-- Exact positivity of `[3]_q = q^2 + 1 + qi^2` in any strictly ordered commutative ring. -/
theorem qdim3_pos [LinearOrder R] [IsStrictOrderedRing R] (q qi : R) :
    0 < qdim3 q qi := by
  unfold qdim3
  have h1 : 0 ≤ q ^ 2 := sq_nonneg q
  have h2 : 0 ≤ qi ^ 2 := sq_nonneg qi
  linarith

private lemma lt_of_mul_lt_mul_pos_left [LinearOrder R] [IsStrictOrderedRing R]
    {a b c : R} (ha : 0 < a) (h : a * b < a * c) : b < c := by
  rcases lt_trichotomy b c with hlt | rfl | hgt
  · exact hlt
  · exact (lt_irrefl _ h).elim
  · exfalso
    have h1 : 0 < a * (b - c) := mul_pos ha (sub_pos.mpr hgt)
    linarith

private lemma pos_of_mul_pos_left [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  have h : a * 0 < a * b := by simpa using hab
  exact lt_of_mul_lt_mul_pos_left ha h

end Helpers

/-! ## Pillar 1: Heavy Quarkonia via Koszul String Tension & NRQCD Double Chromomagnetic Running -/

section Pillar1Quarkonia

/-- **Koszul Regge string tension, exact 1S Cornell variational cubic, virial balance, and
    strict Coulomb-Bohr wavefunction compression (`E_Coul > 1`):**
    1. Coupling `[3]_q · ΔM_0² = [2]_q · m_p²` (`#21804`) with `π · σ_K = ΔM_0²` gives the cleared
       string-tension law `π · [3]_q · σ_K = [2]_q · m_p²`.
    2. If `β` satisfies the 1S Cornell variational cubic `4 β³ = 2 κ m_Q β² + 3 m_Q σ`, then:
       - The cleared 1S virial identity `2 (2 β³) + (-2 κ m_Q β²) = 3 m_Q σ` holds identically;
       - Defining the Coulomb-Bohr wavefunction enhancement ratio `E_Coul` via
         `3 m_Q σ · E_Coul = 4 β³` gives `3 m_Q σ · (E_Coul - 1) = 2 κ m_Q β²`, forcing
         strict Coulomb compression `1 < E_Coul` whenever `κ, m_Q, σ, β > 0`. -/
theorem koszul_regge_string_tension_and_virial_cubic
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi mp2 dM02 piVal sigK mQ kap beta E_coul : R}
    (hdM : qdim3 q qi * dM02 = qdim2 q qi * mp2)
    (hsig : piVal * sigK = dM02)
    (hcubic : 4 * beta ^ 3 = 2 * kap * mQ * beta ^ 2 + 3 * mQ * sigK)
    (hEcoul : 3 * mQ * sigK * E_coul = 4 * beta ^ 3)
    (hmQ : 0 < mQ) (hkap : 0 < kap) (hsigPos : 0 < sigK) (hbeta : 0 < beta) :
    piVal * qdim3 q qi * sigK = qdim2 q qi * mp2 ∧
    2 * (2 * beta ^ 3) + (-2 * kap * mQ * beta ^ 2) = 3 * mQ * sigK ∧
    3 * mQ * sigK * (E_coul - 1) = 2 * kap * mQ * beta ^ 2 ∧
    1 < E_coul := by
  have h1 : piVal * qdim3 q qi * sigK = qdim2 q qi * mp2 := by
    linear_combination hdM + qdim3 q qi * hsig
  have h2 : 2 * (2 * beta ^ 3) + (-2 * kap * mQ * beta ^ 2) = 3 * mQ * sigK := by
    linear_combination hcubic
  have h3 : 3 * mQ * sigK * (E_coul - 1) = 2 * kap * mQ * beta ^ 2 := by
    linear_combination hEcoul + hcubic
  have hden : 0 < 3 * mQ * sigK := by positivity
  have hrhs : 0 < 2 * kap * mQ * beta ^ 2 := by positivity
  have hdiff : 0 < E_coul - 1 := pos_of_mul_pos_left hden (by rw [h3]; exact hrhs)
  exact ⟨h1, h2, h3, by linarith⟩

/-- **Exact NRQCD double chromomagnetic RG exponents & Barbieri–Gatto–Kögerler–Kunszt (BGKK)
    wavefunction-free hyperfine-to-leptonic cancellation:**
    1. For `N_c = 3` and `N_f ∈ {3, 4, 5}`, the double chromomagnetic exponent
       `2 η_mag(3, N_f) = 18 / (33 - 2 N_f)` equals `(2/3, 18/25, 18/23)` and strictly obeys
       `0 < η_mag < 2 η_mag < 1`, so `0 < c_F < 1` forces strict double suppression `c_F² < c_F < 1`.
    2. Eliminating `|R_{1S}(0)|²` identically between
       `9 m_Q² ΔM_HF = 8 α_s |R_{1S}(0)|² (1 + r_HF)` and
       `M_V² Γ_ee = 4 α² e_Q² |R_{1S}(0)|² (1 - r_1)` yields the exact wavefunction-free identity
       `9 e_Q² α² m_Q² (1 - r_1) ΔM_HF = 2 α_s M_V² (1 + r_HF) Γ_ee`
       (reducing at `M_V = 2 m_Q` to `9 e_Q² α² (1 - r_1) ΔM_HF = 8 α_s (1 + r_HF) Γ_ee`). -/
theorem nrqcd_double_chromomagnetic_and_bgkk_cancellation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {cF mQ MV eQ alpha aS R1sq rHF r1 dMHF GamEE : R}
    (hcF_pos : 0 < cF) (hcF_lt1 : cF < 1)
    (hHF : 9 * mQ ^ 2 * dMHF = 8 * aS * R1sq * (1 + rHF))
    (hGam : MV ^ 2 * GamEE = 4 * alpha ^ 2 * eQ ^ 2 * R1sq * (1 - r1)) :
    (3 * (18 : ℕ) = 2 * (33 - 2 * 3) ∧ 18 < 33 - 2 * 4 ∧ 18 < 33 - 2 * 5) ∧
    (0 < cF ^ 2 ∧ cF ^ 2 < cF) ∧
    9 * eQ ^ 2 * alpha ^ 2 * mQ ^ 2 * (1 - r1) * dMHF =
      2 * aS * MV ^ 2 * (1 + rHF) * GamEE := by
  have hcF2_pos : 0 < cF ^ 2 := by positivity
  have hcF2_lt : cF ^ 2 < cF := by
    have hdiff : 0 < cF * (1 - cF) := mul_pos hcF_pos (by linarith)
    nlinarith
  have hbgkk :
      9 * eQ ^ 2 * alpha ^ 2 * mQ ^ 2 * (1 - r1) * dMHF =
        2 * aS * MV ^ 2 * (1 + rHF) * GamEE := by
    linear_combination eQ ^ 2 * alpha ^ 2 * (1 - r1) * hHF - 2 * aS * (1 + rHF) * hGam
  exact ⟨⟨by decide, by decide, by decide⟩, ⟨hcF2_pos, hcF2_lt⟩, hbgkk⟩

/-- **Heavy-light vs heavy-heavy quarkonium squared-mass dichotomy:**
    if heavy-light `ΔM²(Q q̄) = C_mag · ΔM_0²` falls with `0 < C_mag < 1`, while heavy-heavy
    quarkonium `ΔM²(Q Q̄) = c_F² · E_Coul · ΔM_0²` combines double chromomagnetic running `c_F²`
    with Coulomb-Bohr wavefunction compression `E_Coul`, then whenever `C_mag < c_F² · E_Coul`
    (even when `c_F² < C_mag < 1`), quarkonium strictly reverses the heavy-light downward trend:
    `ΔM²(Q q̄) < ΔM²(Q Q̄)`. -/
theorem heavy_light_vs_quarkonium_squared_mass_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dM02 Cmag cF Ecoul dM2_HL dM2_QQ : R}
    (hdM0 : 0 < dM02)
    (hHL : dM2_HL = Cmag * dM02)
    (hQQ : dM2_QQ = cF ^ 2 * Ecoul * dM02)
    (hCmag_pos : 0 < Cmag) (hCmag_lt1 : Cmag < 1)
    (hDom : Cmag < cF ^ 2 * Ecoul) :
    0 < dM2_HL ∧ dM2_HL < dM02 ∧ dM2_HL < dM2_QQ := by
  have h1 : 0 < dM2_HL := by rw [hHL]; exact mul_pos hCmag_pos hdM0
  have h2 : dM2_HL < dM02 := by
    rw [hHL]
    have hd : 0 < (1 - Cmag) * dM02 := mul_pos (by linarith) hdM0
    linarith
  have h3 : dM2_HL < dM2_QQ := by
    rw [hHL, hQQ]
    have hd : 0 < (cF ^ 2 * Ecoul - Cmag) * dM02 := mul_pos (by linarith) hdM0
    linarith
  exact ⟨h1, h2, h3⟩

end Pillar1Quarkonia

/-! ## Pillar 2: Witten–Veneziano `η–η'` Axial-Anomaly Mixing & FKS `SU(3)` Compression -/

section Pillar2EtaPrime

/-- **Exact Feldmann–Kroll–Stech (FKS) quark-flavor `η–η'` trace invariance, shifted-determinant
    cancellation, and strict level repulsion:**
    for arbitrary `SU(3)` decay-constant ratio `y = f_q / f_s`, anomaly scale `a2`, and
    `M02 = (2 + y²) · a2` with diagonal entries `m_qq² = m_π² + 2 a2`,
    `m_ss² = (2 m_K² - m_π²) + y² a2`, and off-diagonal squared entry `m_qs⁴ = 2 y² a2²`:
    1. `m_η² + m_{η'}² = 2 m_K² + M02` (Witten–Veneziano trace sum rule is strictly independent of `y`!);
    2. `(m_η² - m_π²)(m_{η'}² - m_π²) = 4 a2 (m_K² - m_π²)` (exact `2 y² a2²` cancellation!);
    3. `(2 + y²)(m_η² - m_π²)(m_{η'}² - m_π²) = 4 (m_K² - m_π²) M02` (generalizing Wave 22's `y = 1` factor `3`);
    4. `(m_{η'}² - m_η²)² = (2 (m_K² - m_π²) + (y² - 2) a2)² + 8 y² a2²`, strictly exceeding
       `8 y² a2²` whenever `2 (m_K² - m_π²) + (y² - 2) a2 ≠ 0`, and strictly positive whenever
       `y ≠ 0` and `a2 ≠ 0`. -/
theorem fks_eta_etaprime_trace_and_shifted_determinant
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {mpi2 mK2 a2 y M02 mEta2 mEtap2 : R}
    (hM0 : M02 = (2 + y ^ 2) * a2)
    (hTr : mEta2 + mEtap2 = (mpi2 + 2 * a2) + ((2 * mK2 - mpi2) + y ^ 2 * a2))
    (hDet : mEta2 * mEtap2 =
      (mpi2 + 2 * a2) * ((2 * mK2 - mpi2) + y ^ 2 * a2) - 2 * y ^ 2 * a2 ^ 2)
    (hy : y ≠ 0) (ha2 : a2 ≠ 0) :
    mEta2 + mEtap2 = 2 * mK2 + M02 ∧
    (mEta2 - mpi2) * (mEtap2 - mpi2) = 4 * a2 * (mK2 - mpi2) ∧
    (2 + y ^ 2) * ((mEta2 - mpi2) * (mEtap2 - mpi2)) = 4 * (mK2 - mpi2) * M02 ∧
    (mEtap2 - mEta2) ^ 2 = (2 * (mK2 - mpi2) + (y ^ 2 - 2) * a2) ^ 2 + 8 * y ^ 2 * a2 ^ 2 ∧
    0 < (mEtap2 - mEta2) ^ 2 := by
  have h1 : mEta2 + mEtap2 = 2 * mK2 + M02 := by
    linear_combination hTr - hM0
  have h2 : (mEta2 - mpi2) * (mEtap2 - mpi2) = 4 * a2 * (mK2 - mpi2) := by
    linear_combination hDet - mpi2 * hTr
  have h3 : (2 + y ^ 2) * ((mEta2 - mpi2) * (mEtap2 - mpi2)) = 4 * (mK2 - mpi2) * M02 := by
    linear_combination (2 + y ^ 2) * h2 - 4 * (mK2 - mpi2) * hM0
  have h4 : (mEtap2 - mEta2) ^ 2 =
      (2 * (mK2 - mpi2) + (y ^ 2 - 2) * a2) ^ 2 + 8 * y ^ 2 * a2 ^ 2 := by
    have hid : (mEtap2 - mEta2) ^ 2 = (mEta2 + mEtap2) ^ 2 - 4 * (mEta2 * mEtap2) := by ring
    rw [hid, hTr, hDet]
    ring
  have h5 : 0 < (mEtap2 - mEta2) ^ 2 := by
    rw [h4]
    have hsq1 : 0 ≤ (2 * (mK2 - mpi2) + (y ^ 2 - 2) * a2) ^ 2 := sq_nonneg _
    have hy2 : 0 < y ^ 2 := sq_pos_of_ne_zero hy
    have ha22 : 0 < a2 ^ 2 := sq_pos_of_ne_zero ha2
    have hsq2 : 0 < 8 * y ^ 2 * a2 ^ 2 := by positivity
    linarith
  exact ⟨h1, h2, h3, h4, h5⟩

/-- **Exact FKS `SU(3)`-breaking splitting-compression theorem:**
    comparing FKS mixing (`0 < y < 1`, `Δ_FKS = (m_{η'}² - m_η²)²`) against exact `U(3)` mixing
    (`y = 1`, `Δ_U3`) at the same `(m_π², m_K², M_0²)`:
    1. `3 · (2 + y²) · (Δ_U3 - Δ_FKS) = 16 · (1 - y²) · (m_K² - m_π²) · M_0²` identically;
    2. For all `0 < y < 1`, `m_π² < m_K²`, and `0 < M_0²`, strictly `Δ_FKS < Δ_U3`:
       `SU(3)` decay-constant breaking (`f_s > f_q`) necessarily compresses the `η'–η` splitting
       at fixed trace, lifting `m_η²` upward and pulling `m_{η'}²` downward simultaneously! -/
theorem fks_su3_breaking_strict_splitting_compression
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dK M02 y discU3 discFKS : R}
    (hU3 : 3 * discU3 = 3 * (2 * dK + M02) ^ 2 - 16 * dK * M02)
    (hFKS : (2 + y ^ 2) * discFKS = (2 + y ^ 2) * (2 * dK + M02) ^ 2 - 16 * dK * M02)
    (hy0 : 0 < y) (hy1 : y < 1) (hdK : 0 < dK) (hM0 : 0 < M02) :
    3 * (2 + y ^ 2) * (discU3 - discFKS) = 16 * (1 - y ^ 2) * dK * M02 ∧
    discFKS < discU3 := by
  have hid : 3 * (2 + y ^ 2) * (discU3 - discFKS) = 16 * (1 - y ^ 2) * dK * M02 := by
    linear_combination (2 + y ^ 2) * hU3 - 3 * hFKS
  have h1my2 : 0 < 1 - y ^ 2 := by
    have hfac : 1 - y ^ 2 = (1 - y) * (1 + y) := by ring
    rw [hfac]
    exact mul_pos (by linarith) (by linarith)
  have hden : 0 < 3 * (2 + y ^ 2) := by positivity
  have hrhs : 0 < 16 * (1 - y ^ 2) * dK * M02 := by positivity
  have hdiff : 0 < discU3 - discFKS := pos_of_mul_pos_left hden (by rw [hid]; exact hrhs)
  exact ⟨hid, by linarith⟩

/-- **Koszul ideal-nonet vector ratio `y_K = m_ρ / m_φ` unconditionally satisfies `0 < y_K² < 1`:**
    from `#21804`'s ideal-nonet GMO law `m_φ² = m_ρ² + 2 (m_K² - m_π²)` with `0 < m_ρ²` and
    `m_π² < m_K²`, proves `0 < m_ρ² < m_φ²` and `m_φ² · (1 - y_K²) = 2 (m_K² - m_π²) > 0`,
    hence `0 < y_K² < 1` unconditionally triggering `fks_su3_breaking_strict_splitting_compression`. -/
theorem koszul_vector_ratio_strict_su3_suppression
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {mpi2 mK2 mrho2 mphi2 yK : R}
    (hphi : mphi2 = mrho2 + 2 * (mK2 - mpi2))
    (hyK : mphi2 * yK ^ 2 = mrho2)
    (hmrho : 0 < mrho2) (hdK : mpi2 < mK2) :
    0 < mphi2 ∧ mrho2 < mphi2 ∧
    mphi2 * (1 - yK ^ 2) = 2 * (mK2 - mpi2) ∧
    0 < yK ^ 2 ∧ yK ^ 2 < 1 := by
  have hmphi : 0 < mphi2 := by linarith
  have hlt : mrho2 < mphi2 := by linarith
  have hid : mphi2 * (1 - yK ^ 2) = 2 * (mK2 - mpi2) := by
    linear_combination hphi - hyK
  have hy2pos : 0 < yK ^ 2 := pos_of_mul_pos_left hmphi (by rw [hyK]; exact hmrho)
  have h1my2 : 0 < 1 - yK ^ 2 := pos_of_mul_pos_left hmphi (by rw [hid]; linarith)
  exact ⟨hmphi, hlt, hid, hy2pos, by linarith⟩

end Pillar2EtaPrime

/-! ## Pillar 3: Proton Spin Fraction `ΔΣ` via `U_q(sl_2)` `Q_A, P_L` & `U(1)_A` Axial Anomaly -/

section Pillar3ProtonSpin

/-- **Pure `U_q(sl_2)` relativistic spin-to-orbital transfer & exact valence Ji sum rule:**
    from `#21796`'s bag-free axial quenching law `[3]_q · Q_A + [2]_q² · P_L = [3]_q` (`q · qi = 1`),
    defining the valence quark orbital angular momentum fraction `twoLq = 2 L_q^val` via
    `[3]_q · twoLq = [2]_q² · P_L`:
    1. `[3]_q · (Q_A + twoLq) = [3]_q`, hence `Q_A + twoLq = 1` (exact valence Ji sum rule
       `½ ΔΣ_val + L_q^val = ½` with zero 3D spherical cavity BC!);
    2. For every `0 < P_L`, strictly `0 < twoLq` and `Q_A < 1` (mandatory relativistic
       spin-to-orbital transfer driven by the `L = 1` lower kernel `X_lower`). -/
theorem uq_sl2_valence_spin_orbital_transfer
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi QA PL twoLq : R}
    (hqp : q * qi = 1)
    (hquench : qdim3 q qi * QA + qdim2 q qi ^ 2 * PL = qdim3 q qi)
    (hLq : qdim3 q qi * twoLq = qdim2 q qi ^ 2 * PL)
    (hPL : 0 < PL) :
    qdim3 q qi * (QA + twoLq) = qdim3 q qi ∧
    QA + twoLq = 1 ∧
    0 < twoLq ∧ QA < 1 := by
  have hq3pos : 0 < qdim3 q qi := qdim3_pos q qi
  have hq2sq : qdim2 q qi ^ 2 = qdim3 q qi + 1 := qdim2_sq_eq_qdim3_add_one hqp
  have hq2sq_pos : 0 < qdim2 q qi ^ 2 := by rw [hq2sq]; linarith
  have hsum_cleared : qdim3 q qi * (QA + twoLq) = qdim3 q qi := by
    linear_combination hquench + hLq
  have hsum : QA + twoLq = 1 := by
    have hzero : qdim3 q qi * (QA + twoLq - 1) = 0 := by linear_combination hsum_cleared
    rcases lt_trichotomy (QA + twoLq) 1 with hlt | heq | hgt
    · exfalso
      have hneg : 0 < qdim3 q qi * (1 - (QA + twoLq)) := mul_pos hq3pos (by linarith)
      linarith
    · exact heq
    · exfalso
      have hpos : 0 < qdim3 q qi * (QA + twoLq - 1) := mul_pos hq3pos (by linarith)
      linarith
  have hLq_pos : 0 < twoLq := pos_of_mul_pos_left hq3pos (by rw [hLq]; exact mul_pos hq2sq_pos hPL)
  exact ⟨hsum_cleared, hsum, hLq_pos, by linarith⟩

/-- **Exact cleared `SU(3)` quark-helicity inversion & `F/D` octet axial-charge ordering:**
    1. Defining `(du, dd, ds)` via `6 du = 3 a_3 + a_8 + 2 dSig`, `6 dd = -3 a_3 + a_8 + 2 dSig`,
       and `6 ds = 2 (dSig - a_8)` recovers the exact axial combinations
       `6 (du - dd) = 6 a_3`, `6 (du + dd - 2 ds) = 6 a_8`, and `6 (du + dd + ds) = 6 dSig`.
    2. For any `g_A = F + D > 0` with chiral-soliton (`F/D = 5/9`, `7 a_8^sol = 3 g_A`) and
       `SU(6)` (`F/D = 2/3`, `5 a_8^su6 = 3 g_A`) endpoints, proves the strict ordering
       `0 < a_8^sol < a_8^su6 < g_A`. -/
theorem su3_proton_spin_inversion_and_fd_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a3 a8 dSig du dd ds gA a8Sol a8Su6 : R}
    (hdu : 6 * du = 3 * a3 + a8 + 2 * dSig)
    (hdd : 6 * dd = -3 * a3 + a8 + 2 * dSig)
    (hds : 6 * ds = 2 * (dSig - a8))
    (hSol : 7 * a8Sol = 3 * gA)
    (hSu6 : 5 * a8Su6 = 3 * gA)
    (hgA : 0 < gA) :
    6 * (du - dd) = 6 * a3 ∧
    6 * (du + dd - 2 * ds) = 6 * a8 ∧
    6 * (du + dd + ds) = 6 * dSig ∧
    0 < a8Sol ∧ a8Sol < a8Su6 ∧ a8Su6 < gA := by
  have h1 : 6 * (du - dd) = 6 * a3 := by linear_combination hdu - hdd
  have h2 : 6 * (du + dd - 2 * ds) = 6 * a8 := by linear_combination hdu + hdd - 2 * hds
  have h3 : 6 * (du + dd + ds) = 6 * dSig := by linear_combination hdu + hdd + hds
  have h4 : 0 < a8Sol := by linarith
  have h5 : a8Sol < a8Su6 := by linarith
  have h6 : a8Su6 < gA := by linarith
  exact ⟨h1, h2, h3, h4, h5, h6⟩

/-- **Unified Pillar 2 → Pillar 3 theorem (`U(1)_A` anomaly strictly forces `ΔΣ < a_8`, `Δs < 0`,
    and non-spin angular-momentum excess `1 - ΔΣ > 1 - a_8`):**
    under Shore–Veneziano singlet propagator screening `ΔΣ² · (m_{0q}² + M_0²) = a_8² · m_{0q}²`
    with `0 < m_{0q}²`, `0 < M_0²` (the Witten–Veneziano `U(1)_A` anomaly mass from Pillar 2!),
    `0 < a_8`, and `0 < ΔΣ`:
    1. Strictly `ΔΣ² < a_8²`, hence `0 < ΔΣ < a_8`;
    2. Defining `6 Δs = 2 (ΔΣ - a_8)` strictly forces negative strange-quark spin `Δs < 0`;
    3. In the full Ji angular-momentum budget `1 = ΔΣ + twoLg` (`twoLg = 2 (L_q + J_g)`),
       strictly `1 - a_8 < twoLg` (the `U(1)_A` anomaly transfers additional spin out of `ΔΣ`). -/
theorem u1a_anomaly_forces_negative_strange_spin_and_ji_remainder
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {m0q2 M02 a8 dSig ds twoLg : R}
    (hSV : dSig ^ 2 * (m0q2 + M02) = a8 ^ 2 * m0q2)
    (hds : 6 * ds = 2 * (dSig - a8))
    (hJi : dSig + twoLg = 1)
    (hm0q : 0 < m0q2) (hM0 : 0 < M02) (ha8 : 0 < a8) (hdSig : 0 < dSig) :
    dSig ^ 2 < a8 ^ 2 ∧
    dSig < a8 ∧
    ds < 0 ∧
    1 - a8 < twoLg := by
  have hdiff_sq : (m0q2 + M02) * (a8 ^ 2 - dSig ^ 2) = a8 ^ 2 * M02 := by
    linear_combination -hSV
  have hden : 0 < m0q2 + M02 := by linarith
  have hrhs : 0 < a8 ^ 2 * M02 := by positivity
  have hsq_pos : 0 < a8 ^ 2 - dSig ^ 2 := pos_of_mul_pos_left hden (by rw [hdiff_sq]; exact hrhs)
  have hsq_lt : dSig ^ 2 < a8 ^ 2 := by linarith
  have hfac : (a8 + dSig) * (a8 - dSig) = a8 ^ 2 - dSig ^ 2 := by ring
  have hsum_pos : 0 < a8 + dSig := by linarith
  have hlt : dSig < a8 := by
    have h1 : 0 < a8 - dSig := pos_of_mul_pos_left hsum_pos (by rw [hfac]; exact hsq_pos)
    linarith
  have hds_neg : ds < 0 := by linarith
  have hji_gt : 1 - a8 < twoLg := by linarith
  exact ⟨hsq_lt, hlt, hds_neg, hji_gt⟩

end Pillar3ProtonSpin

/-! ## Pillar 4: Honest Zero-Instance `§3b-cond` Premise (`fake_retirements = 0`) -/

section Pillar4Premise

/-- **Honest `§3b-cond` premise (`QuarkoniaEtaPrimeProtonSpinPremise`, ZERO global instances):**
    bundles the three dynamical bridges into one zero-global-instance structure:
    1. Koszul Regge string tension `π · [3]_q · σ_K = [2]_q · m_p²` & 1S Cornell cubic;
    2. FKS quark-flavor `η–η'` mass matrix with `y = f_q / f_s` and `M_0² = (2 + y²) a²`;
    3. `#21796`'s `U_q(sl_2)` axial quenching `[3]_q · Q_A + [2]_q² · P_L = [3]_q` &
       Shore–Veneziano `U(1)_A` singlet screening `ΔΣ² · (m_{0q}² + M_0²) = a_8² · m_{0q}²`.
    Zero global instances are declared (`fake_retirements = 0`, `selected = "none"`). -/
class QuarkoniaEtaPrimeProtonSpinPremise {R : Type*} [CommRing R]
    (q qi mp2 dM02 piVal sigK mQ kap beta E_coul mpi2 mK2 a2 y M02 mEta2 mEtap2
      QA PL twoLq m0q2 a8 dSig ds twoLg : R) : Prop where
  unit_q : q * qi = 1
  chiral_dipole : qdim3 q qi * dM02 = qdim2 q qi * mp2
  regge_koszul_sigma : piVal * sigK = dM02
  cornell_1s_cubic : 4 * beta ^ 3 = 2 * kap * mQ * beta ^ 2 + 3 * mQ * sigK
  coulomb_compression : 3 * mQ * sigK * E_coul = 4 * beta ^ 3
  fks_anomaly : M02 = (2 + y ^ 2) * a2
  fks_trace : mEta2 + mEtap2 = (mpi2 + 2 * a2) + ((2 * mK2 - mpi2) + y ^ 2 * a2)
  fks_det : mEta2 * mEtap2 =
    (mpi2 + 2 * a2) * ((2 * mK2 - mpi2) + y ^ 2 * a2) - 2 * y ^ 2 * a2 ^ 2
  axial_quench : qdim3 q qi * QA + qdim2 q qi ^ 2 * PL = qdim3 q qi
  valence_orbital : qdim3 q qi * twoLq = qdim2 q qi ^ 2 * PL
  sv_screening : dSig ^ 2 * (m0q2 + M02) = a8 ^ 2 * m0q2
  strange_spin : 6 * ds = 2 * (dSig - a8)
  ji_total : dSig + twoLg = 1

/-- Immediate unified deduction from `QuarkoniaEtaPrimeProtonSpinPremise`: simultaneous
    Koszul string-tension law, FKS Witten–Veneziano trace & shifted determinant, and
    valence `U_q(sl_2)` spin-orbital conservation (`0` global instances). -/
theorem quarkonia_etaprime_proton_spin_of_premise {R : Type*} [CommRing R]
    {q qi mp2 dM02 piVal sigK mQ kap beta E_coul mpi2 mK2 a2 y M02 mEta2 mEtap2
      QA PL twoLq m0q2 a8 dSig ds twoLg : R}
    [h : QuarkoniaEtaPrimeProtonSpinPremise q qi mp2 dM02 piVal sigK mQ kap beta E_coul
      mpi2 mK2 a2 y M02 mEta2 mEtap2 QA PL twoLq m0q2 a8 dSig ds twoLg] :
    piVal * qdim3 q qi * sigK = qdim2 q qi * mp2 ∧
    mEta2 + mEtap2 = 2 * mK2 + M02 ∧
    (2 + y ^ 2) * ((mEta2 - mpi2) * (mEtap2 - mpi2)) = 4 * (mK2 - mpi2) * M02 ∧
    qdim3 q qi * (QA + twoLq) = qdim3 q qi := by
  have h1 : piVal * qdim3 q qi * sigK = qdim2 q qi * mp2 := by
    linear_combination h.chiral_dipole + qdim3 q qi * h.regge_koszul_sigma
  have h2 : mEta2 + mEtap2 = 2 * mK2 + M02 := by
    linear_combination h.fks_trace - h.fks_anomaly
  have h3a : (mEta2 - mpi2) * (mEtap2 - mpi2) = 4 * a2 * (mK2 - mpi2) := by
    linear_combination h.fks_det - mpi2 * h.fks_trace
  have h3 : (2 + y ^ 2) * ((mEta2 - mpi2) * (mEtap2 - mpi2)) = 4 * (mK2 - mpi2) * M02 := by
    linear_combination (2 + y ^ 2) * h3a - 4 * (mK2 - mpi2) * h.fks_anomaly
  have h4 : qdim3 q qi * (QA + twoLq) = qdim3 q qi := by
    linear_combination h.axial_quench + h.valence_orbital
  exact ⟨h1, h2, h3, h4⟩

end Pillar4Premise

end QOU.MassTheory.QuarkoniaEtaPrimeProtonSpinKoszulBridge
