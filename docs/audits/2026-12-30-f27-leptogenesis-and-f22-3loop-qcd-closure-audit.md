# `F27` Thermal-Leptogenesis `eta_B` Prefactor & `F22` Analytic Three-Loop QCD `O(alpha_s^2 G_F m_t^2)` Closure Audit

**Date:** 2026-12-30  
**Lean file:** `folio/quantum-observable-universe/lean/QOU/StandardModel/F27LeptogenesisEtaBAndF22ThreeLoopQCDClosureBridge.lean` (Stage-`T2`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `10` proved theorems, `4` zero-global-instance Tier-2 quarantine structures)  
**Probe & Witness:** `computations/standard_model/f27_leptogenesis_and_f22_3loop_qcd_probe.py` $\rightarrow$ `computations/standard_model/f27-leptogenesis-and-f22-3loop-qcd.witness.json`  
**Protocol:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `quadrature_calls = 0`, `rootfinder_calls = 0`, dual-engine `python-flint` (`128` dps) + `mpmath` (`120` dps) + exact `SymPy` (`109` dual-engine quantities, `max_rel_diff = 9.449e-118`, `max_arb_rad = 1.268e-120`).

---

## Executive Summary

This audit attacks the two exact open seams isolated in PR `#22055` (`F22` electroweak `Delta_r / M_W` and `F27` cosmological background parameters) under strict zero-fit discipline (`fake_retirements = 0`):

1. **`F27` Open Baryon-to-Photon Prefactor `eta_B` via QOU Type-I Seesaw Thermal Leptogenesis (`#21833`, `#21770`, `#21764`, `F18`):**
   - **Closed with zero free parameters:**
     - Harvey–Turner sphaleron conversion factor $C_{\rm sph} = (8 N_g + 4 N_H)/(22 N_g + 13 N_H) = \mathbf{28/79}$ locked by QOU's $N_g = 3$ (`#21833`) and $N_H = 1$ (`F18`).
     - Exact Standard-Model thermal-leptogenesis entropy-dilution rational $d_{\rm SM} = \frac{28}{79}\cdot\frac{43}{11}\cdot\frac{4}{427}\cdot\frac{3}{4} = \mathbf{3612/371063} = 9.734196 \times 10^{-3}$.
     - First-principles washout equilibrium mass from the cleared identity $45 M_{\rm Pl}^2 m_*^2 = 6832 \pi^5 v_{\rm EW}^4$: **$m_* = 1.070314\;\mathrm{meV}$** (cleared residual $< 10^{-120}$).
     - Evaluated strictly at QOU's zero-fit `#21770` normal-ordering neutrino spectrum ($m_1^{\rm geom} = 1.511\;\mathrm{meV}$, $m_2 = 8.739\;\mathrm{meV}$, $m_3 = 50.532\;\mathrm{meV}$; $\sum m_\nu = 60.78\;\mathrm{meV}$ geometric / $59.27\;\mathrm{meV}$ hierarchical), all three washout parameters sit in the washout regime $K_i = m_i / m_* > 1$ ($K_1 = 1.412$, $K_2 = 8.165$, $K_3 = 47.213$).
     - QOU's `k = 14` Sweedler/LR seesaw scale $M_R^{(14)} = 6.9359 \times 10^{10}\;\mathrm{GeV}$ clears the Davidson–Ibarra minimum scale ($M_1^{\rm DI,min} = 6.5138 \times 10^{8}\;\mathrm{GeV}$) by **`106.48×`** (proved $> 60\times$ in Lean Theorem 3), giving $\varepsilon_1^{\rm DI} = 6.6946 \times 10^{-6}$ and ceiling $\eta_B^{\max}(\kappa = 1) = 6.5166 \times 10^{-8}$.
     - At solar-scale strong washout $K_2 = 8.165$, matching Planck 2018 $\eta_B = (6.12 \pm 0.04) \times 10^{-10}$ requires an $\mathcal{O}(1)$ natural CP phase **$|\sin\phi_{\rm eff}| = 0.2146$** (Buchmüller–Di Bari–Plümacher $\kappa_{\rm BDP} = 0.5/K^{1.16}$) or **$0.1867$** (Giudice–Strumia strong-washout formula) — and both lower rungs ($M_{N_R}^{(2\mathrm{L})} = 3.572 \times 10^{10}\;\mathrm{GeV}$ at `54.8×`, $\Lambda_{13} = 1.610 \times 10^{10}\;\mathrm{GeV}$ at `24.7×`) also stay cleanly inside $|\sin\phi_{\rm eff}| < 1$.
   - **Honest Tier-2 Quarantine (`fake_retirements = 0`):** The irreducible heavy Majorana Casas–Ibarra matrix CP phase $\sin\phi_{\rm eff}$ and full flavored kinetic Boltzmann network integral $\kappa_{\rm wash}$ remain honestly **OPEN** at Tier-2 (`F27CasasIbarraCPPhasePremise`, `F27BoltzmannWashoutIntegralPremise`).

