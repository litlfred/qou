*Descent to $M$.* Let $U$ be the group of real $2 \times 2$ matrices of positive determinant, an open set, and let $\widetilde\Gamma$ be the inverse image of $\Gamma$ in $\mathrm{SL}_2(\mathbb{R})$. The map $U \to M$ is a surjective submersion whose fibres are the orbits of $\widetilde\Gamma \cdot \mathbb{R}_{>0}$ acting by left multiplication. So the smooth functions on $M$ are the smooth functions $f$ on $U$ with $f(\gamma m) = f(m)$ for all $\gamma$ in this group. For a matrix $x$ put $(D_x f)(m) = f'(m)(m x)$. If $f$ is invariant, differentiate $f(\gamma m) = f(m)$ in the direction $m x$: this gives $f'(\gamma m)(\gamma m x) = f'(m)(m x)$, so $D_x f$ is invariant. Hence $D_x$ is a derivation of $C^\infty(M)$. Moreover
$$
  D_x D_y f(m) = f''(m)(m x, m y) + f'(m)(m x y),
$$
and $f''(m)$ is symmetric, so $[D_x, D_y] = D_{xy - yx}$. In particular $X$, $Y$, $V$ act on $C^\infty(M)$ with their brackets. The rest of the proof uses only this.

*The connection.* A torsion-free metric connection satisfies the Koszul formula
$$
  2g(\nabla_A B, C) = A\,g(B, C) + B\,g(A, C) - C\,g(A, B) + g([A,B],C) - g([B,C],A) + g([C,A],B),
$$
because on the right the derivatives can be written with $\nabla$ and all terms except $2g(\nabla_A B, C)$ cancel. The metric is nondegenerate, so there is at most one such connection. On left-invariant fields the three derivatives vanish, and what remains is the formula of the Lie algebra. On general fields put
$$
  \nabla_u v = u(v) + \nabla^{\mathfrak{sl}_2}_u v ,
$$
where $u(v)$ differentiates the coefficients of $v$ in the frame and the second term is the $C^\infty(M)$-bilinear extension of the connection of the Lie algebra. It is torsion-free and metric, so it is the Levi-Civita connection. If the coefficients of $v$ are constant, the first term is zero. So $\nabla$, and with it the curvature, $\mathrm{Ric}$, $\nabla^*\nabla$ and $\mathrm{curl}$, map left-invariant fields to left-invariant fields by the formulas of the Lie algebra. For any field, $\mathrm{div}(aX + bY + cV) = X(a) + Y(b) + V(c)$, because $\mathrm{tr}(\mathrm{ad}_u) = 0$ in $\mathfrak{sl}_2(\mathbb{R})$. This is zero for constant $a, b, c$. The field $V$ generates the fibre rotation because $\exp(\theta V)$ rotates unit tangent vectors by the angle $\theta$.

Items 1 and 2 are computations in the orthonormal frame $e_1 = X$, $e_2 = Y$, $e_3 = V/s$, for which
$$
  [e_1,e_2] = s\,e_3, \qquad [e_2,e_3] = -\tfrac1s\,e_1, \qquad [e_3,e_1] = -\tfrac1s\,e_2 .
$$
Put $\mu_1 = \mu_2 = \tfrac s2$ and $\mu_3 = -\tfrac s2 - \tfrac1s$. The Koszul formula gives $\nabla_{e_i}e_i = 0$ and
$$
  \nabla_{e_1}e_2 = \mu_1 e_3,\;\; \nabla_{e_1}e_3 = -\mu_1 e_2,\;\;
  \nabla_{e_2}e_3 = \mu_2 e_1,\;\; \nabla_{e_2}e_1 = -\mu_2 e_3,\;\;
  \nabla_{e_3}e_1 = \mu_3 e_2,\;\; \nabla_{e_3}e_2 = -\mu_3 e_1 ;
$$
for instance $2g(\nabla_{e_1}e_2, e_3) = s - (-\tfrac1s) + (-\tfrac1s) = s$.

*Item 1.* $\mathrm{ad}_V$ sends $X \mapsto -Y$, $Y \mapsto X$, $V \mapsto 0$, and $g_s(\mathrm{ad}_V X, Y) + g_s(X, \mathrm{ad}_V Y) = -1 + 1 = 0$, so $\mathrm{ad}_V$ is skew. Hence the right translations $\exp(tV)$, which are the flow of the left-invariant field $V$, are isometries: $V$ is Killing, $\nabla V$ is skew and $\mathrm{div}\,V = \mathrm{tr}\,\nabla V = 0$. From the table, $\nabla_V V = s^2\nabla_{e_3}e_3 = 0$. For the curl let $(\theta^1,\theta^2,\theta^3)$ be the coframe dual to $(e_1,e_2,e_3)$. For a left-invariant form $d\theta(A,B) = -\theta([A,B])$, so $d\theta^3 = -s\,\theta^1\wedge\theta^2$. With $V^\flat = s\,\theta^3$ and $\star(\theta^1\wedge\theta^2) = \theta^3$, it follows that $\star\,dV^\flat = -s^2\theta^3 = -s\,V^\flat$, that is $\mathrm{curl}\,V = -s\,V$; the equation for $V/s$ follows by linearity.

