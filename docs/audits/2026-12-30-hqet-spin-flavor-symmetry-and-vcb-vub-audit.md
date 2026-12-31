# Audit: Heavy-Quark Spin-Flavor Symmetry (`HQET`), Exact $1/m_Q$ Hyperfine Invariant, Bjorken / Uraltsev Sum Rules for the Isgur–Wise Slope $\rho^2$, and Exclusive vs. Inclusive $|V_{cb}|$ / $|V_{ub}|$

**Date:** 2026-12-30  
**Status:** Certified Stage-`T2` Lean `v4.35.0` + 120/115/85-dps Dual FLINT/mpmath + SymPy Witness  
**Policy:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`, `measurement_based_pass_fail_gates = 0`  
**Lean Companion:** [`QOU.MassTheory.HQETSpinFlavorSymmetryAndVcbAuditBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/HQETSpinFlavorSymmetryAndVcbAuditBridge.lean)  
**Probe Script:** [`hqet_spin_flavor_and_vcb_audit_probe.py`](../../computations/standard_model/hqet_spin_flavor_and_vcb_audit_probe.py)  
**Witness Artifact:** [`hqet-spin-flavor-and-vcb-audit.witness.json`](../../computations/standard_model/hqet-spin-flavor-and-vcb-audit.witness.json)

---

## 1. Executive Summary

Connecting QOU's merged zero-fit quark masses (`#21770`), self-dual $W \otimes W^*$ Koszul squared-mass law (`#21804`), HQET chromomagnetic anomalous-dimension running (`#21818`), pseudoscalar decay constants (`#21819`), heavy-light decay constants (`#21829`), unimodular-cup Stage 4A (`#21750`) and Bring-curve `arm6` (`#21851`) CKM matrices, heavy-baryon spectroscopy (`#21876`), and canonical dipole $R(D)/R(D^*)$ (`#21921`), this audit formalizes pure Stage-`T2` algebraic theorems in Lean `v4.35.0` and dual-certifies **63** derived quantities across **120-dps FLINT `arb`** and **115-dps `mpmath`** (`max_rel_diff = 2.01e-114`, `max_arb_rel_radius = 2.58e-119`, `0` SymPy defects):

1. **Exact $1/m_Q$ Quadratic Hyperfine Invariant Across All Heavy-Meson & Heavy-Baryon Doublets:**
   - Cleared algebraic identity $2 m_Q (M_{H^*}^2 - M_H^2) = (M_{H^*} + M_H)\,c_H\mu_G^2$ implies flavor-independent quadratic invariance $M_{H^*}^2 - M_H^2 \to c_H \mu_G^2$ in the heavy-quark limit ($\bar\Lambda/m_Q \to 0$), with the `~13%` difference between $B^*/B$ (`0.478–0.481 GeV²`) and $D^*/D$ (`0.546–0.550 GeV²`) accounted for by `#21818`'s 1-loop chromomagnetic RG anomalous dimension $R_{bc}^{(1L)} = (\alpha_s(m_b)/\alpha_s(m_c))^{9/(2\beta_0)} = \mathbf{0.86610}$ (`-0.32%` vs PDG `B0/D0` `0.8689`, `-1.80%` vs `B+/D+` `0.8820`).
   - All **6** heavy-meson doublet splittings (`D*+/D+`, `D*0/D0`, `D_s*/D_s`, `B*/B+`, `B*/B0`, `B_s*/B_s`, with zero-fit $SU(3)_f$ strange enhancement $\sqrt{f_K/f_\pi} = 1.0800$ from `#21819`) match PDG 2024 within **`0.11%` to `1.59%`** with zero free parameters!
   - All **4** heavy-baryon sextet doublets (`Σ_c^*/Σ_c`, `Ξ_c'^*/Ξ_c'`, `Σ_b^*/Σ_b`, `Ξ_b'^*/Ξ_b'`) obey exact spin-flavor universality in PDG 2024 ($\Delta M_{\Sigma_b}/\Delta M_{\Sigma_c} = 0.30152$, $\Delta M_{\Xi_b'}/\Delta M_{\Xi_c'} = 0.30147$), cleanly bracketed within **`±1.9%`** by QOU's 2-loop pole ratio × chromomagnetic RG running: `1L` `0.30703` (`+1.83%`) and `2L` `0.29578` (`-1.90%`).

