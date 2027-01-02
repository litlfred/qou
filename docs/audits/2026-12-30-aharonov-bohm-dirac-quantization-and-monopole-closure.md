# Aharonov–Bohm Topological Phase ($\Phi_{\mathrm{AB}} = h/e$ vs. Cooper-Pair $h/(2e)$), Dirac–Schwinger Charge Quantization ($4\alpha\alpha_g = n^2$), Witten Effect ($\theta = 0$), and GUT Magnetic Monopole Bounds

**Date:** 2026-12-30  
**Scope:** Topological electromagnetic flux periodicity, Dirac–Schwinger strong-dual coupling lock, Witten dyon charge locking under QOU Strong-CP protection (`#21866`), and 't Hooft–Polyakov GUT monopole masses (`#21778`) vs. inflationary dilution (`#21891`), astrophysical (`Parker`, `MACRO`, `IceCube`), and collider (`MoEDAL`) bounds.  
**Lean Formalization:** [`AharonovBohmDiracQuantizationAndMonopoleBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/AharonovBohmDiracQuantizationAndMonopoleBridge.lean) (Stage-`T2`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `13` theorems + `5` zero-global-typeclass quarantine premises, `0` warnings).  
**Dual-Engine Certified Probe:** [`aharonov_bohm_dirac_quantization_and_monopole_probe.py`](../../computations/standard_model/aharonov_bohm_dirac_quantization_and_monopole_probe.py) (`python-flint` `128`-dps `arb` cross-checked against `mpmath` `120`-dps inside `with mp.workdps(120):`, `85`-dps witness output, `60` certified quantities, max cross-engine discrepancy `9.69e-120`, max internal residual `0e-127`, `0` numerical quadrature calls).  
**Stamped Witness:** [`aharonov-bohm-dirac-quantization-and-monopole.witness.json`](../../computations/standard_model/aharonov-bohm-dirac-quantization-and-monopole.witness.json).  
**Honesty & Anti-Fit Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, **`F26` (`G_N / M_Pl`) = OPEN**, **Monopole Discovery = NONE**.

---

## 1. Executive Summary

Connecting QOU's proton-pinned Form C fine-structure constant (`quantum-metrology-and-alpha-recoil-bridge.witness.json`), two-stage GUT unification (`#21778`, `f26-dimensional-transmutation-and-induced-gravity.witness.json`), Starobinsky/Higgs inflation (`#21891`, `inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json`), and real-$q$ Strong-CP protection (`#21866`, `f9-final-ribbon-bit-and-strong-cp.witness.json`), this audit establishes four exact, zero-fit topological and non-perturbative closures:

1. **Exact `2 : 1` Aharonov–Bohm vs. Cooper-Pair Flux Quantization:** Using exact 2019 SI constants (`h`, `e`), the single-electron Aharonov–Bohm flux quantum $\Phi_{\mathrm{AB}} = h/e = \mathbf{4.13566769692386 \times 10^{-15}\;\mathrm{Wb}}$ is exactly twice the superconducting Cooper-pair fluxoid quantum $\Phi_{\mathrm{SC}} = h/(2e) = \mathbf{2.06783384846193 \times 10^{-15}\;\mathrm{Wb}}$. Inside a superconducting niobium toroid whose trapped flux is quantized as $\Phi = k\Phi_{\mathrm{SC}}$, the electron Aharonov–Bohm phase snaps identically to $\phi_{\mathrm{AB}} = k\pi$ (`0` mod $2\pi$ for even $k$, $\pi$ mod $2\pi$ for odd $k$), reproducing the definitive `Tonomura et al. 1986` electron-holography test algebraically.
2. **Exact Dirac–Schwinger Strong-Dual Coupling Lock (`4 α α_g = n²`):** From $e g = 2\pi\hbar c n$ and QOU Form C $\alpha^{-1} = 137.035999173696$, a minimal Dirac monopole ($n = 1$) carries magnetic-to-electric charge ratio $g_D/e = 1/(2\alpha) = \mathbf{68.5179995868479}$ ($g_D = 4.1356677 \times 10^{-15}\;\mathrm{Wb} = 3.2910598 \times 10^{-9}\;\mathrm{A\cdot m}$) and non-perturbative coupling $\alpha_g(n = 1) = 1/(4\alpha) = \mathbf{34.2589997934239}$ (`4,694.72×` stronger than QED $\alpha$), while a Schwinger dyon ($n = 2$) has $\alpha_g(n = 2) = 1/\alpha = \mathbf{137.035999173696}$ (`18,778.87×` stronger than $\alpha$) and a colorless GUT monopole ($n = 3$) has $\alpha_g(n = 3) = \mathbf{308.330998140815}$. In South Pole glacial ice ($n_{\mathrm{ice}} = 1.33$), this reproduces the IceCube Cherenkov yield enhancement $(g_D n_{\mathrm{ice}}/e)^2 = \mathbf{8304.48\times}$ over a minimum-ionizing muon.
3. **Witten Effect Locked to Exact Integer Charge (`θ = 0`):** Witten's dyon electric charge relation $q_e = e(n_e + \theta n_m / (2\pi))$ vanishes in its fractional shift identically under QOU's `#21866` Strong-CP lock ($\theta = 0$ from `N32` oddness), enforcing exact integer dyon electric charges $q_e = n_e e$.
4. **QOU GUT 't Hooft–Polyakov Monopoles & Zero Monopole Problem:** Across all four `#21778` QOU GUT unification chains, the Bogomol'nyi lower bound $M_{\mathrm{mon}}^{\mathrm{BPS}} = M_{\mathrm{GUT}}/\alpha_{\mathrm{GUT}}$ places topological monopoles at **`2.15 × 10¹⁷` to `1.65 × 10¹⁸ GeV`** (headline `Bidoublet_100`: **`3.69269 × 10¹⁷ GeV`**, sub-Planckian at `0.1516 M_Pl,red`). Because `#21891` inflation operates at $V^{1/4}_{N=55} = \mathbf{8.11459 \times 10^{15}\;\mathrm{GeV}}$ ($H_{\mathrm{inf}} = 1.56105 \times 10^{13}\;\mathrm{GeV}$), the headline monopole mass exceeds $V^{1/4}$ by **`45.51×`** (and $H_{\mathrm{inf}}$ by **`23,655×`**): pre-inflationary relics are diluted by $e^{-3 N} = e^{-165} = \mathbf{2.195 \times 10^{-72}}$, post-inflationary thermal pair production is Boltzmann-suppressed below $e^{-2 M_{\mathrm{mon}}/V^{1/4}} = \mathbf{2.974 \times 10^{-40}}$, and collider `MoEDAL` exclusions (`3.9 TeV`) are cleared by **`14` orders of magnitude** (`9.47 × 10¹³×`).

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization Map

All algebraic and strict-order identities are formally proved in [`AharonovBohmDiracQuantizationAndMonopoleBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/AharonovBohmDiracQuantizationAndMonopoleBridge.lean) over generic `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` with zero global typeclass declarations:

| Section | Lean Theorem | Exact Cleared Statement |
| :--- | :--- | :--- |
| §1 | `aharonov_bohm_cooper_pair_flux_doubling` | `e * Phi_AB = h ∧ 2 * e * Phi_SC = h → Phi_AB = 2 * Phi_SC ∧ 0 < Phi_SC < Phi_AB` |
| §1 | `aharonov_bohm_integer_flux_shift_phase_invariance` | `Phi2 = Phi1 + n * Phi_AB → phi2 - phi1 = 2 * pi * n` |
| §1 | `tonomura_superconducting_toroid_half_period_phase_snap` | `Phi = k * Phi_SC → phi_AB = k * pi` (`0` / `pi` mod `2 pi`) |
| §2 | `dirac_schwinger_dual_coupling_lock` | `e * g = 2 * pi * hbar * c * n → 4 * alpha * alpha_g = n^2` |
| §2 | `dirac_charge_ratio_cleared` | `0 < e ∧ e * g = 2 * pi * hbar * c * n → 2 * alpha * g = n * e` |
| §2 | `dirac_weak_electric_forces_strong_magnetic_coupling` | `4 * alpha < 1 ∧ 1 ≤ n ∧ 4 * alpha * alpha_g = n^2 → 1 < alpha_g` |
| §2 | `dirac_schwinger_qed_numerical_lower_bounds` | `137 * alpha < 1 → 34 < alpha_g1 ∧ alpha_g2 = 4 * alpha_g1 ∧ 137 < alpha_g2` |
| §2 | `witten_effect_dyon_charge_and_strong_cp_lock` | `2 * pi * (q_e - n_e * e) = e * theta * n_m` and `theta = 0 → q_e = n_e * e` |
| §3 | `thooft_polyakov_bps_monopole_mass_hierarchy` | `4 * pi * v ≤ g_GUT * M_mon → M_X ≤ alpha_GUT * M_mon ∧ M_X < M_mon` (`40 * M_X ≤ M_mon`) |
| §3 | `inflationary_monopole_dilution_hierarchy` | `V_quarter ≤ M_X ∧ 40 * alpha_GUT ≤ 1 → V_quarter < M_mon ∧ 40 * V_quarter ≤ M_mon` |
| §4 | `monopole_flux_bound_tightening_chain`, `monopole_quarantine_honesty`, `aharonov_bohm_monopole_premises_constructive_nonvacuity_int`, `aharonov_bohm_dirac_witten_and_gut_monopole_master_capstone` | `F_IceCube < F_MACRO < F_Parker`, `F26 = OPEN`, constructive `ℤ` witness, and unified capstone |

---

## 3. Dual-Engine `128/120/85`-dps Certified Quantitative Tables

### 3.1 Aharonov–Bohm Flux Quanta & Dirac–Schwinger Strong-Dual Couplings

| Quantity | Formula | Certified `128/120`-dps Value | Significance |
| :--- | :--- | :--- | :--- |
| $\Phi_{\mathrm{AB}}$ | $h / e$ | `4.13566769692386e-15 Wb` | Single-electron AB flux quantum (exact SI 2019) |
| $\Phi_{\mathrm{SC}}$ | $h / (2e)$ | `2.06783384846193e-15 Wb` | Cooper-pair fluxoid (`Φ_AB = 2 Φ_SC` exact) |
| $\Delta\phi_{\mathrm{AB}}(\Phi_{\mathrm{SC}})$ | $e \Phi_{\mathrm{SC}} / \hbar$ | $\pi$ (`3.14159265358979 rad`) | `Tonomura+1986` exact `0 / π` fringe snap |
| $g_D / e$ ($n=1$) | $1 / (2\alpha)$ | `68.5179995868479` | Minimal Dirac magnetic-to-electric charge ratio |
| $\alpha_g(n=1)$ | $1 / (4\alpha)$ | `34.2589997934239` | `4,694.72×` stronger than QED $\alpha$ (non-perturbative) |
| $\alpha_g(n=2)$ | $1 / \alpha$ | `137.035999173696` | Schwinger dyon (`18,778.87×` stronger than $\alpha$) |
| $\alpha_g(n=3)$ | $9 / (4\alpha)$ | `308.330998140815` | Colorless GUT monopole ($n = 3$) |
| IceCube Yield | $(g_D n_{\mathrm{ice}}/e)^2$ | `8304.48×` muon | Matches IceCube 2022 PRL `~8300×` Cherenkov ratio |
| Witten Shift | $\theta / (2\pi)$ | `0` (exact) | Locked by QOU `#21866` Strong-CP ($\theta = 0$) |

### 3.2 QOU `#21778` 't Hooft–Polyakov GUT Monopole Mass Spectrum vs. `#21891` Inflation & `MoEDAL`

| QOU `#21778` GUT Chain | $M_{\mathrm{GUT}}$ [GeV] | $\alpha_{\mathrm{GUT}}^{-1}$ | $M_{\mathrm{mon}}^{\mathrm{BPS}} = M_{\mathrm{GUT}}/\alpha_{\mathrm{GUT}}$ [GeV] | $M_{\mathrm{mon}}/V^{1/4}_{N=55}$ | $M_{\mathrm{mon}}/3.9\;\mathrm{TeV}$ | $M_{\mathrm{mon}}/M_{\mathrm{Pl,red}}$ (`F26` OPEN) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **`Bidoublet_100__p45vR` (Headline)** | `8.24927e+15` | `44.7638` | **`3.69269e+17`** | **`45.51×`** | **`9.47e+13`** | `0.1516` |
| `Bidoublet_100__k15` | `8.24927e+15` | `44.6753` | `3.68538e+17` | `45.42×` | `9.45e+13` | `0.1513` |
| `Doublet_110__p45vR` | `4.86622e+15` | `44.1513` | `2.14850e+17` | `26.48×` | `5.51e+13` | `0.0882` |
| `HiggsPair_010__p54MWR` | `3.55492e+16` | `46.3614` | `1.64811e+18` | `203.10×` | `4.23e+14` | `0.6768` |

### 3.3 Quarantined Experimental Comparison Boundary (`fake_retirements = 0`)

| Experiment / Bound | Regime | Published Limit / Result | QOU Status |
| :--- | :--- | :--- | :--- |
| **`Tonomura et al. 1986`** (PRL 56, 792) | Nb-shielded toroidal AB holography | Binary `0 / π` phase shifts, leakage `< h/(200e)` | Exact algebraic match ($\phi_{\mathrm{AB}} = k\pi$) |
| **`Parker (1970)`** (ApJ 160, 383) | Galactic `~3 μG` B-field survival | $F_P \lesssim 1.0 \times 10^{-15}\;\mathrm{cm}^{-2}\,\mathrm{s}^{-1}\,\mathrm{sr}^{-1}$ | Cleared by $e^{-165}$ inflationary dilution |
| **`MACRO` (`Ambrosio+2002`)** (EPJC 25, 511) | Direct cosmic search, $4\times 10^{-5} < \beta < 1$ | $F < 1.4 \times 10^{-16}\;\mathrm{cm}^{-2}\,\mathrm{s}^{-1}\,\mathrm{sr}^{-1}$ (90% C.L.) | Cleared (`7.14×` tighter than Parker) |
| **`IceCube` (`Abbasi+2022`)** (PRL 128, 051101) | Relativistic Cherenkov, $0.750 < \beta < 0.995$ | $F < 2.0 \times 10^{-19}\;\mathrm{cm}^{-2}\,\mathrm{s}^{-1}\,\mathrm{sr}^{-1}$ (90% C.L.) | Cleared (`5000×` tighter than Parker, `700×` below MACRO) |
| **`MoEDAL` (`Acharya+2024`)** (PRL 133, 071803 + Run-2 pp) | LHC Pb–Pb Schwinger (`2–45 g_D`) & `13 TeV pp` (`1–10 g_D`) | $M > 80\;\mathrm{GeV}$ (Pb–Pb) & $M > 1.5\text{–}3.9\;\mathrm{TeV}$ (pp, 95% C.L.) | Cleared by `14` orders of magnitude (`9.47 × 10¹³×`) |

**Open Boundaries:** No magnetic monopole has been experimentally observed (`monopole_observed = false`). First-principles derivation of $G_N / M_{\mathrm{Pl}}$ (**`F26`**), entering only the sub-Planckian ratio $M_{\mathrm{mon}}/M_{\mathrm{Pl,red}}$, remains explicitly **OPEN** (`fake_retirements = 0`).

---

## Literature

- **P. A. M. Dirac (1931):** *Quantised singularities in the electromagnetic field*, Proc. Roy. Soc. Lond. A **133**, 60–72 (1931).
- **Y. Aharonov & D. Bohm (1959):** *Significance of electromagnetic potentials in the quantum theory*, Phys. Rev. **115**, 485–491 (1959).
- **J. Schwinger (1966):** *Magnetic charge and quantum field theory*, Phys. Rev. **144**, 1087–1093 (1966); *A magnetic model of matter*, Science **165**, 757–761 (1969).
- **E. N. Parker (1970):** *The origin of magnetic fields*, Astrophys. J. **160**, 383–404 (1970).
- **G. 't Hooft (1974):** *Magnetic monopoles in unified gauge theories*, Nucl. Phys. B **79**, 276–284 (1974).
- **A. M. Polyakov (1974):** *Particle spectrum in quantum field theory*, JETP Lett. **20**, 194–195 (1974) [Pis'ma Zh. Eksp. Teor. Fiz. **20**, 430 (1974)].
- **E. B. Bogomol'nyi (1976):** *Stability of classical solutions*, Sov. J. Nucl. Phys. **24**, 449–454 (1976); **M. K. Prasad & C. M. Sommerfield (1975):** Phys. Rev. Lett. **35**, 760–762 (1975).
- **E. Witten (1979):** *Dyons of charge $e\theta/2\pi$*, Phys. Lett. B **86**, 283–287 (1979).
- **A. Tonomura, N. Osakabe, T. Matsuda, T. Kawasaki, J. Endo, S. Yano, & H. Yamada (1986):** *Evidence for Aharonov–Bohm effect with magnetic field completely shielded from electron wave*, Phys. Rev. Lett. **56**, 792–795 (1986).
- **M. Ambrosio et al. (MACRO Collaboration) (2002):** *Final results of magnetic monopole searches with the MACRO experiment*, Eur. Phys. J. C **25**, 511–522 (2002), `arXiv:hep-ex/0207020`.
- **R. Abbasi et al. (IceCube Collaboration) (2022):** *Search for Relativistic Magnetic Monopoles with Eight Years of IceCube Data*, Phys. Rev. Lett. **128**, 051101 (2022), `arXiv:2109.13719`.
- **B. Acharya et al. (MoEDAL Collaboration) (2024):** *MoEDAL Search in the CMS Beam Pipe for Magnetic Monopoles Produced via the Schwinger Effect*, Phys. Rev. Lett. **133**, 071803 (2024), `arXiv:2402.15682`; and LHC Run-2 `13 TeV pp` highly-ionizing monopole searches (`1–10 g_D`, `M > 1.5–3.9 TeV`).
- **QOU Upstream Anchors:** `#21778` (`f26-dimensional-transmutation-and-induced-gravity.witness.json`), `#21866` (`f9-final-ribbon-bit-and-strong-cp.witness.json`), `#21891` (`inflation-starobinsky-higgs-and-bicep-keck-bridge.witness.json`), and Form C $\alpha$ (`quantum-metrology-and-alpha-recoil-bridge.witness.json`).
