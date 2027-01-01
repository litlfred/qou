Let $R$ be a commutative ring and let $V$ be an $R$-module.

1. *Bernoulli--Fermat--Snell cycloid geodesic invariant.* For $R_{\mathrm{cyc}}, \theta, c, s \in R$ with $c^2 + s^2 = 1$, let $y := R_{\mathrm{cyc}}(1 - c)$ and $(v_x, v_y) := \bigl(R_{\mathrm{cyc}}(1 - c),\, R_{\mathrm{cyc}} s\bigr)$ be the vertical depth and velocity components of Huygens's cycloid \cite{huygens1673}. Then

   $$
   v_x^2 = y^2, \qquad v_x^2 + v_y^2 = 2 R_{\mathrm{cyc}} y, \qquad 2 R_{\mathrm{cyc}}\,v_x^2 = y\,(v_x^2 + v_y^2).
   $$

   Conversely, any velocity $(v_x, v_y) \in R^2$ at depth $y \in R$ satisfying $v_x^2 + v_y^2 = 2 R_{\mathrm{cyc}} y$ and the cleared Snell refraction law $2 R_{\mathrm{cyc}}\,v_x^2 = y\,(v_x^2 + v_y^2)$ satisfies $2 R_{\mathrm{cyc}}\,v_x^2 = 2 R_{\mathrm{cyc}}\,y^2$ and $2 R_{\mathrm{cyc}}\bigl(y\,v_y^2 - v_x^2(2 R_{\mathrm{cyc}} - y)\bigr) = 0$.
