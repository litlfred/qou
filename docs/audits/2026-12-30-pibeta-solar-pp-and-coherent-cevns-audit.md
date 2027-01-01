# Audit & Preregistration: Pure-Vector Pion Beta Decay (`PIBETA`), Solar `pp` Fusion $S_{11}(0)$, & `COHERENT` CEvNS Weak Scattering

> **Status (2027-01-01):** the `#21750` CKM input used here is *selected*, not derived (owner card
> 2027-01-01 16:34:16Z, "Label it as selected"; see the status block of
> `2026-12-30-unimodular-cup-ckm-gmo-heavy-quark-bridge.md`). Results here that use it inherit that label.

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m9-pibeta-solar-pp-cevns-2026-12-30`
- **Mission:** Beta Decay Mission 9 (Pure-Vector `PIBETA`, Solar `pp` Fusion $S_{11}(0)$, & `COHERENT` CEvNS)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Open Workitems (Honest Non-Retirement):** `qou-d0g1`–`qou-d0g4` (`F41`–`F44`) remain **OPEN**; Tier-2 outer radiative corrections (`δ_outer` CKNP), deuteron/`pp` nuclear overlap integrals (`Λ²(0)`), and nuclear CEvNS form factors (`⟨F²(Q²)⟩`) are explicitly quarantined from Tier-1 QOU algebra via zero-global-instance Lean premises.

## Literature

Prior work in the repository and external published physics literature checked before derivation:

1. **Repository prior bridges & frozen upstream witnesses on `origin/main`:**
   - `#21750` (`computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json`): zero-`N40` Unimodular-Cup CKM closure (`|V_ud| = 0.97434687` Stage 4A, `0.97441010` Stage 4B, `0.97435363` Stage 4C).
   - `#21814` (`computations/standard_model/photon-twisted-koszul-gammaw-box-d0g2-d0g3-and-spin-j-bar-parity-d0g1.witness.json`): photon-twisted Koszul $\gamma W$ box $\Delta_R^V = 0.02452951$ (`arm_d1_photon_koszul_det_ln_q3`) and sharp-$m_p$ baseline `0.02397644` (`arm_d0_sharp_mp_baseline`).
   - `#21826` (`computations/standard_model/pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json`): native pion/$a_1$ axial dressing of `K3` (`D0` bare `1.25909`, `D1` Koszul `1.27281`, `D3` $a_1(\mathrm{W5})$-PCAC `1.27565`, `D4` geometric `1.27587`).
   - `#21831` (`computations/standard_model/muh-lamb-positronium-and-apv-weak-charges.witness.json`): zero-fit low-$Q^2$ running $\sin^2\hat\theta_W(0) = 0.23886502$ (`K2_qKoszul_mrho_21804`) and `0.23885301` (`K1_Sakurai_8pi_mrho_21804`), plus quarantined EW radiative boxes (`Q_W(p)`, `Q_W(n) = -0.9888`).
   - `#18946` (`computations/standard_model/electroweak-vev-custodial-closure.witness.json`): zero-fit custodial $\sigma = -1$ Fermi constant $G_F = 1.16637877 \times 10^{-5}\;\mathrm{GeV}^{-2}$.
   - Earlier bridges inspected for exact continuity and conventions: `computations/standard_model/pion-beta-cvc-and-weak-magnetism-bridge.witness.json` (which used earlier Stage 3A CKM + `#18907` Weinberg $\Delta_R^V$), `computations/standard_model/superallowed-ft-and-solar-pp-bridge.witness.json` (which used earlier Stage 3A CKM + Cloudy Bag $g_A = 1.26562$), and `computations/standard_model/pion-anomaly-decays-scattering.witness.json` (`#18963`, pion lifetime $\tau_{\pi^+}$ and charge radius $\langle r_\pi^2 \rangle$).

