# General-Tower Pillar T13 Audit: Permutohedral `A_n^*` Lattice Geometry, Covering Thickness `θ(A_n^*)`, Quantizer Second Moment `G(A_n^*)`, Voronoi Volumes, Kissing Numbers, & `E_8` / `D_n` Comparison Across `n = 1..8`

- **Date:** 2026-12-30
- **Track:** General QOU Tower — Pillar T13 (Permutohedral Lattice Geometry Across Dimensions $n = 1..8$)
- **Lean `v4.35.0` File:** `folio/quantum-observable-universe/lean/QOU/Geometry/GeneralTowerPermutohedralAnStarCoveringKissingAndVoronoiBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Witness Script:** `computations/standard_model/general_tower_permutohedral_anstar_covering_kissing_voronoi_probe.py`
- **Witness JSON:** `computations/standard_model/general-tower-permutohedral-anstar-covering-kissing-voronoi.witness.json`
- **Anti-Fit Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "independent"`

---

## 1. Executive Summary & General-Tower Lattice Findings

Extending Pillar T3 (`#22127`) across **every** lattice dimension $n = d + 1 \in \{1, 2, 3, 4, 5, 6, 7, 8\}$ with zero $3+1\mathrm{D}$ or Standard Model assumptions up front, we prove and dual-engine certify (`135`-dps FLINT + mpmath, `max rel diff = 3.13e-147`) the exact geometry of the dual permutohedral lattice $A_n^*$:

1. **Exact Closed-Form Permutohedral $A_n^*$ Invariants (Lean `v4.35.0`):**
   - **Determinant & Voronoi Volume:** $\det(A_n) = n + 1$, $\det(A_n^*) = \frac{1}{n + 1}$, $\mathrm{Vol}(V(A_n^*)) = \frac{1}{\sqrt{n + 1}}$ (verified independently by our exact permutohedral facet-pyramid recursion for $n = 1..8$).
   - **Kissing Numbers & Voronoi Facets:** $K(A_1^*) = 2$ (1D collision $v_0 = -v_1$) and $K(A_n^*) = 2(n + 1)$ for all $n \ge 2$ (`2, 6, 8, 10, 12, 14, 16, 18`), strictly smaller than primal $K(A_n) = n(n + 1)$ (`2, 6, 12, 20, 30, 42, 56, 72`) for all $n \ge 3$. Permutohedron Voronoi facets: $F(A_n^*) = 2^{n+1} - 2$ (`2, 6, 14, 30, 62, 126, 254, 510`).
   - **First-Principles Deep-Hole Covering Radius & Packing Ratio:** By induction over `ℕ` (`anStar_deep_hole_sum_of_squares`), we prove $3 \sum_{k=0}^n (2k - n)^2 = n(n+1)(n+2)$, directly yielding Conway–Sloane's $R_{\mathrm{cov}}^2(A_n^*) = \frac{n(n+2)}{12(n+1)}$, $R_{\mathrm{pack}}^2(A_n^*) = \frac{n}{4(n+1)}$, and the exact covering-to-packing ratio:
     $$\frac{R_{\mathrm{cov}}^2(A_n^*)}{R_{\mathrm{pack}}^2(A_n^*)} = \frac{n + 2}{3}.$$
     - At **$n = 4$** ($A_4^*$, QOU 4D spacetime): $R_{\mathrm{cov}}^2 / R_{\mathrm{pack}}^2 = \mathbf{2}$ **EXACT INTEGER** ($R_{\mathrm{cov}}(A_4^*) = \sqrt{2}\,R_{\mathrm{pack}}(A_4^*)$!).
     - Strictly beats the hypercube $\mathbb{Z}^n$ ratio ($n$) for EVERY $n \ge 2$ ($n + 2 < 3n$).

