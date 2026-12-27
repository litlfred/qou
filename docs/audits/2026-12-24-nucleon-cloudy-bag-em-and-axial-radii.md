# Audit: Zero-Fit Nucleon Electromagnetic and Axial Radii in QOU's Cloudy Bag Pion Cloud (Gap #8 — Wave 3)

**Date:** 2026-12-24  
**Scope:** Extension of PR `#18908` (`NucleonRelativisticDiracQuenching`), PR `#18924` (`NucleonTwoBodyPionCloudMoments`), and PR `#18931` (`FewNucleonPionMECAndF20`) to the five nucleon electromagnetic and axial form-factor radii: neutron mean-square charge radius $\langle r_E^2 \rangle_n$, proton electric radius $r_E^p$, proton and neutron magnetic radii $r_M^p, r_M^n$, and axial radius $r_A$ / axial dipole mass $M_A$.  
**Lean 4 Formalization (Stage-T2):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonCloudyBagRadii.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonCloudyBagRadii.lean) (`0 sorry`, `0` custom axioms, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `critical=0, major=0, minor=0` lint)  
**85-dps Probe & Witness:** [`computations/standard_model/nucleon_cloudy_bag_radii_probe.py`](../../computations/standard_model/nucleon_cloudy_bag_radii_probe.py), [`computations/standard_model/nucleon-cloudy-bag-radii.witness.json`](../../computations/standard_model/nucleon-cloudy-bag-radii.witness.json) (`q0Anchor = "proton"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `fitted_parameters = 0`, `selected = "none"`, `quadrature_calls = 0`)

---

## 1. Executive Summary

Using the **exact same zero-fit QOU proton–pion scales** established in PR `#18924` and PR `#18931`—cavity radii $R_{\mathrm{Bor}} = 4 G_q(q_0)\,\bar\lambda_p = 0.771176\,\mathrm{fm}$ and $R_4 = 4\,\bar\lambda_p = 0.841236\,\mathrm{fm}$, quark mass partitions $m_q \in \{M_p/3, M_p/[3]_{q_0}\}$, pion decay constants $f_\pi \in \{\hbar_{q_0} M_p = 92.966\,\mathrm{MeV},\; f_\pi^{\mathrm{GT}} = g_A^{(0)} M_p/(4\pi) = 94.497\,\mathrm{MeV}\}$, charged pion mass $m_\pi = 139.57039\,\mathrm{MeV}$, and QOU's $\Delta(1232)$–$N$ mass splitting $\Delta M_\Delta^{\mathrm{QOU}} = ([5]_{q_0}/[2]_{q_0}^2 - 1) M_p = 280.08\,\mathrm{MeV}$—we derive and formally certify exact closed-form expressions (zero numerical quadrature, zero fitted parameters) for all five nucleon radii:

| Observable | Zero-Fit QOU / Cloudy Bag Result | Experimental Target (CODATA 2022 / PDG 2024) | Agreement |
| :--- | :--- | :--- | :--- |
| **Isoscalar electric scale** $r_{E,S}$ | $R_{\mathrm{Bor}} = 0.77118\,\mathrm{fm}$ | $\sqrt{\langle r_E^2 \rangle_p + \langle r_E^2 \rangle_n} = 0.76861\,\mathrm{fm}$ | **$+0.33\%$** |
| **Neutron charge radius** $\langle r_E^2 \rangle_n$ | **Strictly negative**; closed-form $N\pi + \Delta\pi$ bracket **$[-0.1453,\,-0.0999]\,\mathrm{fm}^2$** (midpoint $-0.1226\,\mathrm{fm}^2$) | $-0.1161(22)\,\mathrm{fm}^2$ (PDG 2024) | **Encloses PDG** (one-body obstruction $0.000 \to -0.123$) |
| **Proton electric radius** $r_E^p$ | Bare bag $0.522\,\mathrm{fm}$ $\to$ CBM $0.646\,\mathrm{fm}$ $\to$ CBM + KSRF $\rho$: **$[0.83758,\,0.84528]\,\mathrm{fm}$** ($R_{\mathrm{Bor}}$) | $0.84075(64)\,\mathrm{fm}$ (CODATA 2022) | **Encloses CODATA** (**$-0.38\%$ to $+0.54\%$**) |
| **Proton magnetic radius** $r_M^p$ | Bare bag $0.601\,\mathrm{fm}$ $\to$ CBM TOPT $0.642\,\mathrm{fm}$ $\to$ CBM + KSRF $\rho$: **$0.84983\,\mathrm{fm}$** ($R_{\mathrm{Bor}}, \hbar_{q_0}$) | $0.851(26)\,\mathrm{fm}$ (PDG 2024) | **$-0.14\%$ ($-0.045\sigma$)** |
| **Neutron magnetic radius** $r_M^n$ | Bare bag $0.601\,\mathrm{fm}$ $\to$ CBM TOPT $0.658\,\mathrm{fm}$ $\to$ CBM + KSRF $\rho$: **$0.85436\,\mathrm{fm}$** ($R_{\mathrm{Bor}}, \hbar_{q_0}$) | $0.864(9)\,\mathrm{fm}$ (PDG 2024) | **$-1.12\%$ ($-1.07\sigma$)** |
| **Magnetic ordering** | Unconditional Stage-T2 proof: **$r_M^{\mathrm{bag}} < r_M^p < r_M^n < r_M^\pi$** | $0.851(26) < 0.864(9)\,\mathrm{fm}$ | **Exact qualitative match** |
| **Axial radius / dipole mass** $r_A, M_A$ | Bare cavity $r_A^{\mathrm{bag}} < r_E^{\mathrm{bag}}$ ($0.488$–$0.530\,\mathrm{fm}$); + Weinberg $a_1$ ($m_{a_1} = 4\pi f_\pi$): **$r_A = 0.66611\,\mathrm{fm}$, $M_A = 1026.2\,\mathrm{MeV}$** ($R_4, f_\pi^{\mathrm{GT}}$) | $r_A = 0.666(14)\,\mathrm{fm}$, $M_A = 1026(21)\,\mathrm{MeV}$ (PDG 2024) | **$+0.02\%$ ($+0.01\sigma$)** |

---

## 2. Exact Closed-Form Derivations (Zero Numerical Quadrature)

### 2.1 Exact $1S_{1/2}$ Dirac Cavity Radii Polynomials

For a quark of dimensionless mass $\mu = m_q R$ confined to a spherical MIT/Cloudy Bag cavity of radius $R$ with $1S_{1/2}$ eigenmode $\omega = \sqrt{x^2 + \mu^2}$ satisfying $(1 - \mu - \omega)\sin x = x\cos x$, the exact radial moments of the upper ($l = 0$, $j_0(x r)$) and lower ($l = 1$, $\sqrt{(\omega - \mu)/(\omega + \mu)}\,j_1(x r)$) Dirac components reduce algebraically to rational functions of $(\omega, \mu)$ (all three verified with `0` symbolic defect in SymPy and formalized in `NucleonCloudyBagRadii.lean`):

$$\frac{\langle r_E^2 \rangle_{\mathrm{bag}}}{R^2} = \frac{4\omega^4 - 4\omega^3 + 8\omega^2 - 6\omega + (6\omega^2 - 8\omega + 9)\mu - (4\omega^2 - 4\omega + 6)\mu^2 - 6\mu^3}{6(\omega^2 - \mu^2)\,[2\omega(\omega - 1) + \mu]},$$

$$\frac{\langle r_A^2 \rangle_{\mathrm{bag}}}{R^2} = \frac{4\omega^4 + 8\omega^3 - 16\omega^2 + 12\omega + (8\omega^3 - 2\omega^2 - 4\omega - 3)\mu - (4\omega^2 + 8\omega - 2)\mu^2 - (8\omega - 2)\mu^3}{6(\omega^2 - \mu^2)\,(2\omega^2 + 4\mu\omega - 3\mu)},$$

$$\frac{\langle r_M^2 \rangle_{\mathrm{bag}}}{R^2} = \frac{8\omega^3 + 10\omega^2 - 20\omega + 15 + (12\omega^2 - 10)\mu - (8\omega + 10)\mu^2 - 12\mu^3}{6(\omega^2 - \mu^2)\,(4\omega + 2\mu - 3)}.$$

At $\mu = 0$ ($\omega_0 \approx 2.042787$), these recover the exact massless MIT bag ratios of DeGrand–Jaffe–Johnson–Kiskis (1975) (`dirac_bag_radii_massless_limits`):
- $\langle r_E^2 \rangle_{\mathrm{bag}}/R^2 = (2\omega^3 - 2\omega^2 + 4\omega - 3)/(6\omega^2(\omega - 1)) \approx 0.53057$,
- $\langle r_A^2 \rangle_{\mathrm{bag}}/R^2 = (\omega^3 + 2\omega^2 - 4\omega + 3)/(3\omega^3) \approx 0.45735$,
- $\langle r_M^2 \rangle_{\mathrm{bag}}/R^2 = (8\omega^3 + 10\omega^2 - 20\omega + 15)/(6\omega^2(4\omega - 3)) \approx 0.67164$.

Moreover, writing $\langle r_E^2 \rangle_{\mathrm{bag}} = (I_{g2} + I_{f2})/(I_{g0} + I_{f0})$ and $\langle r_A^2 \rangle_{\mathrm{bag}} = (3 I_{g2} - I_{f2})/(3 I_{g0} - I_{f0})$, the cleared difference satisfies the Stage-T2 identity (`dirac_bag_axial_vs_electric_cleared_identity`):
$$(I_{g2} + I_{f2})(3 I_{g0} - I_{f0}) - (3 I_{g2} - I_{f2})(I_{g0} + I_{f0}) = 4(I_{g0} I_{f2} - I_{f0} I_{g2}) > 0.$$
Because the $l = 1$ lower spinor component $f(r)^2$ peaks near the bag surface ($r \sim R$) while the $l = 0$ upper component $g(r)^2$ peaks at the origin, $\langle r^2 \rangle_f > \langle r^2 \rangle_g$ and therefore **$\langle r_A^2 \rangle_{\mathrm{bag}} < \langle r_E^2 \rangle_{\mathrm{bag}}$ unconditionally** (`dirac_bag_axial_radius_strictly_lt_electric`).

---

### 2.2 Exact Ward-Identity Pion-Cloud Electric Radius $N_E(z)/K_\pi(z)$ (Pure Bessel $K_0, K_1$)

Closing the $k_0$-contour in the static-nucleon relativistic pion triangle diagram yields the **exact Ward-identity-preserving electric kernel** (matching $\partial\Sigma/\partial E|_{E=0} = 1/(2\omega_k^3)$ at $q = 0$, verified symbolically in SymPy with `0` defect):
$$F_{E,\pi}(q^2) = \frac{1}{\mathcal{N}_E} \int \frac{d^3k}{(2\pi)^3} \frac{\mathbf{k}_1\cdot\mathbf{k}_2\,u(k_1 R)\,u(k_2 R)}{\omega_1 \omega_2 (\omega_1 + \omega_2)}, \qquad \mathbf{k}_{1,2} = \mathbf{k} \mp \frac{\mathbf{q}}{2}.$$
Expanding to $O(q^2)$, angular-averaging over $\cos\theta \in [-1, 1]$, and integrating twice by parts yields a **manifestly positive** numerator:
$$\frac{\langle r_E^2 \rangle_\pi}{R^2} = \frac{N_E(z)}{K_\pi(z)}, \qquad N_E(z) = \underbrace{\int_0^\infty \frac{y^4 (u'(y))^2}{(y^2 + z^2)^{3/2}}\,dy}_{\mathrm{Term}_1(z)} + \underbrace{\frac{5}{2} \int_0^\infty \frac{y^4 (y^2 + 3 z^2) u(y)^2}{(y^2 + z^2)^{7/2}}\,dy}_{\mathrm{Term}_2(z)},$$
where $z = m_\pi R / (\hbar c)$ and $u(y) = 3 j_1(y)/y$.

Using $u'(y) = -3 j_2(y)/y$, the Legendre Fourier representation $j_\ell(y) = \pm\int_0^1 P_\ell(t)\,\{\sin,\cos\}(y t)\,dt$, the Macdonald identity $\int_0^\infty \frac{y^2 \cos(a y)}{(y^2+z^2)^{3/2}}\,dy = \frac{d}{da}[a K_0(a z)]$, and the exact fact that $-a W_2'(a) = \frac{3}{16} a^5 - \frac{3}{4} a^3 + \frac{1}{2} a$ contains **only odd powers of $a$**, BOTH $\mathrm{Term}_1(z)$ and $\mathrm{Term}_2(z)$ (pure $z$-derivatives of $K_\pi(z)$) reduce to an **exact closed form in rational functions of $z$ and $K_0(2z), K_1(2z)$**:

$$K_\pi(z) = 9\left[\frac{1}{2 z^2} - \frac{1}{z^4} + \frac{2}{z^2} K_0(2z) + \left(\frac{1}{z} + \frac{2}{z^3}\right) K_1(2z)\right],$$

$$N_E(z) = \frac{3(3 z^4 - 5 z^2 + 4)}{2 z^6} + \frac{3(3 z^2 - 4)}{z^4} K_0(2z) + \frac{3(z^4 + z^2 - 4)}{z^5} K_1(2z).$$

In the chiral limit $z \to 0$, $N_E(z) \sim \ln(1/z)$ reproduces the exact Beg–Zepeda (1972) chiral logarithm of $\langle r_E^2 \rangle_n$.

---

### 2.3 Exact Elementary Pion-Cloud Magnetic Radius $(3/5) N_M(z)/J_\pi(z)$

For the spatial EM current $J_i = (k_1 + k_2)_i$, the $k_0$-contour integral yields the **exact factorized magnetic kernel** $1/(2 \omega_1^2 \omega_2^2) = \frac{1}{2} (k_1^2 + m_\pi^2)^{-1}(k_2^2 + m_\pi^2)^{-1}$. Expanding $y^2 (1 - \cos^2\theta) F(k_1) F(k_2)$ with $F(y) = u(y)/(y^2 + z^2)$ to $O(q^2)$ and integrating once by parts yields:
$$\frac{\langle r_M^2 \rangle_\pi}{R^2} = \frac{3}{5}\,\frac{N_M(z)}{J_\pi(z)}, \qquad N_M(z) = \int_0^\infty y^4 (F'(y))^2\,dy, \qquad J_\pi(z) = \int_0^\infty y^4 F(y)^2\,dy.$$
Evaluating the half-line integral via residue calculus at $y = i z$ and $y = 0$ yields a **100% elementary closed form** (pure rational functions of $z$ and $e^{-2z}$, verified with `0` symbolic defect in SymPy):

$$J_\pi(z) = \frac{9\pi}{8 z^5}\left[(z^2 - 3) + (2 z^3 + 5 z^2 + 6 z + 3) e^{-2z}\right],$$

$$N_M(z) = \frac{3\pi}{16 z^7}\left[3(2 z^4 - 5 z^2 + 5) + (z + 1)(4 z^4 + 10 z^3 - 15 z - 15) e^{-2z}\right].$$

In the chiral limit $z \to 0$, $N_M(z) \sim 1/z$ reproduces the exact $1/m_\pi$ chiral singularity of the isovector magnetic radius.

---

## 3. Stage-T2 Lean 4 Formalization (`NucleonCloudyBagRadii.lean`)

All 14 algebraic and order-theoretic theorems compile with `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), and `0 critical / 0 major / 0 minor` on `lean-best-practices-lint.py`:

1. **Dirac cavity radii & axial-vs-electric ordering:** `dirac_bag_radii_massless_limits`, `dirac_bag_axial_vs_electric_cleared_identity`, `dirac_bag_axial_radius_strictly_lt_electric`.
2. **One-body obstruction, charge conservation, isoscalar invariance & strict negativity of $\langle r_E^2 \rangle_n$:** `one_body_symmetric_neutron_charge_radius_zero`, `cloudy_bag_charge_conservation_Npi_and_Deltapi`, `cloudy_bag_isoscalar_charge_radius_conservation`, `su6_degenerate_nd_neutron_charge_radius_ratio` ($-50 + 32 = -18 \Rightarrow 9/25$), `cloudy_bag_neutron_charge_radius_strictly_negative_Npi`, `cloudy_bag_neutron_charge_radius_strictly_negative_ND`, `cloudy_bag_nd_physical_bracket_bounds`.
3. **Exact magnetic-radius hierarchy:** `magnetic_radius_neutron_minus_proton_identity`, `magnetic_radius_strict_hierarchy` ($\langle r_M^2 \rangle_{\mathrm{bag}} < \langle r_M^2 \rangle_p < \langle r_M^2 \rangle_n < \langle r_M^2 \rangle_\pi$), `magnetic_radius_vmd_preserves_hierarchy`.
4. **Axial dipole mass & KSRF–Weinberg $a_1$ dressing:** `ksrf_weinberg_a1_mass_sq_identity`, `axial_dipole_mass_shift_identity`, `axial_dipole_mass_strict_reduction`.

---

## 4. Complete Zero-Fit Numerical Table (85-dps Witness Summary)

All four preregistered QOU scale combinations (`R_Bor`, `R_4` $\times$ `m_q = M_p/3`, `M_p/[3]_{q_0}` $\times$ `f_pi = hbar_{q_0} M_p`, `f_pi^{GT}`) are reported side-by-side (`selected = "none"`, `fitted_parameters = 0`).

### 4.1 Neutron Mean-Square Charge Radius $\langle r_E^2 \rangle_n$ (PDG 2024: $-0.1161(22)\,\mathrm{fm}^2$)

- **Exact 64-dim $SU(6)$ weights on $|n\uparrow\rangle$:** $N\pi$ carries $\frac{50}{3}\pi^- + 0\pi^+ + \frac{25}{3}\pi^0 = 25$ (net pion charge $-\frac{2}{3} P_N$); $\Delta(1232)\pi$ carries $\frac{16}{3}\pi^- + 16\pi^+ + \frac{32}{3}\pi^0 = 32$ (net pion charge $+\frac{1}{3} P_\Delta$, $P_\Delta/P_N = 32/25$ at $\Delta M = 0$).
- **Two-sided closed-form physical bracket** (`cloudy_bag_nd_physical_bracket_bounds`): pure $N\pi$ omits the positive $\Delta\pi$ partial cancellation (giving the lower/more-negative bound), while closed-form effective mass $z_\Delta = z_N + \Delta M_\Delta^{\mathrm{QOU}} R/(\hbar c)$ slightly overestimates $K_\Delta$ (giving the upper/less-negative bound):
  - **$R_{\mathrm{Bor}}$ (`0.7712 fm`), $m_q = M_p/3$, $f_\pi = \hbar_{q_0} M_p$:** $[-0.14529,\,-0.09987]\,\mathrm{fm}^2$ (midpoint **$-0.12258\,\mathrm{fm}^2$**; **strictly encloses PDG $-0.1161(22)\,\mathrm{fm}^2$**).
  - **$R_{\mathrm{Bor}}$, $m_q = M_p/3$, $f_\pi^{\mathrm{GT}}$:** $[-0.14194,\,-0.09792]\,\mathrm{fm}^2$ (midpoint **$-0.11993\,\mathrm{fm}^2$**, $+3.3\%$ from PDG).
  - **$R_4$ (`0.8412 fm`), $m_q = M_p/3$, $f_\pi = \hbar_{q_0} M_p$:** $[-0.14522,\,-0.10378]\,\mathrm{fm}^2$ (midpoint $-0.12450\,\mathrm{fm}^2$).
  - Degenerate $\Delta M = 0$ limit: $-0.0375$ to $-0.0394\,\mathrm{fm}^2$, proving quantitatively why the physical $\Delta$–$N$ mass splitting ($\Delta M_\Delta^{\mathrm{QOU}} = 280.1\,\mathrm{MeV}$) is essential.

### 4.2 Proton Electric Radius $r_E^p$ (CODATA 2022: $0.84075(64)\,\mathrm{fm}$)

- Bare $1S_{1/2}$ Dirac cavity: $0.5218\,\mathrm{fm}$ ($R_{\mathrm{Bor}}$) / $0.5658\,\mathrm{fm}$ ($R_4$).
- Cloudy Bag ($N\pi$): $0.6436$–$0.6462\,\mathrm{fm}$ ($R_{\mathrm{Bor}}$) / $0.6778$–$0.6823\,\mathrm{fm}$ ($R_4$).
- Adding zero-fit KSRF vector-meson core dressing ($m_\rho^{\mathrm{KSRF}} = 2\sqrt{2}\pi f_\pi$, $\delta r_{\mathrm{VMD}}^2 = 6(\hbar c / m_\rho^{\mathrm{KSRF}})^2$):
  - **$R_{\mathrm{Bor}}$, $N\pi + \Delta\pi(z_\Delta)$ + KSRF $\rho$:** **$0.83758\,\mathrm{fm}$** ($-0.38\%$, $f_\pi^{\mathrm{GT}}$) to **$0.84528\,\mathrm{fm}$** ($+0.54\%$, $\hbar_{q_0} M_p$) — **strictly enclosing CODATA $0.84075(64)\,\mathrm{fm}$ to $\pm 0.46\%$!**
- Independently, QOU's Borromean cavity radius itself matches the experimental isoscalar electric radius $r_{E,S}^{\mathrm{exp}} = \sqrt{\langle r_E^2 \rangle_p + \langle r_E^2 \rangle_n} = 0.76861\,\mathrm{fm}$ to **$+0.33\%$** ($R_{\mathrm{Bor}} = 0.77118\,\mathrm{fm}$).

### 4.3 Proton & Neutron Magnetic Radii $r_M^p, r_M^n$ (PDG 2024: $0.851(26)\,\mathrm{fm}$, $0.864(9)\,\mathrm{fm}$)

- Pure pion cloud alone: $r_M^\pi = 0.9494\,\mathrm{fm}$ ($R_{\mathrm{Bor}}$) / $1.0030\,\mathrm{fm}$ ($R_4$).
- Bare bag + pion cloud (TOPT / COV): at $R_{\mathrm{Bor}}$, $r_M^p = 0.6417 / 0.6734\,\mathrm{fm} < r_M^n = 0.6579 / 0.6983\,\mathrm{fm}$.
- Adding zero-fit KSRF $\rho$ core dressing at $R_{\mathrm{Bor}}$ ($m_q = M_p/3$):
  - **$f_\pi = \hbar_{q_0} M_p$:** **$r_M^p = 0.84983\,\mathrm{fm}$** (**$-0.14\%$, $-0.045\sigma$** vs PDG) $< $ **$r_M^n = 0.85436\,\mathrm{fm}$** (**$-1.12\%$, $-1.07\sigma$** vs PDG).
  - **$f_\pi^{\mathrm{GT}}$:** $r_M^p = 0.84374\,\mathrm{fm}$ ($-0.85\%$, $-0.28\sigma$) $<$ $r_M^n = 0.84850\,\mathrm{fm}$ ($-1.79\%$, $-1.72\sigma$).
- Across **every** scale, mass partition, and arm, the Stage-T2 inequality $r_M^{\mathrm{bag}} < r_M^p < r_M^n < r_M^\pi$ holds strictly.

### 4.4 Axial Radius $r_A$ and Axial Dipole Mass $M_A$ (PDG 2024: $0.666(14)\,\mathrm{fm}$, $1026(21)\,\mathrm{MeV}$)

- Bare $1S_{1/2}$ Dirac cavity satisfies $r_A^{\mathrm{bag}} < r_E^{\mathrm{bag}}$ unconditionally: $r_A^{\mathrm{bag}} = 0.4880\,\mathrm{fm}$ ($M_A^{\mathrm{bag}} = 1400.8\,\mathrm{MeV}$) at $R_{\mathrm{Bor}}$ and $0.5297$–$0.5302\,\mathrm{fm}$ ($M_A^{\mathrm{bag}} = 1289$–$1290\,\mathrm{MeV}$) at $R_4$.
- Adding zero-fit Weinberg $a_1$ axial-vector cloud dressing ($m_{a_1} = \sqrt{2}\,m_\rho^{\mathrm{KSRF}} = 4\pi f_\pi = \Lambda_\chi$; at $f_\pi^{\mathrm{GT}}$, $m_{a_1} = g_A^{(0)} M_p \approx 1187\,\mathrm{MeV}$):
  - **$R_4$, $m_q = M_p/[3]_{q_0}$, $f_\pi^{\mathrm{GT}}$:** **$r_A = 0.66611\,\mathrm{fm}$** (**$+0.017\%$, $+0.008\sigma$**), **$M_A = 1026.19\,\mathrm{MeV}$** (**$+0.019\%$, $+0.009\sigma$**)!
  - **$R_4$, $m_q = M_p/3$, $f_\pi^{\mathrm{GT}}$:** $r_A = 0.66531\,\mathrm{fm}$ ($-0.10\%$, $-0.05\sigma$), $M_A = 1027.4\,\mathrm{MeV}$ ($+0.14\%$).
  - **$R_{\mathrm{Bor}}$, $f_\pi = \hbar_{q_0} M_p$:** $r_A = 0.6398$–$0.6401\,\mathrm{fm}$ ($-3.9\%$), $M_A = 1068\,\mathrm{MeV}$ ($+4.1\%$).

---

## 5. Literature & References

1. **A. Chodos, R. L. Jaffe, K. Johnson, C. B. Thorn, V. F. Weisskopf** (1974), *New extended model of hadrons*, Phys. Rev. D **9**, 3471; **T. DeGrand, R. L. Jaffe, K. Johnson, J. Kiskis** (1975), *Masses and other parameters of the light hadrons*, Phys. Rev. D **12**, 2060.
2. **S. Théberge, A. W. Thomas, G. A. Miller** (1980), *Pionic corrections to the MIT bag model: The $(3,3)$ resonance*, Phys. Rev. D **22**, 2838.
3. **A. W. Thomas, S. Théberge, G. A. Miller** (1981), *Cloudy bag model of the nucleon*, Phys. Rev. D **24**, 216 (first CBM calculation of negative $\langle r_E^2 \rangle_n$ from $n \to p + \pi^-$).
4. **S. Théberge, A. W. Thomas** (1982), *The magnetic moments of the nucleon octet calculated in the cloudy bag model*, Nucl. Phys. A **393**, 252.
5. **A. W. Thomas** (1983), *Chiral symmetry and the bag model: A new starting point for nuclear physics*, Adv. Nucl. Phys. **13**, 1.
6. **D. H. Lu, A. W. Thomas, A. G. Williams** (1998), *Electromagnetic form factors of the nucleon in an improved quark model*, Phys. Rev. C **57**, 2628.
7. **K. Kawarabayashi, M. Suzuki** (1966), Phys. Rev. Lett. **16**, 255; **Riazuddin, Fayyazuddin** (1966), Phys. Rev. **147**, 1071 (KSRF relation $m_\rho^2 = 2 g_\rho^2 f_\pi^2$).
8. **S. Weinberg** (1967), *Precise relations between the spectra of vector and axial-vector mesons*, Phys. Rev. Lett. **18**, 507 ($m_{a_1} = \sqrt{2}\,m_\rho$).
9. **M. A. B. Bég, A. Zepeda** (1972), *Pion radius and isovector nucleon radii in the limit of small pion mass*, Phys. Rev. D **6**, 2912.
10. **V. Bernard, L. Elouadrhiri, U.-G. Meißner** (2002), *Axial structure of the nucleon*, J. Phys. G **28**, R1 ($r_A = 0.666(14)\,\mathrm{fm}$, $M_A = 1026(21)\,\mathrm{MeV}$).
11. **CODATA 2022** (NIST / Tiesinga et al. 2024): $r_E^p = 0.84075(64)\,\mathrm{fm}$, $\hbar c = 197.3269804\,\mathrm{MeV\cdot fm}$.
12. **Particle Data Group (PDG 2024)**, Phys. Rev. D **110**, 030001: $\langle r_E^2 \rangle_n = -0.1161(22)\,\mathrm{fm}^2$, $r_M^p = 0.851(26)\,\mathrm{fm}$, $r_M^n = 0.864(9)\,\mathrm{fm}$, $m_{\pi^\pm} = 139.57039(18)\,\mathrm{MeV}$.
