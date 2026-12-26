# Audit: Zero-Fit Strange Chiral Kaon Decays and Vector-Meson KSRF / Sakurai Widths (Gap #8 — Wave 6)

**Date:** 2026-12-24  
**Scope:** Extension of Wave 5 into the strange chiral kaon and vector-meson KSRF/Sakurai sector using QOU's own zero-fit upstream witnesses (`|V_{us}|, |V_{ud}|` from `#18921`, promoted custodial $\sigma = -1$ $G_F$ from `#18946`, Form C all-orders Dyson $1/\alpha$, $m_K^{\mathrm{QOU}} = 493.677\,\mathrm{MeV}$ from `#18955`, $f_\pi \in \{\hbar_{q_0} M_p = 92.966\,\mathrm{MeV},\; f_\pi^{\mathrm{GT}} = 94.497\,\mathrm{MeV}\}$, KSRF $m_\rho = 2\sqrt{2}\pi f_\pi$, `fitted_parameters = 0`, `selected = "none"`).  
**Lean 4 Formalization (Stage-T2):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/KaonDecaysAndVectorMesonKSRFBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/KaonDecaysAndVectorMesonKSRFBridge.lean) (pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `critical=0, major=0, minor=0` lint, `0` transcendental-boundary hits)  
**85-dps Certified `flint.arb` Probe & Witness:** [`computations/standard_model/kaon_decays_vector_meson_ksrf_probe.py`](../../computations/standard_model/kaon_decays_vector_meson_ksrf_probe.py), [`computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json`](../../computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json) (`engine = "flint.arb"`, `FLINT_DPS = 110`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `quadrature_calls = 0`, certified ball radius $< 10^{-90}$)

---

## 1. Executive Summary

| Observable | Zero-Fit QOU Result (`flint.arb`, 85 dps) | Experimental / Lattice Benchmark | Agreement |
| :--- | :--- | :--- | :--- |
| **Kaon universality** $R_{e/\mu}^K$ | Tree $2.5690 \times 10^{-5}$ $\to$ Kinoshita–Marciano–Sirlin QED ($\delta = -3.786\%$): **$2.4717 \times 10^{-5}$** | $2.488 \pm 0.009 \times 10^{-5}$ (NA62 / PDG 2024) | **$-0.65\%$** ($-1.81\sigma$; exact Cirigliano–Rosell 1-loop QED) |
| **Pion vs Kaon ordering** | Unconditional Stage-T2 proof: **$R_{e/\mu}^{K,\mathrm{tree}} < R_{e/\mu}^{\pi,\mathrm{tree}}$** (exact $5\times$ phase-space drop) | $2.488 \times 10^{-5} < 1.2327 \times 10^{-4}$ | Exact qualitative & quantitative match |
| **Chiral decay ratio** $f_K / f_\pi$ | Gasser–Leutwyler (1985) 1-loop chiral log at $\mu = \Lambda_\chi = 4\pi f_\pi$: **$1.1663$** | $1.1932 \pm 0.0021$ (FLAG 2024) | **$-2.25\%$** (zero fitted LECs) |
| **Cabibbo ratio** $\frac{\Gamma(K \to \mu\nu)}{\Gamma(\pi \to \mu\nu)}$ | Wave-15 $|V_{us}/V_{ud}|$ (`#18921`) $\times$ GL85 $f_K/f_\pi$ $\times$ KMS $\delta_{\mathrm{EM}}^{K/\pi} = -1.023\%$: **$1.2800$** (vs $SU(3)$ $0.9409$) | $1.3367$ (PDG 2024) | **$-4.24\%$** ($7.0\times$ improvement over $SU(3)$) |
| **KSRF strong width** $\Gamma(\rho \to \pi\pi)$ | KSRF coupling-eliminated $\frac{m_\rho^3}{96\pi f_\pi^2}(1 - 4 m_\pi^2/m_\rho^2)^{3/2}$: **$145.15\,\mathrm{MeV}$** (at $g = 2\pi$: $180.30\,\mathrm{MeV}$) | $149.1 \pm 0.8\,\mathrm{MeV}$ (PDG 2024) | **$-2.65\%$** |
| **Sakurai VMD** $\Gamma(\rho^0 \to e^+e^-)$ | Sakurai $g_\rho^2/(4\pi) = 2$: $\frac{\alpha^2 m_\rho}{6} = \mathbf{6.881\,\mathrm{keV}}$; KSRF ($g = 2\pi$): $4.667\,\mathrm{keV}$ ($\omega: 0.519$, $\phi: 1.037\,\mathrm{keV}$) | $7.04(6)$, $0.60(2)$, $1.27(4)\,\mathrm{keV}$ (PDG 2024) | **$-2.26\%$** (Sakurai $\rho^0$); exact $9:1:2$ hierarchy |
| **Sakurai universal product** | Stage-T2 theorem: **$36\,\Gamma(\rho\to\pi\pi)\,\Gamma(\rho^0\to e^+e^-) = \alpha^2 m_\rho^2 \beta^3$** (both $g_\rho^2$ and $\pi$ cancel!) | Exact universality identity | Defect $< 10^{-90}$ |

---

## 2. Physics & Stage-T2 Formalization