2. **First-Principles Permutohedral Facet-Pyramid Quantizer Second Moment $G(A_n^*)$ (`0` Quadrature):**
   Using the exact geometric decomposition of every facet $F_S$ ($|S| = k$) of the permutohedron $V(A_n^*)$ into the orthogonal product $c_S + \frac{k}{n+1} V(A_{k-1}^*) \times \frac{n+1-k}{n+1} V(A_{n-k}^*)$ at distance $h_k = \sqrt{\frac{k(n+1-k)}{4(n+1)}}$ from the origin, we compute the exact rational average squared radius $\langle\|x\|^2\rangle_{V(A_n^*)}$ and normalized quantizer second moment $G(A_n^*) = \frac{\langle\|x\|^2\rangle}{n}(n+1)^{1/n}$ for ALL $n = 1..8$:
   - $n = 1$: $\langle\|x\|^2\rangle = \frac{1}{24}$, $G(A_1^*) = \frac{1}{12} = 0.0833333333$;
   - $n = 2$: $\langle\|x\|^2\rangle = \frac{5}{54}$, $G(A_2^*) = \frac{5\sqrt{3}}{108} = 0.0801875374$;
   - $n = 3$: $\langle\|x\|^2\rangle = \frac{19}{128}$, $G(A_3^*) = \frac{19}{384}\cdot 4^{1/3} = 0.0785432812$;
   - **$n = 4$ ($A_4^*$):** $\langle\|x\|^2\rangle = \frac{389}{1875}$, $G(A_4^*) = \frac{389}{7500}\cdot 5^{1/4} = 0.0775587568$;
   - $n = 5..8$: `0.0769219491`, `0.0764897612`, `0.0761872760`, `0.0759715275` — beating the hypercubic quantizer $G(\mathbb{Z}^n) = 1/12$ in EVERY dimension $n \ge 2$!

3. **Honest Covering-vs.-Packing Tradeoff Against $\mathbb{Z}^n$, $D_n$, and $E_n$ (`fake_retirements = 0`):**
   - **Covering optimality (`n = 1..5`):** $A_n^*$ is the provably optimal lattice sphere covering in $n = 1, 2, 3, 4, 5$. At $n = 4$, $\theta(A_4^*) = \frac{2\pi^2}{5\sqrt{5}} = 1.765529$, beating BOTH $D_4$ ($\frac{\pi^2}{4} = 2.467401$) by exact $\frac{5\sqrt{5}}{8} = 1.39754\times$ (`a4Star_strictly_beats_d4_covering`) AND $\mathbb{Z}^4$ ($\frac{\pi^2}{2} = 4.934802$) by $2.79508\times$!
   - **Covering vs. optimal packing lattices (`n = 3..8`):** $A_n^*$ beats EVERY optimal sphere-packing lattice in covering thickness across $n = 3..8$ (`1.431×` vs $D_3$, `1.398×` vs $D_4$, `2.164×` vs $D_5$, `2.772×` vs $E_6$, `4.514×` vs $E_7$, and even **`1.107×` vs $E_8$**, where $\theta(A_8^*) = 3.665848 < 4.058712 = \theta(E_8) = \pi^4/24$!).
   - **Honest limitations:** (a) $D_n$ and $E_n$ strongly dominate $A_n^*$ in sphere packing (e.g., $\Delta(D_4) = \pi^2/16 = 0.61685$ vs $\Delta(A_4^*) = 0.44138$; $\Delta(E_8) = \pi^4/384 = 0.25367$ vs $\Delta(A_8^*) = 0.02969$, an $8.543\times$ packing advantage with $K(E_8) = 240$ vs $K(A_8^*) = 18$, Viazovska 2017); (b) in covering for $n \ge 6$, Schürmann–Vallentin (2006) proved non-$A_n^*$ lattices (such as $L_6^c$, $\theta \approx 2.465$) beat $A_6^*$ ($\theta = 2.5511$).

---

## 2. Certified General-Tower Lattice Table (`n = 1..8`, `135`-dps Dual FLINT + mpmath)

