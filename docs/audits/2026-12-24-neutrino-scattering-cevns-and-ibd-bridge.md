# Gap #9 Wave-7 Audit: Zero-Fit Neutrino Detection Cross Sections — Reactor IBD, COHERENT `CEvNS` & Elastic $\nu_{e,\mu} e^-$ Scattering Bridge

**Date:** 2026-12-24  
**Branch:** `antigravity/gap9-wave7-cevns-ibd-neutrino-scattering`  
**Status:** Complete, zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`), 115/85-dps `python-flint` Arb + `flint.acb.integral` certified (`< 10⁻¹⁰⁰` ball radius), pure Stage-`T2` Lean 4.24.0 verified (`0 sorry`, `0` custom axioms, `0` warnings, `0/0/0` lint).

---

## 1. Executive Summary

This Wave-7 study unites seven merged QOU zero-fit electroweak and nuclear closures on the single proton-anchored deformation parameter $q_0$ to predict all three flagship low-energy neutrino detection cross sections:

1. **Reactor Inverse Beta Decay ($\bar{\nu}_e + p \to e^+ + n$, Vogel & Beacom 1999):**
   - Exact relativistic kinematic threshold $E_{\mathrm{th}} = \Delta m_{np} + m_e + \frac{(\Delta m_{np} + m_e)^2}{2 m_p}$: Pathway A1 (`#18915`) gives **`1.8060997 MeV`** (`+35.44 eV`, `+0.00196%` vs CODATA `1.8060643 MeV`), collapsing pre-swarm `R2`'s `-17.27 keV` (`-0.956%`) error by **`487.5×`**.
   - Zero-fit QOU custodial $\sigma=-1$ $G_F$ (`#18946`) + Bring-curve Stage 3A $|V_{ud}|$ (`#18921`) + QOU Weinberg $\ln 3$ $\Delta_R^V$ (`#18907`) + Cloudy Bag $g_A = 1.26562$ (`#18924`) gives $\sigma_0 = \mathbf{9.51681 \times 10^{-44}\;\mathrm{cm}^2/\mathrm{MeV}^2}$ vs Vogel & Beacom (1999) **`9.52 × 10⁻⁴⁴`** (**`-0.0335%`!**).
   - Exact Vogel–Beacom IBD–neutron-lifetime master cancellation product $\tau_n \cdot \sigma_{\mathrm{IBD}}^{(0)}(E_\nu) = \frac{2\pi^2\hbar(\hbar c)^2}{m_e^5 f_R(n)} p_e E_e$ eliminates $G_F^2 |V_{ud}|^2 (1 + 3 g_A^2)(1 + \Delta_R^V)$ identically (certified to `< 10⁻¹⁰⁰` via 115-dps `flint.arb`).
2. **Coherent Elastic Neutrino–Nucleus Scattering (`CEvNS`, COHERENT `40Ar`, `72Ge`, `127I`, `133Cs`):**
   - QOU's zero-fit low-$Q^2$ running weak mixing angle $\sin^2\theta_W(0) = 0.23864638$ (`#18969`) yields proton weak charge $1 - 4\sin^2\theta_W(0) = 0.0454145$ (**`22.02×` proton suppression** relative to the neutron), locking all four COHERENT targets into the exact $N^2$-coherence band $Q_W^2/N^2 \in [0.927, 0.937]$.
   - Exact Helm form-factor total cross sections at $\pi$-DAR $E_\nu = 29.79\;\mathrm{MeV}$ certified to `< 10⁻¹⁰⁰ cm²` via `flint.acb.integral`, using QOU's zero-fit FCC droplet neutron skins $\Delta r_{np}$ (`#18936`, `0.077–0.152 fm`), cleanly quantifying the `-0.46%` (`40Ar`) to `-1.30%` (`133Cs`) neutron-skin rate suppression.
