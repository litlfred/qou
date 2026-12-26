# Audit: Zero-Fit Chiral Pion Anomaly, Weak Decays, KSRF Charge Radius, and Scattering Lengths (Gap #8 — Wave 5)

**Date:** 2026-12-24  
**Scope:** Zero-fit evaluation and Stage-T2 Lean formalization of the four foundational chiral pion observables using QOU's own proton-pinned and upstream-certified inputs (`f_pi in {hbar_{q_0} M_p = 92.966 MeV, g_A^{(0)} M_p/(4 pi) = 94.497 MeV}`, KSRF `m_rho = 2 sqrt(2) pi f_pi`, `N_c = 3` (`N34`), Form C all-orders Dyson `1/alpha`, promoted `sigma = -1` custodial `G_F` from `#18946`, and Wave-15 Bring-curve `|V_{ud}|` from `#18921`, `fitted_parameters = 0`, `selected = "none"`).  
**Lean 4 Formalization (Stage-T2):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/PionAnomalyDecaysAndScatteringBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PionAnomalyDecaysAndScatteringBridge.lean) (pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `critical=0, major=0, minor=0` lint, `0` transcendental-boundary hits)  
**85-dps Certified `flint.arb` Probe & Witness:** [`computations/standard_model/pion_anomaly_decays_scattering_probe.py`](../../computations/standard_model/pion_anomaly_decays_scattering_probe.py), [`computations/standard_model/pion-anomaly-decays-scattering.witness.json`](../../computations/standard_model/pion-anomaly-decays-scattering.witness.json) (`engine = "flint.arb"`, `FLINT_DPS = 110`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `quadrature_calls = 0`, ball radius $< 10^{-90}$)

---

## 1. Executive Summary

| Observable | Zero-Fit QOU Result (`flint.arb`, 85 dps) | Experimental Benchmark | Agreement |
| :--- | :--- | :--- | :--- |
| **ABJ $\pi^0 \to \gamma\gamma$ width** ($N_c = 3$) | LO ($\hbar_{q_0} M_p$): **$7.6354\,\mathrm{eV}$**; NLO ChPT+$\eta$ ($f_\pi^{\mathrm{GT}}$): **$7.7223\,\mathrm{eV}$**; ($N_c = 2$: $3.39\,\mathrm{eV}$, $-38\sigma$; $N_c = 4$: $13.57\,\mathrm{eV}$, $+49\sigma$) | $7.802 \pm 0.117\,\mathrm{eV}$ (PrimEx-II 2020) | **$-1.42\sigma$ (LO) / $-0.68\sigma$ (NLO)**; excludes $N_c \neq 3$ at $> 35\sigma$ |
| **Charged pion lifetime** $\tau_{\pi^\pm}$ | Ribbon $|V_{ud}|$ (`#18921`) + $\sigma = -1$ $G_F$ (`#18946`): tree **$26.106\,\mathrm{ns}$** / Marciano–Sirlin QED **$25.640\,\mathrm{ns}$** | $26.033 \pm 0.005\,\mathrm{ns}$ (PDG 2024) | **$+0.28\%$ (tree) / $-1.51\%$ (MS QED)** |
| **Universality ratio** $R_{e/\mu}^\pi$ | Tree $1.28335 \times 10^{-4}$ $\to$ exact Kinoshita–Marciano–Sirlin 1-loop QED ($\delta = -3.929\%$): **$1.23293 \times 10^{-4}$** | $1.2327 \pm 0.0023 \times 10^{-4}$ (PDG 2024) | **$+0.018\%$ ($+0.098\sigma$)** |
| **Pion charge radius** $\langle r_\pi^2 \rangle$ | KSRF VMD $0.3424\,\mathrm{fm}^2$ + Gasser–Leutwyler 1-loop chiral log $+0.0729\,\mathrm{fm}^2$: **$0.41530\,\mathrm{fm}^2$** ($r_\pi = 0.6444\,\mathrm{fm}$) | $0.434 \pm 0.005\,\mathrm{fm}^2$ (PDG 2024) | **$-4.31\%$** ($-2.18\%$ on $r_\pi$) |
| **Weinberg $\pi\pi$ scattering** $a_0^0, a_0^2$ | LO: $a_0^0 = 0.15694$, **$a_0^2 = -0.04484$** ($2 a_0^0 + 7 a_0^2 = 0$ exact); NLO ChLog: $a_0^0 = 0.1956$, **$a_0^2 = -0.04158$** | $a_0^0 = 0.2210(47)$, $a_0^2 = -0.0429(44)$ (NA48/2) | **$a_0^2$: $-0.44\sigma$ (LO) / $+0.30\sigma$ (NLO)** |
| **Tomozawa–Weinberg $\pi N$** $a_{\pi N}^- m_\pi$ | LO: **$0.07807$**, satisfying exact universal bridge $(1 + m_\pi/M_p) a_{\pi N}^- m_\pi = -2 a_0^2 = \frac{4}{7} a_0^0$ | $0.0861 \pm 0.0009$ (PSI pionic H) | **$-9.33\%$** (canonical LO TW benchmark) |

