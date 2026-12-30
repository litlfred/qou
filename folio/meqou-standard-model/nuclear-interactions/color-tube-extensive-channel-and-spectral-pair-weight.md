Let $R$ be a commutative ring, and for any $x \in R$ and $N \in \mathbb{N}$ write $S_2(x, N) = \sum_{k=1}^N k^2 x^{k-1}$, and whenever $1 - x \in R^\times$ write $\mathcal{M}_1(x) = (1 + x)(1 - x)^{-3}$ and $\mathcal{M}_{\mathrm{Dirac}}(x) = (1 - x) x\,\mathcal{M}_1(x)$.

1. (Two-endpoint pivotal framing ratio and closed-loop Casimir series.) *For any $q, q^{-1}, z, s_{\mathrm{sym}}, \rho \in R$ and $N \in \mathbb{N}$ satisfying $q q^{-1} = 1$, $z(q^2 + 1) = q^3$, and $s_{\mathrm{sym}}(q + q^{-1}) = 1$ [@woronowicz1987], the open Markov endpoint weight and unframed symmetric quantum-dimension share satisfy*
   $$
     z(q + q^{-1}) = q^2
     \qquad\text{and}\qquad
     z = q^2 s_{\mathrm{sym}},
   $$
   *and the pivotal-framed closed-loop mode weights $w_k^{\mathrm{piv}}(q, \rho) = q \rho^{k-1}$ satisfy $\sum_{k=1}^N k^2 w_k^{\mathrm{piv}}(q, \rho) = q\,S_2(\rho, N)$ together with*
   $$
     (1 - \rho)^3 \sum_{k=1}^N k^2 w_k^{\mathrm{piv}}(q, \rho)
     = q(1 + \rho) - q \rho^N\bigl((N + 1)^2 - (2 N^2 + 2 N - 1)\rho + N^2 \rho^2\bigr),
   $$
   *where $q\rho = 1$ implies $q(1 + \rho) = 1 + q$.*

