Let $R$ be a commutative ring and let $K$ be a linearly ordered field.

*Setting.* In a [Quantum Observable Universe](#def:quantum-observable-universe) whose fundamental object $V_{\mathrm f}$ has fibre rank $\dim\tau(V_{\mathrm f}) = 2$ and trivial quantum exterior square $\Lambda_q^2 V_{\mathrm f} \cong \emptystrand$, take the fibre of $V_{\mathrm f}$ to be the two-dimensional $\mathcal{U}_q(\mathfrak{sl}_2)$-module $R^2$ ([emergence of the gauge group](#thm:su2-emergence), [spin labels](#prop:spin-labels)). Then [the braiding on $V_{\mathrm f} \otimes V_{\mathrm f}$ is Jimbo's braiding operator $\check{R}(q)$, and the complement $V_1$ of $\Lambda_q^2 V_{\mathrm f}$ in $V_{\mathrm f} \otimes V_{\mathrm f}$ is $\mathfrak{sl}_2(R)$ with the quantum adjoint action](#prop:rank-two-fibre-jimbo-braiding), when $[2]_q = q + q^{-1}$ is a unit. The items below are statements about these concrete operators and modules, and need no condition on $[2]_q$.

1. *Kirchhoff current conservation, Tellegen orthogonality, and spin-triangle selection.* Let $G = (V, E)$ be a finite directed graph partitioned into internal junctions $V_{\mathrm{int}}$ and external ports $V_{\mathrm{ext}}$, and let $J \colon E \to R$ assign to each directed edge its additive $\mathcal{U}_q(\mathfrak{sl}_2)$ Cartan weight ($\Delta(K) = K \otimes K$). For any nodal potential $\varphi \colon V \to R$ with edge drops $d\varphi(e) = \varphi(\mathrm{src}(e)) - \varphi(\mathrm{dst}(e))$, $\sum_{e \in E} J_e\,d\varphi(e) = -\sum_{v \in V} \varphi(v) I_v$, where $I_v = \sum_{e \to v} J_e - \sum_{e \leftarrow v} J_e$; in particular, every divergence-free circulation ($I_v = 0$ on $V$) satisfies Tellegen's cut–cycle orthogonality $\sum_{e \in E} J_e\,d\varphi(e) = 0$. If every internal vertex morphism preserves Cartan weight ($\sum_{e \to v} J_e = \sum_{e \leftarrow v} J_e$ for $v \in V_{\mathrm{int}}$), then $I_v = 0$ on $V_{\mathrm{int}}$ and $\sum_{v \in V_{\mathrm{ext}}} I_v = 0$ \cite{weyl1923}. At a trivalent vertex carrying twice-spins $j_1, j_2, j_3 \in \mathbb{N}$, a Clebsch–Gordan summand $j_3 = j_1 + j_2 - 2k$ ($0 \le k \le \min(j_1, j_2)$) exists if and only if $j_1 \le j_2 + j_3$, $j_2 \le j_1 + j_3$, $j_3 \le j_1 + j_2$ and $j_1 + j_2 + j_3$ is even.
2. *Spatial $3$-vectors, orthogonal cross product, canonical right-hand rule, and Hopf–Ampère linking.* Over every commutative ring $R$ there is an $R$-module isomorphism $\mathfrak{sl}_2(R) = \{X \in M_2(R) \mid \mathrm{tr}\,X = 0\} \cong R^3$, so the complement $V_1$ has rank $2^2 - 1 = 3$. The commutator $[X, Y] = XY - YX$ lies in $\mathfrak{sl}_2(R)$, satisfies $\mathrm{tr}(X[X,Y]) = \mathrm{tr}(Y[X,Y]) = 0$, the Jacobi identity, and the division-free operator identity
$$
[X, Y]^2 = \bigl((\mathrm{tr}(XY))^2 - \mathrm{tr}(X^2)\,\mathrm{tr}(Y^2)\bigr)\,I_2,
$$
while the adjoint representation $\widehat{u} \in \mathfrak{so}(3, R)$ satisfies $[\widehat{u}, \widehat{v}] = \widehat{u \times v}$, $u \cdot (u \times v) = v \cdot (u \times v) = 0$, and $|u \times v|^2 + (u \cdot v)^2 = |u|^2 |v|^2$. The Jimbo braiding operator $\check{R}(q)$ on $R^2 \otimes R^2$ (the fibre of $V_{\mathrm f} \otimes V_{\mathrm f}$) satisfies $(\check{R} - q)(\check{R} + q^{-1}) = 0$, the crossing skein difference $\check{R}(q) - \check{R}(q)^{-1} = (q - q^{-1})\,I_4$, and, under the Cartan quantum trace $\mathrm{tr}_q$ with diagonal $(q^2, 1, 1, q^{-2})$, the Hopf–Ampère clasp circulation identity
$$
\mathrm{tr}_q\bigl(\check{R}(q)^2 - \check{R}(q)^{-2}\bigr)
= (q + q^{-1})(q^2 + q^{-2})(q - q^{-1})
= q^4 - q^{-4};
$$
mirror inversion $(q, q^{-1}) \mapsto (q^{-1}, q)$ negates $h(q) = q - q^{-1}$, and over $K$ any $q > 1$ forces $h(q) > 0$, fixing a canonical right-handed clasp sign with no orientation convention.
3. *Tellegen gyrator, lossless magnetic coupling, Faraday–Lenz sign, and emergent inductance.* The $\mathrm{SU}_q(2)$ cap pairing $E_{\mathrm{std}}(q^{-1}) = \bigl(\begin{smallmatrix} 0 & 1 \\ -q^{-1} & 0 \end{smallmatrix}\bigr)$ decomposes over $K$ ($\mathrm{char}\,K \ne 2$; cleared by $2$ over $R$) into a Planck-step symmetric exchange and a skew-symmetric two-port gyrator:
$$
E_{\mathrm{std}}(q^{-1})
= \frac{1 - q^{-1}}{2}\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}
+ G_{\gamma(q)},
\qquad
G_\gamma = \begin{pmatrix} 0 & \gamma \\ -\gamma & 0 \end{pmatrix},
\quad
\gamma(q) = \frac{1 + q^{-1}}{2}.
$$
Over every commutative ring $R$, the gyrator constitutive law $v_0 = \gamma i_1$, $v_1 = -\gamma i_0$ dissipates identically zero instantaneous power, $i_0 v_0 + i_1 v_1 = i^{\mathsf{T}} G_\gamma i = 0$. Terminating port $2$ with a capacitive admittance $i_1 = -s C v_1$ eliminates $(v_1, i_1)$ ([Gröbner circuit elimination](#prop:kron-groebner-elimination)) to give the inductive port-$1$ relation
$$
v_0 = L_{\mathrm{eff}}\,s\,i_0, \qquad L_{\mathrm{eff}}(q, C) = \gamma(q)^2 C,
$$
whereas a symmetric coupler $v_0 = \alpha i_1$, $v_1 = +\alpha i_0$ yields $-\alpha^2 C s i_0$. Over $K$, whenever $q > 0$ and $C, C_1, C_2 > 0$, both the emergent inductance $L_{\mathrm{eff}}(q, C) > 0$ and the two-capacitor gyrator squared eigenfrequency $\omega_0^2 = (\gamma(q)^2 C_1 C_2)^{-1} > 0$ are strictly positive without primitive inductor elements.
4. *Non-abelian skein loop amplification.* On a graph with $V$ vertices, $E$ edges and $c$ connected components, the cycle rank $\beta_1 = E + c - V$ satisfies $\beta_1(K_{A+1}) = A(A - 1)/2$, giving $\beta_1(K_2) = 0$, $\beta_1(K_3) = 1$ and $\beta_1(K_4) = 3$. *Temperley–Lieb loop rule* \cite{temperley-lieb1971,kauffman-tlcat}: over every commutative ring $R$ with $q \in R^\times$, the cap $E_{\mathrm{std}}(q^{-1})$ of item 3 and the cup $\bigl(\begin{smallmatrix} 0 & -q \\ 1 & 0 \end{smallmatrix}\bigr)$ satisfy both zigzag identities, a cup closed by the cap has the value $-[2]_q$ with $[2]_q = q + q^{-1}$, and $\beta_1$ disjoint closed loops have the value $(-[2]_q)^{\beta_1}$. Over $K$, every $q > 0$ with $q \ne 1$ satisfies $[2]_q > 2$, $1 + \beta_1([2]_q - 1) \le [2]_q^{\beta_1}$, and on $K_4$ both strict super-additivity $1 + 3([2]_q - 1) < [2]_q^3$ and $[2]_q^3 > 8$.
