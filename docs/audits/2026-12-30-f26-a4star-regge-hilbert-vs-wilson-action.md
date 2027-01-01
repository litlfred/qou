# `F26` Stage-2 Geometric Attack: Exact $A_4^*$ Simplicial Regge–Einstein–Hilbert Hinge Action vs. Christ–Friedberg–Lee Wilson Plaquette Action

**Date:** 2026-12-30  
**Status of `F26` ($G_N / M_{\mathrm{Pl}}$):** **STRICTLY OPEN** (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`).  
**Lean `v4.35.0` Stage-`T2` Module:** [`QOU.StandardModel.F26A4StarReggeHilbertVsWilsonActionBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F26A4StarReggeHilbertVsWilsonActionBridge.lean) (pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, compiled locally with `-DautoImplicit=false -DwarningAsError=true`: `EXIT 0`, `lean-best-practices-lint --fail-on minor`: `0/0/0`, `0` forbidden tokens, `nonexact-compute-audit`: `{}`).  
**Certified Dual-Engine Witness:** [`f26-a4star-regge-hilbert-vs-wilson-action.witness.json`](../../computations/standard_model/f26-a4star-regge-hilbert-vs-wilson-action.witness.json) (`115`-dps `mpmath` cross-certified against `384`-bit `python-flint` `arb`, `max |FLINT - mpmath| = 9.22 × 10⁻¹¹⁴`, `22/22` exact SymPy 4D geometry & Stage-`T2` identities with `0` defects, `5/5` assertions passed, `0` raw JSON floats, `witness-parity.py --run`: `PASS` `exit 0`).

---

## 1. Executive Summary & Honest `F26` Verdict

PR `#21859` established that Stage-1 zero-fit 2-loop QCD dimensional transmutation from QOU's `#21778` unification data closes `15.71–16.58` of the `19.11` decades of $M_{\mathrm{Pl}}/m_p$ (`82.2%–86.7%` of $\log_{10}(M_{\mathrm{Pl}}/m_p)$), isolating the remaining `F26` gap to the Stage-2 reduced UV ratio $\bar{R}_{\mathrm{UV}} := \bar{M}_{\mathrm{Pl}}/M_{\mathrm{GUT}} \in [68.51, 500.46]$ (`295.22` for headline `Bidoublet_100`).

Here we attack that Stage-2 UV ratio directly from **first-principles 4D $A_4^*$ simplicial geometry** by computing both the **Regge–Einstein–Hilbert hinge action** (Regge 1961; Friedberg–Lee 1984; Hamber 2009) and the **Christ–Friedberg–Lee (CFL) Wilson Yang–Mills plaquette action** (Wilson 1974; Christ–Friedberg–Lee 1982) on the exact same 4D $A_4^*$ Delaunay–Voronoi complex (permutohedron $\Pi_4$, Conway–Sloane 1999):