2. *Discrete Fermat geodesic stationarity on kite tails and Jacobi caustic nullity.* Let $S : V \to R$ have the quadratic jet expansion $S(x_0 + \eta) = S(x_0) + L(\eta) + Q(\eta)$ around a reference kite-tail trajectory $x_0 \in V$ ([jet prolongation](#meqou-foundations:prop:jet-prolongation)), where $L : V \to R$ is $R$-linear and $Q(\varepsilon\eta) = \varepsilon^2 Q(\eta)$ for all $\varepsilon \in R$ and $\eta \in V$.
   - *Kite-tail stationarity:* if $L = 0$, then $S(x_0 + \varepsilon\eta) - S(x_0) = \varepsilon^2 Q(\eta)$ for every $\varepsilon \in R$ and $\eta \in V$, and the first-order jet evaluated in the dual-number ring $R[\delta]/(\delta^2)$ equals $S(x_0)$ identically.
   - *Non-conjugate uniqueness:* if $R$ is a strict ordered commutative ring ([constructive network strata](#prop:electrical-network-constructive-strata)), $L = 0$, and $Q(\eta) > 0$ for every $\eta \ne 0$, then $S(x_0) < S(x_0 + \eta)$ for every $\eta \ne 0$, and $S(x_0 + \eta) = S(x_0)$ implies $\eta = 0$.
   - *Focal caustic degeneracy at $p_0$:* if $L = 0$, $Q(\eta) = B(\eta, \eta)$ for an $R$-bilinear form $B : V \times V \to R$, and there exists a non-zero Jacobi variation $\eta_{\mathrm{foc}} \ne 0$ in $\mathrm{ker}(B) := \{\eta \in V \mid \forall v \in V,\, B(\eta, v) = 0\}$ \cite{arnold-gusein-zade-varchenko1985, arnold-gusein-zade-varchenko1988}, then $Q(\eta_{\mathrm{foc}}) = 0$, $S(x_0 + \varepsilon\eta_{\mathrm{foc}}) = S(x_0)$ for all $\varepsilon \in R$, and there exists $x' \ne x_0$ in $V$ with $S(x') = S(x_0)$.
3. *Contact $q$-Reeb geodesic dressing and bar-conjugate Hecke split.* For $q \in R^\times$ and $v, v_\xi \in V$, define the contact Reeb weight $\hbar_q := 1 - q^{-1}$, the Hecke skein parameter $h_A := q - q^{-1}$, and the dressed transport $\nabla_q(v, v_\xi) := v + \hbar_q v_\xi$ ([categorical Reeb vector](#meqou-foundations:def:categorical-reeb); [categorical Dirac operator](#meqou-foundations:def:categorical-dirac-operator); [$q$-Reeb flow](#meqou-foundations:def:categorical-q-reeb-flow)). Then $\hbar_1 = 0$, $\nabla_1(v, v_\xi) = v$, and under bar conjugation $q \mapsto q^{-1}$,

   $$
   \hbar_q - \hbar_{q^{-1}} = h_A, \qquad \nabla_q(v, v_\xi) - \nabla_{q^{-1}}(v, v_\xi) = h_A\,v_\xi, \qquad \hbar_q + \hbar_{q^{-1}} = (1 - q)(1 - q^{-1}), \qquad h_A = (q + 1)\,\hbar_q.
   $$

4. *Chebyshev--Regge 5-tetrahedron closure deficit \cite{regge1961} and 6-tetrahedron buckling.* Define $T_n(x), U_n(x) \in R[x]$ by $T_0(x) = 1$, $T_1(x) = x$, $U_0(x) = 1$, $U_1(x) = 2x$, and $P_{n+2}(x) = 2x P_{n+1}(x) - P_n(x)$ for $P \in \{T, U\}$. Whenever $c^2 + s^2 = 1$ in $R$, the $n$-fold formal rotation $(c, s)^n$ under $(c_1, s_1)(c_2, s_2) := (c_1 c_2 - s_1 s_2, c_1 s_2 + s_1 c_2)$ satisfies $(c, s)^{n+1} = \bigl(T_{n+1}(c),\, s\,U_n(c)\bigr)$ and $T_{n+1}(c)^2 + s^2 U_n(c)^2 = 1$ for all $n \ge 0$. Over every strict ordered field $K$, evaluating at the regular-tetrahedron interior dihedral cosine $x = 1/3$ gives $0 < 1/3 < 1/2$,

   $$
   T_3(1/3) = -\frac{23}{27}, \qquad T_5(1/3) = \frac{241}{243}, \qquad 1 - T_5(1/3) = \frac{2}{243} > 0, \qquad T_6(1/3) = \frac{329}{729},
   $$

   together with $U_0(1/3) = 1 > 0$, $U_1(1/3) = 2/3 > 0$, $U_2(1/3) = -5/9 < 0$, $U_3(1/3) = -28/27 < 0$, $U_4(1/3) = -11/81 < 0$, and $U_5(1/3) = 230/243 > 0$.
5. *Telescoping bridge from single-hinge oscillator shells to closed $2(K + 1)$-belt magic closures.* Set $c_{\mathrm{HO}}(N) := (N + 1)(N + 2)$, $c_{\mathrm{belt}}(N) := 2(N + 1)$, $c_{\mathrm{res}}(N) := N(N + 1)$, and $M_{\mathrm{HO}}(N) := \sum_{k=0}^{N} c_{\mathrm{HO}}(k)$ \cite{mayer1949,haxel-jensen-suess1949}. Then $3\,M_{\mathrm{HO}}(N) = (N + 1)(N + 2)(N + 3)$ for all $N \ge 0$ (evaluating to $[2, 8, 20, 40, 70, 112, 168]$ on $N = 0, \dots, 6$), while the $|S_3| = 6$ Borromean intrusion assignment $M_{\mathrm{magic}}(K)$ satisfies:
   - for $0 \le N < 3$, intrusion is inactive, $M_{\mathrm{magic}}(N) = M_{\mathrm{HO}}(N) \in \{2, 8, 20\}$, and every associated Bring shell torus knot $T_{p, q}$ has strand count $p = 2$ ($T_{2,3}, T_{2,5}, T_{2,7}$);
   - at $K = 3$, intrusion activates ($3 \cdot 4 = 12 > 6$), the shell increment equals $c_{\mathrm{belt}}(3) = 8$ identically ($M_{\mathrm{magic}}(3) = 28$), and $28$ maps to the first three-strand torus belt $T_{3,4}$;
   - for every $K \ge 3$, the cumulative closure telescopes identically to

     $$
     M_{\mathrm{magic}}(K) = M_{\mathrm{HO}}(K - 1) + 2(K + 1), \qquad M_{\mathrm{magic}}(K) + K(K + 1) = M_{\mathrm{HO}}(K), \qquad 3\,M_{\mathrm{magic}}(K) = (K + 1)(K^2 + 2K + 6),
     $$

     reproducing $[2, 8, 20, 28, 50, 82, 126]$ \cite{mayer1949,haxel-jensen-suess1949} on $K = 0, \dots, 6$, with heavy belt carriers $(T_{2,9}, T_{3,4})$ at $82$ and $(T_{2,9}, T_{3,5})$ at $126$.
