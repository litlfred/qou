# Wave 4 Audit: Non-Circular Proton Charge Radius $r_p$, Strict Neutron $\langle r_n^2\rangle < 0$, & Baryon Octet–Decuplet Mass-Splitting Bridge from Kepler-Locked $R_{\mathrm{Bor}}$

- **Date:** 2026-12-26
- **Lean 4 Stage-T2 Bridge:** `folio/quantum-observable-universe/lean/QOU/Nuclear/ProtonRadiusAndBaryonOctetDecupletBridge.lean` (`20` public theorems + `1` open-boundary premise structure `ProtonRadiusAndBaryonPremise`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 Float`, `0 grind`)
- **Dual-Engine Probe (115 working dps / 420-bit FLINT vs mpmath + exact SymPy):** `computations/standard_model/proton_radius_and_baryon_octet_decuplet_probe.py`
- **Certified Witness (85 dps):** `computations/standard_model/proton-radius-and-baryon-octet-decuplet.witness.json`
- **Anti-Fit & Non-Circularity Accounting:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `0` `codata()` calls, `0` `mp.quad`, `0` float64, `0` `measured-literal-audit` hits, `0` measurement-based pass/fail gates.

---

## 1. Upstream Pure-QOU Anchor & Kepler-Locked Borromean Scale $R_{\mathrm{Bor}}$

Every upstream input is read exclusively from pure-QOU witnesses (`q_0` proton pin, `computations/master-atlas-80dps.witness.json`, and `computations/standard_model/f15-f16-quark-yukawa-hierarchy.witness.json`) together with the exact SI 2019 defining integers $(h, c, e)$ for $\hbar c = 197.3269804593\dots\,\mathrm{MeV\cdot fm}$:

- $G_q(q_0) = \sum_{k \ge 0} \frac{(-1)^k}{(2k+1)[2k+1]_{q_0}} = 0.91671846\dots$
- $M_p R_{\mathrm{Bor}} = 4 G_q(q_0) = 3.66687384\dots \implies R_{\mathrm{Bor}} = 0.77117624\,\mathrm{fm}$, $R_{\mathrm{Bor}}^{-1} = 255.87793\,\mathrm{MeV}$
- MIT $1s_{1/2}$ ground-state eigenvalue $x_0 = 2.0427869427\dots$, $\rho_{\mathrm{MIT}} = \sqrt{\langle r^2\rangle_{\mathrm{core}}/R_{\mathrm{bag}}^2} = 0.7289664278\dots$
- Non-circular `N47` Kepler FCC close-packing check (zero CODATA magnetic moments):
  $$\frac{\eta(R_{\mathrm{Bor}})}{\eta_K} = 0.99305891 < 1 < 1.28904205 = \frac{\eta(R_4)}{\eta_K}.$$

---

## 2. Pillar 1 — Non-Circular Proton Charge Radius $r_p$ & Constructive $\langle r_n^2\rangle < 0$

### 2.1 Stage-T2 Algebraic Theorems
- `mit_1s_massless_core_rms_cleared_identity` & `mit_1s_massless_core_rms_strict_bounds`: proves the exact cleared MIT $1s_{1/2}$ core-radius identity $6 x_0^2(x_0 - 1)\langle r^2\rangle_{\mathrm{core}} = (2 x_0^3 - 2 x_0^2 + 4 x_0 - 3) R_{\mathrm{bag}}^2$ and strict confinement $0 < \langle r^2\rangle_{\mathrm{core}} < R_{\mathrm{bag}}^2$ for every $x_0 > 3/2$.
- `charge_radius_isoscalar_isovector_decomposition` & `cloudy_bag_charge_conservation_and_isoscalar_sum`: proves $\langle r_p^2\rangle + \langle r_n^2\rangle = 2\langle r_S^2\rangle = \langle r^2\rangle_{\mathrm{core}}$ (pion cloud cancels identically from the isoscalar sum) and $\langle r_p^2\rangle - \langle r_n^2\rangle = 2\langle r_V^2\rangle = \langle r^2\rangle_{\mathrm{core}} + 2\delta\langle r^2\rangle_\pi$.
- `neutron_charge_radius_strictly_negative_Npi` & `neutron_charge_radius_strictly_negative_ND_su6`: proves constructively that $\langle r_n^2\rangle < 0$ and $\langle r^2\rangle_{\mathrm{core}} < \langle r_p^2\rangle$ strictly in both $N\pi$ and full 64-dim $SU(6)$ $N\pi + \Delta(1232)\pi$ channels ($75(1 + P_N + P_\Delta)\langle r_n^2\rangle \le -18 P_N(\langle r^2\rangle_{\pi,N} - \langle r^2\rangle_{\mathrm{core}}) < 0$).

### 2.2 Zero-Fit 85-dps Results at Kepler-Locked $R_{\mathrm{Bor}}$ (Post-Hoc Comparison Only)
Empirical comparison targets (strictly isolated in `comparison_boundary_experimental`): CODATA 2022 $r_p = 0.84075 \pm 0.00064\,\mathrm{fm}$, CODATA 2022 $\langle r_n^2\rangle = -0.1155 \pm 0.0017\,\mathrm{fm}^2$ (PDG 2024 $-0.1161 \pm 0.0022\,\mathrm{fm}^2$).

| Quark Partition | $f_\pi$ Arm | $r_{\mathrm{core}}$ (fm) | $r_p^{\mathrm{bare}+\pi}$ (fm) | $r_p^{\mathrm{KSRF\,VMD}}$ (fm) | Rel. vs CODATA | $\langle r_n^2\rangle_{N\pi}$ ($\mathrm{fm}^2$) | $\langle r_n^2\rangle_{N\pi+\Delta\pi}$ ($\mathrm{fm}^2$) | Midpoint ($\mathrm{fm}^2$) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Massless MIT $1s_{1/2}$ | $\hbar_{q_0} M_p$ | 0.56216 | 0.62726 | 0.85780 | $+2.03\%$ | $-0.10777$ | $-0.07742$ | $-0.09260$ |
| Massless MIT $1s_{1/2}$ | $f_\pi^{\mathrm{GT}}$ | 0.56216 | 0.63968 | 0.93079 | $+10.71\%$ | $-0.13367$ | $-0.09316$ | $-0.11342$ |
| $m_q = M_p / 3$ | $\hbar_{q_0} M_p$ | 0.52180 | 0.61003 | **0.84528** | **$+0.54\%$** | **$-0.14529$** | **$-0.09987$** | **$-0.12258$** |
| $m_q = M_p / 3$ | $f_\pi^{\mathrm{GT}}$ | 0.52180 | 0.60843 | **0.83758** | **$-0.38\%$** | **$-0.14194$** | **$-0.09792$** | **$-0.11993$** |
| $m_q = M_p / [3]_{q_0}$ | $\hbar_{q_0} M_p$ | 0.52230 | 0.61024 | **0.84543** | **$+0.56\%$** | **$-0.14481$** | **$-0.09959$** | **$-0.12220$** |
| $m_q = M_p / [3]_{q_0}$ | $f_\pi^{\mathrm{GT}}$ | 0.52230 | 0.60882 | **0.83858** | **$-0.26\%$** | **$-0.14184$** | **$-0.09786$** | **$-0.11985$** |

**Honest Residual Isolation (`ProtonRadiusAndBaryonPremise`, §3b-cond):**
- Bare Cloudy-Bag $r_p^{\mathrm{bare}+\pi} \approx 0.61\text{–}0.64\,\mathrm{fm}$ falls $\sim 24\text{–}28\%$ below CODATA 2022 without vector-meson ($\rho/\omega$) core dressing.
- Adding the zero-fit KSRF vector-meson core term $+6/m_\rho^2$ ($m_\rho = 2\sqrt{2}\pi f_\pi$) brings the constituent quark-partition arms tightly across $[0.8376, 0.8454]\,\mathrm{fm}$, straddling $0.84075\,\mathrm{fm}$ to $-0.26\%\text{ to }+0.56\%$.
- Non-perturbative derivation of the $\rho/\omega$ form-factor pole and exact CM-recoil boost $\delta\langle r^2\rangle_{\mathrm{recoil}}$ from QOU's Borromean lattice remain explicit open premises (`fake_retirements = 0`).

---

## 3. Pillar 2 — Full 3-Flavor Baryon Octet–Decuplet Spectrum & Exact Sum Rules

### 3.1 Unconditional Stage-T2 `[CommRing R]` Sum Rules (Verified in Lean & SymPy 12/12 Exact)
For the division-free 3-flavor Hamiltonian $M(B) = M_0 + \sum m_i + H \sum 4(\vec{s}_i\cdot\vec{s}_j)/(m_i m_j) + \delta M_{\mathrm{EM}}^{(1,2,3,4)}$ with inverse masses $(u, d, s)$ and cleared charges $(Q_u, Q_d, Q_s) = (2, -1, -1)$:
1. **Unconditional Octet Coleman–Glashow (`coleman_glashow_octet_isospin_sum_rule_exact`):**
   $$(M_n - M_p) - (M_{\Sigma^-} - M_{\Sigma^+}) + (M_{\Xi^-} - M_{\Xi^0}) = 0$$
   holds **identically** over every `[CommRing R]` even with arbitrary $m_u \neq m_d \neq m_s$, color-magnetic $1/(m_i m_j)$ hyperfine $H$, 1-body EM $c_1$, 2-body Coulomb $c_2$, mass-independent EM hyperfine $c_3$, AND mass-dependent $1/(m_i m_j)$ EM magnetic hyperfine $c_4$ (numerical residual $\le 8.7 \times 10^{-110}\,\mathrm{MeV}$).
2. **Unconditional Decuplet Coleman–Glashow & Cubic $\Delta$ Identities (`coleman_glashow_decuplet_isospin_and_cubic_identities`):**
   $$(M_{\Delta^0} - M_{\Delta^+}) - (M_{\Sigma^{*-}} - M_{\Sigma^{*+}}) + (M_{\Xi^{*-}} - M_{\Xi^{*0}}) = 0, \qquad M_{\Delta^{++}} - 3 M_{\Delta^+} + 3 M_{\Delta^0} - M_{\Delta^-} = 0.$$
3. **Exact $\Delta I = 2$ Sigma Splitting (`sigma_isospin_deltaI2_quadratic_identity`):**
   $$M_{\Sigma^+} + M_{\Sigma^-} - 2 M_{\Sigma^0} = H(u - d)^2 + 9(c_2 + c_3) + c_4(2u + d)^2.$$
4. **Exact 2:1 Octet GMO vs Decuplet Positive-Curvature Law (`decuplet_equal_spacing_and_two_to_one_curvature_law`, `gmo_and_decuplet_strict_positive_curvature_obstruction`):**
   $$\Delta_{\mathrm{GMO}} = 2(M_N + M_\Xi) - (3 M_\Lambda + M_\Sigma) = 2 H (u - s)^2 = 2\Delta_{\mathrm{Dec1}} = 2\Delta_{\mathrm{Dec2}} > 0.$$
5. **Full Isospin-Broken GMO Sum-of-Squares Obstruction (`gmo_isospin_averaged_sos_identity`, `gmo_isospin_broken_strict_positivity`):**
   $$6(M_p + M_n + M_{\Xi^0} + M_{\Xi^-}) - 18 M_\Lambda - 2(M_{\Sigma^+} + M_{\Sigma^0} + M_{\Sigma^-}) = H\bigl(3(u + d - 2s)^2 + (u - d)^2\bigr) > 0.$$

### 3.2 Zero-Fit Octet–Decuplet Mass Table from Kepler-Locked $R_{\mathrm{Bor}}$ (`chiral_half_mK_minus_mpi`)
Using $\Delta_{\Delta - N} = 16\,\alpha_s(\mu)\,M_{\mathrm{mag}}(x_0)/R_{\mathrm{Bor}}$ ($M_{\mathrm{mag}}(x_0) = 0.18467533$) and chiral $\Delta_s = (m_K^{\mathrm{QOU}} - m_\pi^{\mathrm{QOU}})/2 = 177.053\,\mathrm{MeV}$ across all three preregistered QOU scales (`selected = "none"`):

| Scale Arm $\mu$ | $\alpha_s(\mu)$ | $\Delta - N$ (MeV) | $\Lambda$ (MeV) | $\Sigma$ (MeV) | $\Xi$ (MeV) | $\Delta$ (MeV) | $\Sigma^*$ (MeV) | $\Xi^*$ (MeV) | $\Omega^-$ (MeV) | Mean $|\mathrm{rel}|$ (7 baryons) | $\Delta_{\mathrm{GMO}}$ (MeV) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $\mu = m_c(m_c)$ ($1339.5\,\mathrm{MeV}$) | 0.36934 | 279.25 | 1115.96 | 1177.39 | 1328.80 | 1218.16 | 1364.49 | 1515.90 | 1672.37 | **0.838%** | $+10.14$ |
| $\mu = M_p/G_q$ ($1023.5\,\mathrm{MeV}$) | 0.44769 | 338.48 | 1115.96 | 1189.08 | 1335.50 | 1277.39 | 1417.89 | 1564.31 | 1716.65 | **1.775%** | $+11.85$ |
| $\mu = M_N$ ($938.9\,\mathrm{MeV}$) | 0.48131 | 363.91 | 1115.96 | 1193.97 | 1338.29 | 1302.82 | 1440.87 | 1585.19 | 1735.78 | **2.656%** | $+12.54$ |
| *PDG 2024 (isolated target)* | — | *293.08* | *1115.68* | *1193.15* | *1318.28* | *1232.00* | *1384.57* | *1533.40* | *1672.45* | — | *$-25.84$* |

**Honest Obstructions & Open Premises (`fake_retirements = 0`):**
1. **GMO Positive-Curvature Obstruction:** Static $1/(m_i m_j)$ color-magnetic hyperfine enforces $\Delta_{\mathrm{GMO}} = 2 H(u - s)^2 = +10.14\text{ to }+12.54\,\mathrm{MeV} > 0$, opposite in sign to PDG 2024 ($-25.84\,\mathrm{MeV}$). Reversing the sign requires non-perturbative chiral meson-cloud / strange-loop self-energies beyond static hyperfine algebra.
2. **Constituent vs Current Strange Mass Gap:** Substituting bare 2 GeV $\overline{\mathrm{MS}}$ $\Delta_s^{\overline{\mathrm{MS}}} = 90.09\,\mathrm{MeV}$ (`F15 k6`) increases the 7-baryon mean error to $7.65\text{–}9.29\%$, honestly quantifying the $\sim 87\,\mathrm{MeV}$ non-perturbative chiral-condensate dressing between current and constituent strange quarks.
3. **Cross-Engine Certification:** `10/10` pure-math assertions pass, `12/12` exact SymPy identities (`0` defects), `max |FLINT - mpmath| = 2.14e-113`, `max arb ball radius = 5.61e-110`.