1. **Exact 4D $A_4^*$ Delaunay–Voronoi Geometry & Exact Ratio `= 1` Continuum Isotropy (Proved in Lean `v4.35.0` & SymPy):**
   - **Delaunay triangulation $\mathcal{T}(A_4^*)$ per unit cell** ($V_{\mathrm{cell}} = a^4/\sqrt{5} = 24\,V_{\Delta_4}$):
     $$(N_0, N_1, N_2, N_3, N_4) = (1, 15, 50, 60, 24), \qquad \chi(T^4) = 1 - 15 + 50 - 60 + 24 = 0, \qquad 2 N_3 = 120 = 5 N_4.$$
   - **Dual Voronoi permutohedron $\Pi_4$** ($\partial \Pi_4 \cong S^3$):
     $$(f_0, f_1, f_2, f_3) = (120, 240, 150, 30), \qquad \chi(S^3) = 120 - 240 + 150 - 30 = 0.$$
   - **Exact 2-Orbit Hinge/Plaquette Decomposition ($N_2 = 20 + 30 = 50$ triangles per cell):**
     - **Orbit I (`20` triangles/cell, dual to `60/3 = 20` regular hexagons of $\Pi_4$):** edge$^2 = (\frac{4}{5}, \frac{4}{5}, \frac{6}{5})a^2$, $A_{\mathrm{I}} = \frac{\sqrt{15}}{10}a^2$, $A_{\mathrm{I}}^* = \frac{3\sqrt{3}}{25}a^2$ $\implies$ **$\sqrt{3}$ cancels identically** in the Hodge-star weight $w_{\mathrm{I}} = A_{\mathrm{I}}^*/A_{\mathrm{I}} = \frac{6\sqrt{5}}{25} \in \mathbb{Q}(\sqrt{5})$.
     - **Orbit II (`30` triangles/cell, dual to `90/3 = 30` exact squares of $\Pi_4$):** edge$^2 = (\frac{4}{5}, \frac{6}{5}, \frac{6}{5})a^2$, $A_{\mathrm{II}} = \frac{\sqrt{5}}{5}a^2$, $A_{\mathrm{II}}^* = \frac{2}{25}a^2$ $\implies$ $w_{\mathrm{II}} = A_{\mathrm{II}}^*/A_{\mathrm{II}} = \frac{2\sqrt{5}}{25} \in \mathbb{Q}(\sqrt{5})$.
   - **Exact `3 : 1` Voronoi Hodge-Star Ratio:** $w_{\mathrm{I}} / w_{\mathrm{II}} = \mathbf{3}$ (mirroring `#21836`'s unique isotropic velocity shell `3 S₁(A₄*) + 1 S₂(A₄*)`).
   - **Exact 4D Bivector Volume Sum Rule & Ratio `= 1` Continuum Recovery:**
     $$\sum_{h=1}^{50} A_h A_h^* = 20 \cdot \frac{9\sqrt{5}}{250}a^4 + 30 \cdot \frac{4\sqrt{5}}{250}a^4 = \frac{6\sqrt{5}}{5}a^4 = \mathbf{6\,V_{\mathrm{cell}}} = \binom{4}{2}V_{\mathrm{cell}}.$$
     Exact SymPy symbolic evaluation over all 150 2-faces of $\Pi_4$ proves **exact ratio `= 1`** with **zero anisotropy defect** for BOTH:
     - **CFL Wilson Yang–Mills action** on arbitrary antisymmetric $F_{\mu\nu}$: $\frac{1}{2}\sum_{h=1}^{50} \frac{A_h^*}{A_h} \Phi_h^2 = \frac{1}{4} V_{\mathrm{cell}}\, F_{\mu\nu} F^{\mu\nu}$.
     - **Regge–Einstein–Hilbert action** on constant curvature ($\epsilon_h = K A_h^*$, $R = 12 K$): $\bar{M}_{\mathrm{Pl}}^2 \sum_{h=1}^{50} A_h \epsilon_h = \frac{\bar{M}_{\mathrm{Pl}}^2}{2} R\, V_{\mathrm{cell}}$.
   - **Exact Cleared Regge–Wilson Cell Ratio ($\sqrt{5}$ Cancels Identically!):**
     $$W_{\mathrm{CFL}}(A_4^*) = \sum_{h=1}^{50} \frac{A_h^*}{A_h} = \frac{36\sqrt{5}}{5} \approx 16.0997, \qquad \sum_{h=1}^{50} A_h = 2\sqrt{5}(3 + \sqrt{3})a^2 \approx 21.1624\,a^2, \qquad \frac{W_{\mathrm{CFL}}\,a^2}{\sum_{h=1}^{50} A_h} = \frac{3(3 - \sqrt{3})}{5} \in \mathbb{Q}(\sqrt{3}).$$

2. **The Tree-Level $A_4^*$ Regge–Wilson Square-Root Obstruction (Proved in Lean `v4.35.0`):**
   - Equating the dimensionless Regge cell coupling $\beta_{\mathrm{grav}} = \bar{M}_{\mathrm{Pl}}^2 \sum_h A_h$ with the CFL Wilson cell coupling $\beta_{\mathrm{YM}} = \frac{W_{\mathrm{CFL}}}{4\pi T_R}\alpha_{\mathrm{GUT}}^{-1}$ at $\Lambda_{\mathrm{cell}} = V_{\mathrm{cell}}^{-1/4} = M_{\mathrm{GUT}}$ yields:
     $$\frac{\bar{M}_{\mathrm{Pl}}}{M_{\mathrm{GUT}}} = \sqrt{\frac{W_{\mathrm{CFL}}\,\alpha_{\mathrm{GUT}}^{-1}}{4\pi\,T_R\,\Sigma_R}}, \qquad \Sigma_R := \frac{\sum_h A_h}{\sqrt{V_{\mathrm{cell}}}} = 2\cdot 5^{3/4}(3 + \sqrt{3}) \approx 31.6451.$$
   - For **every** GUT representation with $T_R \ge 1/2$ (`SU(5)` `5`, `SO(10)` `10`, `16`, `45`), our Lean theorem `a4star_regge_wilson_tree_level_ceiling_and_dynkin_mono` proves $\bar{M}_{\mathrm{Pl}} < 3\,\Lambda_{\mathrm{cell}}$ (explicitly `1.904`, `1.346`, `0.952`, `0.476` on `Bidoublet_100`). Even relaxing to Brillouin-zone cutoff $2\pi V_{\mathrm{cell}}^{-1/4}$ or unnormalized hinge sums (`G5–G8`) traps **all 8 tree-level arms** strictly below $\bar{R} \le 15.28$ — missing observed $\bar{R}_{\mathrm{UV}} \in [68.51, 500.46]$ by `1.3–2.8 dex` on $\bar{M}_{\mathrm{Pl}}$ (`20.1×` to `384,720×` on $G_N$)!
   - This establishes a **unified $\sqrt{\alpha_{\mathrm{GUT}}^{-1}}$ obstruction** across all three tree-level / 1-loop UV matchings: Sakharov 1-loop (`0.03–0.97`, `#21859`), Connes–Chamseddine spectral action (`2.67`, `#21859`), and tree-level $A_4^*$ Regge–Wilson equipartition (`0.48–15.0`).

3. **Honest Verdict on Non-Fitted $q$-Deformed / Linear Dressings (`selected = "none"`, `fake_retirements = 0`):**
   - Ten non-fitted $q$-deformed and linear-in-$\alpha_{\mathrm{GUT}}^{-1}$ combinations (`Q1–Q10`) span $\bar{R} \in [57.5, 513.0]$, straddling all four `#21778` chains (`[3]_q/\hbar_{q_0}^2 = 310.04` sits `-9.33%` on $G_N$ for `Bidoublet_100`; $(\Sigma_R/(2\pi))/\hbar_{q_0}^2 = 513.03$ sits `-4.84%` on $G_N$ for `Doublet_110`).
   - **HOWEVER:** Zero arms close $G_N$ within $< 1\%$ across all four `#21778` chains, **no first-principles action principle derives a linear $1/S_{\mathrm{cell},4}$ or $1/\hbar_{q_0}^2$ ratio instead of $\sqrt{\alpha_{\mathrm{GUT}}^{-1}}$**, and picking any dressing post hoc against a `7.3×` chain spread (`68.5` to `500.5`) would be curve-fitting.
   - **Therefore `F26` remains strictly OPEN.** Closing `F26` on $A_4^*$ requires a genuine dynamical mechanism separating the gravitational cell scale $\Lambda_{\mathrm{cell}} \sim \bar{M}_{\mathrm{Pl}}$ from $M_{\mathrm{GUT}}$ by $O(10^2)$, or a first-principles derivation of a $1/S_{\mathrm{cell},4}^2$-enhanced gravitational stiffness in $S_{\mathrm{Regge}}$.

---

## 2. Exact 4D $A_4^*$ Delaunay–Voronoi Geometric Table (Unit Lattice Spacing $a = 1$)

| Geometric Quantity | Exact Algebraic Form | 12-Digit Certified Value (`FLINT` = `mpmath` to $9.2 \times 10^{-114}$) |
|---|---|---:|
| Delaunay $f$-vector per unit cell $(N_0, N_1, N_2, N_3, N_4)$ | $(1, 15, 50, 60, 24)$ | $\chi(T^4) = 0$, $2 N_3 = 5 N_4 = 120$ |
| Dual Voronoi permutohedron $\Pi_4$ $f$-vector $(f_0, f_1, f_2, f_3)$ | $(120, 240, 150, 30)$ | $\chi(S^3) = 0$ |
| Unit-cell 4-volume $V_{\mathrm{cell}}$ / 4-simplex volume $V_{\Delta_4}$ | $1/\sqrt{5}$ / $\sqrt{5}/120$ | `0.447213595500` / `0.0186338998125` |
| Orbit I (`20`/cell, hexagon-dual): $A_{\mathrm{I}}$, $A_{\mathrm{I}}^*$, $w_{\mathrm{I}}$ | $\frac{\sqrt{15}}{10}$, $\frac{3\sqrt{3}}{25}$, $\frac{6\sqrt{5}}{25}$ | `0.387298334621`, `0.207846096908`, `0.536656314600` |
| Orbit II (`30`/cell, square-dual): $A_{\mathrm{II}}$, $A_{\mathrm{II}}^*$, $w_{\mathrm{II}}$ | $\frac{\sqrt{5}}{5}$, $\frac{2}{25}$, $\frac{2\sqrt{5}}{25}$ | `0.447213595500`, `0.0800000000000`, `0.178885438200` |
| Exact Hodge-star orbit ratio $w_{\mathrm{I}} / w_{\mathrm{II}}$ | **$3$** | `3` (exact) |
| Total CFL Wilson weight $W_{\mathrm{CFL}} = \sum_{h=1}^{50} A_h^*/A_h$ | $\frac{36\sqrt{5}}{5}$ | `16.0996894380` (vs `6` on $\mathbb{Z}^4$) |
| Total Regge hinge area $\sum_{h=1}^{50} A_h$ / $\Sigma_R = \sum A_h / \sqrt{V_{\mathrm{cell}}}$ | $2\sqrt{5}(3+\sqrt{3})$ / $2\cdot 5^{3/4}(3+\sqrt{3})$ | `21.1623745574` / `31.6451310022` |
| Total Voronoi 2-face area $\sum_{h=1}^{50} A_h^*$ / $\Sigma_V$ | $\frac{12}{5}(1+\sqrt{3})$ / $\frac{12}{5}5^{1/4}(1+\sqrt{3})$ | `6.55692193817` / `9.80488522880` |
| Exact 4D bivector volume sum $\sum_{h=1}^{50} A_h A_h^*$ | **$6\,V_{\mathrm{cell}} = \binom{4}{2}V_{\mathrm{cell}}$** | Ratio to $V_{\mathrm{cell}}$ = `6` (exact) |
| Exact $\sqrt{5}$-free ratio $W_{\mathrm{CFL}} / \sum A_h$ & $W_{\mathrm{CFL}} / \Sigma_R$ | $\frac{3(3-\sqrt{3})}{5}$ & $\frac{3(3-\sqrt{3})}{5^{5/4}}$ | `0.760769515459` & `0.508757237785` |

---

## 3. Non-Fitted 18-Arm Stage-2 Census on Headline `Bidoublet_100` (`R̄_UV = 295.217`, `selected = "none"`)

Evaluated on `#21778`'s headline `< 0.65σ` simultaneous closure (`Bidoublet_100__p45vR__k22__kH1__WHfin`, $M_{\mathrm{GUT}} = 8.2493 \times 10^{15}\;\mathrm{GeV}$, $\alpha_{\mathrm{GUT}}^{-1} = 44.7638$, observed $M_{\mathrm{Pl}} = 1.22089 \times 10^{19}\;\mathrm{GeV}$, $G_N = 6.67430 \times 10^{-11}\;\mathrm{m}^3\,\mathrm{kg}^{-1}\,\mathrm{s}^{-2}$):

| Arm | Category & Exact Formula | Pred. $\bar{R}_{\mathrm{UV}}$ | Pred. $M_{\mathrm{Pl}}$ (GeV) | Pred. $G_N$ ($\mathrm{m^3/(kg\,s^2)}$) | $M_{\mathrm{Pl}}$ (dex) | $G_N^{\mathrm{pred}} / G_N^{\mathrm{obs}}$ | $G_N$ Residual (%) |
|---|---|---:|---:|---:|---:|---:|---:|
| **G1** | Tree-level cell eq. `SU(5)` ($T_R = 1/2$): $\sqrt{W_{\mathrm{CFL}} u_{\mathrm{GUT}}/(2\pi\Sigma_R)}$ | `1.9038` | `7.873e+16` | `1.605e-6` | `-2.191` | `24,045×` | `+2.40e6%` |
| **G2** | Tree-level cell eq. `SO(10)` `10` ($T_R = 1$): $\sqrt{W_{\mathrm{CFL}} u_{\mathrm{GUT}}/(4\pi\Sigma_R)}$ | `1.3462` | `5.567e+16` | `3.210e-6` | `-2.341` | `48,090×` | `+4.81e6%` |
| **G3** | Tree-level cell eq. `SO(10)` `16` ($T_R = 2$): $\sqrt{W_{\mathrm{CFL}} u_{\mathrm{GUT}}/(8\pi\Sigma_R)}$ | `0.9519` | `3.937e+16` | `6.419e-6` | `-2.492` | `96,180×` | `+9.62e6%` |
| **G4** | Tree-level cell eq. `SO(10)` `45` ($T_R = 8$): $\sqrt{W_{\mathrm{CFL}} u_{\mathrm{GUT}}/(32\pi\Sigma_R)}$ | `0.4760` | `1.968e+16` | `2.568e-5` | `-2.793` | `384,720×` | `+3.85e7%` |
| **G5** | Brillouin-zone cutoff $2\pi V_{\mathrm{cell}}^{-1/4}$, `SU(5)` | `11.962` | `4.947e+17` | `4.065e-8` | `-1.392` | `609.1×` | `+60,807%` |
| **G6** | Voronoi CFL Hodge-star weight $\sqrt{W_{\mathrm{CFL}} u_{\mathrm{GUT}}/(2\pi)}$ | `10.710` | `4.429e+17` | `5.071e-8` | `-1.440` | `759.8×` | `+75,883%` |
| **G7** | Voronoi dual-area weight $\sqrt{\Sigma_V u_{\mathrm{GUT}}/(2\pi)}$ | `8.358` | `3.456e+17` | `8.327e-8` | `-1.548` | `1,248×` | `+124,665%` |
| **G8** | 50-hinge dimensionless Regge sum $\sqrt{\Sigma_R u_{\mathrm{GUT}}/(2\pi)}$ | `15.015` | `6.210e+17` | `2.580e-8` | `-1.294` | `386.6×` | `+38,557%` |
| **Q1** | Linear CFL: $W_{\mathrm{CFL}} u_{\mathrm{GUT}} / (2\pi)$ | `114.70` | `4.744e+18` | `4.421e-10` | `-0.411` | `6.624×` | `+562.4%` |
| **Q2** | Aether-dressed CFL: $(W_{\mathrm{CFL}}/(4\pi)) / S_{\mathrm{cell},4}$ | `144.86` | `5.991e+18` | `2.772e-10` | `-0.309` | `4.153×` | `+315.3%` |
| **Q3** | Ratio-dressed aether: $(W_{\mathrm{CFL}}/\Sigma_R) / S_{\mathrm{cell},4}$ | `57.523` | `2.379e+18` | `1.758e-9` | `-0.710` | `26.34×` | `+2,534%` |
| **Q4** | $q$-dressed cell: $[2]_q / S_{\mathrm{cell},4}(q_0)$ | `227.36` | `9.403e+18` | `1.125e-10` | `-0.113` | `1.686×` | `+68.60%` |
| **Q5** | $q$-dressed cell: $[3]_q / S_{\mathrm{cell},4}(q_0)$ | `344.14` | `1.423e+19` | `4.912e-11` | `+0.067` | `0.736×` | `-26.41%` |
| **Q6** | $q$-dressed reduced step: $[3]_q / \hbar_{q_0}^2$ | `310.04` | `1.282e+19` | `6.051e-11` | `+0.021` | `0.907×` | `-9.33%` |
| **Q7** | 50-hinge linear: $N_2\, u_{\mathrm{GUT}} / (2\pi) = 50 u_{\mathrm{GUT}} / (2\pi)$ | `356.22` | `1.473e+19` | `4.584e-11` | `+0.082` | `0.687×` | `-31.32%` |
| **Q8** | Regge-dressed step: $(\Sigma_R / (2\pi)) / \hbar_{q_0}^2$ | `513.03` | `2.122e+19` | `2.210e-11` | `+0.240` | `0.331×` | `-66.89%` |
| **Q9** | 24-simplex dressed cell: $(N_4 / (2\pi)) / S_{\mathrm{cell},4}$ | `431.88` | `1.786e+19` | `3.119e-11` | `+0.165` | `0.467×` | `-53.27%` |
| **Q10** | Hybrid Regge–gauge: $\Sigma_R \sqrt{u_{\mathrm{GUT}} / (2\pi)}$ | `84.466` | `3.493e+18` | `8.153e-10` | `-0.543` | `12.22×` | `+1,122%` |

*(Cross-chain behavior across `Doublet_110` $\bar{R}_{\mathrm{UV}} = 500.46$ and `HiggsPair_010` $\bar{R}_{\mathrm{UV}} = 68.51$: every tree-level arm `G1–G8` stays strictly below `15.28` [`G_N` off by `20.1×` to `7.0e5×`]; `Q3` = `57.52` and `Q10` = `85.96` bracket `HiggsPair_010` at `+41.8%` / `-36.5%` on $G_N$, while `Q8` = `513.03` sits `-4.84%` on `Doublet_110`. Because the 4 Super-K-allowed `#21778` chains span a `7.3×` factor in $\bar{R}_{\mathrm{UV}}$ and no action principle derives `Q1–Q10`, zero arms retire `F26`.)*

---

## Literature

1. **T. Regge (1961):** *General relativity without coordinates*, Nuovo Cimento **19**, 558–571 (1961).
2. **H. W. Hamber (2009):** *Quantum Gravitation: The Feynman Path Integral Approach*, Springer (2009), Ch. 2–3 (simplicial Regge calculus, hinge deficit angles, and discrete Einstein–Hilbert continuum limit).
3. **J. H. Conway and N. J. A. Sloane (1999):** *Sphere Packings, Lattices and Groups* (3rd ed.), Springer (1999), Ch. 4 §6.6 & Ch. 21 §3 ($A_n^*$ dual root lattice, Voronoi permutohedron $\Pi_n$, Delaunay Schläfli orthoschemes).
4. **K. G. Wilson (1974):** *Confinement of quarks*, Phys. Rev. D **10**, 2445–2459 (1974).
5. **N. H. Christ, R. Friedberg, and T. D. Lee (1982):** *Gauge theory on a random lattice*, Nucl. Phys. B **210**, 337–346 (1982) (exact dual-Voronoi Hodge-star weight $A_p^*/A_p$ for simplicial Yang–Mills actions).
6. **R. Friedberg and T. D. Lee (1984):** *Derivation of Regge's action from Einstein's theory of general relativity*, Nucl. Phys. B **242**, 145–166 (1984).
7. **CODATA 2022:** E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. **97**, 025002 (2025).
8. **QOU Internal Precedents:** PR `#21778` (2-loop $SO(10)$ unification & Super-K proton decay), PR `#21825` (generic $d$-dim gravity/Planck pullback), PR `#21827` (level-5 $\Gamma_0(5)$ $A_4^*$ modular theta bridge), PR `#21836` ($A_4^*$ 4th-rank velocity-shell isotropy `3 S₁ + S₂`), and PR `#21859` (two-stage QCD dimensional transmutation $M_{\mathrm{GUT}}/m_p$ & Stage-2 Sakharov/spectral-action/aether-cell/$S$-duality census).