---

## 2. Physics & Stage-T2 Formalization

### 2.1 ABJ Chiral Anomaly $\Gamma(\pi^0 \to \gamma\gamma)$ and $N_c = 3$ Discrimination
From the Adler–Bell–Jackiw triangle anomaly (Adler 1969; Bell–Jackiw 1969):
$$\Gamma_{\mathrm{LO}}(\pi^0 \to \gamma\gamma) = \frac{\alpha^2 N_c^2 m_{\pi^0}^3}{576 \pi^3 f_\pi^2} \xrightarrow{N_c = 3} \frac{\alpha^2 m_{\pi^0}^3}{64 \pi^3 f_\pi^2}.$$
Evaluating with QOU's Form C all-orders Dyson $1/\alpha = 137.0359991738\dots$ and $f_\pi = \hbar_{q_0} M_p = 92.966\,\mathrm{MeV}$ gives $7.6354\,\mathrm{eV}$ ($-1.42\sigma$ vs PrimEx-II $7.802(117)\,\mathrm{eV}$), while $N_c = 1, 2, 4$ give $0.848$, $3.394$ ($-38\sigma$), and $13.574\,\mathrm{eV}$ ($+49\sigma$)—providing a $> 35\sigma$ empirical confirmation of QOU's topological color count $N_c = 3$ (`N34`). Including the standard ChPT 1-loop + $\pi^0$–$\eta$ mixing enhancement ($+4.5\%$, Goity–Bernstein–Holstein 2002; Kampf–Moussallam 2009) brings $f_\pi^{\mathrm{GT}}$ to $7.7223\,\mathrm{eV}$ ($-0.68\sigma$).

### 2.2 Charged Pion Decay $\tau_{\pi^\pm}$ & Kinoshita–Marciano–Sirlin $R_{e/\mu}^\pi$
Consuming QOU's promoted custodial $\sigma = -1$ Fermi constant $G_F$ (`#18946`) and Wave-15 Bring-curve $|V_{ud}| = 0.9741327$ (`#18921`) gives:
$$\Gamma_{\mathrm{tree}}(\pi^\pm \to \ell^\pm \nu_\ell) = \frac{G_F^2 |V_{ud}|^2 f_\pi^2 m_\ell^2 m_{\pi^\pm}}{4\pi}\left(1 - \frac{m_\ell^2}{m_{\pi^\pm}^2}\right)^2,$$
yielding $\tau_{\pi^\pm}^{\mathrm{tree}} = 26.106\,\mathrm{ns}$ ($+0.28\%$ vs PDG $26.033(5)\,\mathrm{ns}$) and $\tau_{\pi^\pm}^{\mathrm{MS}} = 25.640\,\mathrm{ns}$ ($-1.51\%$) with the Marciano–Sirlin 1-loop EW+QED radiative correction $\delta_{\mathrm{rad}} = \frac{\alpha}{\pi}[2\ln(M_Z/m_\rho) + F(z_\mu)] = +1.818\%$.

