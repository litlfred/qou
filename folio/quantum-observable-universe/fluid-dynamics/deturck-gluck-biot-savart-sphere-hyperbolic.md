Let $M$ be either the unit $3$-sphere $S^3$, viewed as the group of unit quaternions, or hyperbolic $3$-space $H^3$, viewed as the upper half-space $\{(w, s) : w \in \mathbb{C},\ s > 0\}$ with the group law $(w, s)(w', s') = (w + s w', s s')$. Write a vector field $V$ on $M$ as a map $M \to \mathbb{R}^3$ in the left-invariant orthonormal frame, and take $\nabla$, $\operatorname{div}$, $\operatorname{curl}$, $C^n$ and $L^2$ with respect to the Riemannian metric and volume of $M$; $d$ is the Riemannian distance. For a field $V$ put
$$
  \mathrm{BS}(V)(y) = \int_M P_{x \to y} V(x) \times \phi'\bigl(d(x, y)\bigr)\, \nabla_y d(x, y)\, dx,
  \qquad
  \varphi_V(y) = \int_M \operatorname{div} V(x)\, \phi_0\bigl(d(x, y)\bigr)\, dx ,
$$
where $P_{x \to y}$ is parallel transport along the geodesic and
$$
  \begin{aligned}
  &S^3\colon && \phi(\alpha) = -\frac{\pi - \alpha}{4\pi^2 \sin\alpha}, && \phi_0(\alpha) = -\frac{(\pi - \alpha)\cot\alpha}{4\pi^2}, \\
  &H^3\colon && \phi(\alpha) = -\frac{1}{4\pi \sinh\alpha}, && \phi_0(\alpha) = -\frac{\coth\alpha}{4\pi} .
  \end{aligned}
$$
On $S^3$ put also, with $\phi_1(\alpha) = -\alpha(2\pi - \alpha)/(16\pi^2)$ and the field values read in the left-invariant frame (left translation),
$$
  \mathrm{BS}_L(V)(y) = \int_{S^3} V(x) \times \phi_0'\bigl(d(x, y)\bigr) \nabla_y d(x, y)\, dx - \frac{1}{4\pi^2} \int_{S^3} V(x)\, dx + 2\, \nabla_y \int_{S^3} \bigl\langle V(x), \phi_1'\bigl(d(x, y)\bigr) \nabla_y d(x, y) \bigr\rangle\, dx .
$$

1. *(The $3$-sphere.)* Let $1 \le n \le \infty$ and let $V$ be a field of class $C^n$ on $S^3$. Then $\mathrm{BS}(V)$ is of class $C^n$ and in $L^2$; $\operatorname{div} \mathrm{BS}(V) = 0$; $\mathrm{BS}(V) = 0$ if $V = \nabla f$ for a $C^1$ function $f$; $\varphi_V$ is of class $C^1$ and
$$
  \operatorname{curl} \mathrm{BS}(V) = V - \nabla \varphi_V ,
$$
so $\operatorname{curl} \mathrm{BS}(V) = V$ if $\operatorname{div} V = 0$; and $\mathrm{BS}_L(V) = \mathrm{BS}(V)$. Moreover, let $A$ map fields to fields so that, for smooth fields $V, W$ and smooth functions $f$: $A(V + W) = A(V) + A(W)$, $A(V)$ is of class $C^1$, $\operatorname{div} A(V) = 0$, $A(\nabla f) = 0$, and $\operatorname{curl} A(V) = V$ whenever $\operatorname{div} V = 0$. Then $A(V) = \mathrm{BS}(V)$ for every smooth $V$.

2. *(Hyperbolic space.)* Let $1 \le n \le \infty$ and let $V$ be a field of class $C^n$ with compact support on $H^3$. Then $\mathrm{BS}(V)$ is of class $C^n$; $\operatorname{div} \mathrm{BS}(V) = 0$; $\mathrm{BS}(V) = 0$ if $V = \nabla f$ for a $C^1$ function $f$; and $\varphi_V$ is of class $C^1$ with $\operatorname{curl} \mathrm{BS}(V) = V - \nabla \varphi_V$. If moreover $\operatorname{div} V = 0$, then $\mathrm{BS}(V)$ is in $L^2$, $\operatorname{curl} \mathrm{BS}(V) = V$, and every $C^1$ field $W$ in $L^2$ with $\operatorname{div} W = 0$ and $\operatorname{curl} W = V$ equals $\mathrm{BS}(V)$.

This is Theorem 2 of DeTurck and Gluck \cite{deturck-gluck2008} for fields of class $C^n$, $n \ge 1$, rather than smooth fields, with the identity $\operatorname{curl} \mathrm{BS}(V) = V - \nabla\varphi_V$ of their proof stated for all $V$. On $S^3$ it is their statement. On $H^3$ the announcement \cite{deturck-gluck2008} asserts finite energy for every smooth compactly supported $V$, and that the four properties (finite energy, no divergence, vanishing on gradients, inverting the curl on fields without divergence) determine the operator on all such fields. In their full paper \cite{deturck-gluck-electrodynamics2008}, §3, DeTurck and Gluck note that $\mathrm{BS}(V)$ is not in general in $L^2$ on $H^3$ and that the characterisation there is open, and they characterise the operator instead by Maxwell's equation and decay at infinity. Here both are stated only for $\operatorname{div} V = 0$, and two further facts, proved alongside, show that the restriction is needed:

- some smooth field $V$ with compact support on $H^3$ has $\mathrm{BS}(V) \notin L^2$;
- there is an operator $A$ on fields on $H^3$, additive on smooth compactly supported fields and commuting with real scalars, such that for every smooth compactly supported $V$: $A(V)$ is smooth with $\operatorname{div} A(V) = 0$, $A(V) = 0$ if $V$ is the gradient of a smooth function, and $A(V) = \mathrm{BS}(V)$ (so $A(V) \in L^2$ and $\operatorname{curl} A(V) = V$) if $\operatorname{div} V = 0$; yet $A(V) \ne \mathrm{BS}(V)$ for some smooth compactly supported $V$.
