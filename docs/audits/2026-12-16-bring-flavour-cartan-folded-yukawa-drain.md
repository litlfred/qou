# Audit: Wave-4 Eightfold Way Bring Flavour Cartan Lattice & Folded-Yukawa Shell Algebra Drain (`qou-wyy9`, `qou-5rnm`)

- **Date:** `2026-12-16`
- **Branch:** `claude/eightfold-bring-cartan-folded-yukawa-2026-12-16`
- **Tracking Issue:** `#15190`
- **Beans Addressed:**
  - `qou-wyy9` (*`G1-opt3` flavour Cartan: flavour $SU(3)/SU(4)$ eightfold-way weight lattice from Bring/icosahedral substrate geometry — $S, C$ as weights in the framework's own geometry*)
  - `qou-5rnm` (*Settle `conj:folded-yukawa-shell-term`: Shell term of the folded-Yukawa well at the strand-pair bond range*)
- **Deliverables (net-new files only, `0` edits to existing files):**
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringFlavourCartanAndFoldedYukawaShell.lean` — Stage `T2` (`stage = 2`, `t4_hits = 0`, `t3_hits = 0`), `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` measured empirical values.
  2. `computations/eightfold_way/bring_flavour_cartan_folded_yukawa_probe.py` — `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` numerical quadratures or root-finders.
  3. `computations/eightfold_way/bring-flavour-cartan-folded-yukawa.witness.json` — generated under `QOU_WITNESS_STRICT_FLOAT64=1` in a 2-commit producer-first sequence (`0` `SELF-stale`).

---

## 1. Part I (`qou-wyy9`) — Four-Flavour `(u, d, s, c)` Cartan Lattice on Bring's Trace-Zero Hyperplane $\mathfrak{h}_{A_4}$

### 1.1 Stage-`T2` `[CommRing R]` Formalization

Bring's curve $\Sigma x_i = \Sigma x_i^2 = \Sigma x_i^3 = 0 \subset \mathbb{P}^4$ lives natively inside the 4-dimensional trace-zero $W(A_4) = S_5$ Cartan hyperplane
$$\mathfrak{h}_{A_4}(R) := \left\{ x : \mathrm{Fin}\,5 \to R \;\middle|\; \sum_{i=0}^{4} x_i = 0 \right\}, \qquad \langle x, y \rangle_5 := \sum_{i=0}^{4} x_i y_i.$$

Embedding the four quark flavours $(u, d, s, c)$ as the apex-referenced trace-zero vectors $v_a := e_a - e_4 \in \mathfrak{h}_{A_4}(R)$ ($a \in \{0, 1, 2, 3\}$; antiquarks $-v_a$) and defining five trace-zero dual Cartan coweights inside $\mathfrak{h}_{A_4}(R)$:

| Coweight in $\mathfrak{h}_{A_4}(R)$ | Coordinates in $R^5$ (`sum = 0`) | Extracted Flavour Charge |
|---|---|---|
| `coweightTwoI3` | $(1, -1, 0, 0, 0)$ | $2 I_3$ |
| `coweight5S` | $(1, 1, -4, 1, 1)$ | $5 S$ |
| `coweight5C` | $(-1, -1, -1, 4, -1)$ | $5 C$ |
| `coweight15B` | $(1, 1, 1, 1, -4)$ | $15 B = 5 \cdot (3 B)$ |
| `coweight15Qem` | $(8, -7, -7, 8, -2)$ | $15 Q_{\mathrm{em}} = 5 \cdot (3 Q_{\mathrm{em}})$ |

`BringFlavourCartanAndFoldedYukawaShell.lean` proves over arbitrary `[CommRing R]` (and `[IsStrictOrderedRing R]` for self-duality):

1. **`bringFlavour_and_coweights_in_cartanA4`:** Every quark vector $v_a$ and every dual coweight lies natively inside $\mathfrak{h}_{A_4}(R)$ ($\sum_{i=0}^4 x_i = 0$).
2. **`bring_flavour_quantum_numbers_and_gellMannNishijima`:**
   - Exact $(2 I_3, 5 S, 5 C, 15 B, 15 Q_{\mathrm{em}})$ extraction via $\langle \cdot, v_a \rangle_5$:
     * $u$: $(+1, 0, 0, +5, +10) \leftrightarrow (I_3 = +\tfrac{1}{2}, S = 0, C = 0, B = \tfrac{1}{3}, Q_{\mathrm{em}} = +\tfrac{2}{3})$;
     * $d$: $(-1, 0, 0, +5, -5) \leftrightarrow (I_3 = -\tfrac{1}{2}, S = 0, C = 0, B = \tfrac{1}{3}, Q_{\mathrm{em}} = -\tfrac{1}{3})$;
     * $s$: $(0, -5, 0, +5, -5) \leftrightarrow (I_3 = 0, S = -1, C = 0, B = \tfrac{1}{3}, Q_{\mathrm{em}} = -\tfrac{1}{3})$;
     * $c$: $(0, 0, +5, +5, +10) \leftrightarrow (I_3 = 0, S = 0, C = +1, B = \tfrac{1}{3}, Q_{\mathrm{em}} = +\tfrac{2}{3})$.
   - **Intrinsic 4-Flavour Gell-Mann–Nishijima Coweight Law:** Across all five ambient coordinates $k \in \mathrm{Fin}\,5$,
     $$2 \cdot \mathrm{coweight15Qem}_k = 15 \cdot \mathrm{coweightTwoI3}_k + \mathrm{coweight15B}_k + 3 \cdot \mathrm{coweight5S}_k + 3 \cdot \mathrm{coweight5C}_k,$$
     encoding $Q_{\mathrm{em}} = I_3 + \tfrac{1}{2}(B + S + C)$ identically on all of $R^5$.
   - **Division-Free `10×` Cartan Completeness:** Every $x \in \mathfrak{h}_{A_4}(R)$ is uniquely reconstructed from $(q_I, q_S, q_C, q_B) = (\langle \mathrm{coweightTwoI3}, x\rangle_5, \langle \mathrm{coweight5S}, x\rangle_5, \langle \mathrm{coweight5C}, x\rangle_5, \langle \mathrm{coweight15B}, x\rangle_5)$ via
     $$10 x_0 = 5 q_I + q_B + q_S - q_C, \quad 10 x_1 = -5 q_I + q_B + q_S - q_C, \quad 5 x_2 = -q_S, \quad 5 x_3 = q_C, \quad 5 x_4 = -q_B.$$
3. **`bring_a3_a2_root_nesting_and_self_duality`:**
   - The $12$ roots $\alpha_{a,b} = v_a - v_b$ ($a \neq b \in \{u, d, s, c\}$) form the $A_3$ ($SU(4)_f$) root system inside the meson hyperplane $\{15 B = 0\} \subset \mathfrak{h}_{A_4}(R)$ with uniform root norm $\langle \alpha, \alpha \rangle_5 = 2$, and the $6$ charm-free roots ($a \neq b \in \{u, d, s\}$) form the nested $A_2$ ($SU(3)_f$) sub-root system inside $\{15 B = 0,\; 5 C = 0\} \subset \mathfrak{h}_{A_4}(R)$.
   - Over `[IsStrictOrderedRing R]`, $\langle x, x \rangle_5 > 0$ for every non-zero $x : \mathrm{Fin}\,5 \to R$ (Gram determinant $\det([\langle v_a, v_b \rangle_5]_{a,b \in \mathrm{Fin}\,4}) = 5 > 0$). This pins the Scope-(b) structural boundary complementing `QOU.EightfoldWay.FiniteFlavourCandidates`: Bring's real $S_5 / A_5$ hyperplane is orthogonal and self-dual ($\mathfrak{h}_{A_4} \cong \mathfrak{h}_{A_4}^\vee$), so it canonically hosts the **real Cartan weight/coweight lattice $X^*(T)$** (`G1-opt3`), whereas a complex chiral fundamental $W$ ($\mathrm{Hom}(\mathbf{1}, W \otimes W) = 0$) lives on the complexified fiber rather than a real $S_5 / A_5$ irrep.

---

## 2. Part II (`qou-5rnm`) — Stage-`T2` Folded-Yukawa Well, Strutinsky Moments, and Varying-Patch $q(x)$ Profile

### 2.1 Stage-`T2` Algebraic & Analytic Kernel Identities

For a uniform sphere of radius $R$ folded with a normalized Yukawa kernel of range $a$ ($\mu = 1/a$, dimensionless radius $x = R/a = \mu R$, radial coordinate $u = \mu r$), clearing $2 u$ yields
$$2 u f_{\mathrm{in}}(u) = 2 u - (1 + x) e^{-x} (e^u - e^{-u}) \quad (u \le x), \qquad 2 u f_{\mathrm{out}}(u) = \big((x - 1) e^x + (x + 1) e^{-x}\big) e^{-u} \quad (u \ge x).$$

`BringFlavourCartanAndFoldedYukawaShell.lean` proves:
1. **`foldedYukawa_C1_boundary_and_greens_jump`:** Over any `[CommRing R]` with `eR_plus * eR_minus = 1`, value and first derivative match identically across $u = x$ ($C^1$ smoothness across $r = R$), while $(\partial_u^2 - 1)(2 u f)$ jumps by $+2 x$ across $u = x$ (the exact radial Helmholtz–Yukawa Green's source jump $-2 u \cdot \mathbf{1}_{u \le x}$).
2. **`foldedYukawa_volume_integral_exact`:** Over any `[CommRing R]`,
   $$3 \int_0^x 2 u^2 f_{\mathrm{in}}(u)\,du + 3 \int_x^\infty 2 u^2 f_{\mathrm{out}}(u)\,du = 2 x^3$$
   identically (every exponential surface term cancels between $[0, R]$ and $[R, \infty)$), while the leaked exterior fraction equals $\frac{3}{2 x} F_{\mathrm{KN}}(x)$ with Krappe–Nix finite-range surface-reduction factor $F_{\mathrm{KN}}(x) = 1 - \frac{1}{x^2} + \left(1 + \frac{1}{x}\right)^2 e^{-2 x}$.
3. **`foldedYukawa_central_saturation_and_pair_range_variance`:** Over `[IsStrictOrderedRing R]`:
   - Strict central normalization bounds $0 < f(0; x) = 1 - (1 + x) e^{-x} < 1$ whenever $x > 0$ and $1 + x < e^x$;
   - Exact $4 : 1$ surface-diffuseness variance compression at the $p = 2$ strand-pair bond range ($2 a_2 = \bar{\lambda}_\pi$, proved in `StrandPairBondRange.pair_range`): $20\langle r^2 \rangle_{p=2} - 12 R^2 = 30 \bar{\lambda}_\pi^2$ versus $120 \bar{\lambda}_\pi^2$ at $p = 1$;
   - Strict local-patch monotonicity of the corpus spin–orbit coupling $C_{\mathrm{ls}}(q(x)) = -(q(x) - 1) < 0$ across locally varying substrate patches $1 < q_1 < q_2$, linked algebraically to bulk Madelung quantum pressure $P_{\mathrm{press}}(q(x)) = (q(x) + q(x)^{-1}) - 2$ via $|C_{\mathrm{ls}}(q(x))|^2 = q(x)\,P_{\mathrm{press}}(q(x))$.
4. **`strutinsky_laguerre2_moment_exactness_and_sharpness`:** The `256×`-cleared Gaussian-weighted even moments of the order-2 Generalized-Laguerre Strutinsky polynomial $P(u^2) = \frac{15}{8} - \frac{5}{2} u^2 + \frac{1}{2} u^4$ evaluate to $[256, 0, 0, 480]$ for $2k = [0, 2, 4, 6]$ ($[1, 0, 0, \tfrac{15}{8}]$ unscaled), proving exact preservation of smooth level-density polynomials up to degree $5$ and sharpness at degree $6$.
5. **`radial_vs_layered_shell_double_counting`:** Adding $\delta B_{\mathrm{shell}}$ to smooth radial placement counts shell energy once, whereas adding it to shell-folded placement counts $2\,\delta B_{\mathrm{shell}}$.

### 2.2 Scale-Free 85-dps Benchmarks (`WORK_DPS = 95`, `OUT_DPS = 85`, `fitted_parameters = 0`, `selected = "none"`)

In production (`computations/nuclear_shell_term.py`), $R(A) = \bar{\lambda}_\pi A^{1/3}$ (`CAL-3`) and $a_2 = \bar{\lambda}_\pi / 2$ ($p = 2$ strand-pair range), so $x_2(A) = R(A)/a_2 = 2 A^{1/3}$ is exact and free of empirical nuclear radii:

| Nucleus ($A$) | $x_2(A) = 2 A^{1/3}$ (first 24 digits of 85 dps) | Central Saturation $f(0; x_2)$ ($p = 2$) | Single-Strand $f(0; x_1)$ ($p = 1$) | Retained Interior Fraction $\bar{f}_{\mathrm{in}}(x_2)$ | Krappe–Nix Factor $F_{\mathrm{KN}}(x_2)$ |
|---:|---|---|---|---|---|
| $16$ ($^{16}\mathrm{O}$) | `5.03968419957949265906884` | `0.960888255014560020784693` | `0.716750167153181724422014` | `0.714063126248980495874368` | `0.960687696480112782919048` |
| $40$ ($^{40}\mathrm{Ca}$) | `6.83990378670678795741244` | `0.991609685084001823265312` | `0.855405655473357294796596` | `0.785385839646295718736249` | `0.978626805389466477712344` |
| $90$ ($^{90}\mathrm{Zr}$) | `8.96280949311432941749496` | `0.998723904665984725359053` | `0.937964181178933650517310` | `0.834725092420250741413595` | `0.987551673752913395552047` |
| $132$ ($^{132}\mathrm{Sn}$) | `10.1832867393189776910090` | `0.999577307811663222077248` | `0.962549135197845652769902` | `0.854120271315542013091173` | `0.990356737765260875008061` |
| $208$ ($^{208}\mathrm{Pb}$) | `11.8499842736294820346922` | `0.999908268221126004700379` | `0.981497607301743090542879` | `0.874318995829013735991050` | `0.992878615280099043755203` |

- Maximum 95-dps $C^1$, Green's-jump, and volume-conservation residual across all five doubly-magic benchmarks: `1.498136433501503464689871812434776502372807468414138661227889745235322648535679887836e-95`.
- Dimensionless Fermi-gas kinetic scale $(E_F \bar{\lambda}_\pi^2 m / \hbar^2) = \tfrac{1}{2}(9\pi/8)^{2/3}$: `1.160125397355050974113354452708395109232755861305763002013924682459799360947818028539`.
- **Varying Local Patch Deformation $q(x) > 1$:** Substrate deformation $q(x) > 1$ varies locally across cosmic patches, gravitational cusps ($q(x) > q_0$), and horizon boundaries ($q(x) \to 1^+$); $q_0 = 1.109978582751380807591669095610768879874499121873578736072814240181798963574483021137$ is solely our local solar/galactic ambient patch benchmark. Across $q(x) \in \{38/37, 41/37, q_0, 8/7, 9/7\}$, $C_{\mathrm{ls}}(q(x)) = -(q(x) - 1)$ decreases strictly (`-0.027027... > -0.108108... > -0.10997858... > -0.142857... > -0.285714...`) and matches $-\sqrt{q(x)\,P_{\mathrm{press}}(q(x))}$ to `1.805371444278178979909474430219252152273480875022506941362515571894910301067411114833e-95`.

---

## 3. Literature Checked

1. **E. Brieskorn (1970)**, *Singular elements of semi-simple algebraic groups*, Actes du Congrès International des Mathématiciens (Nice, 1970), Vol. 2, pp. 279–284 — icosahedral / $A_4$ Cartan slice geometry and root-hyperplane coordinates underlying Bring's trace-zero surface $\Sigma x_i = \Sigma x_i^2 = \Sigma x_i^3 = 0$.
2. **S. L. Glashow, J. Iliopoulos, and L. Maiani (1970)**, *Weak interactions with lepton–hadron symmetry*, Phys. Rev. D **2**, 1285–1292 — 4-flavour $(u, d, s, c)$ weight lattice and generalized Gell-Mann–Nishijima charge formula $Q_{\mathrm{em}} = I_3 + \tfrac{1}{2}(B + S + C)$.
3. **H. J. Krappe and J. R. Nix (1974)**, *Modified definition of the surface energy in the liquid drop formula*, Proc. Third IAEA Symposium on the Physics and Chemistry of Fission (Rochester, 1973), Vol. I, pp. 159–175; and **H. J. Krappe, J. R. Nix, and A. J. Sierk (1979)**, *Unified nuclear potential for heavy-ion elastic scattering, fusion, fission, and ground-state masses and deformations*, Phys. Rev. C **20**, 992–1013 — folded-Yukawa sphere profile, exact $4\pi R^3/3$ volume conservation, and finite-range surface-energy reduction factor $F_{\mathrm{KN}}(x) = 1 - x^{-2} + (1 + x^{-1})^2 e^{-2x}$.
4. **V. M. Strutinsky (1967)**, *Shell effects in nuclear masses and deformation energies*, Nucl. Phys. A **95**, 420–442 — Gaussian-Laguerre curvature-corrected level-density smoothing kernel ($P_4(u) = \tfrac{15}{8} - \tfrac{5}{2} u^2 + \tfrac{1}{2} u^4$) preserving smooth polynomials up to degree $2M + 1 = 5$.
5. **A. T. Kruppa (1998)**, * Strutinsky shell correction and the continuum*, Phys. Lett. B **431**, 237–242 — finite-box free-gas subtraction eliminating positive-energy continuum sensitivity in shallow finite-depth wells.

---

## 4. Honest Premise & Scope-(a)/(b) Classification

- **`qou-wyy9` (`G1-opt3` Bring Flavour Cartan):**
  - **Proved at Stage `T2`:** Native realization of $(u, d, s, c)$ weights, $(2 I_3, 5 S, 5 C, 15 B, 15 Q_{\mathrm{em}})$ trace-zero coweights, the 4-flavour Gell-Mann–Nishijima operator identity, invertible `10×` Cartan reconstruction, and nested $R(A_2) \subset R(A_3)$ root systems inside Bring's $\mathfrak{h}_{A_4}(R)$, together with positive-definite self-duality $\langle x, x \rangle_5 > 0$ isolating why $\mathfrak{h}_{A_4}$ hosts the real Cartan lattice $X^*(T)$ while complex chirality lives on the complexified fiber $W$.
  - **Remaining explicit hypothesis:** Selecting which apex coordinate of $\mathrm{Fin}\,5$ serves as the baryon-number reference coordinate $e_4$ (all $5$ choices are conjugate under $W(A_4) = S_5$, with residual stabilizer $S_4 = W(A_3)$ permuting $(u, d, s, c)$).
- **`qou-5rnm` (`conj:folded-yukawa-shell-term`):**
  - **Proved at Stage `T2`:** Exact $C^1$ boundary matching, radial Yukawa Green's jump $+2\mu R$, exact range-independent $4\pi R^3/3$ volume conservation, Krappe–Nix surface-energy decomposition, central saturation bounds $0 < 1 - (1 + x) e^{-x} < 1$ ($0.9609$ at $^{16}\mathrm{O}$ for $p = 2$ vs under-saturated $0.7168$ for $p = 1$), $4 : 1$ strand-pair surface-variance compression, sharp degree-$\le 5$ Strutinsky order-2 Laguerre moment exactness, varying-patch $q(x)$ spin–orbit monotonicity, and single-entry radial vs $2\,\delta B$ layered shell accounting.
  - **Remaining conditional continuum model premises (why `conj:folded-yukawa-shell-term` remains honestly `Conditional` in `observations/folded-yukawa-shell-term.md`):** (i) mean-field reduction from the multi-nucleon Hecke tower to a single-particle continuum radial Schrödinger operator, (ii) Fermi-gas + pre-shell binding depth closure $V_0 = E_F + B_{\mathrm{pre}}/A$, and (iii) Kruppa free-box continuum subtraction with smoothing width $\gamma = 1.2\,\hbar\omega(A)$.