*Item 2.* Applying item 1 twice, $\mathrm{curl}\,\mathrm{curl}\,V = s^2 V$. For the Ricci curvature, $R(e_1,e_3)e_3 = -\nabla_{e_3}\nabla_{e_1}e_3 - \nabla_{[e_1,e_3]}e_3 = -\mu_1\mu_3\,e_1 - \tfrac1s\mu_2\,e_1$, since $\nabla_{e_3}e_3 = 0$ and $[e_1,e_3] = \tfrac1s e_2$. So $K(e_1,e_3) = -\mu_1\mu_3 - \mu_2/s = \tfrac{s^2}{4}$, likewise $K(e_2,e_3) = \tfrac{s^2}{4}$, and the same computation shows the off-diagonal entries $\mathrm{Ric}(e_3,e_1)$, $\mathrm{Ric}(e_3,e_2)$ vanish. Thus $\mathrm{Ric}(V) = \tfrac{s^2}{2}V$. Since $\nabla_{e_i}e_i = 0$, the rough Laplacian of a left-invariant field is $\nabla^*\nabla W = -\sum_i \nabla_{e_i}\nabla_{e_i}W$; for $W = e_3$ the table gives $\nabla_{e_1}\nabla_{e_1}e_3 = -\mu_1^2 e_3$, $\nabla_{e_2}\nabla_{e_2}e_3 = -\mu_2^2 e_3$ and $\nabla_{e_3}\nabla_{e_3}e_3 = 0$, so $\nabla^*\nabla V = (\mu_1^2 + \mu_2^2)V = \tfrac{s^2}{2}V$. As a check, the Weitzenböck identity gives $\Delta_H V = \nabla^*\nabla V + \mathrm{Ric}(V) = s^2 V = \mathrm{curl}\,\mathrm{curl}\,V$, as it must for a divergence-free field.

For item 3 write $u(t) = a(t)\,V$. Then $\mathrm{div}\,u = 0$ and $\nabla_u u = a^2\,\nabla_V V = 0$ by item 1, so with constant $p$ the equations reduce to $a'(t)\,V = \nu\,a(t)\,L V$. By items 1 and 2, $L_{\mathrm{Def}} V = -(s^2 - s^2)\,V = 0$, $L_H V = -s^2 V$ and $L_B V = -\tfrac{s^2}{2} V$. This gives $a' = 0$, $a' = -\nu s^2 a$ and $a' = -\tfrac{\nu s^2}{2} a$ respectively, with the stated solutions. Each $u(t)$ is a smooth multiple of the smooth field $V$ for all $t$.

*Item 4.* The connection was treated above. The other identities hold for all fields $z = aX + bY + cV$. In the frame both sides are sums of the second and first derivatives of $a$, $b$, $c$ along $X$, $Y$, $V$, and of $a, b, c$ themselves, with coefficients in $\mathbb{Z}[\tfrac12, s, s^{-1}]$. The second derivatives in different orders are related by $XY - YX = V$, $XV - VX = Y$ and $YV - VY = -X$, and after this both sides have the same coefficients. The reason is the usual one. The curvature is a tensor, because the terms in which a coefficient is differentiated twice add up to $[u, v] - uv + vu = 0$ applied to it. The codifferential of a two-form is $(\delta\beta)(w) = -\sum_i (\nabla_{e_i}\beta)(e_i, w)$. For $\beta = d z^\flat$ one has $\beta(u, v) = g(\nabla_u z, v) - g(\nabla_v z, u)$, and for the deformation tensor the sign is plus. The first term contributes $\nabla^*\nabla z$ to $\delta d(z^\flat)$ and $-\nabla^*\nabla z$ to $2\,\mathrm{div}\,\mathrm{Def}\,z$. The second term contributes the trace of $(u, v) \mapsto g(\nabla_u \nabla_w z - \nabla_{\nabla_u w} z, v)$ to both. When the two derivatives are exchanged, this trace becomes $g(\mathrm{Ric}\,z, w)$ plus the derivative of $\mathrm{div}\,z$ along $w$. This gives
$$
  \delta d(z^\flat) = (\nabla^*\nabla z + \mathrm{Ric}\,z + \mathrm{grad}\,\mathrm{div}\,z)^\flat, \qquad
  2\,\mathrm{div}\,\mathrm{Def}\,z = -\nabla^*\nabla z + \mathrm{Ric}\,z + \mathrm{grad}\,\mathrm{div}\,z .
$$
In dimension three $\delta d(z^\flat) = \star d \star d(z^\flat) = (\mathrm{curl}\,\mathrm{curl}\,z)^\flat$, and $d\delta(z^\flat) = -(\mathrm{grad}\,\mathrm{div}\,z)^\flat$. So $\Delta_H z = \mathrm{curl}\,\mathrm{curl}\,z - \mathrm{grad}\,\mathrm{div}\,z = \nabla^*\nabla z + \mathrm{Ric}\,z$. If $\mathrm{div}\,z = 0$, then $2\,\mathrm{div}\,\mathrm{Def}\,z = -(\Delta_H z - 2\,\mathrm{Ric}\,z)$. $\square$
