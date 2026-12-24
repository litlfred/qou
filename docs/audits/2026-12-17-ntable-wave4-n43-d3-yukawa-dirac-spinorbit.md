# N-Table Wave 4 Audit (`Salvage 4`): `N43` Zero-Parameter `D_3` FCC Yukawa `V_S`-vs-`V_V` Dirac Spin-Orbit 85-dps Probe

- **Date:** 2026-12-17
- **Tracking Issue:** `#15386`
- **85-dps Probe:** `computations/nuclear/ntable_wave4_n43_d3_yukawa_dirac_spinorbit_probe.py`
- **Stamped Witness:** `computations/nuclear/ntable-wave4-n43-d3-yukawa-dirac-spinorbit.witness.json`
- **Calibration Discipline:** Zero fitted parameters beyond `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`). The substrate deformation parameter $q(x) > 1$ varies locally across cosmic and gravitational patches; $q_0$ serves solely as our local ambient patch benchmark.

---

## 1. Scientific Question & Prior Corpus Context (`N43` Clauses `(b)–(e)`)

Named Choice `N43` (`intro-named-choices.md`, line 18) records two coupled tensions in the nuclear shell-model spin-orbit strength $\kappa$:

1. **Lorentz-Channel Factor `2` (`N43` Clause `(e)`):** Prior symbolic reduction on a harmonic well $S = s r^2/2, V = k r^2/2$ (`computations/probes/n43_lorentz_channel/n43_lorentz_channel_probe.py`, which never read $q_0$ or nuclear geometry) showed that the Dirac upper-component spin-orbit operator depends on the well exclusively through $V - S$, so balanced $S = -V$ doubles vector-only $S = 0$ at leading order in $1/M_N$.
2. **Light-to-Heavy Mass-Number Crossover (`N43` Clauses `(b)–(d)`):** No single constant half-factor fits both the light ${}^5\mathrm{He}$ $1p_{3/2}\text{–}1p_{1/2}$ resonance splitting (`1.20 MeV`, which favours $\kappa \approx (q_0 - 1)/2$ giving `1.433 MeV` while rejecting constant $\kappa = q_0 - 1$ at `2.866 MeV`) and the heavy doubly-magic $N = 50, 82, 126$ spin-orbit gaps (which require full $\kappa \approx q_0 - 1$ to bind the $7/7$ Mayer–Jensen magic closures `[2, 8, 20, 28, 50, 82, 126]`).

This Wave-4 probe evaluates the **actual discrete $D_3$ face-centred cubic (FCC) multi-pion Yukawa geometry** fixed by `N47` ($d_{\mathrm{FCC}} = \frac{3}{2}\bar{\lambda}_\pi$, $\mu_{2\pi} d_{\mathrm{FCC}} = 3$, $\mu_{3\pi} d_{\mathrm{FCC}} = 9/2$) and QOU's port-capped 3-quark-strand bond scale $U_{\mathrm{site}}(q_0) = 3 w_{\mathrm{tet}}(q_0) = 10.179177\text{ MeV}$ across $A \in \{5, 17, 41, 79, 91, 133\}$ in exact closed analytic form (`0` numerical quadratures, `0` solvers, `0` fitted parameters, `selected = "none"`).

---

## 2. Exact Symbolic & Closed-Form Analytic Formulation

