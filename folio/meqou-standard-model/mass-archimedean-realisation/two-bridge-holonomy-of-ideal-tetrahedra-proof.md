
We write $\cdot$ for the action of a matrix on vectors. For $g \in \mathrm{SL}_2(R)$ with the lower row $(\gamma, \delta)$ we have $P(g) = (\delta, -\gamma)$, so
$$
  [(m, 1), P(g)] = -(m \gamma + \delta) , \qquad [P(g), \infty] = \gamma , \qquad [(m, 1), \infty] = -1 , \qquad [(m,1),(m',1)] = m - m' . \tag{1}
$$

**The equations.** The [gluing equations](#prop:two-bridge-one-loop-torsion) give a recursion for the $x_i$:
$$
  x_{i+1} = x_i + 1 - \frac{x_i}{x_{i-1}} \quad (\ell_{i+1} = \ell_i), \qquad
  (x_{i+1} - x_i)(x_{i-1} - x_i) = x_{i-1}(x_i - 1)^2 \quad (\ell_{i+1} \ne \ell_i),
$$
with $x_2 = x_1 + 1$ or $x_2 = x_1 + (x_1 - 1)^2$ at the start, and $x_{n-1} = 0$ at the end. Some differences are units too. For $1 \le i \le n - 2$ this is so for $x_i - 1$, because $S_i$ has the shape $x_i^{\pm 1}$. For $2 \le i \le n - 2$ it is so for $x_{i-1} - x_i$, because of $I_i$. And $x_{n-1} - 1 = -1$ and $x_{n-2} - x_{n-1} = x_{n-2}$.

**Item 1.** The matrices $b_c$ fix $\infty$, so $b_c^{-1} g_i^c$ and $g_i^c$ have the same lower row $(\gamma, \delta)$. The vector $(\sigma, 1)$ is fixed by $b_c^{-1} g_i^c$, and the second entry of this equation is $\sigma \gamma + \delta = 1$.

Now let $c = \ell_i$ and $h = b_c^{-1} g_{i-1}^c$, the matrix of the outer strand above the crossing. From $g_i^c = g_{i-1}^{i^*} (g_{i-1}^c)^{-1} b_c$ we get
$$
  (g_i^c)^{-1} g_i^{i^*} = h , \qquad b_c^{-1} g_i^c = h \, \bigl( (g_{i-1}^c)^{-1} g_{i-1}^{i^*} \bigr)\, h^{-1} . \tag{2}
$$
So the middle strand below a crossing is the outer strand above it, and the new outer strand is the old middle strand, moved by $h$. For the fixed points this means
$$
  \mu_i = \sigma_{i-1}^{c} , \qquad h \cdot \mu_{i-1} = \sigma_i^{c} \quad \text{for } i \ge 2 . \tag{3}
$$
The two regions beside the middle strand give the same number $\mu_i \gamma + \delta$, since their matrices differ by a factor on the right that fixes the vector $(\mu_i, 1)$.

We show by induction on $i$ that this number is $x_i$, that the fixed vectors exist, and that the lower left entries $\gamma_i^L, \gamma_i^R$ of $g_i^L, g_i^R$ are units with
$$
  \gamma_i^{\ell_i} = r_i\, \gamma_i^{i^*} , \qquad r_1 = 1 - x_1 , \qquad r_i = \frac{x_{i-1} (1 - x_i)}{x_{i-1} - x_i} \quad (i \ge 2) . \tag{4}
$$
At the start $\gamma_0^L = \gamma_0^R = \pm (x_1 - 1)$, $\sigma_0^L = 0$ and $\sigma_0^R = -1$. This gives the number $x_1$ and (4) for $i = 1$. For $i \ge 2$ the rule for $g_i^c$ and the two equations $\mu_{i-1} \gamma + \delta = x_{i-1}$ give $\gamma_i^c = x_{i-1} (\gamma_{i-1}^{i^*} - \gamma_{i-1}^c)$.

Now let $a = \ell_{i+1}$, and let $a^*$ be the other side. The two equations of item 1 for the side $a$ give $(\mu_i - \sigma_i^{a})\, \gamma_i^{a} = x_i - 1$. We have $\mu_{i+1} = \sigma_i^{a}$ and $g_{i+1}^{a^*} = g_i^{a^*}$. So the number for $i + 1$ is
$$
  \sigma_i^a \gamma_i^{a^*} + \delta_i^{a^*} = x_i - (\mu_i - \sigma_i^a)\, \gamma_i^{a^*} = 1 + (x_i - 1) \Bigl( 1 - \frac{\gamma_i^{a^*}}{\gamma_i^{a}} \Bigr) .
$$
With (4) this is the recursion for $x_{i+1}$, and (4) for $i + 1$ follows. Each $r_i$ with $i \le n-1$ is a unit, so all lower left entries are units. By (2) the new outer strand fixes the vector $h \cdot (\mu_{i-1}, 1)$, whose second entry is the unit $x_{i-1}$; for $i = 1$ it fixes $h \cdot \infty$, whose second entry is $\gamma_0^c$. This gives $\sigma_i^c$. It is unique, because the lower left entry of the matrix is a unit.

By item 1 and (3) we also have, as vectors, $h \cdot (\mu_{i-1}, 1) = x_{i-1}\, (\sigma_i^c, 1)$.

**Item 2.** With (1), item 1 and (3) the brackets with $P(g)$ are

- in $N_i$: $[\mu_{i-1}, P] = -x_{i-1}$ and $[\mu_i, P] = -1$;
- in $S_i$: $[\sigma_i, P] = -1$ and $[\mu_i, P] = -x_i$;
- in $I_i$: $[\mu_{i-1}, P] = -x_{i-1}$ and $[\mu_i, P] = -x_i$.

In $I_i$ the region with the matrix $g_i^{i^*} = g_{i-1}^{i^*}$ lies beside the middle strand both above and below the crossing. All brackets of a point $m$ with $\infty$ are $-1$, and $[P(g), \infty]$ is the lower left entry of $g$, which is a unit. The cross-ratios in the table follow at once. The bracket of the first two points is a difference of fixed points. By item 1, $(\mu_i - \sigma_i^c)\, \gamma = x_i - 1$, and this is a unit. With (3) this covers $S_i$, and also $N_i$ and $I_i$, where the first two points are $\mu_{i-1}$ and $\mu_i = \sigma_{i-1}^{c}$.

**Item 3.** The matrices of the regions satisfy Dehn's relations at all crossings. At the closing strand this is the equation $x_{n-1} = 0$. The elements $\theta(F)$ are read from the diagram: $1$ if the way through the face goes over the strand, and otherwise the quotient in (b). Around each edge of $\mathcal{T}_D$ the product is $1$ by Dehn's relations.

For (c) we go through the face pairings of $\mathcal{T}_D$.

- *At one crossing.* From $N_i$ to $I_i$ we have $\theta(F) = 1$, and the two tetrahedra have the points $\mu_{i-1}, \mu_i, \infty$ in common. From $N_i$ to $S_i$ we have $\theta(F)^{-1} = h$. By (3) it carries $\mu_{i-1}$ to $\sigma_i^c$, it fixes $\mu_i$, and it carries $P(g_{i-1}^c) = (g_{i-1}^c)^{-1} \infty$ to $b_c^{-1} \infty = \infty$. From $S_i$ to $I_i$ the element is $h$, and $h^{-1}$ carries $\sigma_i^c$ to $\mu_{i-1}$, fixes $\mu_i$, and carries $P(g_i^c)$ to $P(g_i^{i^*})$ by (2).
- *Along the middle strand*, from a tetrahedron at the crossing $i$ to one at $i + 1$, and *along an outer strand*, from $S_i$ to $N_j$ for the next crossing $j$ on the same side: $\theta(F) = 1$. The two tetrahedra have three points in common. One of them is the fixed point of the strand, and the two others are $\infty$ and the point of the region beside it. Between the crossings $i$ and $j$ the outer strand and its region do not change.
- *At the first crossing* let $c = \ell_1$ and $h = b_c^{-1} g_0^c$. The middle matrix $(g_0^L)^{-1} g_0^R = b_R$ fixes $\infty$, so by (2) the point $h \cdot \infty$ is $\sigma_1^c$. This is (3) with $\infty$ in the place of $\mu_0$. The face of $S_1$ opposite $\infty$ is glued to $I_2$ or $N_2$ with $\theta(F) = h$, and $h^{-1}$ carries $\sigma_1^c,\, \mu_1,\, P(g_1^c)$ to $\infty,\, \mu_1,\, P(g_1^{1^*})$. The face of $S_1$ opposite $P(g_1^c)$ is glued to $N_t$, where $t$ is the first crossing with $\ell_t \ne \ell_1$. Here $\theta(F) = b_c^{-1} g_0^{1^*} = h\, (g_0^c)^{-1} g_0^{1^*}$, and its inverse carries $\sigma_1^c,\, \mu_1,\, \infty$ to $\infty,\, \sigma_0^{1^*} = \mu_t,\, P(g_0^{1^*})$, because $b_R$ carries $-1$ to $0$.
- *At the last crossing* let $c = \ell_{n-1}$ and $h = b_c^{-1} g_{n-2}^c$. Since $x_{n-1} = 0$, (1) says that $\mu_{n-1} = P(g)$ for both regions beside the middle strand. So the face of $N_{n-1}$ on the inner side is glued to the last tetrahedron on the middle strand above it, with $\theta(F) = 1$ and three common points. The face of $N_{n-1}$ opposite $\infty$ is glued to $S_t$, where $t$ is the last crossing with $\ell_t \ne c$. Here $\theta(F)^{-1} = h$ carries $\mu_{n-2},\, \mu_{n-1},\, P(g_{n-2}^c)$ to $\sigma_{n-1}^c,\, \mu_{n-1},\, \infty$. These are points of $S_t$, because $\sigma_{n-1}^L = \sigma_{n-1}^R$: by (4) with $x_{n-1} = 0$ both regions have the same $\gamma$, and $(\mu_{n-1} - \sigma)\, \gamma = -1$ on both sides.

The list of face pairings is finite for each kind of crossing, and the computer checks that it is complete. $\square$

**The example.** With $z = \omega - 1 = \omega^2$ we get $g_0^R = \begin{pmatrix} 1 & 1 \\ \omega^2 & \omega \end{pmatrix}$ and $g_1^L = g_0^R (g_0^L)^{-1} = \begin{pmatrix} 2 - \omega & 1 \\ \omega & \omega \end{pmatrix}$. So $P(g_0^R) = -\omega / \omega^2 = \omega^2$ (note that $\omega^3 = -1$) and $P(g_1^L) = -1$. The fixed points are $\mu_1 = \sigma_0^L = 0$, $\mu_2 = \sigma_1^R = -1$ and $\sigma_1^L = (1 - \omega)/\omega = -\omega$.