In the ratio $R_{e/\mu}^\pi = \Gamma(\pi \to e\nu)/\Gamma(\pi \to \mu\nu)$, $G_F^2 |V_{ud}|^2 f_\pi^2 / (4\pi)$ cancels identically (`pion_universality_ratio_cleared_identity`), leaving the exact tree value $1.28335 \times 10^{-4}$ modified by the Kinoshita (1959) / Marciano–Sirlin (1993) 1-loop QED function $\frac{\alpha}{\pi}[F(z_e) - F(z_\mu)] = -3.9288\%$ (evaluated via certified `flint.arb` dilogarithm with Euler reflection) to **$1.23293 \times 10^{-4}$** (**$+0.098\sigma$** vs PDG $1.2327(23) \times 10^{-4}$!).

### 2.3 KSRF Pion Charge Radius & Universal Weinberg–Tomozawa–Weinberg Scattering Bridge
From KSRF $m_\rho^{\mathrm{KSRF}} = 2\sqrt{2}\pi f_\pi = 826.07\,\mathrm{MeV}$ ($\hbar_{q_0} M_p$), VMD gives $\langle r_\pi^2 \rangle_{\mathrm{VMD}} = 6(\hbar c/m_\rho)^2 = 0.34237\,\mathrm{fm}^2$, and the Gasser–Leutwyler (1984) 1-loop chiral logarithm $-\frac{1}{16\pi^2 f_\pi^2}(\ln(m_\pi^2/m_\rho^2) + 1)(\hbar c)^2 = +0.07293\,\mathrm{fm}^2$ raises it to **$0.41530\,\mathrm{fm}^2$** ($-4.31\%$ vs PDG $0.434(5)\,\mathrm{fm}^2$, i.e. $-2.18\%$ on $r_\pi$).

Finally, `PionAnomalyDecaysAndScatteringBridge.lean` proves the exact Weinberg (1966) linear relation $2 a_0^0 + 7 a_0^2 = 0$, the strict hierarchy $a_0^2 < 0 < a_0^0 < a_0^0 - a_0^2$, and the **universal chiral scattering bridge** connecting $\pi\pi$ and $\pi N$ scattering independent of $f_\pi$ and $m_\pi^2$:
$$\left(1 + \frac{m_\pi}{M_p}\right)(a_{\pi N}^- m_\pi) = -2 a_0^2 = \frac{4}{7} a_0^0 = \frac{4}{9}(a_0^0 - a_0^2),$$
together with strict nucleon-recoil suppression $0 < a_{\pi N}^- m_\pi < -2 a_0^2$.

---

## 3. Literature & References

1. **S. L. Adler** (1969), Phys. Rev. **177**, 2426; **J. S. Bell, R. Jackiw** (1969), Nuovo Cim. A **60**, 47.
2. **I. Larin et al. (PrimEx-II Collaboration)** (2020), *Precision measurement of the neutral pion lifetime*, Science **368**, 506 ($\Gamma(\pi^0 \to \gamma\gamma) = 7.802 \pm 0.117\,\mathrm{eV}$).
3. **J. L. Goity, A. M. Bernstein, B. R. Holstein** (2002), Phys. Rev. D **66**, 076014; **K. Kampf, B. Moussallam** (2009), Phys. Rev. D **79**, 076005.
4. **T. Kinoshita** (1959), Phys. Rev. Lett. **2**, 477; **W. J. Marciano, A. Sirlin** (1993), *Radiative corrections to $\pi_{\ell 2}$ decays*, Phys. Rev. Lett. **71**, 3629; **V. Cirigliano, I. Rosell** (2007), Phys. Rev. Lett. **99**, 231801.
5. **J. Gasser, H. Leutwyler** (1983), Phys. Lett. B **125**, 325; Ann. Phys. **158**, 142 (1984); **G. Colangelo, J. Gasser, H. Leutwyler** (2001), Nucl. Phys. B **603**, 125.
6. **S. Weinberg** (1966), *Pion scattering lengths*, Phys. Rev. Lett. **17**, 616; **Y. Tomozawa** (1966), Nuovo Cim. A **46**, 707.
7. **J. R. Batley et al. (NA48/2 Collaboration)** (2010), Eur. Phys. J. C **70**, 635; **M. Hennebach et al. (PSI Pionic Hydrogen)** (2014), Eur. Phys. J. A **50**, 190.
8. **Particle Data Group (PDG 2024)**, Phys. Rev. D **110**, 030001.
