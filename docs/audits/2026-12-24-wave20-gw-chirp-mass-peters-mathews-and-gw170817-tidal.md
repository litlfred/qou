# Wave-20 Audit: Zero-Fit Gravitational-Wave Chirp Mass, Peters–Mathews Quadrupole Decay & GW170817 5PN Tidal Dephasing Bridge

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave20-gw-chirp-mass-peters-mathews-and-gw170817-tidal`
- **Status:** Stage-T2 Certified (`fitted_parameters = 0`, `selected = "none"`)
- **Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/GWChirpMassPetersMathewsAndTidalBridge.lean` (registered in `QOU.lean`, **18/18** `[CommRing R]` / `[IsStrictOrderedRing K]` theorems, `0 sorry`, `0` warnings, standard axioms only)
- **Certified Producer & 85-dps Witness:**
  - `computations/standard_model/gw_chirp_mass_peters_mathews_and_tidal_bridge_probe.py` (105-dps internal `flint.arb` + exact SymPy, zero float64, zero `math` module, zero global precision mutation)
  - `computations/standard_model/gw-chirp-mass-peters-mathews-and-tidal-bridge.witness.json` (**20/20** assertions passed, strict 2-step `scriptCommitSha`)

---

## 1. Executive Summary

Wave-20 bridges QOU's gravitational sector (`#18974` $G_N, T_\odot = G M_\odot / c^3$, `#19018` GW150914 black-hole ringdown) and QOU's unified nuclear RMF neutron-star equation-of-state witnesses (`#18975`, Boguta–Bodmer RMF, and `#19020` hyperon-stabilized RMF) into **gravitational-wave inspiral dynamics, binary-pulsar quadrupole orbital decay, and GW170817 5PN tidal dephasing** at strictly zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`).

### Pillar 1 — Exact Chirp Mass, Peters–Mathews Quadrupole Decay & Inspiral Invariants
- **Exact Mass-Ratio & Chirp-Mass Ceilings (Theorems 1–5):**
  - $(m_1 + m_2)^2 (1 - 4\eta) = (m_1 - m_2)^2 \ge 0 \implies 4\eta \le 1$ (equality iff $m_1 = m_2$),
  - $64 \mathcal{M}_c^5 \le M^5$ ($\mathcal{M}_c \le 2^{-6/5} M$, strictly implying $32\mathcal{M}_c^5 < M^5$, with equality $64\mathcal{M}_c^5 = M^5$ iff $m_1 = m_2$).
- **Peters–Mathews (1963) Binary-Pulsar Tests (Theorems 6–8):**
  - Eccentricity enhancement $f(e) = \frac{96 + 292 e^2 + 37 e^4}{96 (1 - e^2)^{7/2}} > 1$ strictly for all $0 < e < 1$:
    - **Hulse–Taylor PSR B1913+16** ($e = 0.617134$): $f(e) = \mathbf{11.8568}$, $\dot P_b^{\mathrm{GR}} = \mathbf{-2.40210 \times 10^{-12}\;\mathrm{s/s}}$ (vs Weisberg & Huang 2016 `-2.40263(5) × 10⁻¹²`).
    - **Double Pulsar PSR J0737-3039A/B** ($e = 0.087777023$): $f(e) = \mathbf{1.051540}$, $\dot P_b^{\mathrm{GR}} = \mathbf{-1.247810 \times 10^{-12}\;\mathrm{s/s}}$ vs Kramer et al. (2021) `-1.247752(79) × 10⁻¹²` (**`obs/GR = 0.999953`**, **`-0.74σ`** on a `0.0063%` GR test!).
- **LIGO/Virgo Chirp & Universal Quadrupole Invariants (Theorems 9–10):**
  - Exact parameter-free invariants $8 \dot f_{\mathrm{GW}} \tau_c = 3 f_0$ and $5 N_{\mathrm{cyc}} = 8 f_0 \tau_c$ verified to $< 10^{-95}$:
    - **GW170817** ($\mathcal{M}_c^{\mathrm{det}} = 1.1977\,M_\odot$, from $f_0 = 30\;\mathrm{Hz}$): $\tau_c = \mathbf{55.125\;\mathrm{s}}$, $N_{\mathrm{cyc}} = \mathbf{2646.0}$ GW cycles.
    - **GW150914** ($\mathcal{M}_c^{\mathrm{det}} = 30.5\,M_\odot$, from $f_0 = 35\;\mathrm{Hz}$): $\tau_c = \mathbf{0.1658\;\mathrm{s}}$, $N_{\mathrm{cyc}} = \mathbf{9.28}$ GW cycles ($> 330\times$ shorter inspiral than GW170817).

### Pillar 2 — GW170817 5PN Tidal Deformability $\tilde\Lambda$ & Love-Number Dephasing (`#18975`, Boguta–Bodmer, `#19020`)
- **Exact Flanagan–Hinderer / Favata Algebraic Laws (Theorems 11–18):**
  - Equal-mass identity: $m_1 = m_2 > 0, \Lambda_1 = \Lambda_2 = \Lambda \implies \tilde\Lambda = \Lambda$ identically ($16 \cdot 26 / (13 \cdot 32) = 1$).
  - Exact stationary-phase reconciliation between Favata (2014) frequency-domain SPA phase $\Delta\Psi_{\mathrm{SPA}}^{\mathrm{tidal}}(f) = -\frac{117}{256\eta} \tilde\Lambda x^{5/2}$ and time-domain GW phase $\Delta\phi_{\mathrm{GW}}^{\mathrm{tidal}}(f) = -\frac{39}{32\eta} \tilde\Lambda x^{5/2}$ (equal-mass $-\frac{39}{8}\tilde\Lambda x^{5/2}$):
    $$8 \Delta\Psi_{\mathrm{SPA}}^{\mathrm{tidal}} = 3 \Delta\phi_{\mathrm{GW}}^{\mathrm{tidal}} < 0.$$
  - Exact black-hole tidal Love-number vanishing ($\Lambda_1 = \Lambda_2 = 0 \implies \tilde\Lambda^{\mathrm{BBH}} = 0 \implies \Delta\Psi_{\mathrm{SPA}}^{\mathrm{BBH}} = \Delta\phi_{\mathrm{GW}}^{\mathrm{BBH}} = 0$).
