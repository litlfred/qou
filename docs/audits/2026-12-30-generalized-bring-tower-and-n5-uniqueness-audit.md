# Generic-QOU Base-Surface Audit: The Generalized Bring Power-Sum Curve Tower $\mathcal{B}_N \subset \mathbb{P}^{N-1}$ and Minimal-Hyperbolic `N = 5` Uniqueness

**Date:** 2026-12-30  
**Lean 4 Target (`v4.35.0`, Stage-`T2`):** [`QOU.BringsSurface.GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge.lean)  
**Dual-Engine Witness (`130/120`-dps → `85`-dps, `0` quadratures):** [`generalized-bring-tower-and-n5-uniqueness.witness.json`](../../computations/foundations/generalized-bring-tower-and-n5-uniqueness.witness.json)  
**Producer Script:** [`generalized_bring_tower_and_n5_uniqueness_probe.py`](../../computations/foundations/generalized_bring_tower_and_n5_uniqueness_probe.py)  
**Protocol:** **Zero Standard-Model assumptions up front** (`sm_assumptions = 0`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`)

---

## 1. Executive Summary (Direct Answer to the Generic-QOU Base-Surface Question)

**Question:** *For general QOUs (without assuming the Standard Model), is Bring's surface ($\mathcal{B}_5$, genus `4`) still the correct base surface, or does one start with a single base coordinate and add coordinate channels one by one?*

**Exact Mathematical Answer (Proved in Stage-`T2` Lean 4 with Zero SM Inputs):**
The answer divides cleanly into **three mathematically distinct channel architectures**:

1. **Unified $S_N$-Symmetric Coordinate Channels ($\mathcal{B}_N = \{p_1 = \dots = p_{N-2} = 0\} \subset \mathbb{P}^{N-1}$, $d = N - 1$ projective coordinates):**
   - **No, Bring's surface is NOT fixed if $N$ itself varies**—each $N$ selects a distinct smooth algebraic curve $\mathcal{B}_N$ of degree $(N - 2)!$ and exact adjunction Euler characteristic $2(2 g(\mathcal{B}_N) - 2) = (N - 2)!(N^2 - 5 N + 2)$, which is the universal $S_N$ Galois cover of the generalized Bring–Jerrard trinomial $T^N + a T + b = 0$.
   - **HOWEVER, Bring's surface ($N = 5$, $d = 4$, $g = 4$) is UNIQUELY singled out as the minimal hyperbolic curve in the entire infinite $S_N$ tower:**
     - For $N = 3, 4$ ($d = 2, 3$): $g(\mathcal{B}_3) = g(\mathcal{B}_4) = 0$ (Riemann spheres $\mathbb{P}^1$, **zero handles**, zero $H_1$ symplectic calibrations).
     - The tower **skips $g = 1, 2, 3$ completely** (no elliptic curve exists anywhere in $\{\mathcal{B}_N\}$!) and lands directly on **Bring's surface $\mathcal{B}_5$ (`g = 4`, `2g = 8`, `dim M_4 = 9`, `|S_5| = 120`)**, coinciding simultaneously with the **Abel–Ruffini threshold** (lowest $N$ with non-solvable $S_N$).
     - At $N = 6$ ($d = 5$), the genus jumps `> 12×` to **`g(B_6) = 49`** (`2g = 98` handles, `dim M_49 = 144`), and explodes super-factorially ($g(\mathcal{B}_{N+1}) > N g(\mathcal{B}_N)$ for all $N \ge 5$: `49 → 481 → 4,681 → 47,881`).
     - **Global Maximum Hurwitz Symmetry Density at $N = 5$:** Across the entire infinite tower ($N \ge 5$), Bring's surface achieves the **strict global maximum** of $|S_N| / [84(g(\mathcal{B}_N) - 1)] = \mathbf{10/21 \approx 47.619\%}$ (orbifold fundamental domain area $\frac{4\pi(4 - 1)}{120} = \frac{\pi}{10}$, the doubled $(2, 4, 5)$ Schwarz triangle), falling monotonically to $5/28$ ($17.86\%$) at $N = 6$, $1/8$ ($12.50\%$) at $N = 7$, and `1/21` ($4.76\%$, **`10×` lower**) as $N \to \infty$!
