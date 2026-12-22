# FSC Derivation Lanes Pair 1 (`CR-1`: Trap-Fixed `CR-D + CR-A`) — Relative Motivic 3-Chain Boundary, $O(\hbar_q)$ $\pi^2$-Cancellation Filter, Sesquilinear Dipole Coset, Exterior Trace Factor $4$, & $q$-Difference Ward Identity

**Date:** 2026-12-17  
**Tracking Issue:** `#15390`  
**Calibration & Fitting Discipline:** Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`), operating strictly under the three-constant calibration triple `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$` across locally varying spacetime patches $q(x) > 1$ (with $q_0$ denoting solely our local ambient solar/galactic patch benchmark, `q0Anchor = "proton"`).

---

## 1. Executive Summary & Ring-First Formalization Scope

This audit documents the pure ring-first Lean 4 formalization (`[CommRing R]`, `[AddCommGroup G]`, $\mathbb{Z}$, and $\mathbb{Q}$; `0` unproved goals, `0` custom axioms, `0` $\mathbb{R}/\mathbb{C}$ or analytic imports, `0` `[Field]` binders, `0` coordinate-matrix or module-category imports, `0` classical choice tactics) in:

- `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace.lean`

together with the 95/85-dps `mpmath` + `SymPy` witness producer and committed witness:

- `computations/standard_model/alpha_em_cr1_motivic_dipole_ward_probe.py`
- `computations/standard_model/alpha-em-cr1-motivic-dipole-ward.witness.json`

### 1.1 Part 1 (`CR-D`, Gap 4): Relative Motivic 3-Chain $\xi_3(q)$, Borel–Goncharov Non-Vanishing, $O(\hbar_q)$ $\pi^2$-Cancellation, & $S_5$ Character Orthogonality

1. **Relative 3-Chain Boundary & Suslin–Goncharov Non-Vanishing (`relative3ChainBoundary_sign_cancellation`, `suslin_delta2_and_goncharov_xi3_pairing`, `relative_3chain_suslin_goncharov_nonvanishing`):**
   - In Goncharov's weight-3 polylogarithm cochain complex $\mathbb{Z}[F \setminus \{0, 1\}] \xrightarrow{\delta_3} B_2(F) \otimes_{\mathbb{Z}} F^\times \xrightarrow{\delta_2 \otimes \mathrm{id}} \Lambda^2 F^\times \otimes_{\mathbb{Z}} F^\times$, the basepoint generator $[1]_3$ carries trivial multiplicative factor $1 \in F^\times$ ($g_1 = 0$ in additive valuation coordinates) while the KMS-subtracted Haar modular argument $q^{-2}$ carries $g_{q^{-2}} = -2 g_q$.
   - On the relative 3-chain $\xi_3(q) := [1]_3 - [q^{-2}]_3$ representing $\Delta_{B_3}(q) = \zeta(3) - \mathrm{Li}_3(q^{-2})$, the double minus sign $(-1)(-2) = +2$ cancels identically:
     $$\delta_3\bigl([1]_3 - [q^{-2}]_3\bigr) = -[q^{-2}]_2 \otimes q^{-2} = +2\,[q^{-2}]_2 \otimes q,$$
     matching the logarithmic derivative $q \partial_q \Delta_{B_3}(q) = +2\,\mathrm{Li}_2(q^{-2})$ (verified at $q_0$ to `< 10^{-82}`).
   - Under Suslin's symbol $\delta_2([z]_2) = \beta(g_z, g_{1-z})$ (`PreArchimedeanBloch.lean`) for **every** antisymmetric biadditive pairing $\beta : G \to G \to \mathbb{Z}$ and additive valuation $\nu : G \to+ \mathbb{Z}$,
     $$\delta_2([q^{-2}]_2) = \beta(-2 g_q, g_{1-q^{-2}}) = -2\,\beta(g_q, g_{1-q^{-2}}) = +2\,\beta(g_{1-q^{-2}}, g_q),$$
     $$(\delta_2 \otimes \nu)\bigl(\delta_3(\xi_3(q))\bigr) = -4\,\beta(g_q, g_{1-q^{-2}})\,\nu(g_q) = +4\,\beta(g_{1-q^{-2}}, g_q)\,\nu(g_q).$$
   - Explicit determinant pairings $\beta_{v_A, v_B}(x, y) = v_A(x) v_B(y) - v_B(x) v_A(y)$ give $\delta_2([q^{-2}]_2) = -2 \neq 0$ and $(\delta_2 \otimes v_A)(\delta_3(\xi_3)) = -4 \neq 0$ (or $+4 \neq 0$ under reversed orientation) on **both**:
     1. the function-field divisor valuation pair $(\mathrm{ord}_q, \mathrm{ord}_{q-1})$ on $\mathbb{Q}(q)^\times$, where $q \mapsto (1, 0)$ and $1 - q^{-2} = \frac{(q-1)(q+1)}{q^2} \mapsto (-2, 1)$; and
     2. the arithmetic prime-valuation pair $(v_2, v_3)$ on $\mathbb{Q}^\times$ at $q = 2$, where $2 \mapsto (1, 0)$ and $1 - 2^{-2} = 3/4 = 2^{-2} \cdot 3^1 \mapsto (-2, 1)$.
   - Consequently $[q^{-2}]_2 \notin \ker \delta_2$ and $\xi_3(q) \notin \ker \delta_3$: no unframed closed $\ker \delta_3$ Bloch cycle over $\mathbb{Q}(q)$ can represent $\Delta_{B_3}(q)$; it is intrinsically a relative motivic 3-chain period between $1$ and $q^{-2}$.

2. **$O(\hbar_q)$ Rational-Slope $\pi^2$-Cancellation Filter (`ohbar_pi2_cancellation_iff`, `ohbar_pi2_cancellation_filter_selects_c1_slope_1_over_96`):**
   - Because $\hbar_q = 1 - q^{-1} = \ln q + O((\ln q)^2)$ satisfies $\hbar_q / \ln q \to 1$ as $q \to 1^+$, the $O(1)$ value and $O(\hbar_q^1)$ slope of any two-loop defect candidate's $(1, \pi^2, \zeta(3))$-graded jet $J = (a_0, b_0, z_0) + (a_1, b_1, z_1)\hbar_q$ are identical in $\hbar_q$ and $\ln q$.
   - Multiplying by the two-loop doublet Betti measure $[2]_1 \mu_1^2 = 2 / (64 \pi^2) = 1 / (32 \pi^2)$ yields a classical-$q=1$-vanishing, purely rational $O(\hbar_q)$ jet (zero $\pi^{-2}$ and zero $\zeta(3)\pi^{-2}$ poles at $O(1)$ and $O(\hbar_q)$) **if and only if** $a_0 = b_0 = z_0 = a_1 = z_1 = 0$, leaving rational $O(\hbar_q)$ slope $b_1 / 32$:
     - For `C1` ($\Delta_{B_3}(q) = \frac{\pi^2}{3}\hbar_q + O(\hbar_q^2 \ln \hbar_q)$, $b_1 = 1/3$), the rational slope is $2 \cdot (1/3) / 64 = 1/96$ (matching $[2]_q \hbar / 192$ at $q \to 1$).
     - For the single-valued Bloch–Wigner trilogarithm $D_3(q^{-2})$, the $-\ln(q^{-2})\mathrm{Li}_2(q^{-2})$ single-valued counterterm cancels $-\frac{\pi^2}{3}\hbar_q$ identically ($b_1 = 0$), leaving both an uncancelled $O(1)$ residue $\zeta(3)/(32\pi^2)$ ($z_0 = 1 \neq 0$) on unsubtracted $D_3(q^{-2})$ and zero $O(\hbar_q)$ slope ($0 \neq 1/96$) on subtracted $\zeta(3) - D_3(q^{-2})$.

3. **$S_5$ Character Orthogonality on Bring Holomorphic $1$-Forms (`s5_bring_holomorphic_character_orthogonality`):**
   - Across the $7$ conjugacy classes of $S_5$ of sizes $[1, 10, 15, 20, 20, 30, 24]$ ($\sum |C| = 120$), twisting the standard $4$-dimensional permutation-zero-sum character $\chi_{[4,1]} = [4, 2, 0, 1, -1, 0, -1]$ by $\mathrm{sgn} = [1, -1, 1, 1, -1, -1, 1]$ yields Bring's genus-$4$ holomorphic $1$-form character $H^0(\Sigma_4, \Omega^1) \cong [2, 1^3]$ ($\chi_{[2,1^3]} = [4, -2, 0, 1, 1, 0, -1]$):
     - $\sum_C |C|\,\chi_{[2,1^3]}(C)^2 = 120 = 1 \cdot |S_5|$: the abelian $S_5$-singlet photon vertex $\mathbf{1} \otimes [2, 1^3]^{\otimes 2}$ has exact multiplicity $1$.
     - $\sum_C |C|\,\chi_{[2,1^3]}(C)^3 = 64 - 80 + 0 + 20 + 20 + 0 - 24 = 0$: there is no $S_5$-invariant cubic vertex with three $H^0(\Sigma_4, \Omega^1)$ legs (on $[2, 1^3]^{\otimes 3}$); this does not cover sunsets whose lines carry other modes, such as the flat-torus sunset of FSC-4, whereas untwisted $\sum_C |C|\,\chi_{[4,1]}(C)^3 = 120 \neq 0$, proving the chiral $\mathrm{sgn}$ twist of $[2, 1^3]$ is essential.

### 1.2 Part 2 (`CR-A`, Gaps 1 & 3 — Trap-Fixed Without $\times 3/4$ on $\alpha_0^{-1}$): Sesquilinear Dipole Coset, Exterior-Derivation Trace Factor $4$, & 1PI Schur / Ward Identity

1. **Sesquilinear Opposite-Framing Dipole Coset (`sesquilinear_dipole_coset_eq_q_q9_q10`):**
   - Over every `[CommRing R]` with $q \cdot q_i = 1$, defining balanced quantum integers $[9]_q = \sum_{j=0}^8 q^8 q_i^{2j}$ and $[10]_q = \sum_{k=0}^9 q^9 q_i^{2k}$, the positive-framing $10$-coset sum $S_{10}^+(q) = \sum_{k=0}^9 q^{2k} = q^9 [10]_q$ and conjugate opposite-framing $9$-coset sum $S_9^-(q_i) = \sum_{j=0}^8 q_i^{2j} = q_i^8 [9]_q$ satisfy:
     $$(q - q_i)[9]_q = q^9 - q_i^9, \qquad (q - q_i)[10]_q = q^{10} - q_i^{10},$$
     $$S_{10}^+(q) \cdot S_9^-(q_i) = q \cdot [9]_q \cdot [10]_q,$$
     whereas the same-framing product evaluates to $S_{10}^+(q) \cdot S_9^+(q) = q^{17} \cdot [9]_q \cdot [10]_q$. Zero $3/4$ factor touches $\alpha_0^{-1}$.

2. **Exterior-Derivation Factor-of-$4$ Trace Identity for `F8` (`exterior_even_trace_identities`, `exterior_even_trace_on_three_Q`):**
   - Over every `[CommRing R]` and $x : \mathrm{Fin}\,5 \to R$:
     $$\sum_{0 \le i < j < 5} (x_i + x_j)^2 = 3 \sum_{i=0}^4 x_i^2 + \Bigl(\sum_{i=0}^4 x_i\Bigr)^2, \qquad \sum_{i=0}^4 \Bigl(\Bigl(\sum_{k=0}^4 x_k\Bigr) - x_i\Bigr)^2 = \sum_{i=0}^4 x_i^2 + 3 \Bigl(\sum_{i=0}^4 x_i\Bigr)^2.$$
   - Under tracelessness $\sum_{i=0}^4 x_i = 0$, $\mathrm{tr}_{\Lambda^2}(d(X)^2) = 3\,\mathrm{tr}_5(X^2)$, $\mathrm{tr}_{\Lambda^4}(d(X)^2) = \mathrm{tr}_5(X^2)$, and $\mathrm{tr}_{\Lambda^{\mathrm{even}} R^5}(d(X)^2) = (0 + 3 + 1)\,\mathrm{tr}_5(X^2) = 4\,\mathrm{tr}_5(X^2)$. On $3Q = (-1, -1, -1, 3, 0)$, $\mathrm{tr}_5((3Q)^2) = 12$ ($\mathrm{tr}_{\mathbf{5}}(Q^2) = 4/3$, `F8` $a_{\mathbf{5}} = 3/4$) vs $\mathrm{tr}_{\Lambda^{\mathrm{even}}}(d(3Q)^2) = 48$ ($\mathrm{tr}_{\mathbf{16}}(Q^2) = 16/3 = 4 \times 4/3$, $a_{\mathbf{16}} = 3/16$).

3. **Block Schur-Complement 1PI Additivity & Constant-Gauge $q$-Difference Ward Identity (`block_schur_complement_1pi_additivity`, `monomial_q_difference_ward_identity`, `polynomial_q_difference_ward_identity`):**
   - Over `[CommRing R]` with $G_0 G_0^{-1} = 1$,
     $$K_{\mathrm{gauge}} A^2 + 2 V A \eta - G_0 \eta^2 = (K_{\mathrm{gauge}} + V^2 G_0^{-1}) A^2 - G_0(\eta - G_0^{-1} V A)^2,$$
     giving $K_{\mathrm{eff}} = K_{\mathrm{gauge}} + \Pi_{1\mathrm{PI}}(0)$ with $\Pi_{1\mathrm{PI}}(0) = V^2 G_0^{-1}$ at the matter saddle $\eta = G_0^{-1} V A$.
   - For every polynomial $q$-difference hopping action $D_q(z) = \sum_{m < N} c_m z^m$, $(u z)^m - z^m = (u - 1)(\sum_{r < m} u^r) z^m$ yields exact finite-$u$ gauge covariance $D_q(u z) - D_q(z) = (u - 1)\Gamma_{D_q}(u, z)$ and zero-momentum ($u = 1$) Ward identity $\Gamma_{D_q}(1, z) = (z \partial_z D_q)(z)$ ($Z_1 = Z_2$).

---

## 2. 85-dps Proton-Pinned Numerical Results (`q_0 = q_at(95)`)

### 2.1 `CR-D` Logarithmic Derivative & $O(\hbar_q)$ $\pi^2$-Cancellation Filter Table

At local ambient patch benchmark $q_0 = 1.10997858275138080759166909561076888\dots$:

- $+2\,\mathrm{Li}_2(q_0^{-2}) = 2.26606423225852968275452473936818397\dots$
- Convergent series vs $+2\,\mathrm{Li}_2(q_0^{-2})$ residual: `< 10^{-90}`
- Direct 8-point central shift stencil on $\zeta(3) - \mathrm{Li}_3(q^{-2})$ residual: `< 10^{-82}`

| Candidate | $O(1)$ Jet $(1, \pi^2, \zeta(3))$ | $O(\hbar_q)$ Jet $(1, \pi^2, \zeta(3))$ | $c_2(1) = 0$? | Purely Rational $O(\hbar_q)$ Slot? | Exact Rational $O(\hbar_q)$ Slope | Numerical $c_2(\hbar_q)/\hbar_q$ at $\hbar_q = 10^{-20}$ |
| --- | --- | --- | --- | --- | --- | --- |
| `C1` ($\Delta_{B_3}(q) = \zeta(3) - \mathrm{Li}_3(q^{-2})$) | $(0, 0, 0)$ | $(0, 1/3, 0)$ | Yes | **Yes** | **`1/96`** (`0.010416666666666666667`) | `0.010416666666666666664...` |
| $D_3(q^{-2})$ (unsubtracted single-valued) | $(0, 0, 1)$ | $(0, 0, 0)$ | No | No ($\zeta(3)/(32\pi^2)$ pole) | Diverges $\propto \hbar_q^{-1}$ | `+3.8060571323...e+17` |
| $\zeta(3) - D_3(q^{-2})$ (subtracted single-valued) | $(0, 0, 0)$ | $(0, 0, 0)$ | Yes | Yes (trivial at $O(\hbar_q)$) | `0 != 1/96` | `+3.1662869888...e-23` |
| `C2` (bare $\Delta_{B_3}/(64\pi^2)$ without $[2]_q$) | $(0, 0, 0)$ | $(0, 1/6, 0)$ | Yes | Yes (misses doublet $[2]_1 = 2$) | `1/192 != 1/96` | `0.005208333333333333332...` |
| `C3` (QED Jost–Luttinger $3 H / (4\pi)$) | $(6, 0, 0)$ | $(0, 0, 0)$ | No | No ($3/(16\pi^2)$ pole) | Diverges $\propto \hbar_q^{-1}$ | `+1.8997721933...e+18` |
| `C4` (Petermann–Sommerfield $H C_{\mathrm{PS}} / \pi$) | $\neq (0,0,0)$ | $(0, 0, 0)$ | No | No ($O(1)$ transcendental pole) | Diverges $\propto \hbar_q^{-1}$ | `-8.3204693985...e+17` |
| `C5` (Bring zero-mode $\frac{2}{3\pi} h^2$) | $(0, 0, 0)$ | $(0, 0, 0)$ | Yes | Yes (trivial at $O(\hbar_q)$) | `0 != 1/96` | `+8.4882636316...e-21` |
| `C6` (Theta-graph $-[3]_q/(64\pi^2) + H h^2$) | $(-3/2, 0, 0)$ | $(0, 0, 0)$ | No | No ($-3/(64\pi^2)$ pole) | Diverges $\propto \hbar_q^{-1}$ | `-4.7494304832...e+17` |

### 2.2 `CR-A` Sesquilinear Dipole Coset, `F8` Exterior Trace, & $q$-Difference Ward Check

| Quantity | Value at Local Ambient Benchmark $q_0$ / Exact Rational | Residual / Note |
| --- | --- | --- |
| $S_{10}^+(q_0) = \sum_{k=0}^9 q_0^{2k} = q_0^9 [10]_{q_0}$ | `31.4910815239891663532635609964015318` | Exact |
| $S_9^-(q_0^{-1}) = \sum_{j=0}^8 q_0^{-2j} = q_0^{-8} [9]_{q_0}$ | `4.34482407177072792074208046421593152` | Exact |
| **$S_{10}^+(q_0) \cdot S_9^-(q_0^{-1}) = q_0 [9]_{q_0} [10]_{q_0}$** | **`136.823208854266196469495763694359339`** | `< 10^{-90}` (zero $3/4$ factor!) |
| Same-framing contrast $S_{10}^+(q_0) \cdot S_9^+(q_0) = q_0^{17}[9]_{q_0}[10]_{q_0}$ | `727.493122241612708605841608568788652` | `< 10^{-90}` |
| `F8` trace $\mathrm{tr}_{\mathbf{5}}(Q^2)$ vs $\mathrm{tr}_{\Lambda^{\mathrm{even}} R^5}(d(Q)^2)$ | `$4/3$` ($a_{\mathbf{5}} = 3/4$) vs **`$16/3 = 4 \times 4/3$`** ($a_{\mathbf{16}} = 3/16$) | Exact over `[CommRing R]` |
| $q$-difference Ward limit $\Gamma_{D_{q_0}}(1 + 10^{-83}, z_0) - z_0 \partial_z D_{q_0}(z_0)$ at $z_0 = q_0^3/(q_0^2+1)$ | `22.7484003344335982765143573311887495` ($z_0 \partial_z D_{q_0}(z_0)$) | `< 10^{-81}` ($Z_1 = Z_2$) |

---

## 3. Literature Checked

1. **A. A. Suslin**, *$K_3$ of a field, and the Bloch group*, Proceedings of the Steklov Institute of Mathematics **183** (1991), 217–239 — Pre-Bloch five-term relation and antisymmetric symbol $\delta_2([z]_2) = z \wedge (1 - z)$.
2. **A. B. Goncharov**, *Geometry of configurations, polylogarithms, and motivic cohomology*, Advances in Mathematics **114** (1995), 197–318 — Weight-$3$ motivic polylogarithm complex $\delta_3([z]_3) = [z]_2 \otimes z$, $(\delta_2 \otimes \mathrm{id}) \circ \delta_3$, and single-valued trilogarithm $D_3(z)$.
3. **D. Zagier**, *The dilogarithm function*, in *Frontiers in Number Theory, Physics, and Geometry II*, Springer-Verlag, Berlin (2007), 3–65 — Asymptotics and single-valued Bloch–Wigner–Ramakrishnan polylogarithms $D_m(z)$.
4. **H. Georgi and S. L. Glashow**, *Unity of all elementary-particle forces*, Physical Review Letters **32** (1974), 438–441 — Exterior-algebra generation representation $\Lambda^{\mathrm{even}}(\mathbb{C}^5) \cong \mathbf{1} \oplus \mathbf{10} \oplus \bar{\mathbf{5}}$ and charge-squared trace factor $4$ between $\mathbf{5}$ and one $16$-state chiral generation.
5. **J. C. Ward**, *An identity in quantum electrodynamics*, Physical Review **78** (1950), 182; **Y. Takahashi**, *On the generalized Ward identity*, Il Nuovo Cimento **6** (1957), 371–375 — Finite-momentum and zero-momentum gauge-transport vertex identities implying $Z_1 = Z_2$.
