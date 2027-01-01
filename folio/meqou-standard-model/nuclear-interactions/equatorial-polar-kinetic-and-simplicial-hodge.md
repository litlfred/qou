Let $R$ be a commutative ring, and let $(A_0, \Omega_1, *, \operatorname{tr}_A, \sigma_q, d_q, d_q^\dagger, \langle\cdot, \cdot\rangle_G)$ be an equatorial polar first-order differential calculus over $R$ [@podles1987; @woronowicz1987-twisted-su2; @woronowicz1989], where $A_0$ is an associative involutive ring with antimultiplicative involution $a \mapsto a^*$ and cyclic trace $\operatorname{tr}_A(a b) = \operatorname{tr}_A(b a)$, $\Omega_1$ is an $A_0$-bimodule carrying the $\sigma_q$-twisted differential $d_q(a b) = (d_q a)\cdot b + \sigma_q(a)\cdot (d_q b)$ and formal adjoint $\operatorname{tr}_A\langle d_q a, \eta\rangle_G = \operatorname{tr}_A(a^*\,d_q^\dagger \eta)$, and $\langle \xi \cdot c, \eta \cdot d\rangle_G = c^* \langle \xi, \eta\rangle_G d$. Write $E_{\mathrm{kin}}(\psi) = \operatorname{tr}_A\langle d_q \psi, d_q \psi\rangle_G$ and $\Delta_q a = d_q^\dagger(d_q a)$.

1. (Logarithm-free equatorial polar splitting and scalar diffusivity lock.) *For any envelope $r \in A_0$ and unitary $u \in A_0$ ($u^* u = u u^* = 1$) with Maurer--Cartan velocity $1$-form $\omega_U = (d_q u)\cdot u^*$,*
   $$
     d_q(r u) = \bigl(d_q r + \sigma_q(r)\cdot \omega_U\bigr)\cdot u
     \qquad\text{and}\qquad
     E_{\mathrm{kin}}(r u) = \operatorname{tr}_A\bigl\langle d_q r + \sigma_q(r)\cdot \omega_U,\, d_q r + \sigma_q(r)\cdot \omega_U\bigr\rangle_G,
   $$
   *cancelling $u$ without invoking $\ln \rho$ [@madelung1927]; when $r^* = r$ and $\omega_U = 0$, $E_{\mathrm{kin}}(r u) = \operatorname{tr}_A(r\,\Delta_q r)$. For any unit $q \in R^\times$ with $\hbar_q = 1 - q^{-1}$ and $[2]_q = q + q^{-1}$, whenever $2 q \hbar_q^2\,\nu_{\mathrm{ratio}} = [2]_q\,u_{\mathrm{sq}}$, the cleared diffusivity excess satisfies*
   $$
     2 q \hbar_q^2(\nu_{\mathrm{ratio}} - 1) = [2]_q\,u_{\mathrm{sq}} - 2(q - 1)^2 q^{-1},
   $$
   *with fourth-order polynomial jet $12\bigl((2 + u_{\mathrm{sq}})\,u_{\mathrm{sq}}\bigr) - 2 u_{\mathrm{sq}}(12 + u_{\mathrm{sq}}) = 10 u_{\mathrm{sq}}^2$.*

