Let $(\mathbf{C}, A, \tau)$ be a [quantum observable universe](#meqou-foundations:def:quantum-observable-universe) over an ordered field $K$, and equip finite multi-baryon contact graphs with the grounded [electrical network](#meqou-foundations:def:electrical-network) structure, [Kron reduction](#meqou-foundations:prop:kron-reduction), [electrical collision-rewrite bridge](#meqou-foundations:prop:electrical-collision-rewrite-bridge), and [spectral loop-current scale bridge](#meqou-foundations:prop:spectral-loop-current-scale-bridge). The simplex counts of the explicit complexes below (paths, tetrahedral stacks, FCC shells, belt hoops and arcs) are read off those complexes and enter as the stated formulas; what the proposition proves are the identities and inequalities those counts satisfy.

1. **Sorted-chain and spanning-tree saturation bound.** On the sorted one-dimensional path $p_1 \cdots p_Z n_1 \cdots n_N$ ($Z, N \ge 1$, $A = Z + N$), the bond counts $n_{pp} = Z - 1$, $n_{nn} = N - 1$, $n_{pn} = 1$ and the edge count $E = A - 1$ satisfy $n_{pp} + n_{nn} + n_{pn} = E$ and $E + 1 - A = 0$, so the path has cycle rank $\beta_1 = 0$; it has no plaquettes or tetrahedra ($F = T = 0$). For every $\varepsilon > 0$ with $A > \varepsilon^{-1}$, the proton--neutron bond density satisfies $n_{pn}/A = 1/A < \varepsilon$, the additive chain energy $(Z + N - 2)b_{\mathrm{like}} + B_2$ takes the same value at every isobar $(Z_1, A - Z_1)$ and $(Z_2, A - Z_2)$, and every spanning-tree functional satisfying $B_{\mathrm{tree}} \le (A - 1)B_2$ ($0 \le b_{\mathrm{like}} \le B_2$, $B_2 > 0$) obeys
   $$
   \frac{B_{\mathrm{tree}}}{A} < B_2,
   \qquad
   \frac{B_{\mathrm{sat}} - B_{\mathrm{tree}}/A}{B_{\mathrm{sat}}} > \frac{68}{100}
   \quad \text{whenever } B_{\mathrm{sat}} \ge \frac{19}{5}\,B_2.
   $$

2. **Unit-cube $\mathrm{FCC}$ tetrahedra, Wigner $\mathrm{SU}(4)$ coloring, and hinge incidence.** The complete graph $K_4$ (the edges of a $3$-simplex) on $(p_\uparrow, p_\downarrow, n_\uparrow, n_\downarrow)$, with $(V, E, F, T, \beta_1, n_{pn}) = (4, 6, 4, 1, 3, 4)$, has Euler characteristic $V - E + F - T = 1$. A face-glued stack of $T \ge 1$ tetrahedra has $V = T + 3$, $E = 3T + 3$, $F_{\mathrm{int}} = T - 1$ interior and $F_{\mathrm{bdry}} = 2T + 2$ boundary facets; these counts satisfy $E = 3V - 6$, $\beta_1 = E + 1 - V = 2T + 1$, and $2F_{\mathrm{int}} + F_{\mathrm{bdry}} = 4T$. On the face-centered cubic sublattice $\Lambda_{\mathrm{FCC}} = \{(x_1, x_2, x_3) \in \mathbb{Z}^3 : x_1 + x_2 + x_3 \equiv 0 \pmod 2\}$, the four even-sum vertices $\{(0,0,0), (1,1,0), (1,0,1), (0,1,1)\}$ of $[0,1]^3$ lie at pairwise squared distance $2$, map bijectively onto the four spin--isospin cosets of $(\mathbb{Z}/2\mathbb{Z})^2$ [@wigner1937], meet the translated unit-cube tetrahedron of $[0,1] \times [0,1] \times [-1,0]$ in the two-vertex hinge $\{(0,0,0), (1,1,0)\}$, and admit no $5$-clique in the $12$-neighbor coordination shell.

3. **Three-dimensional simplicial volume, surface, symmetry, and Coulomb laws.** Under $3$-strand vertex port sharing ($E_{\mathrm{eff}} \le 3A$, $F_{\mathrm{eff}} \le 4A$, $T_{\mathrm{eff}} \le A$, $w_1 > 0$, $w_2, w_3 \ge 0$), the simplicial strong functional $B_{\mathrm{strong}} = w_1 E_{\mathrm{eff}} + w_2 F_{\mathrm{eff}} + w_3 T_{\mathrm{eff}}$ satisfies
   $$
   \frac{B_{\mathrm{strong}}}{A} \le 3w_1 + 4w_2 + w_3,
   $$
   and at $A = 4$ with $w_2 = \rho w_1$, $w_3 = \rho^2 w_1$ ($\rho \ge 6/5$),
   $$
   \frac{B_{\mathrm{strong}}(K_4)}{4} = \frac{6 + 4\rho + \rho^2}{4}\,w_1 \ge \frac{153}{50}\,w_1 > 4 \cdot \Bigl(\frac{3}{4}w_1\Bigr).
   $$
   Closed cuboctahedral FCC clusters of radius $R \in \mathbb{N}$, with $3A = 10R^3 + 15R^2 + 11R + 3$ sites and $E = 20R^3 + 12R^2 + 4R$ bonds, and closed tetrahedral FCC clusters, with $6A = (R+1)(R+2)(R+3)$ sites and $E = R(R+1)(R+2)$ bonds, have missing nearest-neighbor port counts $12A - 2E$ equal to $12(3R^2 + 3R + 1)$ and $6(R+1)(R+2)$. Quartet packing leaves $(Z + N) - 4\min(\lfloor Z/2\rfloor, \lfloor N/2\rfloor) \ge |N - Z|$ unpaired nucleons with $(Z+N)^2 - 4ZN = (N - Z)^2$, and $3\mathrm{D}$ inverse-distance weights $0 < w_p < 1$ on non-adjacent proton pairs satisfy $0 < \sum_{p=1}^m w_p < m = \binom{Z}{2}$ ($Z \ge 5$) and place the minimizer of $c_{\mathrm{sym}}(A - 2Z)^2 + c_{\mathrm{C}} Z^2$ ($c_{\mathrm{sym}}, c_{\mathrm{C}} > 0$), that is, the strict maximizer of the concave isobaric binding $B_{\mathrm{iso}}(Z) = a_V A - c_{\mathrm{sym}}(A - 2Z)^2 - c_{\mathrm{C}} Z^2$, at $0 < Z^\star = \frac{2c_{\mathrm{sym}}}{4c_{\mathrm{sym}} + c_{\mathrm{C}}} A < \frac{A}{2}$.

4. **Sherman--Morrison Kirchhoff ceiling and the $q$-tetrahedral conductance ratio.** For eigenvalues $0 = \mu_0 \le \mu_1 \le \cdots \le \mu_{A-1}$ ($A \ge 1$, $\alpha, \beta > 0$),
   $$
   \sum_{m=0}^{A-1} \frac{\alpha\mu_m}{1 + \beta\mu_m}
   = \frac{\alpha}{\beta}\!\left(A - \sum_{m=0}^{A-1} \frac{1}{1 + \beta\mu_m}\right),
   \qquad
   \frac{1}{A}\sum_{m=0}^{A-1} \frac{\alpha\mu_m}{1 + \beta\mu_m} < \frac{\alpha}{\beta}
   $$
   [@weyl1923; @lyons-peres2016]. For every $q > 0$ the conductance ratio $\rho^2 = \frac{[2]_q[3]_q}{[4]_q}$, a $q$-analogue modelled on Kenyon's critical weights $c(e) = \tan\theta(e)$ [@kenyon2002], satisfies $\rho^2 = 1 + (q^2 + q^{-2})^{-1}$. **Evaluation at the input $q_0$.** At the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$, an input, this gives $\rho > \frac{6}{5}$, and the Turaev--Viro hinge factor [@turaev-viro1992] satisfies $\frac{1}{10} < \frac{[2]_{q_0}^2}{[3]_{q_0}^2[4]_{q_0}} < \frac{11}{100}$; these values are an evaluation, not part of the proposition.

5. **Equatorial multi-tetrahedron belt folding ($28, 50, 82, 126$) and the post-closure $Q_\alpha$ kink.** Smooth local $2$-tetrahedron hinge layers of capacity $(N + 1)(N + 2)$ close at $(2, 8, 20, 40, 70, 112, 168)$. Above the $B_3$ Borromean threshold $N(N + 1) > |S_3| = 6$ ($N \ge 3$), extruding the equatorial perimeter belt of $m_N = 2(N + 1)$ tetrahedra yields major-shell capacities $(2, 6, 12, 8, 22, 32, 44)$ and cumulative magic closures $(2, 8, 20, 28, 50, 82, 126)$ satisfying
   $$
   \mathrm{Magic}(K) = \sum_{r=0}^{K-1}(r + 1)(r + 2) + 2(K + 1)
   \qquad (\forall K \ge 3).
   $$
   The closed equatorial hoop $C_{m_N}$, with $m_N \ge 8$ vertices and $m_N$ edges, has cycle rank $\beta_1(C_{m_N}) = m_N + 1 - m_N = 1$, whereas an incomplete $v$-arc ($1 \le v < m_N$, in particular $v = 2 < 8 \le m_N$ for the $2$ protons or $2$ neutrons of an $\alpha$-tetrahedron perched outside a closed core), with $v$ vertices and $v - 1$ edges, has cycle rank $\beta_1(P_v) = (v - 1) + 1 - v = 0$, and the arc leaves at least $m_N - 2 \ge 6$ belt hinges missing. Over any strict ordered commutative ring, a closed-hoop roof-lock bonus $\beta_p(Z^\star) = \Delta B_p > 0$, $\beta_n(N^\star) = \Delta B_n > 0$ ($Z^\star, N^\star \ge 2$) vanishing on incomplete $2$-fermion arcs ($Z^\star \pm 2$, $N^\star \pm 2$) and at $(2, 2)$ satisfies
   $$
   Q_\alpha(B + \beta_p + \beta_n,\, Z^\star + 2,\, N^\star + 2) - Q_\alpha(B,\, Z^\star + 2,\, N^\star + 2)
   = \Delta B_p + \Delta B_n > 0,
   $$
   suppresses $Q_\alpha(Z^\star, N^\star)$ by $-(\Delta B_p + \Delta B_n) < 0$, and shifts the doubly-magic kink $Q_\alpha(Z^\star + 2, N^\star + 2) - Q_\alpha(Z^\star, N^\star)$ by $+2(\Delta B_p + \Delta B_n) > 0$.