- **All Six Merged QOU RMF Arms Strictly Clear LIGO/Virgo GW170817 Low-Spin $\tilde\Lambda \le 720$ (`selected = "none"`):**

| QOU RMF Arm | Source | $M_{\max}\;(M_\odot)$ | $\tilde\Lambda = \Lambda_{1.4}$ | $\Delta\phi_{\mathrm{GW}}(1\;\mathrm{kHz})\;[\mathrm{rad}]$ | $\Delta\Psi_{\mathrm{SPA}}(1\;\mathrm{kHz})\;[\mathrm{rad}]$ |
|---|---|---:|---:|---:|---:|
| `bb_vac_stable_zeta_h0_hp_invq0` | `#19020` | `2.035` | `244.54` | `-6.189` | `-2.321` |
| `bb_vac_stable_zeta_eta_hp_zm` ($\phi_{2/9}$) | `#19020` | `2.062` | **`293.95`** | **`-7.440`** | **`-2.790`** |
| `zm1_nonlinear_qou_rho` | `#18975` | `1.800` | `388.80` | `-9.840` | `-3.690` |
| `exp_nonlinear_qou_rho` | `#18975` | `2.036` | `555.47` | `-14.059` | `-5.272` |
| `bb_vac_stable_zeta_h0_hp_invq0` | Boguta–Bodmer | `2.036` | **`575.45`** | **`-14.564`** | **`-5.462`** |
| `qmc_bag_qou_rho` | `#18975` | `2.064` | `617.78` | `-15.636` | `-5.863` |
| **BBH Benchmark (GR Love = 0)** | Exact GR | — | **`0`** | **`0`** | **`0`** |

