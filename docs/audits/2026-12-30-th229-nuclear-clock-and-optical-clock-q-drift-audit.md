# Audit & Preregistration: `^{229}\mathrm{Th}` Nuclear Clock ($8.3557\;\mathrm{eV}$ VUV Isomer, JILA/PTB 2024) & Optical/Microwave Atomic-Clock $\delta q / q_0$ Reeb-Clock Sensitivity Ladder

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m12-th229-nuclear-clock-2026-12-30`
- **Mission:** Atomic/Nuclear Precision Mission 12 (`^{229}\mathrm{Th}` VUV Nuclear Clock & Optical/Microwave $\delta q / q_0$ Sensitivity Ladder)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 nuclear-structure strong sensitivity $K_{X_q}^{\mathrm{Th}}$, measured JILA/PTB isomer parameters ($E_{\mathrm{iso}}, \Delta\langle r^2\rangle, Q_0^m/Q_0^g$), and atomic-clock relativistic sensitivity factors $(K_\alpha, K_\mu)$ are explicitly quarantined from Tier-1 QOU elasticity algebra via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `#21857` (`computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json`): exact proton-pinned Form C fine-structure elasticity $\kappa_\alpha(q_0) = d\ln\alpha / d\ln q = -6.8333902887\dots$ and Form C $\alpha_{\mathrm{EM}}^{-1} = 137.0359991737\dots$.
   - `#21820` (`computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json`): zero-fit FCC nuclear radius scale $r_{0,\mathrm{fcc}}(q_0) = 1.1720601534\;\mathrm{fm}$ and Coulomb coefficient $a_C(q_0) = c_1 = 0.7371457254\;\mathrm{MeV}$.
   - `computations/nuclear/th229-optical-clock-coupled-drift.witness.json`: coupled QOU differential-$q$ elasticities $\kappa_\mu(q_0) = -20.99698540\dots$ and $\kappa_{X_q}(q_0) = +20.78707171\dots$ (`TypeB`), `+20.99698540` (`proton_denom`), `+21.27322672` (`bare_cell`), establishing opposite signs between $\kappa_\alpha < 0$ and $\kappa_{X_q} > 0$.
   - `computations/master-atlas-80dps.witness.json`: exact proton anchor $q_0 = 1.1099785827\dots$.

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **JILA & PTB 2024 `^{229}\mathrm{Th}` VUV Nuclear-Clock Spectroscopy:**
     - C. Zhang et al. (JILA / TU Wien / CU Boulder), *Frequency ratio of the $^{229}\mathrm{Th}$ nuclear isomeric transition and the $^{87}\mathrm{Sr}$ atomic clock*, Nature **633**, 63–70 (2024): $\nu_{\mathrm{iso}} = 2{,}020{,}407{,}384{,}335(2)\;\mathrm{kHz}$, $E_{\mathrm{iso}} = 8.355733554021(8)\;\mathrm{eV}$, $Q_0^m / Q_0^g = 1.01700(4)$.
     - J. Tiedau et al. (PTB / TU Wien), *Laser Excitation of the Th-229 Nucleus*, Phys. Rev. Lett. **132**, 182501 (2024).
     - J. Thielking et al., *Laser spectroscopic characterization of the nuclear-clock isomer $^{229m}\mathrm{Th}$*, Nature **556**, 321 (2018): $\Delta\langle r^2\rangle^{229m,229} = 0.0105(13)\;\mathrm{fm}^2$.
   - **Nuclear-Clock Sensitivity Theory (`K_α`, `K_{X_q}`):**
     - V. V. Flambaum, *Enhanced Effect of Temporal Variation of the Fine Structure Constant and the Strong Interaction in $^{229}\mathrm{Th}$*, Phys. Rev. Lett. **97**, 092502 (2006).
     - J. C. Berengut, V. A. Dzuba, V. V. Flambaum, and S. G. Porsev, Phys. Rev. Lett. **102**, 210801 (2009).
     - P. Fadeev, J. C. Berengut, and V. V. Flambaum, *Sensitivity of $^{229}\mathrm{Th}$ nuclear clock transition to variation of the fine-structure constant*, Phys. Rev. A **102**, 052833 (2020): $K_\alpha = +5900 \pm 2300$.
     - K. Beeks et al., *Fine-structure constant sensitivity of the Th-229 nuclear clock transition*, Nature Communications / arXiv:2407.17300 (2024): geometric quadrupole-deformation sensitivity confirming $K_\alpha \sim +5900\text{–}+6000$.
   - **Optical & Microwave Atomic-Clock Drift Bounds:**
     - T. Rosenband et al., *Frequency Ratio of $\mathrm{Al}^+$ and $\mathrm{Hg}^+$ Single-Ion Optical Clocks; Metrology at the 17th Decimal Place*, Science **319**, 1808 (2008): $\dot R / R = (-5.3 \pm 7.9) \times 10^{-17}\;\mathrm{yr}^{-1}$.
     - R. Lange et al. (PTB), Phys. Rev. Lett. **126**, 011102 (2021); M. Filzinger et al. (PTB), *Improved Limits on the Coupling of Ultralight Bosonic Dark Matter to Photons from Optical Atomic Clock Comparisons*, Phys. Rev. Lett. **130**, 253001 (2023): `Yb⁺ E3/E2` $|\dot R/R| < 1.8 \times 10^{-18}\;\mathrm{yr}^{-1}$, `Yb⁺ E3/Sr` $|\dot R/R| < 2.2 \times 10^{-18}\;\mathrm{yr}^{-1}$.
     - Boulder Atomic Clock Optical Network (BACON) Collaboration, Nature **591**, 564 (2021).
     - R. Schwarz et al., Phys. Rev. Lett. **125**, 251302 (2020) (`Sr/Cs`); M. Fischer et al., Phys. Rev. Lett. **92**, 230802 (2004) & A. Matveev et al., Phys. Rev. Lett. **110**, 230801 (2013) (`H 1S–2S / Cs`).
     - V. A. Dzuba and V. V. Flambaum, Phys. Rev. A **77**, 012515 (2008); Can. J. Phys. **87**, 15 (2009) (relativistic $K_\alpha$ tables).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`Th229NuclearClockAndOpticalClockQDriftBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/Th229NuclearClockAndOpticalClockQDriftBridge.lean).

1. **Near-Cancellation Amplification & Constructive Differential-`q` Elasticity:** Proves `E_iso * (K_alpha - 1) = -dEN`, strict amplification `M < K_alpha` whenever `M * E_iso < dEC`, cleared cross-channel elasticity `E_iso * K_q = dEC * kappa_alpha + E_iso * K_strong * kappa_strong`, and constructive Reeb-clock enhancement `|K_q| > |K_alpha * kappa_alpha|` when `kappa_alpha < 0 < kappa_strong` and `K_strong < 0 < K_alpha`.
2. **Two-Clock Ratio Redshift Cancellation & Inverse Sensitivity Leap:** Proves exact elimination of common gravitational redshift and local Doppler shifts in `dR = (Kq1 - Kq2) * dq`, and strict inverse leap `M * dq_nuc < dq_opt` whenever `M * K_opt < K_nuc`.
3. **Prolate Rotor Geometric Coulomb-Shift Identity (`^{229m}Th`):** Proves `10 * r2_0 * dEC = EC0 * (3 * dr2_quad - 5 * dr2_tot)` and the exact positive sign-flip criterion `5 * dr2_tot < 3 * dr2_quad → ΔE_C > 0`. Evaluates QOU's zero-fit `#21820` $a_C(q_0)$ + $r_{0,\mathrm{fcc}}(q_0)$ with JILA/PTB 2024's $E_{\mathrm{iso}}, \Delta\langle r^2\rangle, Q_0^m/Q_0^g$ to predict $\Delta E_C$ and $K_\alpha^{\mathrm{Th}}$, and constructs the unified world clock Reeb-clock drift $|\dot q / q_0|$ bound ladder (`H 1S-2S/Cs`, `Sr/Cs`, `Al⁺/Hg⁺`, `Yb⁺ E3/Sr`, `Yb⁺ E3/E2`, and projected `10⁻¹⁹` `^{229}Th / ^{87}Sr`).

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 150 dps + mpmath 140 dps)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e105`: Max relative difference `< 1e-105` across all certified quantities.
3. `flint_ball_radius_under_1e105`: Max relative FLINT Arb ball radius `< 1e-105`.
4. `th229_geometric_coulomb_matches_fadeev_within_1sigma`: QOU's `#21820` prolate-rotor geometric $K_\alpha^{\mathrm{Th}}$ is strictly positive (`5 * dr2_tot < 3 * dr2_quad`) and matches Fadeev–Berengut–Flambaum (2020) `+5900 ± 2300` within `1σ`.
5. `th229_constructive_q_enhancement_and_1e4x_leap`: QOU constructive enhancement strictly holds (`|K_q^coupled| > |K_q^coulomb|`) and projected `10⁻¹⁹` `^{229}Th/^{87}Sr` achieves `> 10⁴×` tighter Reeb-clock drift bound $|\dot q/q_0|$ than the world-leading `Yb⁺ E3/E2` optical clock.
6. `clock_ladder_redshift_cancellation_exact_1e125`: Two-clock common-redshift cancellation residual `< 1e-125` and strict monotonic tightening from `H 1S-2S/Cs` down to `Yb⁺ E3/E2` and projected `^{229}Th/^{87}Sr`.
7. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