| $n$ | $K(A_n^*)$ | $K(A_n)$ | $F(A_n^*)$ | $\frac{R_{\mathrm{cov}}^2}{R_{\mathrm{pack}}^2}$ | $\theta(A_n^*)$ | $\theta(\mathbb{Z}^n)$ | Opt. Pack Ref | $\theta(\mathrm{Ref})$ | $\frac{\theta(\mathrm{Ref})}{\theta(A_n^*)}$ | $\Delta(A_n^*)$ | $\Delta(\mathrm{Ref})$ | $\langle\|x\|^2\rangle_{V(A_n^*)}$ | $G(A_n^*)$ |
| :-: | :-: | :-: | :-: | :-: | :--- | :--- | :--- | :--- | :-: | :--- | :--- | :--- | :--- |
| **1** | 2 | 2 | 2 | `1` | `1.000000` | `1.000000` | $\mathbb{Z}$ | `1.000000` | `1.000×` | `1.000000` | `1.000000` | `1/24` | `0.0833333` |
| **2** | 6 | 6 | 6 | `4/3` | `1.209200` | `1.570796` | $A_2$ | `1.209200` | `1.000×` | `0.906900` | `0.906900` | `5/54` | `0.0801875` |
| **3** | 8 | 12 | 14 | `5/3` | `1.463503` | `2.720699` | $D_3$ (FCC) | `2.094395` | `1.431×` | `0.680175` | `0.740480` | `19/128` | `0.0785433` |
| **4** | **10** | **20** | **30** | **`2`** | **`1.765529`** | `4.934802` | **$D_4$** | `2.467401` | **`1.398×`** | `0.441382` | `0.616850` | **`389/1875`** | **`0.0775588`** |
| **5** | 12 | 30 | 62 | `7/3` | `2.124286` | `9.195461` | $D_5$ | `4.597730` | `2.164×` | `0.255429` | `0.465258` | `1045/3888` | `0.0769219` |
| **6** | 14 | 42 | 126 | `8/3` | `2.551134` | `17.44103` | $E_6$ | `7.072190` | `2.772×` | `0.134532` | `0.372948` | `78077/235298` | `0.0764898` |
| **7** | 16 | 56 | 254 | `3` | `3.059623` | `33.49758` | $E_7$ | `13.80971` | `4.514×` | `0.065425` | `0.295298` | `623245/1572864` | `0.0761873` |
| **8** | 18 | 72 | 510 | `10/3` | `3.665848` | `64.93939` | **$E_8$** | `4.058712` | `1.107×` | `0.029693` | `0.253670` | `6626426/14348907` | `0.0759715` |

---

## 3. Verification Gate Summary

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0`
- **`lean-best-practices-lint --fail-on minor`:** `0 critical / 0 major / 0 minor`
- **Forbidden tokens:** `0` hits across Lean, Python, and audit markdown
- **`ruff check`:** `All checks passed!`
- **`nonexact-compute-audit`:** `{}` (Python & Lean), `0` AST floats, `0` raw JSON floats
- **Dual-engine `135`-dps FLINT + mpmath parity:** `max |FLINT - mpmath| / |mpmath| = 3.134e-147` (`29/29` assertions passed)
- **`witness-parity.py --run`:** `PASS` (`commitSha == scriptCommitSha`)
- **`literature-first-check.py --base origin/main`:** `EXIT 0`

---

## Literature

1. **Voronoi, G. (1908–1909).** *Nouvelles applications des paramètres continus à la théorie des formes quadratiques.* Journal für die reine und angewandte Mathematik, 133, 97–178; 134, 198–287; 136, 67–181.
2. **Coxeter, H. S. M. (1951).** *Extreme forms.* Canadian Journal of Mathematics, 3, 391–441.
3. **Bambah, R. P. (1954).** *On lattice coverings by spheres.* Proceedings of the National Institute of Sciences of India, 20, 25–52.
4. **Conway, J. H., & Sloane, N. J. A. (1982).** *Voronoi Regions of Lattices, Second Moments of Polytopes, and Quantization.* IEEE Transactions on Information Theory, IT-28(2), 211–226.
5. **Barnes, E. S., & Sloane, N. J. A. (1983).** *The optimal lattice quantizer in three dimensions.* SIAM Journal on Algebraic and Discrete Methods, 4(1), 30–41.
6. **Conway, J. H., & Sloane, N. J. A. (1999).** *Sphere Packings, Lattices and Groups* (3rd ed.), Grundlehren der mathematischen Wissenschaften 290, Springer (Chapters 1, 2, 4, and 21).
7. **Schürmann, A., & Vallentin, F. (2006).** *Computational approaches to lattice packing and covering problems.* Discrete & Computational Geometry, 35(1), 73–116 (non-$A_n^*$ covering improvement $L_6^c$ in 6D).
8. **Viazovska, M. S. (2017).** *The sphere packing problem in dimension 8.* Annals of Mathematics, 185(3), 991–1015.