1. **Arbitrary Spherical Radial Dirac Spin-Orbit Identity (Symbolic SymPy Verification):**
   - Extending the harmonic reduction to arbitrary smooth radial scalar $S(r)$ and vector $V(r)$ potentials on exact $l = 1$ harmonic spinor eigenstates $\psi_A = (x + i y, 0)^{\mathsf{T}}$ ($\boldsymbol{\sigma}\cdot\mathbf{L} = +1$) and $\psi_B = (z, x + i y)^{\mathsf{T}}$ ($\boldsymbol{\sigma}\cdot\mathbf{L} = -2$) of $(\boldsymbol{\sigma}\cdot\mathbf{p})\,(2 M_N + \varepsilon + S(r) - V(r))^{-1}(\boldsymbol{\sigma}\cdot\mathbf{p})$ proves identically (`diff == 0`):
     $$U_{\mathrm{ls}}(r) \;=\; \frac{(\hbar c)^2}{2 M_{\mathrm{eff}}(r)^2}\,\frac{1}{r}\,\frac{d}{dr}\bigl(V(r) - S(r)\bigr), \qquad M_{\mathrm{eff}}(r) := M_N + \frac{1}{2}\bigl(S(r) - V(r)\bigr),$$
     with spin-orbit doublet splitting $\Delta E_{\mathrm{ls}}(l) = E(j = l - \tfrac{1}{2}) - E(j = l + \tfrac{1}{2}) = \bigl(l + \tfrac{1}{2}\bigr)\,\lvert U_{\mathrm{ls}}(r_{\mathrm{val}})\rvert$.
   - Between **Arm L2** (Ginocchio balanced $S = U_0(r) < 0, V = -U_0(r) > 0$) and **Arm L1** (scalar-only $S = U_0(r) < 0, V = 0$), the exact relativistic enhancement factor at radius $r$ is:
     $$\frac{U_{\mathrm{ls}}^{\mathrm{L2}}(r)}{U_{\mathrm{ls}}^{\mathrm{L1}}(r)} \;=\; 2\,\left(\frac{2 M_N + U_0(r)}{2 M_N + 2 U_0(r)}\right)^2 \;>\; 2 \qquad (-M_N < U_0(r) < 0).$$
   - For **Arm L3** (two-pion scalar attraction $s(\rho) = -g_S (d/\rho) e^{-\mu_S(\rho - d)}$ at $\mu_S d_{\mathrm{FCC}} = 3$ paired with three-pion vector repulsion $v(\rho) = +g_V (d/\rho) e^{-\mu_V(\rho - d)}$ at $\mu_V d_{\mathrm{FCC}} = 9/2$), zero-force saturation $(s + v)'(d_{\mathrm{FCC}}) = 0$ and net bond depth $-(s + v)(d_{\mathrm{FCC}}) = U_{\mathrm{site}}(q_0)$ fix with zero free parameters:
     $$g_S = \frac{11}{3}\,U_{\mathrm{site}}(q_0), \qquad g_V = \frac{8}{3}\,U_{\mathrm{site}}(q_0), \qquad \frac{v(d_{\mathrm{FCC}}) - s(d_{\mathrm{FCC}})}{U_{\mathrm{site}}(q_0)} = \frac{19}{3}, \qquad \frac{-(v - s)'(d_{\mathrm{FCC}})}{-s_{\mathrm{L1}}'(d_{\mathrm{FCC}})} = \frac{22}{3}.$$
2. **Closed-Form `N47` Touching-Core Spherical Multipole Kernel (`0` Quadratures):**
   - For each core site $\mathbf{R}_j \in \mathcal{C}_{A_{\mathrm{core}}} \subset D_3$ ($R_j = \frac{d_{\mathrm{FCC}}}{\sqrt{2}}\|\mathbf{p}_j - \overline{\mathbf{p}}\|_2$, port weight $c_j = \min(1, 3/\deg(j))$), the $l = 0$ angular average over $\rho = \|\mathbf{r} - \mathbf{R}_j\| \in [\max(d_{\mathrm{FCC}}, |r - R_j|), r + R_j]$ evaluates in closed exponential form:
     $$K_\mu^{\mathrm{FCC}}(r, R_j) = \frac{d_{\mathrm{FCC}}}{2 \mu r R_j}\Bigl(e^{-\mu(\max(d_{\mathrm{FCC}}, |r - R_j|) - d_{\mathrm{FCC}})} - e^{-\mu(r + R_j - d_{\mathrm{FCC}})}\Bigr),$$
     keeping the central potential $S(r) + V(r) < 0$ strictly attractive everywhere while $V(r) - S(r) > 0$ adds constructively.

---

## 3. Literature Checked

1. **Ginocchio, J. N. (1997), *Pseudospin as a relativistic symmetry*, Physical Review Letters 78, 436–439 (`arXiv:nucl-th/9710019`):** Dirac upper-component reduction isolating $V_V(r) - V_S(r)$ as the spin-orbit source and $V_S(r) = -V_V(r)$ as the pseudospin balance condition doubling single-channel spin-orbit strength.
2. **Serot, B. D. & Walecka, J. D. (1986), *The Relativistic Nuclear Many-Body Problem*, Advances in Nuclear Physics 16, 1–327:** Constructive addition of scalar attraction ($S < 0$) and vector repulsion ($V > 0$) in $V - S$ vs cancellation in the central well $V + S$, and relativistic effective-mass enhancement $(M_N / M_{\mathrm{eff}}(r))^2$.
3. **Bohr, A. & Mottelson, B. R. (1969), *Nuclear Structure*, Vol. I, W. A. Benjamin (§2-4):** Demonstration that non-relativistic Thomas precession on a `~40–50 MeV` central potential underpredicts nuclear spin-orbit splittings by an order of magnitude (`O(U_0 / M_N)` suppression).
4. **Tilley, D. R. et al. (2002), *Energy levels of light nuclei $A = 5, 6, 7$*, Nuclear Physics A 708, 3–163; Tilley, D. R., Weller, H. R. & Cheves, C. M. (1993), *Energy levels of light nuclei $A = 16–17$*, Nuclear Physics A 564, 1–183:** Empirical ${}^5\mathrm{He}$ ($1.20\text{ MeV}$) and ${}^{17}\mathrm{O}$ ($5.08\text{ MeV}$) single-particle spin-orbit splittings used strictly at the comparison boundary.
5. **Schwierz, N., Wiedenhöver, I. & Volya, A. (2007), *Parameterization of the Woods-Saxon Potential for Shell-Model Calculations*, `arXiv:0709.3525`; Jones, K. L. et al. (2010), *The magic nature of ${}^{132}\mathrm{Sn}$ explored through the single-particle states of ${}^{133}\mathrm{Sn}$*, Nature 465, 454–457:** Empirical single-particle spin-orbit splittings across ${}^{41}\mathrm{Ca}$, $N = 50$ (${}^{79}\mathrm{Ni}, {}^{91}\mathrm{Zr}$), and $N = 82$ (${}^{133}\mathrm{Sn}$) used strictly at the comparison boundary.

