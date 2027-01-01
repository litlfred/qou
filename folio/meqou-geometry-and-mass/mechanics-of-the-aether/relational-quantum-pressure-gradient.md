Let $K$ be a commutative ring, let $V$ and $W$ be finite sets carrying edge weights $\kappa : V \times V \to K$ and $\mu : W \times W \to K$, and let $(\Delta a)_A = \sum_{B \in V} \kappa_{AB}\,(a_B - a_A)$ and $Q_A(a) = -(\Delta a)_A\,a_A^{-1}$ be the graph Laplacian and [discrete quantum pressure](#prop:discrete-quantum-pressure) of Madelung \cite{madelung1927} and Bohm \cite{bohm1952}, where $x^{-1}$ denotes the inverse of a unit $x \in K^{\times}$. Two distinct relational cochains govern an amplitude $a : V \to K$ on directed vertex pairs $(A, B) \in V \times V$:

1. For a potential $\Phi : V \to K$, the difference $\Phi_B - \Phi_A$ is the **osmotic velocity $1$-cochain** (the logarithmic amplitude-ratio $1$-cochain when $a_A = \operatorname{exp}_q(\Phi_A)$, so that $\Phi_B - \Phi_A = \log_q(a_B / a_A)$), whose multiplicative counterpart is the **state-weight ratio** $r_a(A, B) := a_B\,a_A^{-1}$.
2. The difference of pressures
$$
  (\nabla_{\mathrm{rel}} Q)_{AB}(a) := Q_B(a) - Q_A(a)
$$
is the **discrete quantum-pressure gradient** (the negative of the discrete quantum force $1$-cochain). Unlike the first-order osmotic velocity $1$-cochain $\Phi_B - \Phi_A$, the second-order cochain $(\nabla_{\mathrm{rel}} Q)_{AB}$ depends on the graph weights $\kappa$; on the bulk of the $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ fusion half-line, the ratios $d_{n+1}/d_n$ vary with $n$ whereas $(\nabla_{\mathrm{rel}} Q)_{n,\,n+1} = 0$ for all $n \geq 1$.

On the three-strand braid group $B_3$, the two-dimensional reduced Burau representation acts on the $(2, 1)$ two-row irreducible summand of the Hecke algebra $H_3$ (projecting out the one-dimensional $(3)$ and $(1^3)$ summands) with quadratic Burau skein parameter $t \in K^{\times}$ satisfying $(\beta_i + t\,I_2)(\beta_i - I_2) = 0$; under the symmetric Hecke relation $(T_i - s)(T_i + s^{-1}) = 0$, with $s^2 = q$, this parameter is $t = s^2 = q$, whereas under the asymmetric relation $(T_i - q)(T_i + 1) = 0$ it is $t = q$.

**Proposition.**

*(a)* (*State-weight ratio $1$-cocycle and osmotic velocity $1$-cochain.*) For $a_A, a_B \in K^{\times}$ and $c \in K^{\times}$, the state-weight ratio satisfies $r_a(A, A) = 1$, $r_a(A, B)\,r_a(B, A) = 1$, $r_a(A, B)\,r_a(B, C) = r_a(A, C)$, $r_{ca}(A, B) = r_a(A, B)$, and
$$
  Q_A(a) = -\sum_{B \in V} \kappa_{AB}\,\bigl(r_a(A, B) - 1\bigr).
$$
On $V \times W$ with product amplitude $(a \otimes u)_{(A, A')} = a_A\,u_{A'}$, the ratio satisfies $r_{a \otimes u}\bigl((A, A'), (B, A')\bigr) = r_a(A, B)$ whenever $u_{A'} \in K^{\times}$, and $r_{a \otimes u}\bigl((A, A'), (A, B')\bigr) = r_u(A', B')$ whenever $a_A \in K^{\times}$. For every $\Phi : V \to K$ and $\lambda \in K$, the osmotic velocity $1$-cochain $\delta\Phi(A, B) := \Phi_B - \Phi_A$ satisfies $\delta\Phi(A, A) = 0$, $\delta\Phi(B, A) = -\delta\Phi(A, B)$, $\delta\Phi(A, B) + \delta\Phi(B, C) = \delta\Phi(A, C)$, and $\delta(\Phi + \lambda)(A, B) = \delta\Phi(A, B)$; for every map $\varepsilon : K \to K$ satisfying $\varepsilon(x + y) = \varepsilon(x)\,\varepsilon(y)$ with $\varepsilon(\Phi_A) \in K^{\times}$, the amplitude $a_X = \varepsilon(\Phi_X)$ satisfies $r_a(A, B) = \varepsilon\bigl(\delta\Phi(A, B)\bigr)$.

*(b)* (*Exact $1$-coboundary, scale invariance, and zero internal circulation.*) For all $A, B, C \in V$ and every $c \in K^{\times}$, the discrete quantum-pressure gradient satisfies $(\nabla_{\mathrm{rel}} Q)_{AA}(a) = 0$, $(\nabla_{\mathrm{rel}} Q)_{BA}(a) = -(\nabla_{\mathrm{rel}} Q)_{AB}(a)$, $(\nabla_{\mathrm{rel}} Q)_{AB}(a) + (\nabla_{\mathrm{rel}} Q)_{BC}(a) = (\nabla_{\mathrm{rel}} Q)_{AC}(a)$, and $(\nabla_{\mathrm{rel}} Q)_{AB}(c\,a) = (\nabla_{\mathrm{rel}} Q)_{AB}(a)$. Along every finite walk $v_0, v_1, \dots, v_m$ in $V$,
$$
  \sum_{k=0}^{m-1} (\nabla_{\mathrm{rel}} Q)_{v_k,\,v_{k+1}}(a) = Q_{v_m}(a) - Q_{v_0}(a),
$$
which vanishes whenever $v_m = v_0$.

*(c)* (*Stationary Bohm force balance and eigenvalue cancellation.*) If $-(\Delta a)_A + \Omega_A\,a_A = E\,a_A$ and $-(\Delta a)_B + \Omega_B\,a_B = E\,a_B$ with $a_A, a_B \in K^{\times}$, then $-(\nabla_{\mathrm{rel}} Q)_{AB}(a) = \Omega_B - \Omega_A$, independent of the global eigenvalue $E$.

*(d)* (*Subsystem decoupling and harmonic star--mesh invariance.*) On the Cartesian product graph $V \,\square\, W$ with edge weights $\kappa \,\square\, \mu$ and product amplitude $a \otimes u$, $(\nabla_{\mathrm{rel}} Q)_{(A, A'),\,(B, A')}(a \otimes u) = (\nabla_{\mathrm{rel}} Q)_{AB}(a)$ whenever $a_A, a_B, u_{A'} \in K^{\times}$, and $(\nabla_{\mathrm{rel}} Q)_{(A, A'),\,(A, B')}(a \otimes u) = (\nabla_{\mathrm{rel}} Q)_{A'B'}(u)$ whenever $a_A, u_{A'}, u_{B'} \in K^{\times}$. Under one-vertex [star--mesh elimination](#meqou-foundations:prop:kron-reduction) at $v \in V$ with $\kappa_{vv} = 0$, $D_v = \sum_{C \in V} \kappa_{vC} \in K^{\times}$, and $(\Delta a)_v = 0$, the reduced weights $\kappa'_{XY} = \kappa_{XY} + \kappa_{Xv}\kappa_{vY} D_v^{-1}$ on $V \setminus \{v\}$ satisfy $(\nabla_{\mathrm{rel}} Q')_{AB}(a) = (\nabla_{\mathrm{rel}} Q)_{AB}(a)$ for all $A, B \in V$.

*(e)* (*Symmetric-graph reciprocity and zero net monopole source.*) If $\kappa_{AB} = \kappa_{BA}$ for all $A, B \in V$, then $\sum_{A \in V} b_A\,(\Delta a)_A = \sum_{A \in V} a_A\,(\Delta b)_A$ for all $a, b : V \to K$. If in addition $a_A, b_A \in K^{\times}$ for all $A \in V$, then
$$
  \sum_{A \in V} a_A\,b_A\,\bigl(Q_A(b) - Q_A(a)\bigr) = 0
  \qquad\text{and}\qquad
  \sum_{A \in V} a_A\,Q_A(a) = 0.
$$

*(f)* (*Reduced Burau chiral transfer operator and quantum-pressure traces.*) Here $\hbar_q = 1 - q^{-1}$ (the aether convention). For $t, t^{-1} \in K$ with $t \cdot t^{-1} = 1$, define on $K^2$ the reduced Burau operators
$$
  \beta_1(t) = \begin{pmatrix} -t & 1 \\ 0 & 1 \end{pmatrix}, \qquad
  \beta_2(t) = \begin{pmatrix} 1 & 0 \\ t & -t \end{pmatrix}, \qquad
  \beta_2^{-1}(t^{-1}) = \begin{pmatrix} 1 & 0 \\ 1 & -t^{-1} \end{pmatrix},
$$
and the chiral transfer step $M(t, t^{-1}) := \beta_1(t)\,\beta_2^{-1}(t^{-1})$ representing $\sigma_1 \sigma_2^{-1} \in B_3$. Then $(\beta_i(t) + t\,I_2)(\beta_i(t) - I_2) = 0$ for $i \in \{1, 2\}$, $\beta_2(t)\,\beta_2^{-1}(t^{-1}) = I_2$, $\beta_1(t) \beta_2(t) \beta_1(t) = \beta_2(t) \beta_1(t) \beta_2(t)$,
$$
  M(t, t^{-1}) = \begin{pmatrix} 1 - t & -t^{-1} \\ 1 & -t^{-1} \end{pmatrix}, \qquad
  \Lambda^2 M(t, t^{-1}) = 1, \qquad
  M(t, t^{-1})^2 - \bigl(\operatorname{tr} M(t, t^{-1})\bigr)\,M(t, t^{-1}) + I_2 = 0,
$$
$M(1, 1)^3 = I_2$, $\operatorname{tr} M(t, t^{-1}) = 1 - (t + t^{-1})$, and the trace shift from the classical period-$3$ cycle satisfies
$$
  \operatorname{tr} M(t, t^{-1}) - \operatorname{tr} M(1, 1) = 2 - (t + t^{-1}) = -t\,(1 - t^{-1})^2.
$$
At $t = q$, $\operatorname{tr} M(q, q^{-1}) = 1 - [2]_q$ is the boundary quantum pressure $Q_0$ of $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ and $\operatorname{tr} M(q, q^{-1}) - \operatorname{tr} M(1, 1) = 2 - [2]_q = -q\,\hbar_q^2$ is the bulk quantum pressure $Q_{\mathrm{bulk}}$.

*(g)* (*Elliptic $q$-spiroid versus hyperbolic Arnold cat-map discriminant dichotomy.*) Over $K$, the characteristic discriminants of $M(t, t^{-1})$ and of its sign flip $M(-t, -t^{-1})$ factor as
$$
  \bigl(\operatorname{tr} M(t, t^{-1})\bigr)^2 - 4 = (t + t^{-1} + 1)\,(t + t^{-1} - 3),
  \qquad
  \bigl(\operatorname{tr} M(-t, -t^{-1})\bigr)^2 - 4 = (t + t^{-1} + 3)\,(t + t^{-1} - 1),
$$
with $M(-1, -1) = \begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix}$ the classical Arnold cat map. Over any strictly ordered commutative ring $L$, the bounds $2 \leq t + t^{-1} < 3$ imply $\bigl(\operatorname{tr} M(t, t^{-1})\bigr)^2 - 4 < 0$ (elliptic bounded-rotation regime), whereas $1 < t + t^{-1}$ implies $\bigl(\operatorname{tr} M(-t, -t^{-1})\bigr)^2 - 4 > 0$ (hyperbolic Anosov saddle regime).
