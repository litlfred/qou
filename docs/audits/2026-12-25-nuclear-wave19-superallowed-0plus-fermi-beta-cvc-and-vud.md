# Nuclear Wave-19 Audit: Superallowed $0^+ \to 0^+$ Pure-Fermi Nuclear $\beta$-Decay, Exact CVC $\mathcal{F}t$ Universality, Nuclear $\delta_R' - \delta_C$ Collapse & Direct Nuclear $|V_{ud}|$ Closure Bridge

- **Date:** 2026-12-25
- **Branch:** `antigravity/nuclear-wave19-superallowed-0plus-fermi-beta-cvc-and-vud`
- **Protocol:** Strict zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `quadrature_calls = 0`, `105`-dps `flint.arb` ball arithmetic cross-checked at `95`-dps `mpmath`, `85`-dps witness output)
- **Lean Module:** [`SuperallowedFermiBetaCVCAndVudBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/SuperallowedFermiBetaCVCAndVudBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))
- **Probe & Witness:**
  - [`computations/nuclear/nuclear_wave19_superallowed_fermi_beta_probe.py`](../../computations/nuclear/nuclear_wave19_superallowed_fermi_beta_probe.py)
  - [`computations/nuclear/nuclear-wave19-superallowed-fermi-beta.witness.json`](../../computations/nuclear/nuclear-wave19-superallowed-fermi-beta.witness.json)

---

## 1. Scientific Scope & Upstream QOU Synthesis

Superallowed $0^+ \to 0^+$ pure-Fermi $\beta^+$ transitions between $T = 1$ isobaric analog states provide the cleanest nuclear test of the Conserved Vector Current (`CVC`) hypothesis and the primary nuclear determination of the CKM quark-mixing matrix element $|V_{ud}|$. Because $0^+ \to 0^+$ strictly forbids Gamow–Teller ($\Delta J = 1$) transitions, the nuclear weak amplitude depends exclusively on the vector isospin ladder $|M_F|^2 = T(T+1) - T_z(T_z + 1) = 2$.

This wave directly unifies five upstream QOU breakthroughs into a single zero-fit, zero-quadrature nuclear weak-interaction bridge:

1. **Promoted custodial $\sigma = -1$ electroweak scale (`#18946`):** $v_{\mathrm{weak}} = 246.2196436\;\mathrm{GeV}$ (`-29.22 ppb` / `-0.114σ`), $G_F = 1.1663787682 \times 10^{-5}\;\mathrm{GeV}^{-2}$.
2. **Bring-curve CKM closure (`#18921`, `#18972`):** Stage 3A $|V_{ud}| = 0.97413275$, Stage 3B $|V_{ud}| = 0.97419594$, plus QOU inner radiative corrections $\Delta_R^V$ (Weinberg $\ln 3$ `0.024522`, Sector-5 sharp `0.023976`).
3. **Form C fine-structure & proton-pinned nuclear geometry (`#18936`, `#18978`, `#19095`):** $1/\alpha_{\mathrm{em}}(q_0) = 137.035935$, $r_{0,\mathrm{FCC}} = 1.172060\;\mathrm{fm}$, and exact $\langle r^2 \rangle$ harmonic-oscillator shell spacing $\hbar\omega_0^{\mathrm{QOU}} = \frac{5}{4}\left(\frac{3}{2}\right)^{1/3}\frac{(\hbar c)^2}{m_N r_{0,\mathrm{FCC}}^2} A^{-1/3} = 43.1969\,A^{-1/3}\;\mathrm{MeV}$.
4. **Isobaric Analog States & IMME (`#19017`):** Exact $T = 1$ analog multiplet structure connecting $T_z = -1 \to 0$ and $T_z = 0 \to +1$ transitions.
5. **Free-neutron $\beta$-decay lifetime & correlations (`#18932`, `#19010`, `#18924`):** Pathway A1 phase space $f_{\mathrm{sym}} = 1.69196688$ and $\tau_n^{\mathrm{QOU}} = 878.2608\;\mathrm{s}$ (`-0.28σ`), linked directly to superallowed $\mathcal{F}t$ via the exact $G_F^2 |V_{ud}|^2$-free ratio $\frac{(f^R t)_n}{\mathcal{F}t_{0^+}} = \frac{2}{1 + 3 g_A^2}$.

---

## 2. Pillar 1: Exact Universal Master Constant $K / (\hbar c)^6$

Evaluating $K / (\hbar c)^6 = \frac{2\pi^3 \hbar \ln 2}{(m_e c^2)^5}$ from exact 2019 SI definitions ($h, e, c$) and CODATA 2022 $m_e = 0.51099895069\;\mathrm{MeV}$ in `105`-dps `flint.arb` yields:
$$\frac{K}{(\hbar c)^6} = 8120.27618203 \times 10^{-10}\;\mathrm{GeV}^{-4}\mathrm{s},$$
matching Hardy & Towner (2020)'s `8120.27648(26) × 10⁻¹⁰ GeV⁻⁴ s` to **`-0.0367 ppm` (`-1.146σ`)** with exact `flint.arb` radius `< 10^{-103}`.

---

## 3. Pillar 2: 13-Transition CVC Universality Collapse ($^{10}\mathrm{C}$ to $^{74}\mathrm{Rb}$)

### 3.1 Closed-Form Analytic Zero-Fit QOU Outer Radiative ($\delta_R'^{\mathrm{QOU}}$) & Damgaard Coulomb Mixing ($\delta_C^{\mathrm{Damg,QOU}}$)

To avoid all numeric quadrature (`quadrature_calls = 0`), we evaluate the exact elementary tree-level phase-space integral $f_0(W_0)$ and exact spectrum-weighted mean positron energy $\bar{W}(W_0)$:
$$f_0(W_0) = \frac{1}{60}\sqrt{W_0^2 - 1}\,(2W_0^4 - 9W_0^2 - 8) + \frac{1}{4}W_0\operatorname{arcosh}(W_0), \qquad \bar{W}(W_0) = \frac{W_0^2 I_2 - 2W_0 I_3 + I_4}{f_0(W_0)}.$$
Evaluating Sirlin's (1967) universal $O(\alpha)$ outer radiative function $g(\bar{W}, W_0)$ (using certified dilogarithm $\mathrm{Li}_2$ with exact geometric remainder bound) plus Sirlin's (1987) leading-log $O(Z\alpha^2)$ correction $Z_d\alpha^2 \ln\!\left(\frac{m_p}{2 m_e \bar{W}}\right)$ reproduces Hardy & Towner's entire $\delta_R'$ table across $Z_d = 5\text{--}36$ to a mean absolute error of **`0.0681` percentage points** — including the classic non-monotonic minimum near $Z_d \approx 17\text{--}26$ where falling $O(\alpha)\bar{g}(W_0)$ crosses rising $O(Z\alpha^2)$.

For isospin-symmetry breaking $\delta_C$, Damgaard's (1969) analytic harmonic-oscillator Coulomb radial-mixing formula evaluated purely from QOU scales (`r_{0,\mathrm{FCC}}`, Form C $\alpha$, $m_N$, exact $\langle r^2\rangle$ $\hbar\omega_0^{\mathrm{QOU}}$) reads:
$$\delta_C^{\mathrm{Damg,QOU}}(Z_d, A; n, \ell) = \frac{Z_d^2 (\alpha\hbar c)^2 (\hbar c)^4}{16 m_N^2 (\hbar\omega_0^{\mathrm{QOU}})^4 R_{\mathrm{FCC}}^6}\,(n+1)\!\left(n + \ell + \frac{3}{2}\right) = 0.002469\% \times Z_d^2 A^{-2/3}(n+1)\!\left(n+\ell+\frac{3}{2}\right),$$
automatically producing the sharp $2\times$ radial-node jump (`damgaard_radial_node_doubling`) when entering the $1p$ shell ($n = 1$) at $^{62}\mathrm{Ga}$ (`0.993%` vs SM-SW `1.48%`) and $^{74}\mathrm{Rb}$ (`1.271%` vs SM-SW `1.63%`).

### 3.2 Full 13-Transition Benchmark Table (Hardy & Towner 2020 + Towner & Hardy 2010)

| Transition | $Z_d$ | $A$ | $Q_{EC}$ (keV) | $f t_{\mathrm{exp}}$ (s) | $\delta_R'^{\mathrm{QOU}}$ (%) | $\delta_R'^{\mathrm{HT}}$ (%) | $\delta_C^{\mathrm{QOU}}$ (%) | $\delta_C^{\mathrm{SM-SW}}$ (%) | $\mathcal{F}t_{B1}^{\mathrm{QOU}}$ (s) | $\mathcal{F}t_{B2}^{\mathrm{QOU+NS}}$ (s) | $\mathcal{F}t_{C}^{\mathrm{SM-SW}}$ (s) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{10}\mathrm{C} \to {}^{10}\mathrm{B}$ | 5 | 10 | 1907.994 | 3042.4 | 1.630 | 1.679 | 0.033 | 0.175 | 3090.97 | 3080.30 | 3077.39 |
| $^{14}\mathrm{O} \to {}^{14}\mathrm{N}$ | 7 | 14 | 2831.543 | 3042.23 | 1.580 | 1.543 | 0.052 | 0.330 | 3088.68 | 3081.11 | 3071.40 |
| $^{22}\mathrm{Mg} \to {}^{22}\mathrm{Na}$ | 11 | 22 | 4124.49 | 3051.1 | 1.520 | 1.466 | 0.133 | 0.380 | 3093.33 | 3086.36 | 3077.09 |
| $^{26m}\mathrm{Al} \to {}^{26}\mathrm{Mg}$ | 12 | 26 | 4232.72 | 3037.61 | 1.535 | 1.478 | 0.142 | 0.310 | 3079.87 | 3080.02 | 3073.10 |
| $^{34}\mathrm{Cl} \to {}^{34}\mathrm{S}$ | 16 | 34 | 5491.662 | 3049.43 | 1.505 | 1.443 | 0.211 | 0.650 | 3088.80 | 3086.17 | 3070.69 |
| $^{34}\mathrm{Ar} \to {}^{34}\mathrm{Cl}$ | 17 | 34 | 6061.83 | 3058.0 | 1.475 | 1.412 | 0.238 | 0.665 | 3095.73 | 3090.14 | 3074.97 |
| $^{38m}\mathrm{K} \to {}^{38}\mathrm{Ar}$ | 18 | 38 | 6044.240 | 3051.45 | 1.504 | 1.440 | 0.248 | 0.655 | 3089.68 | 3086.58 | 3072.02 |
| $^{42}\mathrm{Sc} \to {}^{42}\mathrm{Ca}$ | 20 | 42 | 6426.34 | 3047.7 | 1.522 | 1.453 | 0.368 | 0.665 | 3082.69 | 3083.77 | 3072.50 |
| $^{46}\mathrm{V} \to {}^{46}\mathrm{Ti}$ | 22 | 46 | 7052.45 | 3050.33 | 1.518 | 1.445 | 0.419 | 0.620 | 3083.65 | 3082.57 | 3074.13 |
| $^{50}\mathrm{Mn} \to {}^{50}\mathrm{Cr}$ | 24 | 50 | 7634.453 | 3048.4 | 1.520 | 1.444 | 0.472 | 0.655 | 3080.14 | 3078.90 | 3070.92 |
| $^{54}\mathrm{Co} \to {}^{54}\mathrm{Fe}$ | 26 | 54 | 8244.38 | 3050.8 | 1.522 | 1.443 | 0.526 | 0.770 | 3080.94 | 3079.86 | 3069.90 |
| $^{62}\mathrm{Ga} \to {}^{62}\mathrm{Zn}$ | 30 | 62 | 9181.07 | 3074.1 | 1.551 | 1.459 | 0.993 | 1.480 | 3090.78 | 3089.37 | 3071.38 |
| $^{74}\mathrm{Rb} \to {}^{74}\mathrm{Kr}$ | 36 | 74 | 10416.8 | 3084.9 | 1.611 | 1.500 | 1.271 | 1.630 | 3094.74 | 3092.39 | 3077.78 |

### 3.3 CVC Spread-Collapse Summary

- **Arm A (Uncorrected experimental $f t$):** range **`47.29 s`** (`3037.61–3084.90 s`), stdev **`13.02 s`** (`0.427%`).
- **Arm B1 (Pure zero-fit QOU closed-form Sirlin $\delta_R'^{\mathrm{QOU}}$ + Damgaard $\delta_C^{\mathrm{QOU}}$, $\delta_{\mathrm{NS}} = 0$):** range **`15.86 s` (`2.981×` collapse)**, stdev **`5.61 s` (`2.320×` collapse)**.
- **Arm B2 (QOU analytic + nuclear-structure $\delta_{\mathrm{NS}}$):** range **`13.49 s` (`3.506×` collapse)**, stdev **`4.42 s` (`2.943×` collapse)**.
- **Arm C (Full Hardy–Towner SM-SW CVC closure):** range **`7.88 s` (`6.003×` collapse)**, stdev **`2.71 s` (`4.799×` collapse)**, weighted average **`3072.45 ± 0.70 s`** (matching HT2020 `3072.24(1.85) s`), **`χ²/dof = 0.435`**.

---

## 4. Pillar 3: Direct Nuclear $|V_{ud}|$ Closure & QOU CKM Bridge

Using QOU's promoted custodial $\sigma = -1$ Fermi constant $G_F^{\mathrm{QOU}} = 1.1663787682 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (`#18946`) and Bring-curve Stage 3A $|V_{ud}| = 0.97413275$ (`#18921`):

| $\Delta_R^V$ Arm | $\Delta_R^V$ | $\mathcal{F}t_{\mathrm{QOU}}^{\mathrm{Stage3A}}$ (s) | Pull vs HT2020 ($\sigma$) | $|V_{ud}|_{\mathrm{nuc}}$ (HT2020) | Pull Stage 3A vs $|V_{ud}|_{\mathrm{nuc}}$ ($\sigma$) | First-row sum ($|V_{ud}|_{\mathrm{nuc}}^2 + |V_{us}|_{\mathrm{3A}}^2 + |V_{ub}|_{\mathrm{3A}}^2$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| SGPR 2018 (dispersion) | `0.02467` | `3069.314` | `-1.58σ` | `0.973669(311)` | `+1.49σ` | `0.999096` |
| QOU Weinberg $\ln 3$ | `0.024522` | `3069.756` | `-1.34σ` | `0.973739(311)` | `+1.27σ` | `0.999233` |
| Ma et al. 2024 (lattice) | `0.02439` | `3070.153` | `-1.13σ` | `0.973802(307)` | `+1.08σ` | `0.999355` |
| Cirigliano et al. 2023 | `0.02426` | `3070.542` | `-0.92σ` | `0.973864(330)` | `+0.81σ` | `0.999476` |
| **QOU Sector-5 sharp** | **`0.023976`** | **`3071.393`** | **`-0.46σ`** | **`0.973998(311)`** | **`+0.43σ`** | **`0.999738`** |

Under Seng–Gorchtein–Patel–Ramsey-Musolf (2018), direct nuclear extraction recovers $|V_{ud}|_{\mathrm{nuc}} = 0.973669(311)$ (matching Hardy–Towner 2020's `0.97373(31)` within `-0.20σ` and quantifying the `+1.49σ` Cabibbo Angle Anomaly tension against exact Bring-curve unitarity). Under QOU's own Sector-5 sharp $\Delta_R^V = 0.023976$, both $\mathcal{F}t$ (`-0.46σ`) and $|V_{ud}|_{\mathrm{nuc}} = 0.973998(311)$ (`+0.43σ` vs Stage 3A `0.974133`) close cleanly within `0.5σ` with first-row unitarity `0.99974`.

---

## 5. Pillar 4: Exact Neutron-vs-Superallowed Axial-Ratio Bridge (`#18932`, `#19010`)

By the Lean theorem `neutron_to_superallowed_ratio_cleared`, taking the ratio of free-neutron $\beta$-decay to superallowed $0^+ \to 0^+$ decay cancels $G_F^2 |V_{ud}|^2 (1 + \Delta_R^V)$ **identically** (`0` algebraic residual):
$$\frac{(f^R t)_n}{\mathcal{F}t_{0^+}} = \frac{2}{1 + 3 g_A^2} \implies g_A = \sqrt{\frac{1}{3}\left(\frac{2\mathcal{F}t_{0^+}}{(f^R t)_n} - 1\right)}.$$
Using QOU's closed-form Pathway A1 neutron phase space $f_{\mathrm{sym}} = 1.69196688$ (`#18932`) multiplied by closed-form Sirlin $(1 + \delta_{R,n}^{\mathrm{closed}})$ evaluated at exact $\bar{W}_n = 1.713243$ (`f_n^R = 1.716452`):

- **With UCN bottle $\tau_n = 878.4(5)\;\mathrm{s}$ & HT2020 $\overline{\mathcal{F}t} = 3072.24\;\mathrm{s}$:** $(f^R t)_n = 1045.080\;\mathrm{s}$, ratio $= 0.340169$, yielding **`g_A = 1.275335`** vs PDG 2024 `1.2754(13)` — **`-0.050σ` (`-0.0051%`, fifty parts per million!)**.
- **Pure internal QOU closure (Pathway A1 $\tau_n^{\mathrm{QOU}} = 878.2608\;\mathrm{s}$ & QOU Weinberg-$\ln 3$ $\mathcal{F}t = 3069.756\;\mathrm{s}$):** yields **`g_A = 1.274835`** (**`-0.435σ`** vs PDG 2024).

---

## 6. Formal Stage-T2 Lean 4.24.0 Certification & Precision

[`SuperallowedFermiBetaCVCAndVudBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/SuperallowedFermiBetaCVCAndVudBridge.lean) compiles cleanly (`scripts/lean-direct-cone.sh -j 1`, `ok=1`, `0 sorry`, `0` custom axioms, `lean-best-practices-lint`: `critical=0, major=0, minor=0`) over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, certifying 11 theorems plus `SuperallowedFermiBetaCVCConditionalPackage`. All numerical quantities are certified in `105`-dps `flint.arb` (`max rad = 3.874e-99`), cross-checked against `95`-dps `mpmath` (`max diff = 1.151e-92`), with `max Stage-T2 residual = 0`.

---

## 7. Literature References

1. R. P. Feynman and M. Gell-Mann, *Theory of the Fermi interaction*, Phys. Rev. **109**, 193–198 (1958).
2. A. Sirlin, *General properties of the electromagnetic corrections to the beta decay of a physical nucleon*, Phys. Rev. **164**, 1767–1775 (1967).
3. J. Damgaard, *Coulomb mixing in superallowed $\beta$-decays*, Nucl. Phys. A **130**, 233–240 (1969).
4. A. Sirlin, *Remarks concerning the $O(Z\alpha^2)$ corrections to Fermi decays, conserved-vector-current predictions, and universality*, Phys. Rev. D **35**, 3423–3427 (1987); W. Jaus and G. Rasche, Phys. Rev. D **35**, 3420–3422 (1987).
5. I. S. Towner and J. C. Hardy, *Calculated corrections to superallowed Fermi $\beta$ decay: New evaluation of the nuclear-structure-dependent terms*, Phys. Rev. C **66**, 035501 (2002); *Comparative tests of isospin-symmetry-breaking corrections to superallowed $0^+ \to 0^+$ nuclear $\beta$ decay*, Phys. Rev. C **82**, 065501 (2010).
6. C.-Y. Seng, M. Gorchtein, H. H. Patel, and M. J. Ramsey-Musolf, *Reduced hadronic uncertainty in the determination of $V_{ud}$*, Phys. Rev. Lett. **121**, 241804 (2018).
7. J. C. Hardy and I. S. Towner, *Superallowed $0^+ \to 0^+$ nuclear $\beta$ decays: 2020 critical survey, with implications for $V_{ud}$ and CKM unitarity*, Phys. Rev. C **102**, 045501 (2020).
8. V. Cirigliano, W. Dekens, E. Mereghetti, and O. Tomalak, *Effective field theory for radiative corrections to charged-current processes: Vector coupling*, Phys. Rev. D **108**, 053003 (2023).
9. P. Plattner et al., *Nuclear charge radius of $^{26m}\mathrm{Al}$ and its implication for $V_{ud}$ in the Cabibbo–Kobayashi–Maskawa matrix*, Phys. Rev. Lett. **131**, 222502 (2023).
10. R. L. Workman et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