2. (Face-incidence identities for the simplicial Hodge-$2$ count and pion-sphere vs $\Lambda_{\mathrm{FCC}}$ kinetic cube ratio.) *Let $F, F_0, F_1, F_2, N_\alpha \in R$ satisfy the face-incidence relations $F = F_0 + F_1 + F_2$ and $4 N_\alpha = F_1 + 2 F_2$, as the counts of a finite three-dimensional simplicial complex do when its $F$ $2$-faces are split by the number $c \in \{0, 1, 2\}$ of incident filled $3$-simplices and $N_\alpha$ is the number of filled $3$-simplices. Then $3 F = 3 F_0 + 3 F_1 + 3 F_2$ and $3 F + 4 N_\alpha = 3 F_0 + 4 F_1 + 5 F_2$. (Read as traces of combinatorial Hodge Laplacians in [the trace reading](#rem:equatorial-polar-simplicial-hodge-trace-reading).) On a pure face-glued tetrahedral complex ($F_0 = 0$, $F_{\mathrm{ext}} = F_1$, $F_{\mathrm{int}} = F_2$, $F = F_{\mathrm{ext}} + F_{\mathrm{int}}$, $4 N_\alpha = F_{\mathrm{ext}} + 2 F_{\mathrm{int}}$),*
   $$
     F = 4 N_\alpha - F_{\mathrm{int}}, \qquad
     F_{\mathrm{ext}} = 4 N_\alpha - 2 F_{\mathrm{int}}, \qquad
     3 F + 4 N_\alpha = 4 F_{\mathrm{ext}} + 5 F_{\mathrm{int}} = 16 N_\alpha - 3 F_{\mathrm{int}},
   $$
   *and whenever $4 N_\alpha \varphi_{\mathrm{surf}} = F_{\mathrm{ext}}$, $2\bigl(2 N_\alpha(1 - \varphi_{\mathrm{surf}}) - F_{\mathrm{int}}\bigr) = 0$ and $4 N_\alpha(1 + \kappa_{\mathrm{SV}}\varphi_{\mathrm{surf}}) = 4 N_\alpha + \kappa_{\mathrm{SV}} F_{\mathrm{ext}}$ [@danielewicz-lee2009]. Over any commutative ring in which $2$, $3$, $m_p$ and $m_\pi$ are not zero divisors, with $\pi_{\mathrm{val}}^2 = \pi_{\mathrm{sq}}$, $8 u_s^3 = 9\pi_{\mathrm{val}}$, $2 m_p \varepsilon_s = (u_s m_\pi)^2$, $3 a_{\mathrm{sphere}} = \varepsilon_s$, and $384(a_{\mathrm{fcc}} m_p)^3 = \pi_{\mathrm{sq}}^2 m_\pi^6$, the bare pion-sphere and $\Lambda_{\mathrm{FCC}}$ kinetic symmetry slopes satisfy $512(a_{\mathrm{sphere}} m_p)^3 = 3 \pi_{\mathrm{sq}} m_\pi^6$ and $9 a_{\mathrm{fcc}}^3 = 4 \pi_{\mathrm{sq}} a_{\mathrm{sphere}}^3$.*

3. (One-cell edge share boundary excess and interior port-cap bound.) *For any disjoint finite partition $E = E_{\le 1} \sqcup E_{\ge 2}$ of $1$-edges into single-cell edges ($\mathrm{cells}(e) \le 1$, total weight $W_{\le 1}$) and multi-cell bulk edges ($\mathrm{cells}(e) \ge 2$, total weight $W_{\ge 2}$, $W_{\mathrm{unc}} = W_{\le 1} + W_{\ge 2}$), any share rule satisfying [the one-cell edge share conjecture](#conj:one-cell-edge-share-rule) with $z(q^2 + 1) = q^3$ and $2\,\mathrm{half} = 1$ gives $E_{\mathrm{oneCell}} = z W_{\le 1} + \mathrm{half}\,W_{\ge 2} = \mathrm{half}\,W_{\mathrm{unc}} + (z - \mathrm{half}) W_{\le 1}$ and*
   $$
     2(q^2 + 1)\bigl(E_{\mathrm{oneCell}} - \mathrm{half}\,W_{\mathrm{unc}}\bigr)
     = (q - 1)(2 q^2 + q + 1)\,W_{\le 1},
   $$
   *while any three-strand vertex port cap over a strict linearly ordered commutative ring satisfies $2\,\mathrm{share}(d) \le 1$ for all $d \ge 6$.*

4. (Garland--Oppenheim link sum-of-squares localization and $K_4 = \partial\Delta^3$ spectral gap $4$.) *On every oriented $2$-simplex with cyclic $1$-cochain values $(a, b, c) \in R^3$, $(a + b + c)^2 = \bigl[(a + c)^2 + (a + b)^2 + (b + c)^2\bigr] - (a^2 + b^2 + c^2)$ [@garland1973; @oppenheim2018], and on every $K_3$ vertex link with outgoing values $(x, y, z) \in R^3$, $(x - y)^2 + (y - z)^2 + (z - x)^2 = 3(x^2 + y^2 + z^2) - (x + y + z)^2$. On the tetrahedral boundary $K_4 = \partial\Delta^3$ with oriented edge values $(e_{01}, e_{02}, e_{03}, e_{12}, e_{13}, e_{23}) \in R^6$, squared $2$-coboundary norm $\|d_1 e\|^2$, squared divergence norm $\|d_0^* e\|^2$, and four-$K_3$ link sum $\mathcal{L}_{K_4}(e)$,*
   $$
     \|d_1 e\|^2 = \mathcal{L}_{K_4}(e) - 2\|e\|^2, \qquad
     \mathcal{L}_{K_4}(e) = 6\|e\|^2 - \|d_0^* e\|^2, \qquad
     \|d_1 e\|^2 + \|d_0^* e\|^2 = 4\|e\|^2.
   $$