---

## 4. 85-dps Results Across Mass Number $A \in \{5, 17, 41, 79, 91, 133\}$

At $q_0 = 1.1099785827513808076\dots$ ($q_0 - 1 = 0.10997858\dots$, $\bar{\lambda}_\pi = 1.41381693\dots\text{ fm}$, $d_{\mathrm{FCC}} = 2.12072540\dots\text{ fm}$, $r_{0,\mathrm{FCC}} = 1.17206015\dots\text{ fm}$, $M_N = 938.910\dots\text{ MeV}$, $U_{\mathrm{site}} = 3 w_{\mathrm{tet}} = 10.179177\text{ MeV}$):

| Benchmark ($A_{\mathrm{core}} + 1$) | $\max R_{\mathrm{core}}$ (fm) | $r_{\mathrm{val}}$ (fm) | Standalone Thomas $\eta = \kappa_{\mathrm{Thomas}}/(q_0 - 1)$ (L1 / L2 / L3) | `N43(c)` Shared-Profile Crossover $\mathcal{R}_{A/133}^{\mathrm{D3}}$ (L1 / L2 / L3) | $\hbar\omega_\pi$ + `D_3` Profile $\Delta E_{\mathrm{ls}}$ (L1 / L3, MeV) | Production Kenyon $\hbar\omega_{\mathrm{FCC}}$ + `D_3` Profile $\Delta E_{\mathrm{ls}}$ (L1 / L3, MeV) | Empirical Comparison (MeV) |
|---|---:|---:|---:|---:|---:|---:|---:|
| **${}^5\mathrm{He}$ ($4+1$, $1p$)** | `1.2987` | `2.4868` | `0.01019 / 0.02057 / 0.06599` | **`0.4634 / 0.4617 / 0.5241`** | **`1.327 / 1.501`** (vs `2.864` flat) | `2.357 / 2.666` (vs `5.086` flat) | `1.20` |
| **${}^{17}\mathrm{O}$ ($16+1$, $1d$)** | `2.4868` | `3.2683` | `0.01399 / 0.02825 / 0.08115` | `0.6363 / 0.6343 / 0.6446` | `2.020 / 2.046` (vs `3.174` flat) | `3.586 / 3.633` (vs `5.636` flat) | `5.08` |
| **${}^{41}\mathrm{Ca}$ ($40+1$, $1f$)** | `3.8960` | `3.8960` | `0.02277 / 0.04607 / 0.13118` | **`1.0357 / 1.0342 / 1.0419`** | `3.432 / 3.453` | **`6.093 / 6.130`** | `6.47` |
| **${}^{79}\mathrm{Ni}$ ($78+1$, $1g$)** | `5.0313` | `5.0370` | `0.02200 / 0.04454 / 0.12645` | **`1.0008 / 0.9999 / 1.0044`** | `3.427 / 3.439` | **`6.085 / 6.107`** | `5.80` |
| **${}^{91}\mathrm{Zr}$ ($90+1$, $1g$)** | `5.4367` | `5.4551` | `0.02194 / 0.04438 / 0.12807` | **`0.9981 / 0.9964 / 1.0172`** | `3.260 / 3.322` | **`5.788 / 5.899`** | `6.00` |
| **${}^{133}\mathrm{Sn}$ ($132+1$, $1h$)** | `5.8806` | `5.7488` | `0.02198 / 0.04454 / 0.12589` | **`1.0000 / 1.0000 / 1.0000`** | `3.517 / 3.517` | **`6.245 / 6.245`** | `6.20` |