2. **1-Base-Coordinate Branched-Cover Addition (Breaking $S_N$ Symmetry):**
   - If instead one starts with ONE base coordinate ($\mathbb{P}^1$) and adds pairs of branch-point channels ($B = 2 g + 2$ on a degree-2 hyperelliptic cover), Riemann–Hurwitz $2 g - 2 = 2(-2) + (2 g + 2)$ steps smoothly through **every** genus $g = 0, 1, 2, 3, 4, \dots$ (sphere → torus → Bolza $g = 2$ → Klein quartic $g = 3$ → $g = 4, \dots$). This smooth genus ladder requires breaking full $S_N$ coordinate permutation symmetry; Bring's curve itself is **non-hyperelliptic** (smooth canonical sextic in $\mathbb{P}^3$).
3. **Fixed Minimal-Hyperbolic `N = 5` Spacetime Base + Internal Fiber Channels (`(r_D, N_H, N_g)`):**
   - If a generic QOU keeps the unique minimal-hyperbolic $S_N$ base **fixed at $N = 5$** ($d = 4$ spacetime coordinates, Bring's surface $g = 4$, `2g = 8`, `dim M_4 = 9`) and varies internal gauge/matter/generation channels $(r_D, N_H, N_g)$ in the fiber over $\mathcal{B}_5$, then **Bring's surface remains the exact base surface across ALL non-SM and SM-like internal-fiber QOUs**, with fiber calibration/channel counts growing linearly rather than super-factorially in $(N - 2)!$.

---

## 2. Stage-`T2` Lean 4 `v4.35.0` Formalization Summary

File: [`GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge.lean) (registered alphabetically in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean)).

| Section | Lean Declaration | Mathematical Content (Zero SM Assumptions) |
| :--- | :--- | :--- |
| §1 | `bring_adjunction_even_and_cleared_euler` | Proves `Even (N² - 5 N + 2)` for all $N \in \mathbb{N}$ and cleared adjunction Euler characteristic $2(2 g(\mathcal{B}_N) - 2) = (N - 2)!(N^2 - 5 N + 2)$. |
| §1 | `bring_tower_exact_values_n3_to_n9` | Certifies exact degrees, $2 g - 2$, and genera for $N = 3 \dots 9$ (`0, 0, 4, 49, 481, 4681, 47881`). |
| §1 | `bring_tower_superfactorial_growth` | Proves $N \cdot g(\mathcal{B}_N) < g(\mathcal{B}_{N+1})$ for all $N \ge 5$. |
| §1 | `generalized_bring_tower_n5_unique_minimal_hyperbolic` | Proves for all $N \ge 3$: `0 < g(B_N) ↔ 5 ≤ N`, `2 ≤ g(B_N) ↔ 5 ≤ N` (no $g = 1$ curve anywhere!), and **`1 ≤ g(B_N) ≤ 48 ↔ N = 5`** (unique sub-`49` hyperbolic curve!). |
| §1 | `bring_jerrard_trinomial_unique_double_root_smoothness` | Over `[CommRing R]`, proves $((N : R) - 1)\,a\,(r_1 - r_2) = 0$ for any two multiple roots of $T^N + a T + b$, certifying at most one double root (`≥ N − 1 > N − 3` distinct coordinates ⇒ Jacobian smoothness of $\mathcal{B}_N$ for all $N \ge 3$). |
| §2 | `hyperelliptic_branched_cover_riemann_hurwitz_and_hurwitz_bound` | Proves $2 g - 2 = 2(-2) + (2 g + 2)$ (1D-base branched cover) and universal Hurwitz bound $N! < 84(g(\mathcal{B}_N) - 1)$ for all $N \ge 5$. |
| §3 | `generic_qou_unified_vs_fixed_bring_base_dichotomy` & `GenericQOUCurveTowerPremise` | Quantifies Regime A ($2g \ge 98, \dim\mathcal{M}_g \ge 144$ for $N \ge 6$) vs. Regime B (fixed Bring $g = 4, 2g = 8, \dim\mathcal{M}_4 = 9$ + linear fiber channels), with `0` global instances. |

---

## 3. Dual-Engine `130/120`-dps Certified Tables (`Max FLINT vs. mpmath = 2.23 × 10⁻¹¹⁶`, `0` Quadratures)

### 3.1 Generalized Bring Power-Sum Complete-Intersection Tower $\mathcal{B}_N \subset \mathbb{P}^{N-1}$

| $N$ | Proj. Dim $d = N - 1$ | Degree $(N - 2)!$ | $2 g - 2$ | Genus $g(\mathcal{B}_N)$ | $H_1$ Rank $2g$ | Moduli $\dim\mathcal{M}_g$ | $\lvert S_N \rvert = N!$ | Hurwitz $84(g - 1)$ | $\lvert S_N \rvert / [84(g - 1)]$ | Area / $\lvert S_N \rvert$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `3` | `2` | `1` | `−2` | **`0`** | `0` | `—` | `6` | `—` | Spherical ($g = 0$) | `—` |
| `4` | `3` | `2` | `−2` | **`0`** | `0` | `—` | `24` | `—` | Spherical ($g = 0$) | `—` |
| **`5`** | **`4`** | **`6`** | **`6`** | **`4` (Bring)** | **`8`** | **`9`** | **`120`** | **`252`** | **`10/21` (`47.619%`, MAX)** | **`π / 10`** |
| `6` | `5` | `24` | `96` | **`49`** | `98` | `144` | `720` | `4,032` | `5/28` (`17.857%`) | `4π / 15` |
| `7` | `6` | `120` | `960` | **`481`** | `962` | `1,440` | `5,040` | `40,320` | `1/8` (`12.500%`) | `8π / 21` |
| `8` | `7` | `720` | `9,360` | **`4,681`** | `9,362` | `14,040` | `40,320` | `393,120` | `4/39` (`10.256%`) | `13π / 28` |
| `9` | `8` | `5,040` | `95,760` | **`47,881`** | `95,762` | `143,640` | `362,880` | `4,021,920` | `12/133` (`9.023%`) | `19π / 36` |
| $\to \infty$ | $N - 1$ | $(N-2)!$ | $\sim \frac{N^2}{2}(N-2)!$ | $\sim \frac{N^2}{4}(N-2)!$ | $\sim \frac{N^2}{2}(N-2)!$ | $\sim \frac{3 N^2}{4}(N-2)!$ | $N!$ | $\sim 21 N^2 (N-2)!$ | **`1/21` (`4.762%`)** | $\to \pi$ |

### 3.2 Contrast: 1-Base-Coordinate Hyperelliptic Branched-Cover Tower ($g = 0 \dots 5$)

| Genus $g$ | Branch Points $2g + 2$ | $H_1$ Rank $2g$ | Hurwitz Ceiling $84(g - 1)$ | Maximally Symmetric Surface at Genus $g$ | Appears in $S_N$ Power-Sum Tower $\mathcal{B}_N$? |
| :---: | :---: | :---: | :---: | :--- | :---: |
| `0` | `2` | `0` | `—` | Riemann sphere $\mathbb{P}^1$ | Yes ($N = 3, 4$) |
| `1` | `4` | `2` | `—` | Elliptic torus | **SKIPPED** |
| `2` | `6` | `4` | `84` | Bolza surface ($\lvert\mathrm{Aut}\rvert = 48$, hyperelliptic) | **SKIPPED** |
| `3` | `8` | `6` | `168` | Klein quartic ($\lvert\mathrm{Aut}\rvert = 168$, non-hyperelliptic, Hurwitz-saturated) | **SKIPPED** |
| **`4`** | `10` | **`8`** | **`252`** | **Bring's surface $\mathcal{B}_5$ ($\lvert S_5 \rvert = 120$, non-hyperelliptic)** | **YES — $N = 5$ (UNIQUE sub-`49`!)** |
| `5` | `12` | `10` | `336` | Maximal $g = 5$ surface ($\lvert\mathrm{Aut}\rvert = 192$) | **SKIPPED** (next is $g = 49$ at $N = 6$) |

---

## Literature

1. **E. S. Bring**, *Meletemata quaedam mathematica circa transformationem aequationum algebraicarum*, Lund (1786) (reduction of the general quintic to the trinomial $T^5 + a T + b = 0$).
2. **F. Klein**, *Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade*, Teubner, Leipzig (1884).
3. **A. Hurwitz**, *"Über algebraische Gebilde mit eindeutigen Transformationen in sich"*, *Math. Ann.* **41**, 403–442 (1893) (the $84(g - 1)$ automorphism bound).
4. **R. Hartshorne**, *Algebraic Geometry*, Graduate Texts in Mathematics **52**, Springer-Verlag, New York (1977) (Ch. II §8, Adjunction Formula & complete-intersection canonical bundle; Ch. IV §2, Riemann–Hurwitz Theorem).
5. **W. L. Edge**, *"Bring's Curve"*, *J. London Math. Soc.* (2) **18**, 539–545 (1978).
6. **G. Riera & R. E. Rodríguez**, *"The Period Matrix of Bring's Curve"*, *Pacific J. Math.* **154**, 179–200 (1992).
7. **M. Weber**, *"Kepler's Small Stellated Dodecahedron as a Riemann Surface"*, *Pacific J. Math.* **220**, 167–182 (2005).
