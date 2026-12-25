# Audit: Wave-12 Zero-Fit Electroweak Phase Transition ($T_c$), Klinkhamer–Manton Sphaleron Energy ($E_{\mathrm{sph}}$) & Harvey–Turner $B+L$ Conversion (`28/79`)

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave12-ewpt-sphaleron-and-baryogenesis`
- **Lean Module (Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakSphaleronAndBaryogenesisBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakSphaleronAndBaryogenesisBridge.lean) (registered in `QOU.lean`; `18/18` theorems, `0 sorry`, `0` warnings, standard axioms `[propext, Classical.choice, Quot.sound]` only)
- **Certified Producer & Witness (`105`-dps `flint.arb`, `85`-dps output, `20/20` passed):**
  - [`computations/standard_model/electroweak_sphaleron_and_baryogenesis_bridge_probe.py`](../../computations/standard_model/electroweak_sphaleron_and_baryogenesis_bridge_probe.py)
  - [`computations/standard_model/electroweak-sphaleron-and-baryogenesis-bridge.witness.json`](../../computations/standard_model/electroweak-sphaleron-and-baryogenesis-bridge.witness.json)
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`. Closes QOU's cosmological baryogenesis loop from Wave-11 (`#18992`) strictly atop QOU's own zero-fit electroweak stack (`#18929`, `#18944`, `#18946`, `#18950`, `#18954`, `#18983`); all external lattice/CMB measurements are isolated to `comparison_boundary_experimental`.

---

## 1. Zero-Fit QOU Electroweak & High-Scale Inputs

Every physical input is inherited verbatim at 85-dps from QOU's merged zero-fit witnesses:

| Parameter | Source PR | Zero-Fit QOU Value |
| :--- | :--- | :--- |
| $v_{\mathrm{weak}}$ (`σ = -1` custodial closure) | `#18946` | `246.21964359936 GeV` |
| $m_H$ (custodial 1-loop Higgs) | `#18929` | `125.19298807147 GeV` |
| $M_W$ (2-loop ACFW / Plancherel) | `#18954` | `80.35526045696 GeV` |
| $M_Z$ (electroweak anchor) | `#18954` | `91.1876 GeV` |
| $m_t^{\mathrm{pole}}$ (2-loop Pendleton–Ross) | `#18944` | `172.51353891882 GeV` |
| $\sin^2\theta_W^{\mathrm{OS}}$ (2-loop) | `#18954` | `0.22347211601` |
| $M_R(1110)$ (custodial LR scale) | `#18950` / `#18983` / `#18992` | `4.628636 × 10^{10} GeV` (`log10 = 10.665453`) |
| $(N_g, N_H, N_\nu)$ | `N5`, retired `F18`, `#18954` | `(3, 1, 3)` |

---

## 2. Pillar 1 — Kajantie–Laine–Rummukainen–Shaposhnikov (KLRS 1996) Crossover & Thermal Debye Scale

Using $\lambda_H = m_H^2 / (2 v_{\mathrm{weak}}^2) = 0.12926609$ and $g_2^2 = 4 M_W^2 / v_{\mathrm{weak}}^2 = 0.42603298$, the electroweak VEV cancels identically (`Theorem 1`):

$$x_{\mathrm{EW}} \equiv \frac{\lambda_H}{g_2^2} = \frac{m_H^2}{8 M_W^2} = 0.30341804.$$

Comparing against the non-perturbative 3D lattice critical endpoint $x_c^* \approx 0.11$ ($m_H^* \approx 72\text{ GeV}$; Kajantie, Laine, Rummukainen & Shaposhnikov 1996; Csikor, Fodor & Heitger 1999):
- **Crossover margin:** $x_{\mathrm{EW}} / x_c^* = \mathbf{2.758\times} > 2.75$ (`Theorems 9–10`), placing minimal-SM QOU strictly in the **smooth analytic crossover** regime (no first-order phase transition, no bubble-wall departure from thermal equilibrium).
- **Thermal Debye mass-squared coefficient (`Theorems 2, 11`):**
  $$c_T \equiv \frac{2 M_W^2 + M_Z^2 + 2 m_t^2}{4 v_{\mathrm{weak}}^2} + \frac{\lambda_H}{2} = \frac{2 M_W^2 + M_Z^2 + 2 m_t^2 + m_H^2}{4 v_{\mathrm{weak}}^2} = 0.39763155 \quad (D_{\mathrm{Quiros}} = c_T/2 = 0.19881578).$$