2. (Closed-loop pivotal Rayleigh equivalence and forward framing lift.) *Let $K$ be a strict linearly ordered commutative ring with $1 < q$ such that $q$, $1 - q^{-1}$, $m_e$, and $b_1$ are units in $K$, and suppose $c \in K$ satisfies the two-endpoint unstopped loop relation $c(1 - q^{-1}) = q^2$. Multiplying the single-strand absorbing Dirac measure $\mathcal{M}_{\mathrm{Dirac}}(q^{-1})$ by $c$ yields*
   $$
     m_e\,c\,\mathcal{M}_{\mathrm{Dirac}}(q^{-1})\,b_1
     = m_e\bigl(q\,\mathcal{M}_1(q^{-1})\bigr)b_1,
   $$
   *satisfying the linear spectral pair-weight identity at $q^{-1}$; under any Rayleigh current-rerouting decomposition $I_0^2 = m_e$ and $R_{\mathrm{sep}} - R_{\mathrm{join}} = b_1$ of [the spectral loop-current scale bridge](#meqou-foundations:prop:spectral-loop-current-scale-bridge), any candidate step weight $x \in K$ with $0 \le x < 1$ and $1 - x \in K^\times$ satisfies $I_0^2\bigl(q\,\mathcal{M}_1(x)\bigr)(R_{\mathrm{sep}} - R_{\mathrm{join}}) = m_e\bigl(q\,\mathcal{M}_1(q^{-1})\bigr)b_1$ if and only if $x = q^{-1}$. Moreover, the forward pivotal lift over the unframed moment satisfies*
   $$
     q\,\mathcal{M}_1(q^{-1}) - \mathcal{M}_1(q^{-1}) = (q - 1)\,\mathcal{M}_1(q^{-1}) > 0.
   $$

3. ($\Lambda_{\mathrm{FCC}}$ bipartite Delaunay face balance, polyhedral Hodge-$2$ trace, Euler void identity, and four-hinge polar equator.) *For any elements $V, E, F, T, O_{\mathrm{int}}, F_{00}, F_{10}, F_{01}, F_{11} \in R$ representing a finite $\Lambda_{\mathrm{FCC}}$ tetrahedral--octahedral subcomplex whose $2$-faces partition as $F = F_{00} + F_{10} + F_{01} + F_{11}$ by tetrahedral and octahedral incidence in $\{0, 1\}^2$ with $4 T = F_{10} + F_{11}$ and $8 O_{\mathrm{int}} = F_{01} + F_{11}$, the cell and polyhedral Hodge-$2$ counts [@eckmann1944; @horak-jost2013] satisfy*
   $$
     4(T - 2 O_{\mathrm{int}}) = F_{10} - F_{01}, \qquad
     F - F_{00} = 4(T + 2 O_{\mathrm{int}}) - F_{11}, \qquad
     3 F + 4 T + 8 O_{\mathrm{int}} = 3 F_{00} + 4(F_{10} + F_{01}) + 5 F_{11},
   $$
   *specializing at $F_{00} = 0$ to $3 F + 4 T + 8 O_{\mathrm{int}} = 16(T + 2 O_{\mathrm{int}}) - 3 F_{11}$; whenever $V - E + F - T - O_{\mathrm{int}} = 1$, the tetrahedral clique Euler count satisfies $V - E + F - T = 1 + O_{\mathrm{int}}$ and $(V - E + F - T) - 1 = O_{\mathrm{int}}$. Along each of the three opposite polar axes $(0, 3)$, $(1, 4)$, and $(2, 5)$ of the regular octahedron $K_{2,2,2}$, the four orthogonal equatorial vertices induce eight ordered adjacencies (four undirected cycle edges), dividing the octahedron around its polar chord into four tetrahedra glued across four cyclic hinges [@turaev-viro1992; @balsam2010].*

4. (Light-cluster vanishing, two-sided extensive bounds, and flavor-blind isobaric $Q_{\beta^-}$ invariance.) *Over any commutative ring $K$, if $\mathcal{O}$ is a finite family of six-vertex octahedral subsets of a finite vertex set $V$ with $\lvert V\rvert \le 5$ and $E_{\mathrm{strong}} = E_{\mathrm{base}} + w_{\mathrm{tube}} \sum_{o \in \mathcal{O}} \mathrm{cap}(o)$, then $\mathcal{O} = \emptyset$ and $E_{\mathrm{strong}} = E_{\mathrm{base}}$. Over a strict linearly ordered commutative ring $K$ with $w_{\mathrm{tube}} \ge 0$ and $c_{\min} \le \mathrm{cap}(o) \le c_{\max}$ for every $o \in \mathcal{O}$,*
   $$
     w_{\mathrm{tube}}\,\lvert\mathcal{O}\rvert\,c_{\min}
     \le E_{\mathrm{strong}} - E_{\mathrm{base}}
     \le w_{\mathrm{tube}}\,\lvert\mathcal{O}\rvert\,c_{\max}.
   $$
   *For any base functional $B_{\mathrm{base}} \colon \mathbb{N} \times \mathbb{N} \to R$, any mass-number increment $\Delta B_{\mathrm{tube}} \colon \mathbb{N} \to R$, and $B_{\mathrm{tot}}(Z, N_n) = B_{\mathrm{base}}(Z, N_n) + \Delta B_{\mathrm{tube}}(Z + N_n)$, every $\beta^-$ step with $N_n \ge 1$ satisfies $q_n + B_{\mathrm{tot}}(Z + 1, N_n - 1) - B_{\mathrm{tot}}(Z, N_n) = q_n + B_{\mathrm{base}}(Z + 1, N_n - 1) - B_{\mathrm{base}}(Z, N_n)$, while $\Delta B_{\mathrm{tube}}(4) = 0$ implies for all $Z, N_n \in \mathbb{N}$ and $B_\alpha \in R$ that*
   $$
     B_{\mathrm{tot}}(Z, N_n) + B_{\mathrm{tot}}(2, 2) - B_{\mathrm{tot}}(Z + 2, N_n + 2)
     = \bigl(B_{\mathrm{base}}(Z, N_n) + B_{\mathrm{base}}(2, 2) - B_{\mathrm{base}}(Z + 2, N_n + 2)\bigr)
       - \bigl(\Delta B_{\mathrm{tube}}(Z + N_n + 4) - \Delta B_{\mathrm{tube}}(Z + N_n)\bigr)
   $$
   *and $B_\alpha + B_{\mathrm{tot}}(Z, N_n) - B_{\mathrm{tot}}(Z + 2, N_n + 2) = \bigl(B_\alpha + B_{\mathrm{base}}(Z, N_n) - B_{\mathrm{base}}(Z + 2, N_n + 2)\bigr) - \bigl(\Delta B_{\mathrm{tube}}(Z + N_n + 4) - \Delta B_{\mathrm{tube}}(Z + N_n)\bigr)$.*
