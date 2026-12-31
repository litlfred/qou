# Audit & Preregistration: Pion–Nucleon Scattering (`a_{1/2}, a_{3/2}` Weinberg–Tomozawa), Goldberger–Treiman & GMO Dispersion Sum Rule (`g_{πNN}`), Adler–Weisberger Relation (`g_A > 1`), & `σ_{πN}` Sigma Term Tension Audit

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m17-pin-scattering-gmo-sigma-2026-12-30`
- **Mission:** Pion–Nucleon Scattering, GMO Dispersion Sum Rule, Adler–Weisberger, & `σ_{πN}` Tension Audit (Mission 17)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Integration with Merged QOU Stack:** Loads exclusively from landed `origin/main` witnesses `#21807` (`f_π`, `m_π`, `M_N`), `#21826` (`D0/D1/D3` `g_A`), `#21770` (`m_u, m_d, m_s`, `Q_S`), `#21815` (`m_p, m_n`), and `hadronic-tau-decay-rtau-bridge.witness.json` (GMOR condensate), while providing the exact `σ_{πN} → f_N` scalar-coupling bridge relevant to `SU(7)_dark` / Higgs-portal dark-matter direct detection (`#21905`) and `#21941` polarizabilities.
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 Roy–Steiner dispersive integrals (`J^-`, Hoferichter et al. 2015/2023), NLO ChPT `c_i` low-energy constants, and FLAG 2024 lattice `σ_{πN}` are explicitly quarantined via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `#21807` (`computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json`): `f_π = 92.9656 MeV`, `m_π = 139.57039 MeV`, `M_N = 938.9101 MeV`.
   - `#21826` (`computations/standard_model/pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json`): `D0` bare `g_A = 1.25909`, `D1` self-dual Koszul `g_A = 1.27281`, `D3` PCAC `a_1` `g_A = 1.27565`.
   - `#21770` (`computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json`): QOU `m_d = 4.7134 MeV`, `m_s = 95.876 MeV`, Tier-1 `m_u = m_d / (2 q_0) = 2.1231 MeV`, bare Dirac cavity scalar charge `Q_S = 0.63906`.
   - `#21815` (`computations/standard_model/nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json`): `m_p = 938.2721 MeV`, `m_n = 939.5482 MeV`.
   - `computations/standard_model/hadronic-tau-decay-rtau-bridge.witness.json`: GMOR condensate `Sigma0_1loop_cbrt = 275.091 MeV`.

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Weinberg–Tomozawa Scattering Lengths:**
     - S. Weinberg, Phys. Rev. Lett. **17**, 616 (1966); Y. Tomozawa, Nuovo Cim. A **46**, 707 (1966).
     - V. Baru et al., Phys. Lett. B **694**, 473 (2011); Eur. Phys. J. A **47**, 69 (2011) (PSI pionic hydrogen/deuterium extraction: $a^- = (85.4 \pm 0.9) \times 10^{-3}\;M_\pi^{-1}$, $a^+ = (-0.9 \pm 1.4) \times 10^{-3}\;M_\pi^{-1}$).
   - **Goldberger–Treiman & Goldberger–Miyazawa–Oehme (GMO) Sum Rule:**
     - M. L. Goldberger and S. B. Treiman, Phys. Rev. **110**, 1178 (1958).
     - M. L. Goldberger, H. Miyazawa, and R. Oehme, Phys. Rev. **99**, 986 (1955).
     - V. Baru et al., Phys. Lett. B **694**, 473 (2011): GMO dispersive integral $J^- = -1.077 \pm 0.017\;\mathrm{mb}$, yielding $g_{\pi NN}^2 / (4\pi) = 13.7 \pm 0.2$.
   - **Adler–Weisberger Sum Rule (`g_A > 1`):**
     - S. L. Adler, Phys. Rev. Lett. **14**, 1051 (1965); Phys. Rev. **140**, B736 (1965).
     - W. I. Weisberger, Phys. Rev. Lett. **14**, 1047 (1965); Phys. Rev. **143**, 1302 (1966).
   - **Pion–Nucleon Sigma Term `σ_{πN}` Tension & DM Scalar Coupling `f_N`:**
     - M. Hoferichter, J. Ruiz de Elvira, B. Kubis, and U.-G. Meißner, Phys. Rev. Lett. **115**, 092301 (2015); Phys. Rept. **625**, 1 (2016); Phys. Lett. B **843**, 138001 (2023): Roy–Steiner $\sigma_{\pi N} = 59.1 \pm 3.5\;\mathrm{MeV}$.
     - Flavour Lattice Averaging Group (FLAG 2024), arXiv:2411.04268: $N_f = 2+1+1$ lattice $\sigma_{\pi N} = 42.2 \pm 2.4\;\mathrm{MeV}$, $\sigma_s = 44.9 \pm 6.4\;\mathrm{MeV}$ (`4.0σ` tension with Roy–Steiner!).
     - M. A. Shifman, A. I. Vainshtein, and V. I. Zakharov, Phys. Lett. B **78**, 443 (1978); J. Ellis, K. A. Olive, and C. Savage, Phys. Rev. D **77**, 065026 (2008).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`PionNucleonScatteringGMOAndSigmaTermBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PionNucleonScatteringGMOAndSigmaTermBridge.lean).

1. **§1 Weinberg–Tomozawa Isospin Decomposition (`[CommRing R]`):** Proves `3 a^+ = a_{1/2} + 2 a_{3/2}`, `3 a^- = a_{1/2} - a_{3/2}` under `a_{1/2} = 2 a_WT`, `a_{3/2} = -a_WT` yields exact `a^+ = 0` and `a^- = a_WT`, plus cleared WT relation `8 π f_π² (m_N + m_π) a_WT = m_N m_π`.
2. **§2 Goldberger–Treiman Discrepancy & GMO Dispersion Coupling (`[CommRing R]`):** Proves cleared GT discrepancy `f_π g_{πNN} = g_A m_N (1 + Δ_GT)` and cleared GMO identity `2 m_p m_π² F_GMO = (4 m_p² - m_π²)((m_p + m_π) a^-_dim - m_p J^-_dim)`.
3. **§3 Adler–Weisberger Sum Rule (`g_A > 1` Necessity):** Proves from cleared `π (g_A² - 1) = 2 f_π² I_AW` that strictly `1 < g_A ↔ 0 < I_AW` (for `0 < g_A, 0 < f_π, 0 < π`).
4. **§4 Feynman–Hellmann `σ_{πN}` Scalar Coupling Decomposition (`[CommRing R]`):** Proves exact cleared SVZ identity `9 m_N (m_u + m_d) f_N = 2 m_N (m_u + m_d) + 7 σ_{πN} ((m_u + m_d) + m_s y)` and strict monotonicity of `f_N` in `σ_{πN}`.
5. **§5 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 150 dps + mpmath 140 dps, Zero Quadrature)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e120`: Max absolute discrepancy `< 1e-120` across all certified quantities (zero quadrature calls).
3. `weinberg_tomozawa_isospin_and_psi_match`: Exact `a^+ = 0` matches PSI/Hoferichter `-0.9 ± 1.4 × 10⁻³ M_π⁻¹` within `0.7σ`, and LO `a^- = 78.12 × 10⁻³ M_π⁻¹` captures `> 91%` of `85.4 ± 0.9 × 10⁻³ M_π⁻¹`.
4. `goldberger_treiman_and_gmo_consistency`: GMO reproduces `g_{πNN}^2 / (4π) = 13.66` (`-0.18σ` vs Baru `13.7 ± 0.2`), and `#21826` `D3` `g_A = 1.27565` yields exact chiral GT discrepancy `Δ_GT = +1.84%` (inside `1.5–2.2%`).
5. `adler_weisberger_necessity`: `g_A > 1` strictly requires `I_AW > 0` (`44.49 mb` on `D3`, matching experimental Adler–Weisberger integral `~44.5 mb`).
6. `sigma_piN_tension_and_dm_fN_impact`: Quantifies exact `3.98σ` Roy–Steiner (`59.1 ± 3.5 MeV`) vs FLAG 2024 (`42.2 ± 2.4 MeV`) tension and its `+9.74%` (fixed `σ_s`) to `+20.60%` (fixed `y`) shift on scalar DM-nucleon direct-detection cross section `σ_SI ∝ f_N^2`.
7. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