- **Spinodal & 1-loop high-temperature scale (`Theorem 12`):**
  - Spinodal temperature $T_0^{\mathrm{tree}} = m_H / \sqrt{2 c_T} = 140.386\text{ GeV}$.
  - 1-loop cubic gauge-boson term $E = (2 M_W^3 + M_Z^3)/(4\pi v_{\mathrm{weak}}^3) = 0.00957447$, yielding $T_c^{1\mathrm{L,tree}} = 140.637\text{ GeV} > T_0^{\mathrm{tree}}$.
  - Perturbative Sakharov sphaleron-preservation diagnostic:
    $$\frac{v_c}{T_c} = \frac{2 E}{\lambda_H} = \mathbf{0.14814} \ll 1.0 \quad (\mathbf{6.75\times}\text{ washout failure}).$$
- **3D-EFT lattice crossover benchmark (D'Onofrio, Rummukainen & Tranberg 2014):** Evaluating the non-perturbative SM crossover temperature $T_c = 159.5 \pm 1.5\text{ GeV}$ at QOU's $m_H = 125.193\text{ GeV}$ gives $T_c^{\mathrm{3D\text{-}EFT}} = 159.62\text{ GeV}$ (`+0.08σ` from lattice reference), with sphaleron freeze-out at $T_* = 131.7 \pm 2.3\text{ GeV}$.
- **Cosmological consequence:** Minimal SM electroweak baryogenesis is **strictly closed** by QOU's own custodial Higgs mass, forcing high-scale leptogenesis and locking directly into Wave-11 (`#18992`).

---

## 3. Pillar 2 — Klinkhamer–Manton (1984) Sphaleron Energy $E_{\mathrm{sph}}(0)$ via 105-dps Chebyshev–Lobatto Spectral BVP

The static $SU(2)_L$ electroweak sphaleron energy factorizes as (`Theorem 3`):

$$E_{\mathrm{sph}}(0) = \frac{4\pi v_{\mathrm{weak}}}{g_2}\, B\!\left(\frac{\lambda_H}{g_2^2}\right) = \frac{2\pi v_{\mathrm{weak}}^2}{M_W}\, B(x_{\mathrm{EW}}), \qquad \frac{2\pi v_{\mathrm{weak}}^2}{M_W} = 4740.3559\text{ GeV}.$$

Rather than relying on an empirical fit to $B(x)$, the Wave-12 producer solves the exact coupled 2-point nonlinear Klinkhamer–Manton radial boundary-value problem $(f(\xi), h(\xi))$ on $\xi \in [0, \infty)$ using Chebyshev–Gauss–Lobatto spectral collocation (`N = 32` and `N = 40`, algebraic map $\xi = L(1+t)/(1-t)$ with $L = 2.5$) and Clenshaw–Curtis quadrature in pure 105-dps `python-flint` `arb_mat` ball arithmetic (`max ODE residual < 10^{-55}`, grid convergence $|B_{40}(x_{\mathrm{EW}}) - B_{32}(x_{\mathrm{EW}})| = 1.15 \times 10^{-11}$):

| $x = \lambda_H / g_2^2$ | $B(x)$ (`N = 40`, `flint.arb`) | $E_{\mathrm{sph}}^{\mathrm{SU(2)}}(0)$ (`TeV`) | Literature Reference |
| :--- | :--- | :--- | :--- |
| `0.1` | `1.799393429265` | `8.5298` | KM 1984 / Yaffe 1989 (`1.80`) |
| **`0.303418` (`QOU` $x_{\mathrm{EW}}$)** | **`1.916340374547`** | **`9.0841`** | **With $U(1)_Y$ $\theta_W$ shift (KKB 1992): `9.011 TeV`** |
| `1.0` | `2.065993266663` | `9.7935` | KM 1984 / Yaffe 1989 (`2.07`) |
| `10.0` | `2.364898404501` | `11.2105` | KM 1984 / Yaffe 1989 (`2.37`) |

Monotonicity $1.52 < B(0.1) < B(x_{\mathrm{EW}}) < B(1.0) < B(10.0) < 2.72$ is formally grounded in `Theorems 13–14` (integrand sum-of-squares non-negativity, variational monotonicity in $x$, and universal $[B_{\min}, B_{\max}]$ bracket).

---

## 4. Pillar 3 — Harvey–Turner (`28/79`), Exact Rational Transfer (`516/53009`), & Cosmological Baryogenesis Closure

1. **First-Principles Chemical Equilibrium (`Theorems 4–5, 15`):** Imposing $SU(2)_L$ sphaleron equilibrium ($3\mu_q + \mu_\ell = 0$), Yukawa equilibrium ($\mu_u = \mu_q + \mu_\phi$, $\mu_d = \mu_q - \mu_\phi$, $\mu_e = \mu_\ell - \mu_\phi$), and hypercharge neutrality ($Q_Y = 0$) derives over any `[CommRing R]`:
   $$(22 N_g + 13 N_H)\, B = (8 N_g + 4 N_H)\,(B - L), \qquad \frac{4}{13} < c_{\mathrm{sph}}(N_g, N_H) < \frac{4}{11}.$$
   At QOU's $(N_g, N_H) = (3, 1)$ (`N5` & retired `F18`), this **uniquely** selects:
   $$c_{\mathrm{sph}}(3, 1) = \mathbf{\frac{28}{79}} \approx 0.35443038, \qquad \frac{L}{B - L} = -\frac{51}{79}.$$
2. **Exact Transcendental Cancellation & Rational Transfer Coefficient (`Theorems 6–8, 16`):**
   - SM high-temperature relativistic DOF: $g_*^{\mathrm{SM}}(3, 1) = 24 + 4(1) + \frac{105}{4}(3) = \mathbf{\frac{427}{4}} = 106.75$.
   - Late-time post-$e^+e^-$ entropy DOF: $g_{*S,0}(3) = 2 + \frac{7}{11}(3) = \mathbf{\frac{43}{11}}$.
   - Multiplying the Majorana equilibrium yield $Y_{N_1}^{\mathrm{eq}} = \frac{135\zeta(3)}{4\pi^4 g_*^{\mathrm{SM}}}$ by the entropy-to-photon ratio $s_0 / n_{\gamma,0} = \frac{\pi^4 g_{*S,0}}{45\zeta(3)} = 7.039434$ eliminates $\zeta(3)$ and $\pi^4$ **identically**:
     $$Y_{N_1}^{\mathrm{eq}} \cdot \frac{s_0}{n_{\gamma,0}} = \frac{3 g_{*S,0}}{4 g_*^{\mathrm{SM}}} = \frac{129}{4697}, \qquad \frac{\eta_B}{\varepsilon_1 \kappa_f} = \frac{28}{79} \cdot \frac{129}{4697} = \mathbf{\frac{516}{53009}} \approx 0.009734196.$$
   (This proves the exact lowest-terms rational value of the textbook Buchmüller–Di Bari–Plümacher transfer factor $\simeq 0.96 \times 10^{-2}$.)
3. **Closing the High-Scale Unification & Baryogenesis Loop (`Theorem 17–18`):**
   Evaluating at Wave-11's (`#18992`) Davidson–Ibarra ceiling for QOU's `#18950` custodial LR scale $M_R(1110) = 4.62864 \times 10^{10}\text{ GeV}$ ($\varepsilon_{\max}(M_R) = 2.25561 \times 10^{-6}$):
   - Maximal zero-washout baryon asymmetry: $Y_B^{\max}(\kappa_f = 1) = 3.11908 \times 10^{-9}$, $\eta_B^{\max}(\kappa_f = 1) = \mathbf{2.19566 \times 10^{-8}}$ — clearing Planck 2018 $\eta_B^{\mathrm{obs}} = (6.12 \pm 0.04) \times 10^{-10}$ by **`35.88×`**.
   - Required washout efficiency: $\kappa_f^{\mathrm{req}} = \eta_B^{\mathrm{obs}} / \eta_B^{\max} = \mathbf{0.02787}$ (`2.79%`), sitting **dead-center** inside the canonical Buchmüller–Di Bari–Plümacher (2005) strong-washout efficiency window $\kappa_f(\tilde m_1 \sim m_{\mathrm{atm}}) \in [0.01, 0.05]$ (analytic scaling benchmark $\kappa_f^{\mathrm{BDP}}(0.0495\text{ eV}) = 0.0202$).

Together, **Waves 3, 10, 11, and 12** (`#18950`, `#18983`, `#18992`, and this PR) establish a single zero-fit high-scale consistency quartet around $M_R(1110) = 4.63 \times 10^{10}\text{ GeV}$:
1. Two-stage custodial LR gauge unification (`#18950`),
2. Exact SM Higgs vacuum-stability matching $\log_{10}\Lambda_{\mathrm{inst}} - \log_{10} M_R = -0.0066\text{ dex}$ (`#18983`),
3. Safe proton lifetime $> 4300\times$ above Super-Kamiokande & $m_c < m_D^* < m_\tau$ Type-I seesaw (`#18992`),
4. Smooth SM EWPT crossover (`x_EW = 2.76 x_c^*`) closing SM EWBG and routing directly to strong-washout thermal leptogenesis (`κ_f^{req} = 0.0279`) via Harvey–Turner `28/79` and exact transfer `516/53009` (Wave-12).

---

## 5. Literature References

1. K. Kajantie, M. Laine, K. Rummukainen, and M. Shaposhnikov, *Is there a hot electroweak phase transition at $m_H \gtrsim m_W$?*, Phys. Rev. Lett. **77**, 2887 (1996) [hep-ph/9605288].
2. F. Csikor, Z. Fodor, and J. Heitger, *Endpoint of the hot electroweak phase transition*, Phys. Rev. Lett. **82**, 21 (1999) [hep-ph/9809291].
3. M. D'Onofrio, K. Rummukainen, and A. Tranberg, *Sphaleron rate in the minimal Standard Model*, Phys. Rev. Lett. **113**, 141602 (2014) [arXiv:1404.3565].
4. M. Dine, R. G. Leigh, P. Huet, A. Linde, and D. Linde, *Towards the theory of the electroweak phase transition*, Phys. Rev. D **46**, 550 (1992).
5. M. Quiros, *Finite temperature field theory and phase transitions*, ICTP Summer School (1999) [hep-ph/9901312].
6. F. R. Klinkhamer and N. S. Manton, *A saddle-point solution in the Weinberg–Salam theory*, Phys. Rev. D **30**, 2212 (1984).
7. L. G. Yaffe, *Static solutions of $SU(2)$-Higgs theory*, Phys. Rev. D **40**, 3463 (1989).
8. J. Kunz, B. Kleihaus, and Y. Brihaye, *Sphalerons at finite mixing angle*, Phys. Rev. D **46**, 3587 (1992).
9. V. A. Kuzmin, V. A. Rubakov, and M. E. Shaposhnikov, *On the anomalous electroweak baryon-number non-conservation in the early universe*, Phys. Lett. B **155**, 36 (1985).
10. J. A. Harvey and M. S. Turner, *Cosmological baryon and lepton number in the presence of electroweak fermion-number violation*, Phys. Rev. D **42**, 3344 (1990).
11. M. Fukugita and T. Yanagida, *Baryogenesis without grand unification*, Phys. Lett. B **174**, 45 (1986).
12. S. Davidson and A. Ibarra, *A lower bound on the right-handed neutrino mass from leptogenesis*, Phys. Lett. B **535**, 25 (2002) [hep-ph/0202239].
13. W. Buchmüller, P. Di Bari, and M. Plümacher, *Leptogenesis for pedestrians*, Ann. Phys. **315**, 305 (2005) [hep-ph/0401240].
14. Planck Collaboration (N. Aghanim et al.), *Planck 2018 results. VI. Cosmological parameters*, Astron. Astrophys. **641**, A6 (2020) [arXiv:1807.06209].
