# General-Tower Pillar T11: Riemann–Weyl–Ricci Curvature Decomposition & Lovelock Gravity Exhaustion (`d = 1..9`, `D = 2..10`)

**Date:** 2026-12-30  
**Scope:** General QOU Tower Pillar T11 — Exhaustive differential-geometric curvature decomposition, graviton polarization counting, Einstein-tensor trace invertibility, and Lovelock second-order gravity exhaustion across ALL spatial dimensions `d ≥ 1` (`D = d + 1 ≥ 2`), introducing ZERO `3+1D` or General Relativity assumptions up front.  
**Lean File:** `folio/quantum-observable-universe/lean/QOU/Geometry/GeneralTowerRiemannWeylLovelockGravityExhaustionBridge.lean`  
**Probe & Witness:** `computations/standard_model/general_tower_riemann_weyl_lovelock_gravity_probe.py` / `computations/standard_model/general-tower-riemann-weyl-lovelock-gravity.witness.json`  
**Honesty Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "independent"`, zero raw JSON floats, zero numerical quadrature calls.

---

## 1. Executive Summary

Evaluating Riemannian curvature symmetries and Lovelock's classification of second-order diffeomorphism-invariant gravitational actions across ALL spatial dimensions `d ≥ 1` (`D = d + 1 ≥ 2`) isolates **`d = 3` (`D = 4`) GLOBALLY** (not merely inside `d ≤ 9`, but for every `d ≥ 1`!) by the intersection of two opposing dimensional thresholds:

1. **Exact Riemann–Weyl–Ricci Curvature Decomposition (`∀ D ≥ 3`):**
   Over any `[CommRing R]` and identically in `ℕ` for every `D ≥ 3`:
   $$12\,N_{\mathrm{Riem}}(D) = D^2(D^2 - 1), \quad 2\,N_{\mathrm{Ric}}(D) = D(D + 1), \quad 12\,N_{\mathrm{Weyl}}(D) = D(D + 1)(D + 2)(D - 3),$$
   satisfying the exact additive partition $N_{\mathrm{Riem}}(D) = N_{\mathrm{Ric}}(D) + N_{\mathrm{Weyl}}(D)$ and the exact Weyl–graviton helicity identity $6\,N_{\mathrm{Weyl}}(d + 1) = (d + 2)(d + 3)\,n_{\mathrm{grav}}(d)$ where $n_{\mathrm{grav}}(d) = \frac{(d + 1)(d - 2)}{2}$.
2. **Lower Threshold — Weyl & Graviton Propagation (`d ≥ 3`):**
   - **`d = 1` (`D = 2`):** The Einstein tensor trace obeys $2\,\operatorname{tr}(G) = (2 - D) R = 0$ identically (`G_{μν} ≡ 0`, pure topological Gauss–Bonnet Euler characteristic `∫ R √g = 4π χ(M_2)`), with `N_Weyl = 0` and `n_grav = 0`.
   - **`d = 2` (`D = 3`):** Einstein–Hilbert exists (`tr(G) = -R/2`), but **`N_Weyl(3) = 0`** and **`n_grav(2) = 0`** — vacuum spacetimes are locally flat outside point sources (Deser–Jackiw–'t Hooft 1984) with ZERO free gravitational waves!
   - **Proved globally (`∀ d ≥ 1`):** `0 < N_Weyl(d + 1) ↔ 0 < n_grav(d) ↔ 3 ≤ d`.
3. **Upper Threshold — Lovelock Second-Order Action Uniqueness (`d ≤ 3`):**
   - The number of dynamical second-order Euler–Lovelock curvature invariants $E_{2k}$ ($1 \le k < D/2$) beyond $\Lambda$ is $N_{\mathrm{Lov,dyn}}(D) = \lfloor (D - 1)/2 \rfloor = 1 + N_{\mathrm{Lov,extra}}(D)$ for $D \ge 3$, where **$N_{\mathrm{Lov,extra}}(D) = \lfloor (D - 3)/2 \rfloor$** counts the **unwanted higher-than-Einstein Lovelock couplings** (Gauss–Bonnet $E_4$ at $D \ge 5$, cubic $E_6$ at $D \ge 7$, quartic $E_8$ at $D \ge 9$, ...).
   - At $D = 4$, Gauss–Bonnet $E_4$ saturates $2 \times 2 = D$ and is strictly topological (Lanczos 1938; Chern–Gauss–Bonnet Euler density $\chi(M_4)$), contributing zero to classical field equations.
   - **Proved globally (`∀ d ≥ 1`):** `N_Lov_extra(d + 1) = 0 ↔ d ≤ 3`.
4. **Crown-Jewel Lovelock–Weyl Global Uniqueness Theorem (`∀ d ≥ 1`):**
   $$(0 < N_{\mathrm{Weyl}}(d + 1) \;\land\; N_{\mathrm{Lov,extra}}(d + 1) = 0) \iff (0 < n_{\mathrm{grav}}(d) \;\land\; N_{\mathrm{Lov,extra}}(d + 1) = 0) \iff d = 3.$$
   Spatial dimension **`d = 3` (`D = 4`)** is the **UNIQUE** dimension in differential geometry where gravity simultaneously propagates free Weyl gravitational waves (`N_Weyl = 10`, `n_grav = 2`) AND is uniquely fixed to Einstein–Hilbert + $\Lambda$ with **ZERO** unwanted higher-curvature Lovelock couplings!

---

## 2. Complete General-Tower `d = 1..9` (`D = 2..10`) Curvature & Lovelock Atlas

| Spatial `d` | Spacetime `D` | `N_Riem` | `N_Ric` | `N_Weyl` | `n_grav` Helicities | `tr(G)/R` | Dyn. Lovelock `N_Lov_dyn` | Unwanted Extra `N_Lov_extra` | Unwanted Terms | Regime |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| `1` | `2` | `1` | `3`\* | `0` | `0` | `0` | `0` | `0` | — | Topological (`G_{μν} ≡ 0`) |
| `2` | `3` | `6` | `6` | `0` | `0` | `-1/2` | `1` (`R`) | `0` | — | Non-propagating (locally flat vacuum) |
| **`3`** | **`4`** | **`20`** | **`10`** | **`10`** | **`2`** | **`-1`** | **`1` (`R`)** | **`0`** | **None (`E_4` topological)** | **UNIQUE propagating + Einstein–Hilbert** |
| `4` | `5` | `50` | `15` | `35` | `5` | `-3/2` | `2` | `1` | `E_4` (Gauss–Bonnet) | Unwanted GB coupling |
| `5` | `6` | `105` | `21` | `84` | `9` | `-2` | `2` | `1` | `E_4` (Gauss–Bonnet) | Unwanted GB coupling |
| `6` | `7` | `196` | `28` | `168` | `14` | `-5/2` | `3` | `2` | `E_4, E_6` | `2` unwanted Lovelock couplings |
| `7` | `8` | `336` | `36` | `300` | `20` | `-3` | `3` | `2` | `E_4, E_6` | `2` unwanted Lovelock couplings |
| `8` | `9` | `540` | `45` | `495` | `27` | `-7/2` | `4` | `3` | `E_4, E_6, E_8` | `3` unwanted Lovelock couplings |
| `9` | `10` | `825` | `55` | `770` | `35` | `-4` | `4` | `3` | `E_4, E_6, E_8` | `3` unwanted Lovelock couplings |

*\*At `D = 2`, a symmetric 2-tensor has `D(D+1)/2 = 3` algebraic entries, but `R_{μν} = (R/2) g_{μν}` reduces all curvature to the single scalar `N_Riem(2) = 1`.*

---

## 3. Formal Verification Summary

- **Lean `v4.35.0` File:** `GeneralTowerRiemannWeylLovelockGravityExhaustionBridge.lean` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`, zero forbidden tokens, zero global typeclasses).
- **Dual-Engine Probe:** `flint.arb` (`135` dps) + `mpmath` (`130` dps) + exact SymPy across `56` certified quantities (`112` witness assertions) with `95`-dps parity tolerance and `0` raw JSON floats.

---

## Literature

1. B. Riemann, *Über die Hypothesen, welche der Geometrie zu Grunde liegen*, Habilitationsvortrag, Göttingen (1854); Abh. Königl. Ges. Wiss. Göttingen **13**, 133–152 (1868).
2. H. Weyl, *Reine Infinitesimalgeometrie*, Math. Z. **2**, 384–411 (1918).
3. C. Lanczos, *A Remarkable Property of the Riemann–Christoffel Tensor in Four Dimensions*, Ann. of Math. **39**, 842–850 (1938).
4. D. Lovelock, *The Einstein Tensor and Its Generalizations*, J. Math. Phys. **12**, 498–501 (1971); *The Four-Dimensionality of Space and the Einstein Tensor*, J. Math. Phys. **13**, 874–876 (1972).
5. S. Deser, R. Jackiw, and G. 't Hooft, *Three-Dimensional Einstein Gravity: Dynamics of Flat Space*, Ann. Phys. **152**, 220–235 (1984).
6. T. Padmanabhan and D. Kothawala, *Lanczos–Lovelock models of gravity*, Phys. Rep. **531**, 115–171 (2013), `arXiv:1302.2151`.
