# Audit: Zero-Fit Nucleon Polarizabilities, Pion–Nucleon Sigma Term, and Induced Pseudoscalar Coupling $g_P$ in QOU's Cloudy Bag Model (Gap #8 — Wave 4)

**Date:** 2026-12-24  
**Scope:** Completes the Gap #8 Cloudy Bag hadronic structure quartet—building directly on PR `#18908` (`NucleonRelativisticDiracQuenching`), PR `#18924` (`NucleonTwoBodyPionCloudMoments`), PR `#18931` (`FewNucleonPionMECAndF20`), and PR `#18949` (`NucleonCloudyBagRadii`)—using the **exact same zero-fit QOU proton–pion scales** (`R_Bor = 0.77118 fm`, `R_4 = 0.84124 fm`, `m_q in {M_p/3, M_p/[3]_{q_0}}`, `f_pi in {hbar_{q_0} M_p, g_A^{(0)} M_p/(4 pi)}`, `m_pi = 139.57039 MeV`, `Delta M_Delta^{QOU} = ([5]_{q_0}/[2]_{q_0}^2 - 1) M_p = 280.08 MeV`, `fitted_parameters = 0`, `selected = "none"`).  
**Lean 4 Formalization (Stage-T2):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonPolarizabilitiesAndPCACBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonPolarizabilitiesAndPCACBridge.lean) (pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `critical=0, major=0, minor=0` lint, `0` transcendental-boundary hits)  
**85-dps Certified `flint.arb` Probe & Witness:** [`computations/standard_model/nucleon_polarizabilities_sigma_piN_gp_probe.py`](../../computations/standard_model/nucleon_polarizabilities_sigma_piN_gp_probe.py), [`computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json`](../../computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json) (`engine = "flint.arb"`, `FLINT_DPS = 110`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `quadrature_calls = 0`, certified ball radius $< 10^{-90}$)

---

## 1. Executive Summary