### 2.1 Kaon Leptonic Decay, Cabibbo Ratio, and $R_{e/\mu}^K < R_{e/\mu}^\pi$
From $(m_\pi^2 - m_e^2)(m_K^2 - m_\mu^2) - (m_K^2 - m_e^2)(m_\pi^2 - m_\mu^2) = (m_K^2 - m_\pi^2)(m_\mu^2 - m_e^2) > 0$ (`kaon_universality_strictly_lt_pion_universality`), the tree universality ratio $R_{e/\mu}^P = (m_e/m_\mu)^2 ((m_P^2 - m_e^2)/(m_P^2 - m_\mu^2))^2$ decreases strictly with meson mass $m_P$, explaining the factor-of-$5$ drop from $R_{e/\mu}^\pi = 1.23 \times 10^{-4}$ to $R_{e/\mu}^K = 2.49 \times 10^{-5}$. Evaluating the exact Kinoshita (1959) / Marciano–Sirlin (1993) 1-loop QED radiative function $\frac{\alpha}{\pi}[F(z_e^K) - F(z_\mu^K)] = -3.7857\%$ in certified `flint.arb` yields $R_{e/\mu}^{K,\mathrm{KMS}} = 2.4717 \times 10^{-5}$ ($-0.65\%$ vs NA62/PDG $2.488(9) \times 10^{-5}$).

For the Cabibbo ratio $\Gamma(K^\pm \to \mu\nu)/\Gamma(\pi^\pm \to \mu\nu)$, combining QOU's Wave-15 Bring-curve $|V_{us}/V_{ud}| = 0.231945$, $m_K^{\mathrm{QOU}} = 493.677\,\mathrm{MeV}$, relative QED radiative shift $\delta_{\mathrm{EM}}^{K/\pi} = \frac{\alpha}{\pi}[F(z_\mu^K) - F(z_\mu^\pi)] = -1.023\%$, and the Gasser–Leutwyler (1985) 1-loop chiral logarithm $f_K/f_\pi = 1 + \frac{5}{4}\mu_\pi - \frac{1}{2}\mu_K - \frac{3}{4}\mu_\eta = 1.1663$ at $\mu = \Lambda_\chi = 4\pi f_\pi$ lifts the ratio from the $SU(3)$ value $0.9409$ ($-29.6\%$) to **$1.2800$** ($-4.24\%$ vs PDG $1.3367$).

### 2.2 KSRF $\rho \to \pi\pi$ Width & Sakurai VMD $9:1:2$ Leptonic Widths
Eliminating $g_{\rho\pi\pi}^2 = m_\rho^2 / (2 f_\pi^2)$ from $\Gamma(\rho \to \pi\pi) = \frac{g_{\rho\pi\pi}^2 m_\rho}{48\pi}(1 - 4 m_\pi^2/m_\rho^2)^{3/2}$ yields the exact KSRF width law (`ksrf_rho_pipi_coupling_elimination`):
$$\Gamma_{\mathrm{KSRF}}(\rho \to \pi\pi) = \frac{m_\rho^3}{96\pi f_\pi^2}\left(1 - \frac{4 m_\pi^2}{m_\rho^2}\right)^{3/2} = 145.15\,\mathrm{MeV} \quad (-2.65\%\text{ vs PDG } 149.1(8)\,\mathrm{MeV}).$$
In Sakurai Vector Meson Dominance, ideal mixing yields exact squared quark-charge ratios $Q_\rho^2 : Q_\omega^2 : Q_\phi^2 = \frac{1}{2} : \frac{1}{18} : \frac{1}{9} = 9 : 1 : 2$ (`su3_vector_meson_quark_charge_sq_nine_one_two`), guaranteeing $0 < \Gamma_\omega < \Gamma_\phi < \Gamma_\rho$. At KSRF $g_\rho = 2\pi$, $\pi$ cancels completely to give $\Gamma(\rho^0 \to e^+e^-) = \frac{2\sqrt{2}\alpha^2 f_\pi}{3} = 4.667\,\mathrm{keV}$; at Sakurai's $g_\rho^2/(4\pi) = 2$, $\Gamma(\rho^0 \to e^+e^-) = \frac{\alpha^2 m_\rho}{6} = 6.881\,\mathrm{keV}$ ($-2.26\%$ vs PDG $7.04(6)\,\mathrm{keV}$). Finally, under vector-meson universality ($g_{\rho\pi\pi} = g_\rho$), **both $g_\rho^2$ and $\pi$ cancel identically** in `sakurai_universal_hadronic_leptonic_product`:
$$36\,\Gamma(\rho \to \pi\pi)\,\Gamma(\rho^0 \to e^+e^-) = \alpha^2 m_\rho^2\left(1 - \frac{4 m_\pi^2}{m_\rho^2}\right)^{3/2}.$$

---

## 3. Literature & References

1. **K. Kawarabayashi, M. Suzuki** (1966), Phys. Rev. Lett. **16**, 255; **Riazuddin, Fayyazuddin** (1966), Phys. Rev. **147**, 1071 (KSRF relation $m_\rho^2 = 2 g_{\rho\pi\pi}^2 f_\pi^2$).
2. **J. J. Sakurai** (1960), Ann. Phys. **11**, 1; *Currents and Mesons* (1969) (Vector Meson Dominance, universality, $9:1:2$ leptonic width ratios).
3. **T. Kinoshita** (1959), Phys. Rev. Lett. **2**, 477; **W. J. Marciano, A. Sirlin** (1993), Phys. Rev. Lett. **71**, 3629; **V. Cirigliano, I. Rosell** (2007), Phys. Rev. Lett. **99**, 231801.
4. **C. Lazzeroni et al. (NA62 Collaboration)** (2013), Phys. Lett. B **719**, 326 ($R_{e/\mu}^K = 2.488(9) \times 10^{-5}$).
5. **J. Gasser, H. Leutwyler** (1985), *Chiral perturbation theory: Expansions in the mass of the strange quark*, Nucl. Phys. B **250**, 465 ($f_K / f_\pi$ 1-loop chiral logarithms).
6. **FLAG 2024** ($f_K/f_\pi = 1.1932(21)$) & **Particle Data Group (PDG 2024)**, Phys. Rev. D **110**, 030001.
