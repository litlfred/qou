# Audit & Preregistration: Long-Baseline Neutrino Oscillations (`T2K`, `NOvA`, `DUNE`, `Hyper-K`), Reactor Mass-Ordering (`JUNO`), & Solar MSW Upturn (`SNO` / `Borexino`)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m10-neutrino-msw-dune-juno-2026-12-30`
- **Mission:** Beta Decay / Weak-Sector Mission 10 (Long-Baseline Neutrino Oscillations, `JUNO`, & Solar MSW Upturn)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 Standard Solar Model electron-density profiles $n_e(r)$, Earth-crust density profiles $(\rho_{\mathrm{crust}}, Y_e)$, and reactor flux / detector resolution benchmarks are explicitly quarantined from Tier-1 QOU algebra via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published physics literature inspected prior to derivation:

1. **Frozen upstream witnesses on `origin/main`:**
   - `#21764` (`computations/standard_model/hodge-dual-pmns-and-baryon-pion-cloud-bridge.witness.json`): zero-`C_5`, zero-`N40`, zero-fit Hodge-dual two-sector PMNS closure (`Hodge_Cup_A_upper`: $\sin^2\theta_{13} = 0.022383$, $\sin^2\theta_{12} = 0.299255$, $\sin^2\theta_{23} = 0.561066$, $\delta_{\mathrm{CP}} = 259.62^\circ$, $J_{\mathrm{PMNS}} = -0.032694$; `Hodge_Cup_G_lower_stage4A`: $\sin^2\theta_{13} = 0.021941$, $\sin^2\theta_{12} = 0.300554$, $\sin^2\theta_{23} = 0.473856$, $\delta_{\mathrm{CP}} = 260.53^\circ$, $J_{\mathrm{PMNS}} = -0.032715$).
   - `#21770` (`computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json`): zero-`N40`, zero-`C_5` normal-ordering neutrino mass arms (`F3_markov_m1_zero`, `F3_markov_m1_over_m2_q3inv2`, `F3_markov_geometric_seesaw_ladder`) anchored at QOU $m_3 = 50.532\;\mathrm{meV}$ and $m_2 = 8.739\;\mathrm{meV}$, giving zero-fit $\Delta m^2_{21} \in [7.41, 7.64] \times 10^{-5}\;\mathrm{eV}^2$ and $\Delta m^2_{31} \approx 2.55 \times 10^{-3}\;\mathrm{eV}^2$ (all within `0.3σ–0.8σ` of NuFIT 6.0).
   - `#21822` (`computations/standard_model/bring-cubic-theta-orbits-and-q0-deformation-bridge.witness.json`): Bring cubic theta-orbit algebraic foundation underlying the zero-fit PMNS/quark deformation census.
   - `#18946` (`computations/standard_model/electroweak-vev-custodial-closure.witness.json`): zero-fit custodial Fermi constant $G_F = 1.16637877 \times 10^{-5}\;\mathrm{GeV}^{-2}$ entering the MSW matter potential $V_{\mathrm{CC}} = \sqrt{2} G_F N_e$.
   - Earlier repository bridges checked for context: `LongBaselineNeutrinoCPBridge.lean`, `NeutrinoMSWAndMajoranaBridge.lean`, `LightTopQuarkAndNeutrinoMassBridge.lean`.