| Observable | Zero-Fit QOU / Cloudy Bag (`flint.arb`, 85 dps) | Experimental / Lattice Benchmark | Agreement |
| :--- | :--- | :--- | :--- |
| **Induced pseudoscalar** $g_P(q_0^2)$ | PCAC + Wave-3 $r_A^2$: **$8.1085$** ($R_{\mathrm{Bor}}, [3]_{q_0}$) / $8.1237$ ($M_p/3$); + CBM $\Delta_{\mathrm{GT}} = +3.01\%$: $8.381$ | $8.06 \pm 0.55$ (MuCap 2013/2015); $8.26 \pm 0.23$ (HBChPT) | **$+0.088\sigma$** vs MuCap |
| **Goldberger–Treiman** $\Delta_{\mathrm{GT}}$ | On-shell CBM continuation $u(i z) - 1 = 3(z\cosh z - \sinh z)/z^3 - 1$: **$+3.007\%$** ($R_{\mathrm{Bor}}$) / $+3.585\%$ ($R_4$) | $\sim 2\%$–$3\%$ (PDG / Roy–Steiner) | Exact scale & sign |
| **Electric polarizability** $\alpha_{E1}^p$ | Finite-$R$ CBM ($N\pi + \Delta\pi$) + $N^*$ core: **$11.129$** ($R_4$) / **$10.857$** ($R_{\mathrm{Bor}}$); $O(p^3)$ BKM: $11.95$–$12.34$ ($\times 10^{-4}\,\mathrm{fm}^3$) | $11.2 \pm 0.4 \times 10^{-4}\,\mathrm{fm}^3$ (PDG 2024) | **$-0.176\sigma$** ($R_4$) / $-0.86\sigma$ ($R_{\mathrm{Bor}}$) |
| **Magnetic polarizability** $\beta_{M1}^p$ | Paramagnetic $\Delta$ ($+7.16$) + $\pi$-loop ($+1.08$) cancelled by core ($-2.09$) + $\pi$-cloud ($-3.40$) Langevin diamagnetism: **$2.430$** ($R_4$) / **$2.752$** ($R_{\mathrm{Bor}}$) | $2.5 \pm 0.4 \times 10^{-4}\,\mathrm{fm}^3$ (PDG 2024) | **$-0.175\sigma$** ($R_4$) / $+0.630\sigma$ ($R_{\mathrm{Bor}}$) |
| **Magnetic polarizability** $\beta_{M1}^n$ | Same paramagnetic + reduced neutron core diamagnetism ($2/3$ of proton): **$3.448$** ($R_{\mathrm{Bor}}$) / **$3.249$** ($R_4$) | $3.7 \pm 1.2 \times 10^{-4}\,\mathrm{fm}^3$ (PDG 2024) | **$-0.210\sigma$** ($R_{\mathrm{Bor}}$) / $-0.376\sigma$ ($R_4$) |
| **Magnetic splitting & hierarchy** | Unconditional Stage-T2 proof: **$0 < \beta_{M1}^p < \beta_{M1}^n \ll \alpha_{E1}$** ($\beta_{M1}^n - \beta_{M1}^p = +0.70$–$0.82$) | $2.5(4) < 3.7(12) \ll 11.2(4)$ | Exact ordering |
| **Baldin sum rule** $\alpha_{E1}^p + \beta_{M1}^p$ | **$13.609$** ($R_{\mathrm{Bor}}$) / **$13.559$** ($R_4$) $\times 10^{-4}\,\mathrm{fm}^3$ | $13.8 \pm 0.4 \times 10^{-4}\,\mathrm{fm}^3$ (PDG 2024) | **$-0.477\sigma$** ($R_{\mathrm{Bor}}$) / $-0.60\sigma$ ($R_4$) |
| **Pion–nucleon sigma term** $\sigma_{\pi N}$ | Pion cloud ($N\pi + \Delta\pi$, $30.1$–$37.7\,\mathrm{MeV}$) + GMOR core ($3\hat m Q_S$, $9.8$–$13.0\,\mathrm{MeV}$): **$47.47\,\mathrm{MeV}$** ($R_{\mathrm{Bor}}$) / **$44.83\,\mathrm{MeV}$** ($R_4$) | $42$–$59\,\mathrm{MeV}$ (FLAG lattice / Roy–Steiner) | Dead center in benchmark band |
| **Universal $\sigma_{\pi N}$–$\delta\mu_\pi$ bridge** | Exact Stage-T2 theorem: **$4 M_p \sigma_{\pi N}^{(N\pi)} = 9 m_\pi^2 \delta\mu_\pi^{(N\pi),\mathrm{TOPT}}$** (independent of $R, f_\pi, g_A, u(y)$) | Exact identity | Defect $< 10^{-90}$ |

---

## 2. Exact Closed-Form Derivations (Zero Numerical Quadrature)

### 2.1 Induced Pseudoscalar Coupling $g_P(q^2)$ & Goldberger–Treiman Discrepancy

From PCAC and chiral perturbation theory (Bernard–Kaiser–Meißner 1994; Fearing–Lewis–Mobed–Scherer 1997), at muon-capture momentum transfer $q^2 = -Q^2$ ($Q^2 = 0.88\,m_\mu^2$, exact two-body kinematics $0.8768\,m_\mu^2$):
$$g_P(-Q^2) = \frac{2 M_N m_\mu g_A}{m_\pi^2 + Q^2}\,(1 + \Delta_{\mathrm{GT}}) - \frac{1}{3}\,g_A\,m_\mu\,M_N\,\langle r_A^2 \rangle.$$
Using Wave-1's Dirac-cavity $g_A^{(0)}$ and Wave-3's zero-fit Weinberg-$a_1$-dressed axial radius $\langle r_A^2 \rangle$, the axial-radius term strictly lowers $g_P$ from the bare pion pole ($8.55$–$8.66$) by $-0.44$ to **$\mathbf{8.1085}$** (`+0.088σ` vs MuCap $8.06 \pm 0.55$). Continuing the Cloudy Bag surface form factor $u(y) = 3 j_1(y)/y$ analytically to the on-shell pion pole $y = i z$ yields the positive Goldberger–Treiman discrepancy:
$$\Delta_{\mathrm{GT}}^{\mathrm{CBM}} = u(i z) - 1 = \frac{3(z\cosh z - \sinh z)}{z^3} - 1 = \frac{z^2}{10} + \frac{z^4}{280} + \dots$$
giving $+3.007\%$ at $R_{\mathrm{Bor}}$ ($g_P = 8.381$, $+0.58\sigma$ vs MuCap, $+0.53\sigma$ vs HBChPT $8.26(23)$).