---

## 2. Lean 4.24.0 Formalization Inventory

All 18 theorems in `QOU.StandardModel.GWChirpMassPetersMathewsAndTidalBridge` compile with zero warnings, zero `sorry`, and standard axioms (`propext`, `Classical.choice`, `Quot.sound`) only:

1. `symmetric_mass_ratio_deficit_identity`
2. `symmetric_mass_ratio_le_quarter_iff_equal`
3. `chirp_mass_ceiling_exact_64`
4. `chirp_mass_equal_mass_saturation`
5. `chirp_mass_exchange_symmetry`
6. `peters_mathews_numerator_strictly_above_circular`
7. `peters_mathews_eccentric_exceeds_circular`
8. `peters_mathews_numerator_strictly_monotone`
9. `chirp_coalescence_invariant_product`
10. `inspiral_cycle_count_coalescence_identity`
11. `tidal_deformability_equal_mass_identity`
12. `tidal_deformability_exchange_symmetry`
13. `tidal_deformability_bh_love_vanishing`
14. `tidal_deformability_strict_positivity`
15. `tidal_deformability_monotone_in_love_numbers`
16. `tidal_5pn_phase_spa_vs_timedomain_exact_ratio`
17. `tidal_5pn_phase_equal_mass_negative`
18. `tidal_5pn_phase_bbh_vanishing`

---

## 3. Literature References

1. P. C. Peters and J. Mathews, *"Gravitational Radiation from Point Masses in a Keplerian Orbit,"* Phys. Rev. **131**, 435–440 (1963); P. C. Peters, Phys. Rev. **136**, B1224–B1232 (1964).
2. J. M. Weisberg and Y. Huang, *"Relativistic Measurements from Timing the Binary Pulsar PSR B1913+16,"* Astrophys. J. **829**, 55 (2016), arXiv:1606.02744.
3. M. Kramer et al., *"Strong-Field Gravity Tests with the Double Pulsar,"* Phys. Rev. X **11**, 041050 (2021), arXiv:2112.06795.
4. É. É. Flanagan and T. Hinderer, *"Constraining neutron-star tidal Love numbers with gravitational-wave detectors,"* Phys. Rev. D **77**, 021502(R) (2008), arXiv:0709.1915.
5. J. Vines, É. É. Flanagan, and T. Hinderer, *"Post-1-Newtonian tidal effects in the gravitational waveform from binary inspirals,"* Phys. Rev. D **83**, 084051 (2011), arXiv:1101.1673.
6. M. Favata, *"Systematic parameter errors in inspiraling neutron star binaries,"* Phys. Rev. Lett. **112**, 101101 (2014), arXiv:1310.8288.
7. T. Binnington and E. Poisson, *"Relativistic theory of tidal Love numbers,"* Phys. Rev. D **80**, 084018 (2009); T. Damour and A. Nagar, Phys. Rev. D **80**, 084035 (2009).
8. LIGO Scientific and Virgo Collaborations (B. P. Abbott et al.), *"Observation of Gravitational Waves from a Binary Black Hole Merger,"* Phys. Rev. Lett. **116**, 061102 (2016), arXiv:1602.03837.
9. LIGO Scientific and Virgo Collaborations (B. P. Abbott et al.), *"GW170817: Observation of Gravitational Waves from a Binary Neutron Star Inspiral,"* Phys. Rev. Lett. **119**, 161101 (2017), arXiv:1710.05832.
10. LIGO Scientific and Virgo Collaborations (B. P. Abbott et al.), *"Properties of the Binary Neutron Star Merger GW170817,"* Phys. Rev. X **9**, 011001 (2019), arXiv:1805.11579.