2. **Published external physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Matter Invariants & Exact 3-Flavor Diagonalization:**
     - V. A. Naumov, *Three-neutrino oscillations in matter, CP violation and topological phases*, Int. J. Mod. Phys. D **1**, 379 (1992).
     - P. F. Harrison and W. G. Scott, *CP and T Violation in Neutrino Oscillations and Invariance of Jarlskog's Determinant to Matter Effects*, Phys. Lett. B **476**, 349 (2000).
     - S. Toshev, *On T Violation in Matter Neutrino Oscillations*, Mod. Phys. Lett. A **6**, 455 (1991); Phys. Lett. B **498**, 17 (2001).
     - V. Barger, K. Whisnant, S. Pakvasa, and R. J. N. Phillips, Phys. Rev. D **22**, 2718 (1980); H. W. Zaglauer and K. H. Schwarzer, Z. Phys. C **40**, 273 (1988); K. Kimura, A. Takamura, and H. Yokomakura, Phys. Rev. D **66**, 073005 (2002).
   - **Solar MSW Upturn (`SNO`, `Super-K`, `Borexino`):**
     - L. Wolfenstein, Phys. Rev. D **17**, 2369 (1978); S. P. Mikheyev and A. Yu. Smirnov, Sov. J. Nucl. Phys. **42**, 913 (1985).
     - M. Agostini et al. (Borexino Collaboration), *Comprehensive measurement of $pp$-chain solar neutrinos*, Nature **562**, 505 (2018): $P_{ee}(pp) = 0.57 \pm 0.09$, $P_{ee}({}^7\mathrm{Be}) = 0.53 \pm 0.05$, $P_{ee}(\mathrm{pep}) = 0.43 \pm 0.11$, $P_{ee}({}^8\mathrm{B}) = 0.37 \pm 0.08$.
     - B. Aharmim et al. (SNO Collaboration), Phys. Rev. C **88**, 025501 (2013): $P_{ee}({}^8\mathrm{B}, \mathrm{CC/NC}) = 0.306 \pm 0.025$ (combined SNO+SK high-energy $P_{ee} \approx 0.317 \pm 0.016$).
     - J. N. Bahcall, A. M. Serenelli, and S. Basu, Astrophys. J. **621**, L85 (2005) (BS05 solar electron density profile).
   - **Long-Baseline & Reactor Experiments (`T2K`, `NOvA`, `DUNE`, `Hyper-K`, `JUNO`, `Daya Bay`, `KamLAND`):**
     - I. Esteban, M. C. Gonzalez-Garcia, M. Maltoni, I. Martinez-Soler, J. P. Pinheiro, and T. Schwetz, *NuFit-6.0: updated global analysis of three-flavor neutrino oscillations*, JHEP **12**, 216 (2024).
     - K. Abe et al. (T2K Collaboration), Nature **580**, 339 (2020); Eur. Phys. J. C **83**, 782 (2023).
     - M. A. Acero et al. (NOvA Collaboration), Phys. Rev. D **106**, 032004 (2022).
     - B. Abi et al. (DUNE Collaboration), Eur. Phys. J. C **80**, 978 (2020) ($L = 1300\;\mathrm{km}$, $\rho = 2.848\;\mathrm{g/cm^3}$).
     - K. Abe et al. (Hyper-Kamiokande Collaboration), arXiv:1805.04163 ($L = 295\;\mathrm{km}$, $\rho = 2.6\;\mathrm{g/cm^3}$).
     - F. An et al. (JUNO Collaboration), J. Phys. G **43**, 030401 (2016); A. Abusleme et al., Prog. Part. Nucl. Phys. **123**, 103927 (2022) ($L = 52.5\;\mathrm{km}$); S. T. Petcov and M. Piai, Phys. Lett. B **533**, 94 (2002).
     - F. P. An et al. (Daya Bay Collaboration), Phys. Rev. Lett. **130**, 161802 (2023): $\sin^2(2\theta_{13}) = 0.0851 \pm 0.0024$.
     - A. Gando et al. (KamLAND Collaboration), Phys. Rev. D **88**, 033001 (2013).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`NeutrinoMSWDuneHyperKAndJunoBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoMSWDuneHyperKAndJunoBridge.lean).

1. **Naumov–Harrison–Scott & Toshev Exact Laws:** Proves pure `[CommRing R]` commutator-determinant invariance, eigenbasis expansion, full Naumov matter invariance, componentwise `[R_23, V] = 0`, and cleared Toshev–KTY elimination of `θ_23, δ_CP`. Verified numerically at 130/140 dps (`< 1e-120` residual) across `T2K/Hyper-K`, `NOvA`, and `DUNE`.
2. **Solar MSW Upturn (`SNO`, `Super-K`, `Borexino`):** Proves `P_ee^high < 1/3 < 1/2 < P_ee^low` for `0 < s_12^2 < 1/3` and `0 < s_13^2 < 1/20` plus strict `E_res > 0`. Evaluates zero-fit `pp`, `^7Be`, `pep`, and `^8B` survival probabilities across `#21764` `Hodge_Cup_A_upper` & `Hodge_Cup_G_lower_stage4A` × `#21770` mass arms against Borexino/SNO.
3. **Long-Baseline Exact 3-Flavor Matter Oscillations (`T2K`, `NOvA`, `Hyper-K`, `DUNE`):** Exact closed-form Cardano/Viète cubic + Cayley–Hamilton Sylvester spectral projectors (zero float64, zero numerical rootfinders) in BOTH `python-flint` (`flint.arb`/`flint.acb`, 140 dps) and `mpmath` (130 dps) yielding $P(\nu_\mu \to \nu_e)$, $P(\bar\nu_\mu \to \bar\nu_e)$, vacuum vs total $A_{CP}(E)$, and `ν/ν̄` ratio at first oscillation maximum.
4. **Reactor `JUNO` ($52.5\;\mathrm{km}$), `Daya Bay` ($1.65\;\mathrm{km}$), & `KamLAND` ($180\;\mathrm{km}$):** Proves `JUNO` NO–IO cubic phase shift positivity `Δφ_{NO-IO} > 0` for `s_12^2 < 1/2`, evaluates exact vacuum survival spectra, Daya Bay $\sin^2(2\theta_{13})$ pull, exact NO-vs-IO phase shift $\Delta\phi_{\mathrm{NO-IO}}(E)$, and a discrete 12-bin JUNO NO-vs-IO discriminator metric.

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 140 dps + mpmath 130 dps)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e105`: Max relative difference `< 1e-105` across all certified quantities (including full 3-flavor matter oscillation probabilities and projectors!).
3. `flint_ball_radius_under_1e105`: Max relative FLINT Arb ball radius `< 1e-105`.
4. `naumov_and_toshev_invariants_exact_1e120`: Both Naumov–Harrison–Scott and Toshev residuals `< 1e-120` across T2K/Hyper-K, NOvA, and DUNE for both PMNS arms.
5. `solar_msw_bounds_and_borexino_sno_agreement`: `P_ee^high < 1/3 < 1/2 < P_ee^low` strictly holds and `pp`, `^7Be`, `pep`, `^8B` all agree with Borexino/SNO within `1.2σ`.
6. `long_baseline_cp_asymmetry_and_juno_mo_sign`: `A_CP > 0` across T2K/Hyper-K, NOvA, DUNE (exceeding `+0.60` at DUNE 2.5 GeV), `Δφ_{NO-IO} > 0` across JUNO `[2.25, 7.75] MeV`, and Daya Bay `sin^2(2θ_13)` within `1.1σ`.
7. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