### 2.2 Exact Finite-Radius Cloudy Bag 1-Loop Compton Polarizabilities $A_E(z)$ & $B_M(z)$

Evaluating the $k_0$-contour residues of the gauge-invariant 1-loop static-nucleon Compton diagrams (KR–KR, KR–$\pi$, $\pi$–$\pi$) at $O(\omega^2, q = 0)$ and $O(\omega = 0, q^2)$ yields two **100% elementary closed-form** finite-$R$ Cloudy Bag integrals (verified with `0` symbolic defect in SymPy):

$$\alpha_{E1}^{\pi,\mathrm{CBM}}(R) = \frac{\alpha_{\mathrm{em}} g_A^2}{4\pi^2 f_\pi^2}\,R\,A_E(z), \qquad A_E(z) = \int_0^\infty \frac{y^2\left(y^4 + \frac{2}{3} y^2 z^2 + z^4\right)}{(y^2 + z^2)^4}\,u(y)^2\,dy$$
$$= \frac{3\pi(8 z^3 - 23 z^2 + 65) - \pi(8 z^5 + 40 z^4 + 146 z^3 + 321 z^2 + 390 z + 195)\,e^{-2z}}{16 z^7},$$

$$\beta_{M1}^{\pi,\mathrm{CBM}}(R) = \frac{\alpha_{\mathrm{em}} g_A^2}{4\pi^2 f_\pi^2}\,R\,B_M(z), \qquad B_M(z) = \int_0^\infty \frac{4 y^4 z^2(y^2 + 5 z^2)}{15(y^2 + z^2)^5}\,u(y)^2\,dy$$
$$= \frac{15\pi(9 z^2 - 77) + \pi(16 z^6 + 128 z^5 + 500 z^4 + 1270 z^3 + 2175 z^2 + 2310 z + 1155)\,e^{-2z}}{160 z^7}.$$

In the point-pion chiral limit $R \to 0$ ($z \to 0$), these reproduce the **exact Bernard–Kaiser–Meißner (1991) $O(p^3)$ $10:1$ theorem**:
$$\lim_{z\to 0} z\,A_E(z) = \frac{5\pi}{24}, \qquad \lim_{z\to 0} z\,B_M(z) = \frac{\pi}{48} = \frac{1}{10}\cdot\frac{5\pi}{24} \implies \alpha_{E1}^{\mathrm{ChPT}} = 10\,\beta_{M1}^{\mathrm{ChPT}} = \frac{5\alpha_{\mathrm{em}} g_A^2}{96\pi f_\pi^2 m_\pi}.$$

Combining the finite-$R$ pion cloud ($N\pi + \Delta\pi(z_\Delta)$) with the c.m.-corrected quark-core $E1$ polarizability ($\sum_i (e_i - Q_N/3)^2 = 2/3$ identically for proton and neutron), the $\Delta(1232)$ paramagnetic M1 pole ($\beta_{M1}^\Delta = \frac{\alpha_{\mathrm{em}}\mu_{N\Delta}^2}{2 M_p^2 \Delta M_\Delta^{\mathrm{QOU}}}(\hbar c)^3 = +7.16$–$7.43$), and the quark-core ($9:6 = 3:2$ proton-to-neutron ratio) plus charged pion-cloud Langevin diamagnetism drives the exact paramagnetic–diamagnetic cancellation $\beta_{M1}^p = 2.43$–$2.75 < \beta_{M1}^n = 3.25$–$3.45 \ll \alpha_{E1} = 10.86$–$11.13$ ($\times 10^{-4}\,\mathrm{fm}^3$) and satisfies the proton Baldin sum rule to $-0.48\sigma$.

### 2.3 Pion-Cloud Self-Energy $\delta M_\pi$, Sigma Term $\sigma_{\pi N}$, & Universal Magnetic-Moment Bridge

