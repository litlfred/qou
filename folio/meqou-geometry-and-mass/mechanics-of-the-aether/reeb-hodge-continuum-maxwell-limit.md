Let $R$ be a commutative ring, and let
$$
C^0(V) \xrightarrow{\;d_0\;} C^1(E) \xrightarrow{\;d_1\;} C^2(F) \xrightarrow{\;d_2\;} C^3(C)
$$
be a finite three-dimensional cochain complex of free $R$-modules with $d_1 d_0 = 0$ and $d_2 d_1 = 0$, equipped with primal-to-dual constitutive operators $\star_1 \in M_E(R)$ (edge capacitance) and $\star_2 \in M_F(R)$ (face reluctance, $\star_2^{\mathsf{T}} = \star_2$) and the standard Euclidean pairings $\langle u, v \rangle_E = \sum_{e \in E} u_e v_e$ and $\langle G, H \rangle_F = \sum_{f \in F} G_f H_f$; for the graph case $C^0(V) \to C^1(E)$ see \cite{weyl1923,dorfler-bullo2013}.

1. *Discrete Bianchi laws and gauge invariance.* For any vertex potential $\varphi \in C^0(V)$ and edge potential $A \in C^1(E)$ with rate $\dot{A} \in C^1(E)$, put $B := d_1 A$, $E_{\mathrm{field}} := -d_0\varphi - \dot{A}$, and $\dot{B} := d_1\dot{A}$. Then
$$
d_2 B = 0, \qquad d_1 E_{\mathrm{field}} + \dot{B} = 0,
$$
and for every $\chi, \dot{\chi} \in C^0(V)$ the gauge transformation $\varphi' = \varphi - \dot{\chi}$, $A' = A + d_0\chi$, $\dot{A}' = \dot{A} + d_0\dot{\chi}$ leaves both $B$ and $E_{\mathrm{field}}$ invariant.
2. *Charge continuity and exact discrete Poynting balance.* Whenever $d_1^{\mathsf{T}}(\star_2 B) - \star_1\dot{E}_{\mathrm{field}} = J$ and $d_1 E_{\mathrm{field}} + \dot{B} = 0$, the vertex charge rate $\dot{\rho} := d_0^{\mathsf{T}}(\star_1\dot{E}_{\mathrm{field}})$ satisfies dynamic Kirchhoff continuity $\dot{\rho} + d_0^{\mathsf{T}} J = 0$, the discrete curl satisfies $\langle E_{\mathrm{field}}, d_1^{\mathsf{T}} H \rangle_E - \langle d_1 E_{\mathrm{field}}, H \rangle_F = 0$ for every $H \in C^2(F)$, and the discrete electromagnetic power identity
$$
\langle E_{\mathrm{field}},\, \star_1\dot{E}_{\mathrm{field}} \rangle_E + \langle B,\, \star_2\dot{B} \rangle_F = -\langle E_{\mathrm{field}},\, J \rangle_E
$$
holds identically at every cell spacing.
3. *Exact quartic second-difference identity.* For every quartic polynomial $P(x) = \sum_{k=0}^{4} c_k x^k \in R[x]$ with formal second derivative $P''(x) = 2c_2 + 6c_3 x + 12c_4 x^2$ and every step $a \in R$,
$$
P(x + a) - 2P(x) + P(x - a) = a^2 P''(x) + 2c_4 a^4.
$$
4. *Uniaxial Reeb Hodge stars and $O(a^2)$ continuum wave scaling.* Over a field $K$ with nonzero parameters $\varepsilon_0, \mu_0, \gamma, a, q \in K^\times$ on an orthorhombic cell lattice of transverse spacing $a_\perp = a$ and Reeb-fibre spacing $a_\parallel = a/q$, the primal-to-dual cell ratios $\star_{1,\parallel} = \varepsilon_0 a^2/(a/q)$ and $\star_{1,\perp} = \varepsilon_0 (a^2/q)/a$ satisfy
$$
\star_{1,\parallel} = q\varepsilon_0 a, \qquad
\star_{1,\perp} = q^{-1}\varepsilon_0 a, \qquad
\frac{\star_{1,\parallel}}{\star_{1,\perp}} = q^2
$$
(reducing to $1$ at $q = 1$). Under Tellegen gyrator scaling $\mu_0\varepsilon_0 = \gamma^2/a^2$ with phase speed $c_{\mathrm{light}} := a/\gamma$, the face-to-edge Hodge ratios satisfy $\star_{2,\parallel}/\star_{1,\perp} = c_{\mathrm{light}}^2/a^2$ and $\star_{2,\perp}/\star_{1,\perp} = q^2 c_{\mathrm{light}}^2/a^2$, and on every separable quartic field $U(x,y,z) = P_x(x) + P_y(y) + P_z(z)$ the discrete Reeb Laplacian $\Delta_{a,q}^{\mathrm{Reeb}} U := a^{-2}(\delta_x^2 U + \delta_y^2 U + q^2\delta_z^2 U)$ satisfies
$$
\Delta_{a,q}^{\mathrm{Reeb}} U(x,y,z) - \bigl(\partial_x^2 + \partial_y^2 + q^2\partial_z^2\bigr) U(x,y,z) = 2\bigl(c_{4,x} + c_{4,y} + q^2 c_{4,z}\bigr)\,a^2,
$$
reducing to the isotropic continuum Laplacian $\partial_x^2 + \partial_y^2 + \partial_z^2$ at $q = 1$ with zero truncation error on all cubic polynomials.

Item 1 transforms the gauge field alone. A charged amplitude couples to it through a twisted Laplacian, with one unit $U_e$ per edge, and the multiplicative form $U_{AB} \mapsto g_A U_{AB} g_B^{-1}$, $a \mapsto g a$ of the gauge transformation leaves its quantum pressure unchanged ([twisted discrete quantum pressure](#prop:twisted-discrete-quantum-pressure)).
