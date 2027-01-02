# Audit & Preregistration: Optical-Clock Isotope-Shift King-Plot Linearity (`Ca⁺`, `Yb⁺`, `Sr⁺`) & Heavy-Atom Parity Violation (`^{133}Cs`, `^{205}Tl`, `^{223}Fr`, `Yb`) with Neutron Skin $\Delta R_{np}$

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m11-king-plot-apv-nskin-2026-12-30`
- **Mission:** Atomic Precision Probes Mission 11 (Optical-Clock King-Plot Linearity, Heavy-Atom APV, & Neutron Skin $\Delta R_{np}$)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 electronic King-plot factors $(F_i, K_i, G_i^{(2)}, G_i^{(4)})$, relativistic atomic structure factors $k_{\mathrm{PNC}}$ & EW radiative boxes, and Myers–Świątecki droplet overlaps are explicitly quarantined from Tier-1 QOU algebra via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `#21831` (`computations/standard_model/muh-lamb-positronium-and-apv-weak-charges.witness.json`): zero-fit low-$Q^2$ running $\sin^2\hat\theta_W(0) = 0.23886502$ (`K2_qKoszul_mrho_21804`) and `0.23885301` (`K1_Sakurai_8pi_mrho_21804`), proton weak charge $Q_W(p) = 0.069198$ (`E = 0`) and neutron weak charge $Q_W(n) = -0.9888$ (PDG 2024 quarantined EW boxes).
   - `#21837` (`computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json`): zero-fit hydrogen/deuterium Lamb shift & Form C $\alpha_{\mathrm{EM}}^{-1} = 137.0359991737$.
   - `#21820` (`computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json`): zero-fit FCC nuclear radius scale $r_{0,\mathrm{fcc}}(q_0) = 1.17206015\;\mathrm{fm}$ and Coulomb scale $c_1 = 0.73714573\;\mathrm{MeV}$.
   - `computations/nuclear/neutron-skin-and-pygmy-dipole-resonance-bridge.witness.json`: zero-fit QOU symmetry energy $J_{\mathrm{sym}} = 29.29214\;\mathrm{MeV}$, surface-to-volume stiffness ratio $\kappa_{sv} = 2.02707$, and Myers–Świątecki droplet neutron-skin decomposition (`Delta_r_np_bulk`, `Delta_r_np_MSC_net`).
   - `computations/master-atlas-80dps.witness.json`: Form C $\alpha_{\mathrm{EM}}^{-1}$, $q_0$, and exact SI constants.

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Optical-Clock Isotope-Shift King Plots (`Ca⁺`, `Yb⁺`, `Sr⁺`) & Fifth-Force Bounds:**
     - W. H. King, *Isotope Shifts in Atomic Spectra* (Plenum, 1984).
     - J. C. Berengut et al., *Probing New Long-Range Interactions by Isotope Shift Spectroscopy*, Phys. Rev. Lett. **120**, 091801 (2018); J. C. Berengut, C. Delaunay, A. Geddes, and Y. Soreq, Phys. Rev. Research **2**, 043444 (2020) (Generalized King Plot).
     - K. Mikami, M. Tanaka, and Y. Yamamoto, Eur. Phys. J. C **77**, 896 (2017).
     - C. Solaro et al., *Improved Isotope-Shift-Based Bounds on Bosons beyond the Standard Model through Measurements of the ${}^2D_{3/2}\text{–}{}^2D_{5/2}$ Interval in $\mathrm{Ca}^+$*, Phys. Rev. Lett. **125**, 123003 (2020) (linearity verified to `< 20 Hz`).
     - I. Counts et al., *Evidence for Nonlinear Isotope Shift in $\mathrm{Yb}^+$ Search for New Boson*, Phys. Rev. Lett. **125**, 123002 (2020) (`3.3σ` nonlinearity).
     - J. Hur et al., *Evidence of Two-Source King Plot Nonlinearity in Spectroscopic Search for New Boson*, Phys. Rev. Lett. **128**, 163201 (2022) (`> 20σ` nuclear-deformation nonlinearity resolved by 3-transition Generalized King Plot).
     - T. Manovitz et al. (`Sr⁺`), Phys. Rev. Lett. **123**, 203001 (2019).
   - **Heavy-Atom Parity Violation (`APV`), Isotope Chains, & Neutron Skin (`PREX-2` / `CREX`):**
     - C. S. Wood et al., *Measurement of Parity Nonconservation and an Anapole Moment in Cesium*, Science **275**, 1759 (1997); S. G. Porsev, K. Beloy, and A. Derevianko, Phys. Rev. Lett. **102**, 181601 (2009); V. A. Dzuba, J. C. Berengut, V. V. Flambaum, and B. Roberts, Phys. Rev. Lett. **109**, 203003 (2012); PDG 2024: $Q_W({}^{133}\mathrm{Cs}) = -72.82 \pm 0.42$.
     - P. A. Vetter et al., Phys. Rev. Lett. **74**, 2658 (1995): $Q_W({}^{205}\mathrm{Tl}) = -116.4 \pm 3.6$.
     - D. M. Meekhof et al., Phys. Rev. Lett. **71**, 3442 (1993) (`^{208}Pb`); M. J. D. Macpherson et al., Phys. Rev. Lett. **67**, 2784 (1991) (`^{209}Bi`).
     - D. Antypas et al., *Isotopic variation of parity violation in atomic ytterbium*, Nature Physics **15**, 120 (2019): $E_{\mathrm{PNC}}({}^{176}\mathrm{Yb})/E_{\mathrm{PNC}}({}^{170}\mathrm{Yb}) = 1.057 \pm 0.006$.
     - V. A. Dzuba, V. V. Flambaum, and I. B. Khriplovich, Z. Phys. D **1**, 243 (1986).
     - S. J. Pollock, E. N. Fortson, and L. Wilets, *Atomic parity nonconservation: Electroweak parameters and nuclear structure*, Phys. Rev. C **46**, 2587 (1992); A. Derevianko, Phys. Rev. A **65**, 012106 (2001); B. A. Brown, A. Derevianko, and V. V. Flambaum, Phys. Rev. C **79**, 035501 (2009).
     - D. Adhikari et al. (PREX-2), Phys. Rev. Lett. **126**, 172502 (2021): $\Delta R_{np}({}^{208}\mathrm{Pb}) = 0.283 \pm 0.071\;\mathrm{fm}$.
     - D. Adhikari et al. (CREX), Phys. Rev. Lett. **129**, 042501 (2022): $\Delta R_{np}({}^{48}\mathrm{Ca}) = 0.121 \pm 0.026\;\mathrm{(exp)} \pm 0.024\;\mathrm{(model)}\;\mathrm{fm}$ (`0.035 fm` combined).
     - S. Aubin et al. (FrPNC / TRIUMF), Hyperfine Interact. **214**, 163 (2013) (`^{210-223}Fr`).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`KingPlotAPVAndNeutronSkinBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/KingPlotAPVAndNeutronSkinBridge.lean).

1. **Optical-Clock King-Plot & Generalized King-Plot Algebra (`Ca⁺`, `Yb⁺`, `Sr⁺`):** Proves exact `2`-transition linearity (`Δ_KP = 0`), single-channel nonlinearity factorization, exact `3`-transition Generalized King-Plot elimination of one nuclear nonlinearity (`Δ_GKP = 0`), and Cauchy–Binet separation `det(F, G, D) * det(Δx, Δη, Δw)` for a new scalar/vector Yukawa mediator. Evaluates QOU spherical droplet fourth-moment ratios $\delta\langle r^4\rangle / (\langle r^2\rangle \delta\langle r^2\rangle)$ across `Ca⁺`, `Yb⁺`, and `Sr⁺` isotope pairs and certifies exact determinant vanishing to `< 1e-120` (with zero light Yukawa boson $D_i = 0$ in QOU).
2. **Heavy-Atom Parity Violation & Neutron-Skin Shift (`^{133}Cs`, `^{205}Tl`, `^{208}Pb`, `^{209}Bi`, `^{210,223}Fr`, `^{170-176}Yb`):** Proves the cleared Pollock–Fortson–Wilets neutron-skin shift identity, strict positive shift sign for $\Delta R_{np} > 0$, PREX-2/CREX skin-difference link, exact isotope-chain $k_{\mathrm{PNC}}$ cancellation, and proton weak-charge isolation $Q_1 N_2 - Q_2 N_1 = Z(N_2 - N_1) Q_W(p)$.
3. **Zero-Fit Empirics (`selected = "none"`, `fitted_parameters = 0`):** Evaluates `#21831` `K2` & `K1` weak charges + `#21820` QOU droplet neutron skins across `48Ca`, `133Cs`, `205Tl`, `208Pb`, `209Bi`, `210Fr`, `223Fr`, and `170-176Yb`, demonstrating that QOU's own zero-fit neutron skin moves `Q_W(^{133}Cs)` closer to Wood/PDG 2024 (`-73.32` → `-73.17`, `-0.83σ`), matches `^{205}Tl` within `< 0.5σ`, matches Antypas `Yb` `176/170` ratio within `1.05σ`, and hits `CREX` `48Ca` within `< 0.4σ` while quantifying the `PREX-2` vs QOU skin link on `^{133}Cs` and `^{208}Pb`.

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 140 dps + mpmath 130 dps)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e105`: Max relative difference `< 1e-105` across all certified quantities.
3. `flint_ball_radius_under_1e105`: Max relative FLINT Arb ball radius `< 1e-105`.
4. `king_plot_and_gkp_determinant_identities_exact_1e120`: Pure-linear `Δ_KP = 0`, 1-channel `3`-transition `Δ_GKP = 0`, and Cauchy–Binet separation residual `< 1e-120` across `Ca⁺`, `Yb⁺`, `Sr⁺`.
5. `heavy_atom_apv_and_yb_chain_agreement`: Skin-corrected `Q_W(^{133}Cs)` improves over point-nucleus toward Wood/PDG 2024 (`|pull| < 1.0σ`), `Q_W(^{205}Tl)` within `1.0σ`, and `Q_W(^{176}Yb)/Q_W(^{170}Yb)` within `1.1σ` of Antypas (2019).
6. `neutron_skin_crex_prex2_and_skin_sign_exact`: All neutron-rich APV nuclei have positive `ΔR_np > 0` and positive `ΔQ_W^{n.s.} > 0`, `CREX` `48Ca` bulk & MSC skins both within `0.5σ`, and `PREX-2` `208Pb` bulk skin within `1.5σ`.
7. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