3. **Elastic $\nu_{e,\mu} e^-$ Scattering (Borexino & CHARM-II):**
   - Exact algebraic Window Theorem proved over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`: the strict four-channel hierarchy $\sigma(\nu_e e) > \sigma(\bar{\nu}_e e) > \sigma(\nu_\mu e) > \sigma(\bar{\nu}_\mu e)$ holds **if and only if** $\frac{1}{8} < \sin^2\theta_W(0) < \frac{1}{4}$, strictly satisfied by QOU's `0.238646`.
   - Zero-fit QOU slopes match CHARM-II (1994) within `< 0.7σ` across every observable: $\sigma(\nu_\mu e)/E = 1.504 \times 10^{-45}\;\mathrm{cm}^2/\mathrm{MeV}$ vs `1.53(5)` (`-0.52σ`), $\sigma(\bar{\nu}_\mu e)/E = 1.374 \times 10^{-45}$ vs `1.34(5)` (`+0.68σ`), and $R_\mu = 1.095$ vs `1.14(8)` (`-0.56σ`), plus Borexino $^7\mathrm{Be}$ (`862 keV`) $\sigma(\nu_e e) = 6.067 \times 10^{-45}\;\mathrm{cm}^2$.

---

## 2. Detailed Comparison Tables

### 2.1 COHERENT `CEvNS` Targets at $E_\nu = 29.79\;\mathrm{MeV}$ ($\pi$-DAR)

| Target | $(Z, N)$ | $Q_W(Z, N)$ | $Q_W^2 / N^2$ | QOU $\Delta r_{np}$ (fm) | $\sigma_{\mathrm{pt}}$ ($10^{-39}\;\mathrm{cm}^2$) | $\sigma_{\mathrm{Helm}}$ ($10^{-39}\;\mathrm{cm}^2$) | Skin Shift |
|---|---|---|---|---|---|---|---|
| **`40Ar`** | $(18, 22)$ | `21.1825` | `0.9271` | `0.0770` | `1.6786` | **`1.4863`** | `-0.463%` |
| **`72Ge`** | $(32, 40)$ | `38.5467` | `0.9287` | `0.0917` | `5.5585` | **`4.7031`** | `-0.660%` |
| **`127I`** | $(53, 74)$ | `71.5930` | `0.9360` | `0.1446` | `19.1745` | **`15.2123`** | `-1.226%` |
| **`133Cs`** | $(55, 78)$ | `75.5022` | `0.9370` | `0.1519` | `21.3257` | **`16.8114`** | `-1.304%` |

*(CsI average at $29.79\;\mathrm{MeV}$: $16.012 \times 10^{-39}\;\mathrm{cm}^2$, with form-factor suppression $0.791\times$ relative to point-like coherent scattering.)*

### 2.2 Elastic $\nu_{e,\mu} e^-$ Scattering Channels at QOU $\sin^2\theta_W(0) = 0.238646$

| Channel | Chiral Weight $(c_1^2 + c_2^2/3)$ | QOU $\sigma/E_\nu$ ($10^{-45}\;\mathrm{cm}^2/\mathrm{MeV}$) | Benchmark | Pull |
|---|---|---|---|---|
| $\nu_e + e^-$ | `0.56463` | **`9.7293`** | Borexino $^7\mathrm{Be}$ `862 keV`: $\sigma = 6.067 \times 10^{-45}\;\mathrm{cm}^2$ | Exact CC+NC |
| $\bar{\nu}_e + e^-$ | `0.23884` | **`4.1155`** | Reactor $\bar{\nu}_e e^-$ | Strict hierarchy |
| $\nu_\mu + e^-$ | `0.08730` | **`1.5042`** | CHARM-II (1994): `1.53 ± 0.05` | **`-0.52σ`** |
| $\bar{\nu}_\mu + e^-$ | `0.07973` | **`1.3738`** | CHARM-II (1994): `1.34 ± 0.05` | **`+0.68σ`** |
| Ratio $R_\mu = \sigma(\nu_\mu e)/\sigma(\bar{\nu}_\mu e)$ | — | **`1.0949`** | CHARM-II (1994): `1.14 ± 0.08` | **`-0.56σ`** |

---

## 3. Formal Verification & QA Summary

- **Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoScatteringCEvNSAndIBDBridge.lean` (registered in `QOU.lean`) — **20 declarations** (8 defs + 12 theorems, pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, targeted Mathlib imports, `0 sorry`, `0` custom axioms, `0` warnings, `0/0/0` lint, `0` half-power hits, `LEAN_COMPILE_OK`).
- **Probe & Witness:** `computations/standard_model/neutrino_scattering_cevns_and_ibd_bridge_probe.py` $\to$ `neutrino-scattering-cevns-and-ibd-bridge.witness.json` — **`14/14` assertions passing**, `115`-dps `flint.arb` + `flint.acb.integral` (`< 10⁻¹⁰⁰`), `0` float64, `0` non-exact compute hits, strict 2-step `producerSha` verified.

---

## 4. Literature References

1. **P. Vogel & J. F. Beacom**, *Angular distribution of neutron inverse beta decay, $\bar{\nu}_e + p \to e^+ + n$*, Phys. Rev. D **60**, 053003 (1999).
2. **A. Strumia & F. Vissani**, *Precise quasielastic neutrino/nucleon cross-section*, Phys. Lett. B **564**, 42 (2003).
3. **D. Z. Freedman**, *Coherent effects of a weak neutral current*, Phys. Rev. D **9**, 1389 (1974).
4. **D. Akimov et al. (COHERENT Collaboration)**, *Observation of Coherent Elastic Neutrino-Nucleus Scattering*, Science **357**, 1123 (2017).
5. **D. Akimov et al. (COHERENT Collaboration)**, *First Measurement of Coherent Elastic Neutrino-Nucleus Scattering on Argon*, Phys. Rev. Lett. **126**, 012002 (2021).
6. **D. Akimov et al. (COHERENT Collaboration)**, *Measurement of the Coherent Elastic Neutrino-Nucleus Scattering Cross Section on CsI by COHERENT*, Phys. Rev. Lett. **129**, 081801 (2022).
7. **S. Adamski et al. (COHERENT Collaboration)**, *First detection of coherent elastic neutrino-nucleus scattering on germanium*, Phys. Rev. Lett. **134**, 231801 (2025).
8. **R. H. Helm**, *Inelastic and Elastic Scattering of 187-MeV Electrons from Selected Even-Even Nuclei*, Phys. Rev. **104**, 1466 (1956).
9. **P. Vilain et al. (CHARM-II Collaboration)**, *Precision measurement of electroweak parameters from the scattering of muon-neutrinos on electrons*, Phys. Lett. B **335**, 246 (1994).
10. **M. Agostini et al. (Borexino Collaboration)**, *Comprehensive measurement of $pp$-chain solar neutrinos*, Nature **562**, 505 (2018); Phys. Rev. D **100**, 082004 (2019).
11. **J. Erler & R. Ferro-Hernández**, *Weak Mixing Angle in the Thomson Limit*, JHEP **03**, 196 (2018).
12. **Particle Data Group (S. Navas et al.)**, *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