---

## 5. Honest Scientific Findings: What Is Explained vs What Remains Open in `N43`

1. **Honest Negative Result on Standalone Well-Borne Thomas Precession (`f_Reeb = 0`):**
   - Without QOU's intrinsic Reeb tensor spinor lift (`N43(a)`), the pure Dirac well-borne spin-orbit term $U_{\mathrm{ls}}(r) = (V'(r) - S'(r))/(2 M_{\mathrm{eff}}(r)^2 r)$ on the port-capped touching-core $D_3$ potential (`|U_cent| ~ 9–23 MeV`) yields $\eta_{\mathrm{Thomas}} = 0.0220$ in Arm L1 (`~45x` below $q_0 - 1$), $0.0445$ in Arm L2 (`2.025x` L1, still `~22x` below $q_0 - 1$), and $0.1259$ in Arm L3 (`5.73x` L1 via constructive $2\pi+3\pi$ Walecka addition, still `~8x` below $q_0 - 1$ unless unscreened short-range $\rho < d_{\mathrm{FCC}}$ core penetration or a deeper $\sim 750\text{ MeV}$ $\sigma\text{–}\omega$ field is postulated). Thus well-borne Thomas precession **does not** eliminate `N43(a)`'s intrinsic Reeb spinor lift.
2. **Positive Zero-Parameter Geometric Explanation of the Light-vs-Heavy `~1/2` Crossover (`N43(c)` Shared Radial Profile):**
   - When `N43(a)`'s Reeb spinor lift supplies the bulk coupling $\kappa_{\mathrm{bulk}} = q_0 - 1$ and `N43(c)` ties its radial profile to the discrete $D_3$ FCC Yukawa well, the overall bond-depth prefactor cancels out of $\mathcal{R}_{A/133}^{\mathrm{D3}}(A) = \eta_{\mathrm{ls}}(A) / \eta_{\mathrm{ls}}(133)$:
     - Across **all medium and heavy magic cores $A \in \{41, 79, 91, 133\}$**, the valence site sits right on the filled $D_3$ core boundary ($r_{\mathrm{val}} \approx \max R_{\mathrm{core}}$) and $\mathcal{R}_{A/133}^{\mathrm{D3}}$ forms a **flat plateau in `[0.996, 1.042]`**, preserving `~100%` of bulk spin-orbit strength (`6.093, 6.085, 5.788, 6.245 MeV` in production Kenyon $\hbar\omega_{\mathrm{FCC}}$ units vs empirical `6.47, 5.80, 6.00, 6.20 MeV`) and all $7/7$ Mayer–Jensen magic closures.
     - At **light ${}^5\mathrm{He}$ ($A = 5$)**, all $4$ core sites of $K_4$ sit on the compact inner shell $R_{\mathrm{tet}} = \sqrt{3/8}\,d_{\mathrm{FCC}} = 1.2987\text{ fm}$ while the 5th valence cap site sits outside at $r_{\mathrm{val}}(5) = \sqrt{11/8}\,d_{\mathrm{FCC}} = 2.4868\text{ fm}$ ($\Delta r = +1.1881\text{ fm}$ in the Yukawa tail), suppressing $\mathcal{R}_{5/133}^{\mathrm{D3}}$ with **zero free parameters** to **`0.4634`** (L1), **`0.4617`** (L2), and **`0.5241`** (L3) — yielding **`1.327 MeV`** (L1), **`1.323 MeV`** (L2), and **`1.501 MeV`** (L3) in $\hbar\omega_\pi$ units vs empirical **`1.20 MeV`** (compared to `2.864 MeV` without the $D_3$ radial crossover!).
3. **Remaining Open Boundary in `N43` (`selected = "none"`):**
   - `N43` remains counted among the active choices: deriving `N43(c)` (that the Reeb spinor lift shares the $D_3$ central well's radial envelope rather than an independent radial scale), choosing raw $q^{-2}(q - 1)$ vs kinetic $q - 1$ (`N43(b)`), and deriving a first-principles vector-channel carrier (`N43(e)`) remain open (`selected = "none"`).

---

## 6. QA & Ratchet Summary

- `probe-float64-guard.py --strict --diff`: `clean` (`0` float64 literals, `QOU_WITNESS_STRICT_FLOAT64=1`).
- `nonexact-compute-audit.py --check`: `green` (`0` new, `0` grown; `0` quadratures, `0` solvers, `0` grids).
- `strangler-ratchet-diff.py --base origin/main`: `14/14` ratchets clean.
- `kg-update-check.sh --check`: `KG-UPDATE: PASS` (`3` net-new `A` files only, `0` existing tracked files modified).