2. **External published physics literature (Comparison Boundary & Tier-2 Quarantine):**
   - **Pion Beta Decay (`PIBETA` & CVC/RC):**
     - D. Počanić et al. (PIBETA Collaboration), *Precise Measurement of the $\pi^+ \to \pi^0 e^+ \nu$ Branching Ratio*, Phys. Rev. Lett. **93**, 181803 (2004): $\mathrm{BR}(\pi_{e3}) = (1.036 \pm 0.006) \times 10^{-8}$.
     - V. Cirigliano, M. Knecht, H. Neufeld, and H. Pichl, *The Pionic Beta Decay in Chiral Perturbation Theory*, Eur. Phys. J. C **27**, 255 (2003): $\delta_{\pi_{e3}} = +0.0334(10)$ (decomposed into inner $\Delta_R^V$ + outer/chiral $\delta_{\mathrm{outer}} = +0.00888$).
     - X. Feng, M. Gorchtein, L.-C. Jin, P.-X. Ma, and C.-Y. Seng, *First-Principles Calculation of Electroweak Box Diagrams from Lattice QCD*, Phys. Rev. Lett. **124**, 192002 (2020).
     - M. Ademollo and R. Gatto, *Nonrenormalization Theorem for the Strangeness-Violating Vector Currents*, Phys. Rev. Lett. **13**, 264 (1964).
     - G. Källén, *Elementary Particle Physics* (1964); A. Sirlin, Rev. Mod. Phys. **50**, 573 (1978).
     - W. Altmannshofer et al. (PIONEER Collaboration), *PIONEER: Studies of Rare Pion Decays*, arXiv:2203.01981 (2022).
   - **Solar `pp` Fusion ($S_{11}(0)$):**
     - E. G. Adelberger et al. (*Solar Fusion II*), Rev. Mod. Phys. **83**, 195 (2011): $S_{11}(0) = (4.01 \pm 0.04) \times 10^{-25}\;\mathrm{MeV\cdot b}$.
     - B. Acharya et al. (*Solar Fusion III*), Rev. Mod. Phys. **97** (2025), arXiv:2405.06470: $S_{11}(0) = (4.09 \pm 0.04) \times 10^{-25}\;\mathrm{MeV\cdot b}$.
     - M. Kamionkowski and J. N. Bahcall, *The Rate of the Proton-Proton Reaction*, Astrophys. J. **420**, 884 (1994): $\Lambda_{\mathrm{KB}}^2(0) = 7.05$.
     - A. Kurylov, M. J. Ramsey-Musolf, and P. Vogel, *Radiative Corrections to Solar Neutrino Reactions*, Phys. Rev. C **67**, 035502 (2003): outer/pp radiative shift $\delta_{pp,\mathrm{KRMV}} = +1.62\%$.
     - L. E. Marcucci, R. Schiavilla, and M. Viviani, *Proton-Proton Weak Capture in Chiral Effective Field Theory*, Phys. Rev. Lett. **110**, 192503 (2013).
   - **Coherent Elastic Neutrino–Nucleus Scattering (`COHERENT` CEvNS):**
     - D. Z. Freedman, *Coherent Effects of a Weak Neutral Current*, Phys. Rev. D **9**, 1389 (1974).
     - D. Akimov et al. (COHERENT Collaboration), *Observation of Coherent Elastic Neutrino-Nucleus Scattering*, Science **357**, 1123 (2017); *Measurement of the Coherent Elastic Neutrino-Nucleus Scattering Cross Section on CsI by COHERENT*, Phys. Rev. Lett. **129**, 081801 (2022): $\langle\sigma\rangle_{\mathrm{CsI}} = (165^{+30}_{-25}) \times 10^{-40}\;\mathrm{cm}^2$ (SM $189 \times 10^{-40}\;\mathrm{cm}^2$).
     - D. Akimov et al. (COHERENT Collaboration), *First Measurement of Coherent Elastic Neutrino-Nucleus Scattering on Argon*, Phys. Rev. Lett. **126**, 012002 (2021): $\langle\sigma\rangle_{\mathrm{Ar}} = (22 \pm 8) \times 10^{-40}\;\mathrm{cm}^2$ (SM $18 \times 10^{-40}\;\mathrm{cm}^2$).
     - S. Adamski et al. (COHERENT Collaboration), *First Detection of Coherent Elastic Neutrino-Nucleus Scattering on Germanium*, arXiv:2406.13806 (2024).
     - J. Erler and M. J. Ramsey-Musolf, Phys. Rev. D **72**, 073003 (2005); O. Tomalak, P. Machado, V. Pandey, and R. Plestid, JHEP **02**, 097 (2021); PDG 2024 Electroweak Review, Phys. Rev. D **110**, 030001 (2024).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`PibetaSolarPPAndCoherentCevnsBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PibetaSolarPPAndCoherentCevnsBridge.lean).

1. **Pillar 1 (`PIBETA`):** Proves `T = 1` CVC isospin lowering squared (`2`), Ademollo–Gatto quadratic reflection protection, cleared radiative shift, and exact `π_e3 / π_μ2` cancellation of `G_F² |V_ud|²` and `ℏ`. Evaluates `#21750` Unimodular-Cup `|V_ud|` × `#21814` Koszul `Δ_R^V` against PSI `PIBETA` `(1.036 ± 0.006) × 10^-8` (and confirms radiative-correction ablation is excluded at `> 5σ`).
2. **Pillar 2 (Solar `pp` Fusion $S_{11}(0)$):** Proves quadratic axial-lift factorization & strict monotonicity in `g_A`, plus the cross-sector `PIBETA`–`pp` theorem canceling `G_F² |V_ud|²` between `S_11(0)` and `Γ(π_e3)`. Evaluates `#21826` `D0`/`D1`/`D3`/`D4` axial arms with `#21750` `|V_ud|` and `#21814` `Δ_R^V` against Solar Fusion II (`4.01 ± 0.04 × 10^-25 MeV·b`) and Solar Fusion III (`4.09 ± 0.04 × 10^-25 MeV·b`) under quarantined Tier-2 nuclear overlap benchmarks.
3. **Pillar 3 (`COHERENT` CEvNS):** Proves `Q_W(Z, N)² = (Z(1 - 4s²) - N)²` expansion, exact `N²` scaling at `4s² = 1`, strict destructive interference `Q_W(Z, N)² < N²` for `sin² θ_W(0) < 1/4`, weak-angle sensitivity factorization, exact target-to-target cross-section ratio cancellation, cleared SNS `π`-DAR second-moment law (`8/15 + 2/5 = 14/15`), and stoichiometric CsI average. Evaluates zero-fit `#21831` `sin² θ_W(0) = 0.238865` across `133Cs`, `127I`, `40Ar`, `74Ge`, and `CsI` with exact point-nucleus cross-section ratios and Tier-2 form-factor comparisons against COHERENT CsI and LAr.

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 140 dps + mpmath 130 dps)

