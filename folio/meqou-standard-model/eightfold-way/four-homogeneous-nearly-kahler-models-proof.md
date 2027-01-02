**Item 1.** In each case $G$ acts transitively, and the tensors at the base point are invariant under $H$. So they give invariant tensors on the whole space. It is enough to prove $(\nabla_v J) v = 0$ and $\nabla J \ne 0$ at the base point. We do this with Koszul's formula in a chart.

*$S^3 \times S^3$.* The stabiliser is trivial. Let $[\cdot, \cdot]$ be the bracket of $\mathfrak{su}(2) \oplus \mathfrak{su}(2)$. The scalar product of $\mathbb{R}^3$ is invariant under it. The identities follow from this and from the formulas for $g$ and $J$, by a direct computation.

*$S^6$.* The group $G_2$ preserves the scalar product and the vector product, because $\varphi$ determines both. It acts transitively on the unit vectors: let $p$, $q$ be unit vectors with $1 + 2\, p \cdot q \ge 0$. Then a conjugation $v \mapsto a v a^{-1}$ with an octonion $a$ for which $a^3$ is real is in $G_2$, and for a suitable such $a$ it moves $p$ to $q$. Any two unit vectors are joined by two such steps. In the central projection $(t, v) \mapsto v/t$ of the half sphere around $e_1$, the first derivatives of the metric are zero at the centre. The derivative of $J$ in the direction $X$ is $v \mapsto X \times v$, without the component along $e_1$. It is alternating in $X$ and $v$, and it is not $0$.

*$\mathbb{CP}^3$ and the flags.* Let the weights of an invariant metric and the factors $\pm i$ of an invariant $J$ on the summands be free. Koszul's formula gives $\nabla J$ as a function of them. For the values in the statement, $(\nabla_X J) v$ is an alternating expression in $X$ and $v$, and it is not $0$. For $\mathbb{CP}^3$ its components are
$$
  2i (X_1 v_2 - X_2 v_1) , \qquad i (X_0 \bar v_2 - v_0 \bar X_2) , \qquad i (v_0 \bar X_1 - X_0 \bar v_1) .
$$

**Item 2.** An invariant structure is known from its tensors at the base point, and these are invariant under $H$.

*$S^6$.* The group $\mathrm{SU}(3)$ acts on the tangent space $\mathbb{C}^3$. The invariant scalar products are the multiples of the standard one, and the invariant maps $J$ with $J^2 = -1$ that preserve it are $\pm i$. So the structure is the given one, up to scale and sign.

*The flags.* The diagonal matrices act on the three entries by three different characters. So an invariant metric has three weights $x, y, z > 0$, and an invariant $J$ has three factors $a i, b i, c i$ with $a, b, c = \pm 1$. The equation $(\nabla_v J) v = 0$ gives
$$
  (b - c)(x - y - z) = (a + c)(x - y + z) = (a - b)(x + y - z) ,
$$
and strictness says that this number is not $0$. If $b = c$ or $a = -c$ or $a = b$, it would be $0$. So $b = -a$ and $c = a$. Then $-(x - y - z) = x - y + z = x + y - z$, and this gives $x = y = z$.

*$\mathbb{CP}^3$.* The stabiliser acts on $\mathbb{C} \oplus \mathbb{C}^2$ with two irreducible summands that are not isomorphic. On $\mathbb{C}^2$ the factor $\mathrm{U}(1)$ acts as well, so an invariant $J$ is $\pm i$ there. So there are two weights $x, y > 0$ and two factors $ai$, $bi$. The equation is $2b(x - y) = x(a - b)$, and strictness is $x(a - b) \ne 0$. So $b = -a$ and $y = 2x$.

*$S^3 \times S^3$.* By [the algebra of the pair](#prop:nearly-kahler-pairs-of-dimension-six), item 2 in dimension $0$, the tensors are the standard ones up to a scale, a sign and an automorphism $\rho$ of the Lie algebra of the second factor. Every such $\rho$ is a rotation of $\mathbb{R}^3$, so it is the conjugation by an element $u$ of $\mathrm{SU}(2)$. The map $(p, q) \mapsto (p, u q u^{-1})$ is then the homothety that we need. $\square$
