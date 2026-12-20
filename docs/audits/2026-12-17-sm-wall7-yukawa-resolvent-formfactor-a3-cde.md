# Tier 1 Standard Model Wall 7 Audit: Discrete Graph-Laplacian $k$-Pole Yukawa Resolvent Electric Form-Factor Hierarchy ($f_{(3)} = \frac{189\sqrt{2}}{512}$) and $A = 3$ ($^3\mathrm{He}\text{–}{}^3\mathrm{H}$) Coulomb Shape Algebra

- **Date:** 2026-12-17
- **Tracking Issue:** `#15321`
- **Target:** Tier 1 — Standard Model Wall 7 (*Deriving position-space / momentum-space nuclear electric charge form factors on deformed substrate patches $q(x) > 1$ without Bożejko–Speicher $q < 1$ or Tsallis imports, and without any fourth fitted constant beyond `CAL-1/2/3`*)
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/YukawaResolventFormFactorHierarchyAndA3CoulombShape.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `stage = 2`, `t4_hits = 0`, `t3_hits = 0`, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/field/analytic imports, `0` empirical literals)
- **95/85-dps Exact Probe & Witness:**
  - `computations/eightfold_way/eightfold_yukawa_resolvent_formfactor_a3_cde_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
  - `computations/eightfold_way/eightfold-yukawa-resolvent-formfactor-a3-cde.witness.json`

---

## 1. Executive Summary & Proved Stage-`T2` Results

Substrate deformation note: $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic and gravitational patches (increasing in gravitational cusps $q(x) > q_0$ and approaching $1^+$ near conformal/horizon boundaries); $q_0 = 1.109978582751380807591669\ldots$ is solely our local solar/galactic ambient patch benchmark (`q0Anchor = "proton"`).

### 1.1 Graph-Laplacian $k$-Pole Yukawa Resolvent on $q(x) > 1$, Exact Lattice Moment Invariance, & Minimal Cusp-Free 3D Origin Selection of $k = 3$

1. **Brillouin-Zone Positivity vs Bożejko–Speicher Obstruction (`graph_laplacian_resolvent_positivity_vs_bozejko_speicher`):**
   On every deformed cosmic patch $q(x) > 1$, Bożejko–Speicher's 1D compact-support $q_{\mathrm{BS}}$-Gaussian measure requires $1 - q_{\mathrm{BS}} > 0$ ($q_{\mathrm{BS}} < 1$) and therefore fails identically ($1 - q(x) < 0$, $1 - q(x)^2 < 0$). By contrast, on any discrete Bravais / face-centered-cubic (FCC) / simplicial lattice of deformation spacing $a_q = (1 - q(x)^{-1})\ell_0 = \hbar_{q(x)}\ell_0 > 0$, the non-negative discrete graph-Laplacian symbol $\widehat{\Delta}_{\mathrm{lat}}(\mathbf{Q}; a_q) \ge 0$ yields a strictly positive, ultraviolet-regular $k$-pole Helmholtz/Yukawa resolvent electric form factor
   $$\widehat{G}_{E,\mathrm{lat}}^{(k)}(\mathbf{Q}; a_q) \;=\; \left(1 + \frac{\widehat{\Delta}_{\mathrm{lat}}(\mathbf{Q}; a_q)}{\Lambda^2}\right)^{-k}, \qquad 0 < \Lambda^{2k} \le \bigl(\Lambda^2 + \widehat{\Delta}_{\mathrm{lat}}(\mathbf{Q}; a_q)\bigr)^k.$$
2. **Exact Lattice-Spacing Invariance of $\langle r^2\rangle$ & $O(\hbar_q^2)$ Continuum Convergence (`lattice_yukawa_resolvent_second_moment_invariance_and_kurtosis`):**
   For any nearest-neighbour lattice dispersion $\widehat{\Delta}_{\mathrm{lat}}(u; a_q) = u - c_{\mathrm{lat}} a_q^2 u^2 + O(a_q^4 u^3)$ ($u = Q^2$), the second radial charge moment extracted via `-6 G_E'(0)` is
   $$M_2 \;=\; \langle r^2 \rangle_{\mathrm{lat}}^{(k)} \;=\; \frac{6k}{\Lambda^2},$$
   carrying **zero** dependence on the lattice spacing $a_q$ or deformation parameter $\hbar_{q(x)} = 1 - q(x)^{-1}$. Discretization enters only at fourth order:
   $$M_{4,\mathrm{lat}}^{(k)} - M_{4,\mathrm{cont}}^{(k)} \;=\; 120\,k\,c_{\mathrm{lat}}\,\ell_0^2\,\bigl(1 - q(x)^{-1}\bigr)^2\,\Lambda^{-2},$$
   vanishing quadratically as $q(x) \to 1^+$ (at local ambient $q_0$ with $c_{\mathrm{lat}} = 1/12$, $\ell_0 \Lambda = 1$, the relative fourth-moment shift is $\hbar_{q_0}^2 / 24 = 4.0906 \times 10^{-4}$), while the continuum fourth-to-second-moment kurtosis satisfies $3k M_{4,\mathrm{cont}} = 5(k + 1) M_2^2$ ($\langle r^4\rangle_{(k)}/\langle r^2\rangle_{(k)}^2 = \frac{5(k+1)}{3k}$: $\frac{5}{2}$ at $k=2$, $\frac{20}{9}$ at $k=3$, $\frac{25}{12}$ at $k=4$).
