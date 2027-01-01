# Standing Waves, Solitons, Breathers & Vortex Kelvin Modes on the Isotropic $A_4^*$ (`D4Q31`) / `D3Q19` Ensemble Aether

- **Date:** 2026-12-30
- **Anchor Baseline:** Directly extends landed PR `#21836` (`QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge`, `docs/audits/2026-12-30-a4star-fluid-isotropy-and-ensemble-ns-viscosity-bridge.md`), answering User Question `#68`.
- **Lean 4 Module (Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℤ`):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/AetherFluidSolitonsBreathersAndKelvinModesBridge.lean`
  (imported alphabetically in `folio/quantum-observable-universe/lean/QOU.lean`; verified locally under Lean `v4.35.0` with `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` forbidden tokens).
- **Dual-Engine Certified Probe & Witness (`110`-dps `python-flint` + `100`-dps `mpmath` + exact SymPy, `85`-dps output):**
  - `computations/standard_model/aether_fluid_solitons_breathers_and_kelvin_modes_probe.py`
  - `computations/standard_model/aether-fluid-solitons-breathers-and-kelvin-modes.witness.json`
- **Policy:** `fitted_parameters = 0`, `fake_retirements = 0`, `selected = "none"`, `q0Anchor = "proton"`, `0` raw JSON floats, `0` float literals, `nonexact-compute-audit = {}`, `ruff check = All checks passed!`, pure mathematical assertions only (`8/8` passed, `10/10` SymPy defect families `= 0`, `max |flint - mpmath| = 3.84e-100`, `max arb rel rad = 4.58e-110`).

---

## 1. Executive Summary (Answering User Question `#68`)

Landed PR `#21836` proved that QOU's canonical 4D $A_4^*$ Voronoi velocity lattice `D4Q31` (`3 S₁ + S₂`, $c_s^2 = 1/6$) and 3D `D3Q19` (`2 Z³ + FCC`, $c_s^2 = 1/3$) achieve exact 4th-rank rotational isotropy, identified standing-wave equilibrium zero modes $\ker\mathcal{C}_q$ under transfer pullback $T^* f = f + \mathcal{C}_q[f]$, and established the 3-regime $q \to 1^+$ Chapman–Enskog shear viscosity $\nu_{\mathrm{ens}} = c_s^2(\tau_{\mathrm{coll}} - \frac{1}{2}\Delta t)$.

Building directly on `#21836` and QOU's Madelung fluid chart (`folio/meqou-geometry-and-mass/mechanics-of-the-aether/madelung-fluid.md`, where $\hbar_q = 1 - q^{-1} = 2\nu_q$, $m = 1$, $a_0 = \hbar_q$), this bridge establishes how **nonlinear coherent structures** — standing waves, traveling/standing solitons, breathers, quantized vortex Kelvin modes, and acoustic Bogoliubov phonons — propagate, scatter, and damp on the isotropic $A_4^*$ / `D3Q19` aether:

1. **Exact Madelung–Gross–Pitaevskii (GP), KdV & Focusing NLS Soliton/Breather Algebra (`Theorems 1–4`):**
   - **KdV `sech²` Traveling & Standing Balance (`Theorem 1`):** On $S^2 + T^2 = 1$ ($S = \operatorname{sech}\xi, T = \tanh\xi$), the KdV residual factors identically as $2\kappa A S^2 T\big[(c - \alpha u_0 - 4\gamma\kappa^2) + (12\gamma\kappa^2 - \alpha A)S^2\big]$, annihilating identically at $\alpha A = 12\gamma\kappa^2$ and $c = \alpha u_0 + 4\gamma\kappa^2$ (locking to a **standing soliton** $c = 0$ when $\alpha u_0 + 4\gamma\kappa^2 = 0$).
   - **Madelung–GP Gray & Standing Dark Solitons (`Theorem 2` & `Corollary 2a`):** For $\psi = R_0(i\alpha_v + \beta T)$ ($\alpha_v^2 + \beta^2 = 1$, $\rho = \rho_0(1 - \beta^2 S^2)$), nonlinear steepening cancels dispersive Bohm quantum pressure $Q_q = -\frac{\hbar_q^2}{2m} u_{xx}/u$ identically whenever $\hbar_q^2\kappa^2 = m g \rho_0 \beta^2$ and $v = c_s\alpha_v$. At $v = 0$ ($\beta = 1$), the **standing dark soliton** has an exact zero-density node $\rho(0) = 0$ and $\pi$ phase jump.
   - **Focusing NLS Bright Soliton & Rational Peregrine Breather (`Theorems 3–4`):** For attractive nonlinearity ($g < 0$), stationary bright solitons lock at $\hbar_q^2\kappa^2 = m|g|A^2$, and the rational Peregrine breather $\psi_{\mathrm{P}}(x, t) = ((4x^2 + 4t^2 - 3) - 8it)/(1 + 4x^2 + 4t^2)$ annihilates both cleared real and imaginary focusing NLS numerators identically over any `[CommRing R]` while attaining exact **$3\times$ amplitude / $9\times$ density** focal amplification at $(x, t) = (0, 0)$.
2. **Exact Hirota Bilinear Operator, Two-Soliton Elastic Phase Shift & Conserved Fluxes (`Theorems 5–8`):**
   - For $f = 1 + E_1 + E_2 + A_{12} E_1 E_2$ with $\omega_i = -k_i^3$, $D_x(D_t + D_x^3)(f \cdot f) = 6 k_1 k_2 \big[(k_1 + k_2)^2 A_{12} - (k_1 - k_2)^2\big] E_1 E_2$ identically over `[CommRing R]`. For distinct $0 < k_2 < k_1$, $0 < A_{12} = \big(\frac{k_1 - k_2}{k_1 + k_2}\big)^2 < 1$ strictly, certifying **radiationless elastic collision** with strictly positive phase shift $\Delta\phi_{12} = \ln(1/A_{12}) > 0$, alongside exact polynomial mass ($I_1 = u$), momentum ($I_2 = u^2$), and energy ($I_3 = 2u^3 - u_x^2$) flux conservation laws.
3. **Isotropic `D4Q31` / `D3Q19` Bogoliubov Dispersion, $q$-Independent Healing-to-Lattice Ratio, Vortex Kelvin Modes & `#21836` Viscous Damping (`Theorems 9–15`):**
   - Substituting `#21836`'s `D4Q31` (`3 S₁ + S₂`, $c_s^2 = 1/6$) and `D3Q19` (`2 Z³ + FCC`, $c_s^2 = 1/3$) shells into $\omega^2(k) = c_s^2\|k\|^2 + \frac{\hbar_q^2}{4m^2}\|k\|^4$ gives **exact $O(k^4)$ rotational isotropy** (directional splitting `0.0` on `D4Q31` and `4.46e-102` on `D3Q19`, versus a **`3:1` $O(k^4)$ axis/body-diagonal distortion** on simple cubic $Z^3$).
   - **Exact $q$-Independent Healing-to-Lattice Ratio (`Theorems 11 & 15`):** In QOU's `madelung-fluid.md` chart ($a_0 = \hbar_q = 1 - q^{-1}$, $m = 1$), the soliton/vortex healing length $\xi_{\mathrm{GP}} = \hbar_q / c_s$ obeys:
     $$\frac{\xi_{\mathrm{GP}}(\mathrm{D4Q31})}{a_0} = \sqrt{6} = 2.44948974\dots, \qquad \frac{\xi_{\mathrm{GP}}(\mathrm{D3Q19})}{a_0} = \sqrt{3} = 1.73205081\dots,$$
     strictly $> 1$ and **independent of $q$**, proving that both isotropic lattices resolve soliton and vortex cores over $> 1.7$–$2.4$ lattice spacings for every $q > 1$.
   - **Quantized Vortex Circulation & Closed-Ring Standing Kelvin Spectrum (`Theorem 12`):** Circulation $\Gamma_n = 2\pi n \hbar_q / m$ ($\Gamma_1(q_0) = 0.62254878\dots$) is additive in integer winding $n \in \mathbb{Z}$, reverses Kelvin chirality under $n \mapsto -n$, and yields quadratic standing-ring harmonics $p_1^2 \omega_2 = p_2^2 \omega_1$ strictly below the acoustic phonon branch at long wavelengths.
   - **Scale Separation Under `#21836` Chapman–Enskog Viscosity (`Theorem 14`):** In `#21836` Regime 2 ($\nu_{\mathrm{ens}}(1) = c_s^2 / \Gamma_1 > 0$), Stokes acoustic damping $\gamma_{\mathrm{ac}} = (\frac{2}{3}\nu_{\mathrm{ens}} + \frac{1}{2}\zeta_{\mathrm{kin}}) k^2$ drops by exact $4\times$ when $k$ is halved ($Q_{\mathrm{ac}} \propto 1/k$), cleanly separating long-lived coherent standing waves, solitons, and Kelvin modes ($Q \gg 1$) from lattice-scale viscous relaxation into Navier–Stokes equilibrium.

---

## 2. Physics Vocabulary & Resonance Glossary (QOU Aether Fluid)

| Mode / Excitation | Governing Equation / Balance | Dispersion & Topology | Lifetime on QOU Aether (`#21836` Regimes) |
| :--- | :--- | :--- | :--- |
| **Standing Wave (Linear / Equilibrium)** | Zero mode $\mathcal{C}_q[f] = 0 \iff f = f^{\mathrm{eq}}$ (`#21836`), or counter-propagating linear acoustic superposition $\cos(k x)\cos(\omega t)$ | $\omega = c_s \|k\|$ (`D4Q31`: $c_s = 1/\sqrt{6}$; `D3Q19`: $c_s = 1/\sqrt{3}$); trivial topology ($n = 0$), stationary nodes | Undamped in Regime 0 ($\nu_q \to 0$); $O(k^2)$ Stokes-damped ($Q_{\mathrm{ac}} \propto 1/k$) in Regime 2 |
| **Acoustic Bogoliubov Phonon** | Linearized Madelung–GP around uniform $\rho_0$ | $\omega^2(k) = c_s^2 k^2 + \frac{\hbar_q^2}{4m^2} k^4$; acoustic ($k \ll k_{\mathrm{cross}}$) $\to$ free-particle ($k \gg k_{\mathrm{cross}} = 2 m c_s / \hbar_q$) | Strictly stable ($\omega^2 > 0$) for defocusing $g > 0$; $O(k^4)$ isotropic on `D4Q31`/`D3Q19` |
| **Traveling Soliton (Gray GP / Bright NLS / KdV)** | Exact balance of nonlinear steepening against dispersive quantum pressure $Q_q$ (or $u_{xxx}$) | Shape-preserving localized pulse; gray GP has $v \in (0, c_s)$, $\rho_{\min}/\rho_0 = v^2/c_s^2$; KdV/Hirota pairs scatter elastically with $\Delta\phi_{12} = \ln(1/A_{12}) > 0$ | Permanent in inviscid Madelung limit; weakly adiabatically damped in Regime 2 when $\xi_{\mathrm{GP}} \gg \ell_{\mathrm{mfp}}$ |
| **Standing Soliton (Dark GP / Locked KdV)** | $v = 0$ limit of gray GP ($\psi = \sqrt{\rho_0}\tanh(x/\xi_{\mathrm{GP}})$) or counterflow-locked KdV ($u_0 = -4\gamma\kappa^2/\alpha$) | Zero-velocity localized density notch with exact nodal plane $\rho(0) = 0$ and $\pi$ phase jump (1D kink topology) | Stationary in 1D; in 3D, dark nodal sheets can snake-decay into quantized vortex rings |
| **Breather (Peregrine / Kuznetsov–Ma / Akhmediev)** | Focusing ($g < 0$) nonlinear localization driven by Benjamin–Feir modulational instability ($k_{\max} = \sqrt{2} m c_0/\hbar_q$) | Oscillating or rationally pulsing localized envelope on finite background; Peregrine reaches exact **$3\times$ amplitude / $9\times$ density** at $(0, 0)$ | Exists only in focusing ($g < 0$) regime; forbidden in defocusing ($g > 0$) repulsive condensate |
| **Vortex Kelvin Mode (Standing / Traveling)** | Helical transverse displacement of a quantized nodal filament ($\psi = 0$, $\Gamma_n = 2\pi n\hbar_q/m$, `madelung-fluid.md`) | Chiral quadratic dispersion $\omega_K(k) = \frac{\Gamma_n}{4\pi} k^2 \ln\frac{1}{k a_{\mathrm{core}}}$; closed ring has standing harmonics $\omega_K(p) \propto p^2$ | Topologically protected winding $n \in \mathbb{Z}$ (Helmholtz isotopy); sub-acoustic at long wavelengths |

---

## 3. Explicit Tier-1 vs Tier-2 Classification (`fake_retirements = 0`)

| Layer | Exact Provenance | Role & Scope Boundary |
| :--- | :--- | :--- |
| **Tier-1 (Exact `[CommRing R]` Algebra)** | Lean 4 `AetherFluidSolitonsBreathersAndKelvinModesBridge.lean` (`Theorems 1–15`, `0` sorry, `0` `[Field]`) + exact SymPy (`10/10` zero-defect families) | KdV `sech²` balance, Madelung–GP dark/gray quantum-pressure cancellation, focusing NLS bright soliton & Peregrine breather Re/Im annihilation + `9×` crest, Hirota 1- & 2-soliton elastic phase-shift identity (`0 < A_12 < 1`), KdV mass/momentum/energy flux conservation, `D4Q31`/`D3Q19` $O(k^4)$ Bogoliubov isotropy, Benjamin–Feir peak square completion, $q$-independent $\xi_{\mathrm{GP}}/a_0 = \sqrt{6}, \sqrt{3}$, integer vortex winding & closed-ring Kelvin harmonic scaling, Chapman–Enskog $O(k^2)$ Stokes damping scale separation. |
| **Tier-2 (Continuum PDE & Effective Limits)** | Long-wavelength $k a_0 \ll 1$ hydrodynamic / GP / NLS / KdV PDEs, Local Induction Approximation core cutoff $L_{\mathrm{core}} = \ln(1/(k a_{\mathrm{core}}))$, small-Knudsen Chapman–Enskog Stokes damping | Connects exact discrete algebraic balances to macroscopic continuum PDE wave phenomena. **Honest scope boundary (`fake_retirements = 0`):** global 3D Navier–Stokes smoothness (Clay Millennium problem) remains **OPEN**. |

---

## 4. Certified Numerical Benchmarks (`110/100/85`-dps FLINT + mpmath)

### 4.1 QOU Proton-Pin Madelung Chart (`madelung-fluid.md` + `#21836`)

| Quantity | Value (`85`-dps witness; 12 sig. figs. shown) | Provenance |
| :--- | :---: | :--- |
| Proton-pinned $q_0$ | `1.10997858275` | `q0Anchor = "proton"` |
| $\hbar_{q_0} = 1 - q_0^{-1} = 2\nu_{q_0}$ | `0.099081716044` | `madelung-fluid.md` / `#21836` |
| `D4Q31` sound speed $c_s = 1/\sqrt{6}$ | `0.408248290464` | `#21836` (`3 S₁ + S₂`) |
| `D3Q19` sound speed $c_s = 1/\sqrt{3}$ | `0.577350269190` | `#21836` (`2 Z³ + FCC`) |
| `D4Q31` healing/lattice $\xi_{\mathrm{GP}}/a_0 = \sqrt{6}$ | **`2.44948974278`** ($q$-independent) | `Theorems 11 & 15` |
| `D3Q19` healing/lattice $\xi_{\mathrm{GP}}/a_0 = \sqrt{3}$ | **`1.73205080757`** ($q$-independent) | `Theorems 11 & 15` |
| `D4Q31` crossover $k_{\mathrm{cross}} a_0 = \sqrt{2/3}$ | `0.816496580928` | Acoustic $\leftrightarrow$ quantum pressure |
| `D3Q19` crossover $k_{\mathrm{cross}} a_0 = 2/\sqrt{3}$ | `1.15470053838` | Acoustic $\leftrightarrow$ quantum pressure |
| Vortex circulation quantum $\Gamma_1(q_0) = 2\pi\hbar_{q_0}$ | `0.622548782459` | `Theorem 12` ($n = 1, m = 1$) |

### 4.2 Gray & Standing Dark Solitons (`D4Q31` at $q_0$, $\xi = 0.7$) & Hirota Two-Soliton Phase Shifts

| Mach $v/c_s$ | Depth $\beta$ | Min Core $\rho_{\min}/\rho_0$ | Phase Jump $\Delta\phi$ (`rad`) | Width $\kappa$ | Cleared GP Residual |
| :---: | :---: | :---: | :---: | :---: | :---: |
| **`0` (Standing Dark)** | `1.0000000000` | **`0`** | **`3.1415926536` ($\pi$)** | `4.1203191341` | `3.57e-102` |
| `1/4` | `0.9682458366` | `0.0625` | `2.6362321433` | `3.9894818470` | `1.79e-102` |
| `1/2` | `0.8660254038` | `0.2500` | `2.0943951024` ($2\pi/3$) | `3.5683010418` | `8.93e-103` |
| `3/4` | `0.6614378278` | `0.5625` | `1.4454684956` | `2.7253349378` | `0.0` |

| Hirota Pair $(k_1, k_2)$ | $A_{12} = \big(\frac{k_1 - k_2}{k_1 + k_2}\big)^2$ | Elastic Phase Shift $\Delta\phi_{12} = \ln(1/A_{12})$ |
| :---: | :---: | :---: |
| `(2, 1)` | `1/9 = 0.1111111111` | `2.1972245773` ($2\ln 3$) |
| `(3, 1)` | `1/4 = 0.2500000000` | `1.3862943611` ($2\ln 2$) |
| `(3, 2)` | `1/25 = 0.0400000000` | `3.2188758249` ($2\ln 5$) |
| `(5, 2)` | `9/49 = 0.1836734694` | `1.6945957208` |

### 4.3 Lattice Bogoliubov Isotropy (`|k| = 0.1`), Standing Kelvin Ring ($R = 20\,\xi_{\mathrm{GP}}$) & Stokes Damping

- **Bogoliubov $O(k^4)$ Directional Isotropy (`|k| = 0.1`):**
  - `D4Q31`: $\omega(\text{dir A}) = \omega(\text{dir B}) = \mathbf{0.040827834823}$ (difference `0.0`)
  - `D3Q19`: $\omega(1,0,0) = \omega((1,1,1)/\sqrt{3}) = \mathbf{0.057737152363}$ (difference `4.46e-102`)
  - Cubic $Z^3$ failure: `3.0:1` axis-to-body-diagonal $O(k^4)$ distortion!
- **Closed Vortex Ring Standing Kelvin Modes ($n = 1$, `D3Q19`):**
  - $p = 1$: $\omega_K = 0.012598$, $\omega_{\mathrm{ac}} = 0.168211$ ($\omega_K / \omega_{\mathrm{ac}} = 0.0749 < 1$, strictly sub-acoustic)
  - $p = 2$: $\omega_K = 0.038732$ ($\omega_K / \omega_{\mathrm{ac}} = 0.1151$); $p = 5$: $\omega_K = 0.145744$ ($\omega_K / \omega_{\mathrm{ac}} = 0.1733$)
- **Stokes Acoustic Quality Factor (`D3Q19` conformal $\zeta = 0$, `#21836` Regime 2 $\tau_{\mathrm{coll}} = 1, \nu_{\mathrm{ens}} = 1/6$):**
  - $k = 1/10 \implies Q_{\mathrm{ac}} = 51.96$; $k = 1/20 \implies Q_{\mathrm{ac}} = 103.92$ (exact $2\times$); $k = 1/40 \implies Q_{\mathrm{ac}} = 207.85$; $k = 1/100 \implies Q_{\mathrm{ac}} = 519.62$.

---

## Literature

- **Madelung, E. (1927).** *Quantentheorie in hydrodynamischer Form*, Z. Phys. **40**, 322–326.
- **Bogoliubov, N. N. (1947).** *On the theory of superfluidity*, J. Phys. USSR **11**, 23–32.
- **Gross, E. P. (1961).** *Structure of a quantized vortex in boson systems*, Nuovo Cimento **20**, 454–477; **Pitaevskii, L. P. (1961).** *Vortex lines in an imperfect Bose gas*, Sov. Phys. JETP **13**, 451–454.
- **Tsuzuki, T. (1971).** *Nonlinear waves in the Pitaevskii–Gross equation*, J. Low Temp. Phys. **4**, 441–457.
- **Hirota, R. (1971).** *Exact solution of the Korteweg–de Vries equation for multiple collisions of solitons*, Phys. Rev. Lett. **27**, 1192–1194.
- **Peregrine, D. H. (1983).** *Water waves, nonlinear Schrödinger equations and their solutions*, J. Austral. Math. Soc. B **25**, 16–43.
- **Thomson, W. (Lord Kelvin) (1880).** *Vibrations of a columnar vortex*, Phil. Mag. **10**, 155–168; **Donnelly, R. J. (1991).** *Quantized Vortices in Helium II*, Cambridge University Press.
- **Frisch, U., Hasslacher, B., & Pomeau, Y. (1986).** *Lattice-Gas Automata for the Navier–Stokes Equation*, Phys. Rev. Lett. **56**, 1505–1508.
- **Chapman, S., & Cowling, T. G. (1970).** *The Mathematical Theory of Non-Uniform Gases* (3rd ed.), Cambridge University Press.