2. **`F22` Analytic Three-Loop QCD $\mathcal{O}(\alpha_s^2 G_F m_t^2)$ Closure (Replacing Hardcoded `-14.594` Completely):**
   - **Replaced raw literal `-14.594` algebraically:** Using the exact Chetyrkin–Kühn–Steinhauser (1995, *Phys. Lett. B* 351, 331, `hep-ph/9502291`) Eqs. (5)–(10) and Broadhurst's (1998) exact closed form $D_3 = 6\zeta(3) - \frac{15}{4}\zeta(4) - 6\operatorname{Cl}_2(\pi/3)^2$, both the $\overline{\mathrm{MS}}$ and on-shell three-loop QCD coefficients are proved in cleared integer-coefficient form over `[CommRing R]` (`1296 = 16 \times 81`) and certified to `120+` dps without numerical quadrature:
     - $B_4 = 16\operatorname{Li}_4(\tfrac{1}{2}) + \tfrac{2}{3}\ln^4 2 - \tfrac{2}{3}\pi^2\ln^2 2 - \tfrac{13}{180}\pi^4 = -1.76280008707\dots$
     - $\operatorname{Cl}_2(\pi/3) = \frac{\sqrt{3}}{12}\bigl(\zeta(2, \tfrac{1}{3}) - \zeta(2, \tfrac{2}{3})\bigr) = 1.01494160641\dots$, $S_2 = \frac{4}{9\sqrt{3}}\operatorname{Cl}_2(\pi/3) = 0.26043413763\dots$
     - $D_3 = -3.02700949399\dots$
     - **$c_3^{\overline{\mathrm{MS}}} = -3.969559521504\dots$** (CKS Eq. 9 & 13)
     - **$c_3^{\mathrm{OS}} = -14.594028463746\dots$** (CKS Eq. 10 & 14; eliminates truncated `-14.594`, upgrading precision by $1.950 \times 10^{-6}$ relative / $-19.26\;\mathrm{eV}$ on $M_W$)
   - **Exact Master-Integral Cancellation (Lean Theorem 6):** In the cleared scheme difference $1296(c_3^{\overline{\mathrm{MS}}} - c_3^{\mathrm{OS}}) = 18477 - 432\zeta(3) - 3744\zeta(2) + 1728\zeta(2)\ln 2$, **all four** nontrivial three-loop constants $(\zeta(4), S_2, D_3, B_4)$ cancel identically, matching the Gray et al. (1990) two-loop pole-to-$\overline{\mathrm{MS}}$ top-mass conversion (CKS Eq. 6) plus $\ell = \frac{8}{3}(\alpha_s/\pi)$ scale running with `0` symbolic defect (`0e-121` numerical residual).
   - **Perturbative Scheme Stabilization:** The on-shell vs. $\overline{\mathrm{MS}}$ scheme discrepancy in $\Delta\rho$ collapses monotonically: **`11.01%` (1-loop) $\rightarrow$ `1.96%` (2-loop) $\rightarrow$ `0.516%` (3-loop)**.
   - **Complete `M_W` Radiative Ladder & Honest Remainder Isolation:**
     - Adding exact three-loop QCD ($\Delta\rho^{(3\mathrm{L,QCD})} = -1.60961 \times 10^{-4}$) strictly raises $\Delta r$ and lowers $M_W$ by **`-9.88 MeV`** on both arms (Lean Theorem 8):
       - **Arm A (PDG $M_Z = 91.1880\;\mathrm{GeV}$, pure radiative tower):** `2L (QCD + vdBH EW)` $80.3539\;\mathrm{GeV}$ $\rightarrow$ **`+3L QCD exact` $80.3440\;\mathrm{GeV}$** (`-1.00σ` vs. ex-CDF world average $80.360 \pm 0.016\;\mathrm{GeV}$; `-1.89σ` vs. PDG 2024 $80.3692 \pm 0.0133\;\mathrm{GeV}$), cleanly isolating the **`+19.68 MeV`** non-leading 1-loop top-log / bosonic + finite-$m_H$ 2-loop EW + $\mathcal{O}(\alpha\alpha_s)$ remainder relative to ACFW (2004) Eq. (9) ($80.3637\;\mathrm{GeV}$).
       - **Arm B (QOU two-stage $M_Z = 91.05654\;\mathrm{GeV}$):** `2L` $80.1888\;\mathrm{GeV}$ $\rightarrow$ **`+3L QCD exact` $80.1789\;\mathrm{GeV}$** (`-165.15 MeV` below Arm A, driven 100% by QOU's `-131.46 MeV` two-stage $M_Z$ fibre offset amplified by $\partial M_W/\partial M_Z = 1.256$).
     - Both remaining gaps — the non-leading subleading EW radiative remainder (`F22NonLeadingSubleadingRemainderPremise`) and QOU's `-131.5 MeV` two-stage $M_Z$ fibre-surface offset (`F22TwoStageMZOffsetPremise`) — remain honestly isolated and unretired (`fake_retirements = 0`).

---

## Pillar 1: `F27` Thermal Leptogenesis `eta_B` Audit Table

| QOU Seesaw Scale Arm | $M_1$ [GeV] | $\varepsilon_1^{\rm DI}$ | $\eta_B^{\max}(\kappa=1)$ | $M_1 / M_1^{\rm DI,min}$ | Required $|\sin\phi_{\rm eff}|$ ($K_2$, BDP) | Required $|\sin\phi_{\rm eff}|$ ($K_2$, GS) |
|---|---:|---:|---:|---:|---:|---:|
| `QOU_Sweedler_k14_MR` (`#21764/#22052`) | $6.9359 \times 10^{10}$ | $6.6946 \times 10^{-6}$ | $6.5166 \times 10^{-8}$ | **`106.48×`** | **`0.2146`** | **`0.1867`** |
| `QOU_2L_MNR_N70_lock` (`#21764`) | $3.5720 \times 10^{10}$ | $3.4477 \times 10^{-6}$ | $3.3561 \times 10^{-8}$ | `54.84×` | `0.4167` | `0.3626` |
| `QOU_Sweedler_k13_Lam13` (`#21764/#22047`) | $1.6095 \times 10^{10}$ | $1.5535 \times 10^{-6}$ | $1.5122 \times 10^{-8}$ | `24.71×` | `0.9247` | `0.8047` |

- **Fixed zero-fit prefactors:** $C_{\rm sph} = 28/79$, $d_{\rm SM} = 3612/371063$, $m_* = 1.070314\;\mathrm{meV}$, $K_1 = 1.412$, $K_2 = 8.165$, $K_3 = 47.213$, $M_1^{\rm DI,min}(\kappa=1) = 6.5138 \times 10^8\;\mathrm{GeV}$.
- **Comparison target only:** Planck 2018 $\eta_B = (6.12 \pm 0.04) \times 10^{-10}$.

---

## Pillar 2: `F22` Analytic Three-Loop QCD & `M_W` Radiative Ladder

| Stage | $\Delta\rho$ (OS) | Arm A ($M_Z = 91.1880$ GeV) $M_W$ [GeV] | Arm B ($M_Z^{\rm QOU} = 91.0565$ GeV) $M_W$ [GeV] | Notes |
|---|---:|---:|---:|---|
| Tree Born (`Delta_r = 0`) | `0` | `80.93935` | `80.77956` | Exact quadratic |
| QED-only (`Delta_alpha` SVZ-VMD) | `0` | `79.96703` | `79.80213` | Zero external hadronic VP |
| + 1L Veltman (`exact m_b`) + `vb` + `H` | $+9.23053 \times 10^{-3}$ | `80.41155` | `80.24641` | 1L OS vs. $\overline{\mathrm{MS}}$ gap `11.01%` |
| + 2L QCD (`Djouadi–Verzegnassi`) | $+8.31312 \times 10^{-3}$ | `80.35523` | `80.19008` | 2L OS vs. $\overline{\mathrm{MS}}$ gap `1.96%` |
| + 2L EW (`vdBH r=0`) | $+8.29944 \times 10^{-3}$ | `80.35391` | `80.18876` | `-9.80 MeV` vs. ACFW (Arm A) |
| **+ 3L QCD exact (`CKS Eq. 10 + Broadhurst`)** | **$+8.13848 \times 10^{-3}$** | **`80.34403`** | **`80.17888`** | **`-9.88 MeV` shift; 3L gap `0.516%`** |
| ACFW (2004) Eq. (9) comparison ref | — | `80.36372` | `80.19807` | Isolates `+19.68 MeV` subleading EW rem |

- **Exact precision upgrade over truncated `-14.594`:** $c_3^{\mathrm{OS}} - (-14.594) = -2.84637 \times 10^{-5}$ (`1.950e-6` relative; $-19.26\;\mathrm{eV}$ on $M_W$).
- **Exact SymPy symbolic checks (`10/10` zero defect):** `28/79`, `3612/371063`, `6832`, CKS Eq. (5)$\equiv$(9), CKS Eq. (7)$\equiv$(10), Lean cleared `1296 c3_MS` & `1296 c3_OS`, Broadhurst $D_3$ elimination, master-integral cancellation in `c3_MS - c3_OS`, and Gray et al. (1990) Eq. (6) + $\ell = \frac{8}{3}a_s$ scale-running equivalence.

---

## Verification & Gate Summary

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, Stage `2` (`t4_hits = 0`, `t3_hits = 0`, `t2_hits = 7`), `lean-best-practices-lint --fail-on minor` `critical=0, major=0, minor=0`.
- **Static & Exactness Audits:** `ruff check` clean, `nonexact-compute-audit` `{}`, exactness audit `[]` (compute & Lean), `0` raw JSON floats, `0` banned terminology hits.
- **Dual-Engine Parity:** `109` quantities cross-checked between `128`-dps `python-flint` `arb` and `120`-dps `mpmath` (`max_rel_diff = 9.449e-118`, `max_arb_rad = 1.268e-120`).

---

## Literature

1. J. A. Harvey and M. S. Turner, *"Cosmological baryon and lepton number in the presence of electroweak fermion-number violation,"* Phys. Rev. D **42**, 3344 (1990).
2. S. Davidson and A. Ibarra, *"A lower bound on the right-handed neutrino mass from leptogenesis,"* Phys. Lett. B **535**, 25 (2002), `hep-ph/0202239`.
3. G. F. Giudice, A. Notari, M. Raidal, A. Riotto, and A. Strumia, *"Towards a complete theory of thermal leptogenesis in the SM and MSSM,"* Nucl. Phys. B **685**, 89 (2004), `hep-ph/0310123`.
4. W. Buchmüller, P. Di Bari, and M. Plümacher, *"Leptogenesis for pedestrians,"* Annals Phys. **315**, 305 (2005), `hep-ph/0401240`.
5. L. Avdeev, J. Fleischer, S. Mikhailov, and O. Tarasov, *"$\mathcal{O}(\alpha\alpha_s^2)$ correction to the electroweak $\rho$ parameter,"* Phys. Lett. B **336**, 560 (1994); Erratum Phys. Lett. B **349**, 597 (1995), `hep-ph/9406363`.
6. K. G. Chetyrkin, J. H. Kühn, and M. Steinhauser, *"Corrections of order $\mathcal{O}(G_F M_t^2 \alpha_s^2)$ to the $\rho$ parameter,"* Phys. Lett. B **351**, 331 (1995), `hep-ph/9502291`.
7. D. J. Broadhurst, *"Massive 3-loop Feynman diagrams reducible to $\mathrm{SC}^*$ primitives of algebras of the sixth root of unity,"* Eur. Phys. J. C **8**, 311 (1999), `hep-th/9803091`.
8. N. Gray, D. J. Broadhurst, W. Grafe, and K. Schilcher, *"Three-loop relation of quark $\overline{\mathrm{MS}}$ and pole masses,"* Z. Phys. C **48**, 673 (1990).
9. A. Djouadi and C. Verzegnassi, *"Virtual very heavy top effects in LEP/SLC precision measurements,"* Phys. Lett. B **195**, 265 (1987).
10. A. Sirlin, *"Radiative corrections in the $\mathrm{SU}(2)_L \times \mathrm{U}(1)$ theory: A simple renormalization framework,"* Phys. Rev. D **22**, 971 (1980).
11. J. J. van der Bij and F. Hoogeveen, *"Two-loop correction to weak-interaction parameters due to a heavy fermion doublet,"* Nucl. Phys. B **283**, 477 (1987).
12. M. Awramik, M. Czakon, A. Freitas, and G. Weiglein, *"Precise prediction for the $W$-boson mass in the Standard Model,"* Phys. Rev. D **69**, 053006 (2004), `hep-ph/0311148`.
13. Planck Collaboration (N. Aghanim et al.), *"Planck 2018 results. VI. Cosmological parameters,"* Astron. Astrophys. **641**, A6 (2020), `arXiv:1807.06209`.
14. Particle Data Group (S. Navas et al.), *"Review of Particle Physics,"* Phys. Rev. D **110**, 030001 (2024).