3. **Minimal Cusp-Free 3D Origin Regularity Selecting $k = 3$ (`minimal_cusp_free_3d_density_selects_k_eq_3`):**
   Taking the exact 3D inverse Fourier transform $\rho_{(k)}(r) = (2\pi^2 r)^{-1}\int_0^\infty Q\sin(Qr)(1 + Q^2/\Lambda^2)^{-k}\,dQ$ reveals an independent analytic criterion selecting $k = 3$:
   - $k = 1$ (monopole Yukawa): $\rho_{(1)}(r) = \frac{\Lambda^2}{4\pi r}e^{-\Lambda r}$ has a singular $1/r$ origin pole ($\lim_{r\to 0^+} r\rho_{(1)}(r) = \frac{\Lambda^2}{4\pi} \neq 0$);
   - $k = 2$ (dipole / 3D exponential): $\rho_{(2)}(r) = \frac{\Lambda^3}{8\pi}e^{-\Lambda r}$ is finite at $r = 0$ with a **non-smooth conical origin cusp** $\rho'_{(2)}(0^+) = -\frac{\Lambda^4}{8\pi} \neq 0$ (`expDampedOriginSlope = -1`);
   - **$k = 3$ (3-pole Borromean resolvent): $\rho_{(3)}(r) = \frac{\Lambda^3}{32\pi}(1 + \Lambda r)e^{-\Lambda r}$ is the unique minimal integer pole order $k \in \mathbb{N}$ whose 3D charge density is both finite at $r = 0$ and cusp-free (`expDampedOriginSlope = 0`, $\rho'_{(3)}(0^+) = 0$, concave local maximum $\rho''_{(3)}(0^+) = -\frac{\Lambda^5}{32\pi} < 0$)** — matching the 3-strand $B_3$ / $A = 3$ Borromean body count.

### 1.2 Exact Wallis Rational-Square Shape Hierarchy ($f_{(3)} = \frac{189\sqrt{2}}{512}$) & Universal Monotone Descent

By Plancherel / Parseval identity (verified symbolically against the 6D Newton-shell double radial integral in SymPy), the scale-free Coulomb shape factor $f_{(k)} := E_C^{(k)} r_{\mathrm{rms}}^{(k)} / Q^2$ of $G_E^{(k)}(Q^2) = (1 + Q^2/\Lambda^2)^{-k}$ is independent of $\Lambda$:
$$f_{(k)} \;=\; \frac{\sqrt{6k}}{\pi}\int_0^\infty (1 + u^2)^{-2k}\,du \;=\; \sqrt{6k}\,\frac{\binom{4k - 2}{2k - 1}}{2^{4k - 1}}, \qquad f_{(k)}^2 \;=\; \frac{6k\,\binom{4k - 2}{2k - 1}^2}{2^{8k - 2}} \;\in\; \mathbb{Q}.$$
- **Universal strict monotone descent (`yukawa_resolvent_shape_sq_strict_descent_all_k`):** Using the two-step central-binomial identity $k(2k + 1) B_{k+1} = 2(4k - 1)(4k + 1) B_k$ ($B_k = \binom{4k-2}{2k-1}$, $k = m + 1 \ge 1$), we prove over any `[IsStrictOrderedRing R]`:
  $$64 k^3 (2k + 1)^2 - (k + 1)(4k - 1)^2 (4k + 1)^2 \;=\; 96 m^3 + 320 m^2 + 351 m + 126 \;>\; 0 \quad \Longrightarrow \quad f_{(k+1)}^2 < f_{(k)}^2 \quad \forall\,k \ge 1.$$
- **Complete 9-level strict ordering (`yukawa_resolvent_exact_shape_squares_k1_to_k5`, `complete_shape_square_hierarchy_and_3he_target_proximity`):**

| Profile / Pole Order | Exact $f^2$ | Exact Radical $f$ | 85-dps Prefix | $^3\mathrm{He}$ $\Delta E_C(r_{\mathrm{exp}})$ | vs Zero-CSB $f_{\mathrm{req}}$ (`0.5214134`) |
|---|---:|---:|---:|---:|---:|
| Rigid point triangle ($x \to \infty$) | $\frac{1}{12}$ | $\frac{\sqrt{3}}{6}$ | `0.288675134595` | `0.422845 MeV` | `-44.6360%` |
| Uniform ball | $\frac{27}{125}$ | $\frac{3\sqrt{15}}{25}$ | `0.464758001545` | `0.680774 MeV` | `-10.8657%` |
| 3D Gaussian ($k \to \infty$) | $\frac{3}{4\pi}$ | $\sqrt{\frac{3}{4\pi}}$ | `0.488602511903` | `0.715702 MeV` | `-6.2927%` |
| Single spherical shell | $\frac{1}{4}$ | $\frac{1}{2}$ | `0.500000000000` | `0.732397 MeV` | `-4.1068%` |
| 5-pole Yukawa ($k = 5$) | $\frac{2216160375}{8589934592}$ | $\frac{12155\sqrt{30}}{131072}$ | `0.507932104986` | `0.744016 MeV` | `-2.5855%` |
| 4-pole Yukawa ($k = 4$) | $\frac{552123}{2097152}$ | $\frac{429\sqrt{6}}{2048}$ | `0.513101122878` | `0.751587 MeV` | `-1.5942%` |
| **3-pole Borromean ($k = 3$)** | **$\frac{35721}{131072}$** | **$\frac{189\sqrt{2}}{512}$** | **`0.522043678298`** | **`0.764686 MeV`** | **`+0.1209%`** (`98.89%` shortfall closed) |
| 2-pole dipole / exponential ($k = 2$) | $\frac{75}{256}$ | $\frac{5\sqrt{3}}{16}$ | `0.541265877365` | `0.792843 MeV` | `+3.8074%` |
| 1-pole Yukawa Green's fn ($k = 1$) | $\frac{3}{8}$ | $\frac{\sqrt{6}}{4}$ | `0.612372435696` | `0.897000 MeV` | `+17.4447%` |

*(Against the direct 4-figure `0.7638 MeV` / `1.9661 fm` ratio $f_{\mathrm{req,direct}} = 0.5214386984\ldots$ using QOU's derived $1/\alpha_{\mathrm{EM}}(q_0) = 137.035935094$, $f_{(3)}$ differs by **`+0.1160%`**, closing **`98.93%`** of the uniform-ball shortfall; paired with QOU's zero-fit $c = q_0^2$ cell radius $r_{\mathrm{rms}}^{\mathrm{QOU}}(A = 3) = \sqrt{3/5}\,q_0^2\bar{\lambda}_\pi 3^{1/3} = 1.945980\text{ fm}$, $f_{(3)}$ yields $\Delta E_C = 0.772592\text{ MeV}$, `+1.151%` vs `0.7638 MeV`.)*

### 1.3 Closed-Form Pair Potentials $V_{[2k]}(r)$, $A = 3$ `CAL-3` Triangle Convolution, & Strong-CSB Diagnostic

1. **Exact Closed-Form Pair Potentials & Helmholtz Step-Down Ladder (`pair_potential_helmholtz_stepdown_and_origin_limit`):**
   Without numerical quadrature, the electrostatic interaction between two $k$-pole extended charges at separation $r$ ($x = \Lambda r$) is $V_{[2k]}(r) = \frac{1}{r}\bigl(1 - e^{-x} P_{2k-1}(x)\bigr)$ with cleared polynomials $2 P_1(x) = 2 + x$, $48 P_3(x) = 48 + 33x + 9x^2 + x^3$, and $3840 P_5(x) = 3840 + 2895x + 975x^2 + 185x^3 + 20x^4 + x^5$. Under the shifted radial Helmholtz operator $\mathcal{D}(F) = 2 F' - F''$, $\mathcal{D}^2(3840 P_5) = 80(48 P_3)$, $\mathcal{D}^2(48 P_3) = 24(2 P_1)$, $\mathcal{D}(2 P_1) = 2$, and $\mathcal{D}^6(3840 P_5) = 0$, with $\lim_{r\to 0^+} V_{[2k]}(r) = 2 E_C^{(k)}$ ($\frac{\Lambda}{2}, \frac{5\Lambda}{16}, \frac{63\Lambda}{256}$).
2. **Rigid-vs-$0s_{1/2}^2$ Convolution Dichotomy & Strong-CSB Headroom (`a3_equilateral_triangle_core_convolution_and_rigid_ceiling`):**
   Convolving the $A = 3$ equilateral triangle of side $d = \frac{3}{2}\bar{\lambda}_\pi = 2.120725\text{ fm}$ (`CAL-3` $m_\pi$, `0` fits, $R_{\mathrm{cm}} = d/\sqrt{3} = 1.224401\text{ fm}$) with a $k$-pole core gives the dimensionless interpolation $f_{\mathrm{eff}}(k, x) = \frac{1}{2}\bigl(1 - e^{-x} P_{2k-1}(x)\bigr)\sqrt{\frac{1}{3} + \frac{6k}{x^2}}$ ($x = \Lambda d$), descending strictly from $f_{(k)}$ as $x \to 0^+$ (concentric $0s_{1/2}^2$ s-wave overlap) to $\frac{\sqrt{3}}{6} \approx 0.288675$ as $x \to \infty$ (rigid point vertices).
   - **Honest two-observable audit:** At bare single-pion core width $x = 3/2$ ($\Lambda = 1/\bar{\lambda}_\pi$), the dimensionless shape ratio passes right through the target band ($f_{\mathrm{eff}}(2, 3/2) = 0.520069$, $f_{\mathrm{eff}}(3, 3/2) = 0.511625$), **however** its dimensional rms radius $\sqrt{d^2/3 + 6k\bar{\lambda}_\pi^2}$ inflates to $5.05\text{–}6.12\text{ fm}$ because a bare single-pion cloud $\sqrt{6}\bar{\lambda}_\pi = 3.46\text{ fm}$ exceeds nuclear size. Conversely, a classical rigid triangle with compact proton cores ($x \approx 6.33$) drops $f_{\mathrm{eff}}$ to $0.392\text{–}0.418$, proving algebraically that **quantum $0s_{1/2}^2$ center-of-mass s-wave overlap** (rather than rigid classical vertex separation) is what produces $f \approx 0.51\text{–}0.522$ at realistic $r_{\mathrm{rms}} \approx 1.95\text{ fm}$.
   - **Strong-CSB headroom note:** Standard Faddeev analyses attribute $\delta_{\mathrm{CSB}} \approx +0.06\text{–}0.07\text{ MeV}$ of the $0.7638\text{ MeV}$ $^3\mathrm{He}\text{–}{}^3\mathrm{H}$ split to strong charge-symmetry breaking ($m_d - m_u$ and $\rho\text{–}\omega$ mixing). Pure concentric $k = 3$ ($0.7647\text{ MeV}$ at $r_{\mathrm{exp}}$) saturates the full displacement at zero CSB, whereas moderate short-range $p\text{–}p$ correlation ($x \in [1.5, 3.0]$ on $k = 3$, giving $f_{\mathrm{eff}} \in [0.4849, 0.5116]$ and $E_C \in [0.710, 0.749]\text{ MeV}$) or $k \ge 4$ naturally accommodates $\delta_{\mathrm{CSB}} \approx 0.015\text{–}0.054\text{ MeV}$. Both the $B_3$ Faddeev trace derivation of $G_E^{(3)}(Q^2)$ and $\delta_{\mathrm{CSB}}$ remain cleanly gated behind zero-instance `ThreePoleBorromeanFormFactorPremise` (`selected = "none"`).

---

## 2. Verification Summary

- **Stage-`T2` Lean 4 Kernel Check:** `lake build QOU.EightfoldWay.YukawaResolventFormFactorHierarchyAndA3CoulombShape` passed single-threaded (`0` warnings, `0` custom axioms, `0` `Classical.choice`, `stage = 2`, `0` `t3/t4` hits).
- **85-dps Stamped Witness & Precision Gates:** `eightfold_yukawa_resolvent_formfactor_a3_cde_probe.py` verified all symbolic Fourier/Newton-shell/Helmholtz identities and 85-dps patch sweeps (`0` float64 literals, `0` numerical solver/quadrature calls, `0` `SELF-stale`).

---

## 3. Literature Checked

1. **R. Hofstadter (1956)**, *Electron scattering and nuclear structure*, Rev. Mod. Phys. **28**, 214–254 — elastic electron-scattering form-factor expansion $G_E(Q^2) = 1 - \frac{1}{6}\langle r^2\rangle Q^2 + \frac{1}{120}\langle r^4\rangle Q^4 - \dots$ and dipole ($k = 2$, exponential density) vs Gaussian form-factor models.
2. **J. A. Nolen, Jr. and J. P. Schiffer (1969)**, *Coulomb energies*, Annu. Rev. Nucl. Sci. **19**, 471–526 — ~7% Coulomb displacement energy shortfall across mirror nuclei relative to uniform/shell proton densities.
3. **G. A. Miller, B. M. K. Nefkens, and I. Šlaus (1990)**, *Charge symmetry, quarks and mesons*, Phys. Rep. **194**, 1–116 — $A = 3$ $^3\mathrm{He}\text{–}{}^3\mathrm{H}$ binding difference ($763.76\text{ keV}$), realistic point-Coulomb + proton-form-factor contribution ($\sim 693 \pm 19\text{ keV}$), and $\sim 70\text{ keV}$ strong charge-symmetry-breaking residual.
4. **A. Amroun et al. (1994)**, *$^3\mathrm{H}$ and $^3\mathrm{He}$ electromagnetic form factors*, Nucl. Phys. A **579**, 596–626; and **I. Sick (2001)**, *Elastic electron scattering from light nuclei*, Prog. Part. Nucl. Phys. **47**, 245–318 — empirical $^3\mathrm{He}$ charge rms radius $r_{\mathrm{rms}}(^3\mathrm{He}) \approx 1.966\text{ fm}$ and higher-$Q^2$ diffraction minimum from short-range two-body correlations.
5. **M. Bożejko and R. Speicher (1991)**, *An example of a generalized Brownian motion*, Commun. Math. Phys. **137**, 519–531 — compact-support $q_{\mathrm{BS}}$-Gaussian positivity restriction $q_{\mathrm{BS}} \in (-1, 1)$.
6. **H. T. Koelink and R. F. Swarttouw (1994)**, *On the zeros of the Hahn–Exton $q$-Bessel function and associated $q$-Lommel polynomials*, J. Math. Anal. Appl. **186**, 690–710 — Jackson-lattice $q$-Hankel orthogonality underlying `coulomb_shape_factor_qbessel_probe.py` ($f_{q\text{-Hankel}} = 0.520011$).

---

## 4. Open Modelling Decisions (SM Wall 7)

**Decision needed (not taken by this PR):** Which derived s-shell ($A \le 4$) Coulomb shape factor should `computations/coulomb_energy.py` use in production — keeping the currently wired Jackson-lattice Hahn–Exton $q$-Hankel s-wave value ($f_{q\text{-Hankel}} = 0.5200113\ldots$ at local ambient patch $q_0$, from `computations/probes/coulomb_shape_factor_qbessel_probe.py`), switching to the scale-free 3-pole graph-Laplacian Yukawa resolvent closed form ($f_{(3)} = \frac{189\sqrt{2}}{512} = 0.522043678\ldots$, valid on every patch $q(x) > 1$ with exact rational square $\frac{35721}{131072}$ and minimal cusp-free 3D density $\rho_{(3)}(r) \propto (1 + \Lambda r)e^{-\Lambda r}$), or keeping both side-by-side behind `ThreePoleBorromeanFormFactorPremise` until the strong charge-symmetry-breaking ($\delta_{\mathrm{CSB}}$) and $B_3$ Faddeev bound-state derivation (`Wall 2` / `qou-4waf`) settles how much of the $0.7638\text{ MeV}$ $^3\mathrm{He}\text{–}{}^3\mathrm{H}$ split belongs to strong CSB rather than pure electrostatics. Choosing between two zero-fit physical candidates alters a production observable formula in `computations/coulomb_energy.py`, so it requires the author's decision.

### Option 1 — Keep `computations/coulomb_energy.py` on its existing $q$-Hankel s-shell shape (`0.520011`) and record the $k$-pole Yukawa resolvent hierarchy ($f_{(3)} = \frac{189\sqrt{2}}{512}$) behind zero-instance `ThreePoleBorromeanFormFactorPremise` (Recommended — agent judgement; also Default if unanswered)
- **What it means:** Land the Stage-`T2` Lean proofs, 85-dps witness, and audit as net-new files without modifying `computations/coulomb_energy.py`. Both zero-fit s-shell derivations — the Jackson-lattice $E_q(2)$ $q$-Hankel density ($0.520011$) and the momentum-space 3-pole graph-Laplacian resolvent ($\frac{189\sqrt{2}}{512} = 0.522044$, differing by $0.39\%$) — remain documented side-by-side (`selected = "none"` on Wall 7) until the strong-CSB $\delta_{\mathrm{CSB}}$ derivation (`qou-4waf`) determines whether the electrostatic term should sit at $\sim 0.765\text{ MeV}$ (zero CSB) or $\sim 0.695\text{–}0.750\text{ MeV}$ (leaving $\sim 0.015\text{–}0.070\text{ MeV}$ for flavour CSB via short-range $p\text{–}p$ correlation $x > 0$).
- **What it costs:** Zero edits to existing files (`4` net-new files only; `0` downstream witnesses regenerated).
- **What it risks:** None to existing scorecard numbers; `coulomb_energy.py` continues to evaluate $f_{q\text{-Hankel}}(q_0)$ via certified Jackson-lattice summation rather than an algebraic radical.
- **What it commits to:** Nothing foreclosed; preserves full anti-fit discipline (`NO FITTING, EXCEPT CAL-1/2/3`) and avoids prematurely absorbing the strong-CSB Nolen–Schiffer residual into pure electrostatics before `qou-4waf` lands. Safe no-op default if the author says nothing.

### Option 2 — Add `shape="yukawa_3pole"` (`189 * sqrt(2) / 512`) as an explicit non-default comparison arm in `computations/coulomb_energy.py`
- **What it means:** Expose the closed-form 3-pole graph-Laplacian shape factor $\frac{189\sqrt{2}}{512}$ inside `computations/coulomb_energy.py` as an opt-in `shape="yukawa_3pole"` diagnostic option alongside `"derived"` ($q$-Hankel `0.520011`) and `"uniform_ball"` (`0.464758`), leaving `"derived"` unchanged as the default.
- **What it costs:** ~12 lines in `computations/coulomb_energy.py` plus re-stamping any import-cone witness that imports `coulomb_energy.py` (`coulomb-cell-radius-routes.witness.json`, `mirror-nuclei-coulomb-systematics`, ~10 minutes).
- **What it risks:** Triggers `IMPORT-CONE` witness refresh across nuclear probes importing `coulomb_energy.py`, with zero change to default predictions. Fully reversible.
- **What it commits to:** Makes the algebraic radical $f_{(3)} = \frac{189\sqrt{2}}{512}$ directly callable by future mirror-displacement and Faddeev probes without switching the production default.

### Option 3 — Replace the s-shell ($A \le 4$) production default in `computations/coulomb_energy.py` with $f_{(3)} = \frac{189\sqrt{2}}{512}$
- **What it means:** Switch `shape_factor(A <= 4, shape="derived")` in `computations/coulomb_energy.py` from Jackson-lattice $q$-Hankel (`0.5200113`) to the closed-form 3-pole Yukawa resolvent $\frac{189\sqrt{2}}{512} = 0.5220437$, moving zero-fit $c = q_0^2$ $\Delta E_C(^3\mathrm{He}\text{–}{}^3\mathrm{H})$ from `0.76958 MeV` (`+0.76%`) to `0.77259 MeV` (`+1.15%`) and fixed-$r_{\mathrm{exp}}$ $\Delta E_C$ from `0.76171 MeV` (`-0.27%`) to `0.76469 MeV` (`+0.12%`).
- **What it costs:** ~15 lines in `computations/coulomb_energy.py`, updating `docs/coordination/owner-rulings.md` (superseding the `2026-11-27` s-shell $q$-Hankel wiring ruling), and regenerating ~6 nuclear mirror-split / binding witnesses and `ACCURACY.md` (~25 minutes).
- **What it risks:** Eliminates Jackson-lattice $q_0$-dependence from the dimensionless s-shell shape factor $f$ and leaves $+0.9\text{ keV}$ overshoot at $r_{\mathrm{exp}}$ before strong CSB $\delta_{\mathrm{CSB}} > 0$ is added, which would worsen total $\Delta E = \Delta E_C + \delta_{\mathrm{CSB}}$ once a positive flavour-CSB term lands.
- **What it commits to:** Identifies the $A \le 4$ s-shell proton density with the continuum limit of the 3-pole Helmholtz resolvent $(1 + Q^2/\Lambda^2)^{-3}$ rather than the $E_q(2)$ Jackson-lattice $q$-Hankel state.

**Blast radius in paper-and-scorecard terms:** This PR touches **zero** existing files (`4` net-new files only), so no row of `ACCURACY.md`, `computations/coulomb_energy.py`, `computations/probes/mirror_nuclei_coulomb_systematics.py`, or `computations/probes/coulomb_mirror_killswitch_probe.py` changes unless Option 2 or Option 3 is subsequently selected. Note that the production 2,548-nuclide binding scorecard (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`) uses its macroscopic/liquid-drop Coulomb term rather than `coulomb_energy.py`'s $A \le 4$ mirror diagnostic, so even Option 3 affects only the $A \le 4$ mirror-displacement (`^3\mathrm{He}\text{–}{}^3\mathrm{H}`) and $^4\mathrm{He}$ Coulomb rows of the mirror-split probes. **Recommendation (judgement):** **Option 1** now (keep both `0.520011` $q$-Hankel and $\frac{189\sqrt{2}}{512} = 0.522044$ 3-pole resolvent documented side-by-side without rewiring `coulomb_energy.py` until strong CSB `qou-4waf` and the $A = 3$ Faddeev bound-state wave-function `Wall 2` settle the $\delta_{\mathrm{CSB}}$ split).