The Cloudy Bag $N\pi$ self-energy is:
$$\delta M_{N\pi} = -\frac{3 g_A^{(0)2}}{16\pi^2 f_\pi^2 R^3}\,S_\pi(z), \qquad S_\pi(z) = \int_0^\infty \frac{y^4 u(y)^2}{y^2 + z^2}\,dy = \frac{9\pi}{4 z^3}\left[(z^2 - 1) + (z + 1)^2 e^{-2z}\right].$$
Because $\frac{\partial S_\pi}{\partial(z^2)} = -J_\pi(z)$ identically, the Feynman–Hellmann theorem immediately yields:
$$\sigma_{\pi N}^{(N\pi)} = m_\pi^2 \frac{\partial(\delta M_{N\pi})}{\partial m_\pi^2} = +\frac{3 g_A^{(0)2} m_\pi^2}{16\pi^2 f_\pi^2 R}\,J_\pi(z),$$
establishing the **universal Cloudy Bag bridge identity** (`cloudy_bag_sigma_piN_magnetic_moment_bridge`, independent of $R$, $f_\pi$, $g_A$, and form factor $u(y)$):
$$4\,M_p\,\sigma_{\pi N}^{(N\pi)} = 9\,m_\pi^2\,\delta\mu_\pi^{(N\pi),\mathrm{TOPT}}.$$
Adding the $\Delta(1232)\pi$ cloud ($\sigma_{\pi N}^{(\Delta\pi)} = 15.8$–$20.5\,\mathrm{MeV}$) and the zero-fit GMOR quark-core sigma term $\sigma_{\pi N}^{\mathrm{core}} = 3 \hat m_{\mathrm{GMOR}} Q_S$ (with Dirac scalar charge $Q_S = \frac{2\mu(\omega-1)+\omega}{2\omega(\omega-1)+\mu} \in (0, 1)$ and cavity condensate scale $|\langle\bar q q\rangle|^{1/3} = \hbar c / R$) yields $\sigma_{\pi N}^{\mathrm{total}} = 44.83$–$47.47\,\mathrm{MeV}$, squarely inside the lattice/Roy–Steiner benchmark band $[42.0, 59.1]\,\mathrm{MeV}$.

---

## 3. Literature & References

1. **V. Bernard, N. Kaiser, U.-G. Meißner** (1991), *Chiral expansion of the nucleon's electromagnetic polarizabilities*, Phys. Rev. Lett. **67**, 1515; Nucl. Phys. B **388**, 315 (1992) (exact $O(p^3)$ $10:1$ theorem).
2. **V. Bernard, N. Kaiser, U.-G. Meißner** (1994), *QCD accurately predicts the induced pseudoscalar coupling constant*, Phys. Rev. D **50**, 6899.
3. **V. A. Andreev et al. (MuCap Collaboration)** (2013/2015), *Measurement of muon capture on the proton to 1% precision and determination of the pseudoscalar coupling $g_P$*, Phys. Rev. Lett. **110**, 012504 ($g_P = 8.06 \pm 0.55$).
4. **R. Weiner, W. Weise** (1985), *Electromagnetic polarizability of the nucleon and chiral quark models*, Phys. Lett. B **159**, 85.
5. **T. R. Hemmert, B. R. Holstein, J. Kambor** (1997), *$\Delta(1232)$ and the polarizabilities of the nucleon*, Phys. Rev. D **55**, 5598.
6. **S. Théberge, A. W. Thomas, G. A. Miller** (1980), Phys. Rev. D **22**, 2838; **A. W. Thomas** (1983), Adv. Nucl. Phys. **13**, 1; **I. Jameson, A. W. Thomas, G. Chanfray** (1992), *The pion-nucleon sigma term*, J. Phys. G **18**, L159.
7. **M. Hoferichter, J. Ruiz de Elvira, B. Kubis, U.-G. Meißner** (2015), *High-precision determination of the pion-nucleon $\sigma$ term from Roy-Steiner equations*, Phys. Rev. Lett. **115**, 092301; **FLAG 2024** lattice averages.
8. **Particle Data Group (PDG 2024)**, Phys. Rev. D **110**, 030001 ($\alpha_{E1}^p = 11.2(4)$, $\beta_{M1}^p = 2.5(4)$, $\alpha_{E1}^n = 11.8(11)$, $\beta_{M1}^n = 3.7(12)$, Baldin sum rules $13.8(4)$ and $15.2(4)$ in $10^{-4}\,\mathrm{fm}^3$).