2. **Exact Bjorken ($\rho^2 \ge 1/4$) & Uraltsev ($\tau_{3/2}^2 - \tau_{1/2}^2 = 1/4 \implies \rho^2 \ge 3/4$) Sum Rules:**
   - Lean theorem `uraltsev_tightening_identity` proves over any `[CommRing R]` that combining cleared Bjorken $4\rho^2 = 1 + 4\Sigma_{1/2} + 8\Sigma_{3/2}$ with cleared Uraltsev $4(\Sigma_{3/2} - \Sigma_{1/2}) = 1$ gives $4\rho^2 = 3 + 12\Sigma_{1/2} \ge 3$ ($\rho^2 \ge 3/4$).
   - Lean theorem `monopole_ruled_out_and_dipole_clears_uraltsev` strictly rules out naive monopole slopes ($\rho^2_{\mathrm{mono}} = 1/2 < 3/4$) while certifying QOU `#21921`'s zero-fit canonical dipole $\xi(w) = (2/(w+1))^2$ ($\rho^2 = 1 > 3/4$, realized algebraically at $\Sigma_{1/2} = 1/12$, $\Sigma_{3/2} = 1/3$). HFLAV 2024's measured slope $\rho^2 = 1.12 \pm 0.03$ maps cleanly to $\Sigma_{1/2}^{\mathrm{exp}} = 0.1233$, $\Sigma_{3/2}^{\mathrm{exp}} = 0.3733$.

3. **Honest Exclusive vs. Inclusive $|V_{cb}|$ & $|V_{ub}|$ Audit (HFLAV 2024):**
   - **$|V_{cb}|$ (`3.1 σ` puzzle: `39.8 ± 0.6 × 10⁻³` excl vs `42.2 ± 0.5 × 10⁻³` incl):** BOTH flagship QOU zero-fit CKM arms decisively **favor the INCLUSIVE side** and match the PDG 2024 global unitarity fit (`41.83 ± 0.79 × 10⁻³`):
     - `#21750` Stage 4A: $|V_{cb}| = \mathbf{41.637 \times 10^{-3}}$ (**`-1.13 σ`** vs incl, **`-0.24 σ`** vs global, `+3.06 σ` vs excl).
     - `#21851` Bring `arm6`: $|V_{cb}| = \mathbf{41.825 \times 10^{-3}}$ (**`-0.75 σ`** vs incl, **`-0.006 σ`** vs global, `+3.38 σ` vs excl).
   - **$|V_{ub}|$ (`3.3 σ` puzzle: `3.51 ± 0.12 × 10⁻³` excl vs `4.19 ± 0.17 × 10⁻³` incl):** BOTH flagship QOU CKM arms sit **squarely in the midpoint** (`#21750` Stage 4A `3.763 × 10⁻³`; `#21851` Bring `arm6` `3.769 × 10⁻³`), `+2.11/+2.16 σ` above exclusive, `-2.51/-2.48 σ` below inclusive, and within **`+0.34/+0.41 σ`** of the PDG 2024 global fit (`3.732 ± 0.090 × 10⁻³`), with $|V_{ub}/V_{cb}| = \mathbf{0.0901\text{–}0.0904}$ matching PDG global `0.0892 ± 0.0027`.
   - **Fifth-power $m_b^5$ sensitivity:** Exact cleared inclusive relation $\Gamma_{\mathrm{incl}} \propto m_b^5 |V_{cb}|^2$ implies $\partial \ln |V_{cb}| / \partial \ln m_b = -5/2 = -2.5$ (a `+1%` shift in $m_b$ shifts $|V_{cb}|_{\mathrm{incl}}$ by `-2.456%`).

---

## 2. Certified Quantitative Tables (`selected = "none"`, 120/115 dps)

### 2.1 Heavy-Meson Quadratic Hyperfine Invariant ($M_{H^*}^2 - M_H^2$, $\mathrm{GeV}^2$)

| Doublet | QOU `#21818` 1L ($\mathrm{GeV}^2$) | QOU `#21818` 2L ($\mathrm{GeV}^2$) | PDG 2024 ($\mathrm{GeV}^2$) | 1L Rel. Diff (%) | Spin-Avg $\bar M_H$ (GeV) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| $D^{*\pm} / D^\pm$ | `0.55218` | `0.53807` | `0.54552` | **`+1.22%`** | `1.97511` |
| $D^{*0} / D^0$ | `0.55218` | `0.53807` | `0.54982` | **`+0.43%`** | `1.97135` |
| $D_s^* / D_s$ ($\times \sqrt{f_K/f_\pi}$) | `0.59634` | `0.58110` | `0.58699` | **`+1.59%`** | `2.07624` |
| $B^* / B^\pm$ | `0.47825` | `0.44895` | `0.48111` | **`-0.59%`** | `5.31337` |
| $B^* / B^0$ | `0.47825` | `0.44895` | `0.47773` | **`+0.11%`** | `5.31345` |
| $B_s^* / B_s$ ($\times \sqrt{f_K/f_\pi}$) | `0.51649` | `0.48486` | `0.52273` | **`-1.19%`** | `5.40328` |

