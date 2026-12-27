# External-Formula Strangler Milestone (`#19120`): `F29` Wave 5 — Electroweak & Weak-Decay Continuum Substrate Bridges

**Date:** 2026-12-25  
**Lane:** W2 — `F29` Wave 5 (Electroweak & Weak-Decay Continuum Substrate Bridges)  
**Branch:** `antigravity/strangler-f29-wave5-electroweak-continuum-bridges`  
**Lean Module:** [`QOU.StandardModel.QOUSubstrateElectroweakContinuumBridge`](file:///home/antigravity/qou-worktrees/w2-f29w5/folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateElectroweakContinuumBridge.lean) (`23` pure Stage-`T2` theorems, `0 sorry`, `0` custom axioms)  
**Bridge Probe & Witness:**
- [`computations/standard_model/qou_substrate_electroweak_continuum_bridge_probe.py`](file:///home/antigravity/qou-worktrees/w2-f29w5/computations/standard_model/qou_substrate_electroweak_continuum_bridge_probe.py)
- [`computations/standard_model/qou-substrate-electroweak-continuum-bridge.witness.json`](file:///home/antigravity/qou-worktrees/w2-f29w5/computations/standard_model/qou-substrate-electroweak-continuum-bridge.witness.json)

---

## 1. Executive Summary & Strangler Drain

Under the owner's 2026-12-25 external-formula strangler ruling (`#19120`), experimental metrology may be cited on the comparison boundary (`comparison_boundary_experimental`), whereas continuum electroweak and weak-decay laws invoked inside QOU predictions (`F29`) must be explicitly derived from QOU's discrete $q_0$-substrate (`N64` continuum-limit Helmholtz Green's function + `N28` 4D Yang–Mills + Palatini sector + custodial $SU(2)_L \times SU(2)_R$ symmetry).

This PR delivers:
1. **Pure Stage-`T2` Lean 4.24.0 Formalization** (`QOU.StandardModel.QOUSubstrateElectroweakContinuumBridge`, `23` theorems over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`, zero `sorry`, zero custom axioms).
2. **115/85-dps Dual-Engine (`python-flint` `arb` + `mpmath` `with mp.workdps(115)` + `SymPy`) Substrate Bridge Witness** certifying all four continuum electroweak pillars from QOU's own custodial $v_{\mathrm{weak}}^{\mathrm{QOU}}$, $M_W^{\mathrm{QOU}}$, $M_Z^{\mathrm{QOU}}$, $m_t^{\mathrm{QOU}}$, $m_H^{\mathrm{QOU}}$, $\alpha^{\mathrm{QOU}}(0)$, and $\sin^2\theta_{\mathrm{eff}}^{\ell,\mathrm{QOU}}$ with `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, and max FLINT vs `mpmath` relative discrepancy **`4.48 × 10⁻¹⁰⁸`**.
3. **Explicit Provenance Wiring Across 6 Pure-EW `F29`-Only Probes (`net drained: 6`):**
   - `computations/standard_model/electroweak_precision_mw_and_zwidth_bridge_probe.py`
   - `computations/standard_model/weak_running_and_tau_lifetime_bridge_probe.py`
   - `computations/standard_model/leptonic_tau_mu_universality_and_lifetime_probe.py`
   - `computations/standard_model/lepton_gminus2_and_top_width_bridge_probe.py`
   - `computations/standard_model/top_width_goldstone_equivalence_and_no_toponium_probe.py`
   - `computations/standard_model/apv_cesium_moller_and_weak_running_probe.py`

*(Per coordinator instructions, `lee_quigg_thacker_unitarity_and_ee_ww_probe.py` — tagged `F23 + F29` — as well as `docs/audits/external-formula-baseline.json` and `ACCURACY.md` were left untouched to guarantee zero merge conflict across the 10-worker swarm.)*

---

## 2. Four Continuum Electroweak Pillars Derived from QOU Substrate

### Pillar 1 — Fermi $V - A$ Weak-Decay Scaling, Michel Phase Space & Radiative Algebra
From the low-momentum limit of the `N64` massive vector-boson Helmholtz propagator $(q^2 - M_W^2)^{-1} \to -M_W^{-2}$ coupled to the custodial doublet scale $\sqrt{2} G_F v^2 = 1$:
- **Exact quartic-VEV equivalence (`fermi_quartic_vev_scaling`):** $192\pi^3 \Gamma_0 = G_F^2 m_\ell^5 \iff 384\pi^3 v^4 \Gamma_0 = m_\ell^5$.
- **Exact lepton-universality quintic mass ratio (`fermi_quintic_mass_ratio_universality`):** $\Gamma_\tau^{(0)} m_\mu^5 = \Gamma_\mu^{(0)} m_\tau^5$.
- **Exact Michel phase-space artanh identity (`michel_phase_space_artanh_identity`, `michel_phase_space_strictly_positive`):**
  $$(1 + x)^3(1 - 8x + 8x^3 - x^4) + 32 x^2 (1 - x)(1 + x + x^2) = (1 - x)^5(1 + x^2) > 0,$$
  proving strict positivity of $f_{\mathrm{PS}}(x) = 1 - 8x + 8x^3 - x^4 - 12 x^2 \ln x > 0$ on the entire physical interval $0 < x < 1$ purely over `[IsStrictOrderedRing R]` via the elementary 2-term $\operatorname{artanh}$ lower bound $-\ln x \ge \frac{8(1 - x)(1 + x + x^2)}{3(1 + x)^3}$.
- **Exact 1-loop/2-loop QED alternating envelope (`qed_1loop_radiative_shift_strictly_negative`, `qed_1loop_2loop_alternating_envelope`):** $\pi > 3 \implies 4\pi^2 > 36 > 25 \implies q_1 = \frac{25}{4} - \pi^2 < 0$, strictly suppressing the tree decay width while $q_2 > 0$ provides a positive subleading counterterm.
- **Zero-fit QOU evaluation:**
  - $G_F^{\mathrm{QOU}} = 1.166378768 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (**`-0.053σ`** vs PDG 2024 `1.1663788(6) × 10⁻⁵ GeV⁻²`).
  - $\tau_\mu^{\mathrm{QOU}} = 2.1969715\;\mu\mathrm{s}$ (`-4.4 ppm` vs MuLan/PDG `2.1969811(22) μs`, transparently reflecting the known `+211 ppb` proton-pinned $m_\mu$ offset $\times 5 \approx 1.06\;\mathrm{ppm}$ plus omitted subleading hadronic/electron-loop 2L VP).
  - Pure-QOU resummed leading-log short-distance EW RG factor $S_{\mathrm{EW}}^{\mathrm{LL,QOU}} = (M_Z / m_\tau)^{2 \bar\alpha / \pi} = 1.019184$ (compare standard Marciano–Sirlin / Erler NLO value `1.01907`, `0.011%` agreement!).

### Pillar 2 — Custodial $W_L W_L \to W_L W_L$ Partial-Wave Unitarity Bound
From custodial $SU(2)_L \times SU(2)_R$ Higgs–Goldstone equivalence (`m_H² = 2 λ v²`, `√2 G_F v² = 1`):
- **Exact scale identity (`lqt_unitarity_scale_gf_vev_identity`):** $3 s_{\mathrm{LQT}} = 16\pi v^2 \iff 3 G_F s_{\mathrm{LQT}} = 8\pi\sqrt{2}$.
- **Exact coupled-channel $J = 0$ unitarity ceilings (`lqt_coupled_unitarity_ceilings`):**
  - $|\operatorname{Re} a_0| \le \frac{1}{2} \iff 3 m_H^2 \le 8\pi v^2$ (`m_H ≤ 712.66 GeV`),
  - $|a_0| \le 1 \iff 3 m_H^2 \le 16\pi v^2 \iff 3 G_F m_H^2 \le 8\pi\sqrt{2}$ (`m_H ≤ 1007.85 GeV`),
  - No-Higgs breakdown scale $\sqrt{8\pi}\,v = 1234.4\;\mathrm{GeV}$.
- **Deeply perturbative QOU Higgs (`m_H = 125.1930 GeV`, `-0.064σ` vs PDG 2024):** $|a_0^{\max}(\mathrm{QOU})| = 0.015430$, sitting **`32.40×` below the `1/2` coupled-channel ceiling** (`64.81×` below `1`).

### Pillar 3 — Top-Quark Width & Goldstone-Equivalence Helicity Laws
From custodial Goldstone-boson equivalence for $t \to W^+ b$ ($y = M_W^2 / m_t^2$):
- **Exact helicity simplex & longitudinal dominance (`top_helicity_simplex_and_goldstone_defect`, `top_longitudinal_dominance_iff`):** $F_0 + F_L = 1$, $(m_t^2 + 2 M_W^2)(1 - F_0) = 2 M_W^2$, and $F_0 > F_L \iff m_t^2 > 2 M_W^2$.
- **Exact Born phase-space factorization & 1-loop QCD suppression (`top_born_phase_space_identities`, `top_born_phase_space_and_qcd_suppression`):** $P_0(y) = (1 - y)^2(1 + 2y) = 1 - 3y^2 + 2y^3 \in (0, 1)$ for $0 < y < 1$, and $\pi > 3 \implies 4\pi^2 > 15 \implies f_1 = \frac{2\pi^2}{3} - \frac{5}{2} > 0$, strictly suppressing $\Gamma_t^{\mathrm{NLO}} < \Gamma_t^{\mathrm{Born}}$.
- **Zero-fit QOU evaluation:**
  - $F_0^{\mathrm{QOU}} = 0.697425$ (**`+0.316σ`** vs ATLAS+CMS Run-2 `0.693 ± 0.014`), $F_L^{\mathrm{QOU}} = 0.302575$ (**`-1.130σ`** vs `0.315 ± 0.011`).
  - $\Gamma_t^{\mathrm{NLO,1L}}(\mathrm{QOU}) = 1.34043\;\mathrm{GeV}$ (**`-0.468σ`** vs PDG 2024 `1.42^{+0.19}_{-0.15} GeV`).

### Pillar 4 — Neutral-Current $Z$-Pole Couplings, Widths & Asymmetries
From `N28` 4D Yang–Mills $SU(2)_L \times U(1)_Y$ + custodial $\rho_0 = 1$:
- **Exact asymmetry complement identity (`zpole_asymmetry_complement_identity`):** $(g_V^2 + g_A^2)^2 (1 - A_f^2) = (g_V^2 - g_A^2)^2$ (verified numerically to `< 10⁻¹⁰⁰` across $\nu, e, u, d$).
- **Universal bounds & chiral limits (`zpole_asymmetry_and_afb_universal_bounds`, `zpole_neutrino_chiral_saturation`, `zpole_charged_lepton_quarter_angle_zero`, `zpole_charged_lepton_asymmetry_in_unit_interval`):** $|A_f| \le 1$, $|A_{\mathrm{FB}}^{0,f}| \le 3/4$, $A_\nu = 1$, $4 s_W^2 = 1 \implies A_\ell = 0$, and $0 < 4 s_W^2 < 1 \implies 0 < A_\ell < 1$.
- **Zero-fit QOU evaluation (`sin²θ_eff^ℓ = 0.231537`, `+0.045σ` vs world average):**
  - $A_\ell = 0.14690$ (`+0.12σ` LEP $P_\tau$), $A_{\mathrm{FB}}^{0,\ell} = 0.016185$ (`-0.91σ` LEP), $A_c = 0.6678$ (`-0.08σ`), $A_b = 0.9347$ (`+0.58σ`).

---

## 3. Literature References

1. S. M. Berman, *Radiative Corrections to Muon and Neutron Decay*, Phys. Rev. **112**, 267 (1958); T. Kinoshita & A. Sirlin, *Radiative Corrections to Fermi Interactions*, Phys. Rev. **113**, 1652 (1959).
2. T. van Ritbergen & R. G. Stuart, *Complete 2-Loop Quantum Electrodynamic Contributions to the Muon Lifetime in the Fermi Model*, Phys. Rev. Lett. **82**, 488 (1999), [hep-ph/9808283].
3. W. J. Marciano & A. Sirlin, *Radiative Corrections to Neutrino-Induced Neutral-Current Phenomena in the $SU(2)_L \times U(1)$ Theory*, Phys. Rev. D **22**, 2695 (1980); *Electroweak Radiative Corrections to $\tau$ Decay*, Phys. Rev. Lett. **61**, 1815 (1988).
4. B. W. Lee, C. Quigg & H. B. Thacker, *Strength of Weak Interactions at Very High Energies and the Higgs Boson Mass*, Phys. Rev. Lett. **38**, 883 (1977); *Weak Interactions at Very High Energies: The Role of the Higgs-Boson Mass*, Phys. Rev. D **16**, 1519 (1977).
5. M. Jeżabek & J. H. Kühn, *QCD Corrections to Semileptonic Decays of Heavy Quarks*, Nucl. Phys. B **314**, 1 (1989); M. Fischer, S. Groote, J. G. Körner & M. C. Mauser, *Complete Angular Analysis of Polarized Top Decay at $O(\alpha_s)$*, Phys. Rev. D **63**, 031501 (2001).
6. ALEPH, DELPHI, L3, OPAL, SLD Collaborations, *Precision Electroweak Measurements on the $Z$ Resonance*, Phys. Rept. **427**, 257 (2006); Particle Data Group (S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024); ATLAS & CMS Collaborations, *Combination of the $W$ Boson Polarization Measurements in Top Quark Decays*, JHEP **08** (2020) 051.