1. `sympy_stage_t2_zero_defects`: All 10 exact Stage-`T2` polynomial defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e105`: Max relative difference `< 1e-105` across all certified quantities.
3. `flint_ball_radius_under_1e105`: Max relative FLINT Arb ball radius `< 1e-105`.
4. `pibeta_koszul_matches_within_1sigma_and_noRC_excluded_5sigma`: `#21750` Stage 4A `|V_ud|` + `#21814` Koszul `Δ_R^V` + CKNP outer matches PSI PIBETA within `1σ`, while `δ = 0` ablation is excluded at `> 5σ`.
5. `solar_pp_axial_lift_closes_deficit`: `#21826` `D3` axial lift (`+2.65%` in `g_A²`) reduces the bare-`K3` (`D0`) `> 2.5σ` deficit to `< 0.5σ` on both Solar Fusion II (`KB Λ² = 7.05`) and Solar Fusion III (`SF-III KRMV + 2bc`), and cross-sector `PIBETA`–`pp` cancellation residual `< 1e-120`.
6. `cevns_weak_charge_hierarchy_and_coherent_agreement`: All 4 isotopes strictly satisfy `Q_W(Z, N)² < N²`, target-ratio cancellation residual `< 1e-120`, and form-factor-dressed CsI & LAr cross sections agree with COHERENT within `1σ`.
7. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `qou-d0g1`–`qou-d0g4` OPEN.