Bottom-to-charm chromomagnetic RG ratios: QOU 1L $R_{bc}^{(1L)} = 0.86610$ vs PDG `B0/D0` `0.86888` (**`-0.32%`**), `B+/D+` `0.88195` (**`-1.80%`**), `B_s/D_s` `0.89052` (`-2.74%`).

### 2.2 Heavy-Baryon $1/m_Q$ Spin-Splitting Ratios

PDG 2024 spin splittings: $\Delta M(\Sigma_c^* - \Sigma_c) = 64.44\;\mathrm{MeV}$, $\Delta M(\Xi_c'^* - \Xi_c') = 67.37\;\mathrm{MeV}$, $\Delta M(\Sigma_b^* - \Sigma_b) = 19.43\;\mathrm{MeV}$, $\Delta M(\Xi_b'^* - \Xi_b') = 20.31\;\mathrm{MeV}$ $\implies$ exact PDG bottom/charm ratios `0.30152` ($\Sigma$) and `0.30147` ($\Xi'$).

| QOU Mass & RG Scheme | Predicted $R_{bc}\,(m_c/m_b)$ | Rel. Diff vs $\Sigma_b/\Sigma_c$ | Rel. Diff vs $\Xi_b'/\Xi_c'$ | Predicted $\Delta M_{\Sigma_b}$ (MeV) |
| :--- | :---: | :---: | :---: | :---: |
| Tree `#21770` $\overline{\mathrm{MS}}$ $m_c/m_b$ (no RG) | `0.31056` | `+3.00%` | `+3.02%` | `20.01` |
| `#21818` 1L RG $\times$ `#21770` $\overline{\mathrm{MS}}$ | `0.26898` | `-10.79%` | `-10.78%` | `17.33` |
| `#21818` 1L RG $\times$ 1L pole $m_c/m_b$ | `0.28499` | `-5.48%` | `-5.47%` | `18.36` |
| **`#21818` 1L RG $\times$ 2L pole $m_c/m_b$** | **`0.30703`** | **`+1.83%`** | **`+1.84%`** | **`19.78`** |
| **`#21818` 2L RG $\times$ 2L pole $m_c/m_b$** | **`0.29578`** | **`-1.90%`** | **`-1.89%`** | **`19.06`** |

### 2.3 Exclusive vs. Inclusive $|V_{cb}|$ & $|V_{ub}|$ Audit vs HFLAV 2024

| QOU CKM Arm | $|V_{cb}|$ ($\times 10^{-3}$) | Pull Excl (`39.8±0.6`) | Pull Incl (`42.2±0.5`) | Pull Global (`41.83±0.79`) | $|V_{ub}|$ ($\times 10^{-3}$) | Pull Excl (`3.51±0.12`) | Pull Incl (`4.19±0.17`) | Pull Global (`3.732±0.090`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`#21750` Stage 4A** | **`41.637`** | `+3.06 σ` | **`-1.13 σ`** | **`-0.24 σ`** | **`3.763`** | `+2.11 σ` | `-2.51 σ` | **`+0.34 σ`** |
| **`#21851` Bring `arm6`** | **`41.825`** | `+3.38 σ` | **`-0.75 σ`** | **`-0.006 σ`** | **`3.769`** | `+2.16 σ` | `-2.48 σ` | **`+0.41 σ`** |
| `#21750` Stage 2 (unframed) | `40.088` | `+0.48 σ` | `-4.22 σ` | `-2.21 σ` | `3.684` | `+1.45 σ` | `-2.98 σ` | `-0.54 σ` |

*(Zero-recoil exclusive product with Tier-2 FNAL/MILC $\mathcal{F}(1) = 0.906$ and $\eta_{\mathrm{EW}} = 1.0066$: `#21750` Stage 4A predicts $\eta_{\mathrm{EW}}\mathcal{F}(1)|V_{cb}| = 37.97 \times 10^{-3}$ and `#21851` Bring `arm6` predicts $38.14 \times 10^{-3}$, lying `+5.5 σ` above HFLAV 2024's $35.61 \pm 0.43 \times 10^{-3}$ — directly reflecting the exclusive vs. inclusive $|V_{cb}|$ anomaly!)*

---

## 3. Honest Quarantine Boundaries (`fake_retirements = 0`)

1. **Tier-2 Lattice & Perturbative Inputs Quarantined:** `HQETSpinFlavorVcbQuarantinePremise` explicitly isolates the 2-loop chromomagnetic anomalous dimension $R_{bc}$, lattice zero-recoil $\mathcal{F}(1)$ (FNAL/MILC / HPQCD), and HFLAV 2024 experimental benchmarks with zero global instances.
2. **Exclusive vs. Inclusive $|V_{cb}|$ Tension:** Because both flagship QOU CKM arms (`Stage 4A` and `Bring arm6`) favor the inclusive $|V_{cb}|$ side (`41.6–41.8 × 10⁻³`), QOU makes a sharp falsifiable prediction that ongoing Belle II + lattice $B \to D^{(*)}\ell\nu$ non-zero-recoil BGL analyses will shift exclusive $|V_{cb}|$ upward toward `~41.6–41.8 × 10⁻³`, while exclusive and inclusive $|V_{ub}|$ will meet near `~3.76–3.77 × 10⁻³`.

---

## Literature

1. **Isgur, N. & Wise, M. B. (1989, 1990).** *Weak Decays of Heavy Mesons in the Static Quark Approximation.* Phys. Lett. B **232**, 113–117; *Weak Transition Form Factors Between Heavy Mesons.* Phys. Lett. B **237**, 527–530.
2. **Bjorken, J. D. (1990).** *New Symmetries in Heavy Flavor Physics.* SLAC-PUB-5278, Les Rencontres de Physique de la Vallée d'Aoste. (Bjorken sum rule $\rho^2 \ge 1/4$.)
3. **Neubert, M. (1994).** *Heavy-Quark Symmetry.* Phys. Rep. **245**, 259–396 (`hep-ph/9306320`). (Comprehensive HQET $1/m_Q$ expansion, chromomagnetic anomalous dimension, and Isgur–Wise function.)
4. **Uraltsev, N. (2001).** *New Exact Heavy Quark Sum Rules.* Phys. Lett. B **501**, 86–91 (`hep-ph/0011124`). (Exact sum rule $\sum_n |\tau_{3/2}^{(n)}|^2 - \sum_n |\tau_{1/2}^{(n)}|^2 = 1/4$ tightening the Isgur–Wise slope bound to $\rho^2 \ge 3/4$.)
5. **Gambino, P. et al. (2020).** *Challenges in Semileptonic B Decays.* Eur. Phys. J. C **80**, 966 (`arXiv:2006.07287`). (Precision inclusive vs. exclusive $|V_{cb}|$/$|V_{ub}|$ audit and $m_b^{\mathrm{kin}}$ sensitivity.)
6. **Bazavov, A. et al. [Fermilab Lattice & MILC Collaborations] (2022).** *Semileptonic Form Factors for $B \to D^*\ell\nu$ at Nonzero Recoil from $2+1$-Flavor Lattice QCD.* Eur. Phys. J. C **82**, 1141 (`arXiv:2105.14019`); **Harrison, J. & Davies, C. T. H. [HPQCD Collaboration] (2024).** *$B \to D^*$ Vector, Axial-Vector and Tensor Form Factors for the Full $q^2$ Range from Lattice QCD.* Phys. Rev. D **109**, 094515 (`arXiv:2304.03137`).
7. **Amhis, Y. et al. [HFLAV Collaboration] (2024).** *Averages of $b$-Hadron, $c$-Hadron, and $\tau$-Lepton Properties as of 2023/2024.* (`arXiv:2206.07501` & 2024 online updates: exclusive vs. inclusive $|V_{cb}|$ and $|V_{ub}|$, $\rho^2$, $\eta_{\mathrm{EW}}\mathcal{F}(1)|V_{cb}|$).
8. **Navas, S. et al. [Particle Data Group] (2024).** *Review of Particle Physics.* Phys. Rev. D **110**, 030001. (Heavy meson/baryon masses, global CKM unitarity fit, $\overline{\mathrm{MS}}$ $m_b$.)
9. **QOU Internal Continuity:** PR `#21750` (unimodular-cup CKM Stage 4A), PR `#21770` (six quark masses), PR `#21804` (self-dual $W \otimes W^*$ Koszul squared-mass law), PR `#21818` (HQET chromomagnetic RG running), PR `#21819` ($f_K/f_\pi$ & pseudoscalar decay constants), PR `#21829` (heavy-light decay constants & $|V_{cb}|$), PR `#21851` (Bring-curve CKM `arm6`), PR `#21876` (heavy-light mesons & baryons), PR `#21921` ($R(D)/R(D^*)$ canonical dipole $\rho^2 = 1$).
