
We write $\cdot$ for the action of a matrix on vectors. For $g \in \mathrm{SL}_2(R)$ with the lower row $(\gamma, \delta)$ we have $P(g) = (\delta, -\gamma)$, so
$$
  [(m, 1), P(g)] = -(m \gamma + \delta) , \qquad [P(g), \infty] = \gamma , \qquad [(m, 1), \infty] = -1 , \qquad [(m,1),(m',1)] = m - m' . \tag{1}
$$

**The equations.** The [gluing equations](#prop:two-bridge-one-loop-torsion) give a recursion for the $x_i$:
$$
  x_{i+1} = x_i + 1 - \frac{x_i}{x_{i-1}} \quad (\ell_{i+1} = \ell_i), \qquad
  (x_{i+1} - x_i)(x_{i-1} - x_i) = x_{i-1}(x_i - 1)^2 \quad (\ell_{i+1} \ne \ell_i),
$$
with $x_2 = x_1 + 1$ or $x_2 = x_1 + (x_1 - 1)^2$ at the start, and $x_{n-1} = 0$ at the end. Also $x_i - 1$ is a unit for $i \le n - 2$, because $x_1 - 1$ and the numbers $1 - z$ for the shapes at the crossings are units. By this recursion all strands between the crossings have parabolic matrices whose lower left entry is a unit. So they fix exactly one vector of the form $(m, 1)$. This is a computation with the matrices level by level, and the computer checks it.

**Item 1.** The matrices $b_c$ fix $\infty$, so $b_c^{-1} g_i^c$ and $g_i^c$ have the same lower row $(\gamma, \delta)$. The vector $(\sigma, 1)$ is fixed by $b_c^{-1} g_i^c$, and the second entry of this equation is $\sigma \gamma + \delta = 1$.

Now let $c = \ell_i$ and $h = b_c^{-1} g_{i-1}^c$, the matrix of the outer strand above the crossing. From $g_i^c = g_{i-1}^{i^*} (g_{i-1}^c)^{-1} b_c$ we get
$$
  (g_i^c)^{-1} g_i^{i^*} = h , \qquad b_c^{-1} g_i^c = h \, \bigl( (g_{i-1}^c)^{-1} g_{i-1}^{i^*} \bigr)\, h^{-1} . \tag{2}
$$
So the middle strand below a crossing is the outer strand above it, and the new outer strand is the old middle strand, moved by $h$. For the fixed points this means
$$
  \mu_i = \sigma_{i-1}^{c} , \qquad h \cdot \mu_{i-1} = \sigma_i^{c} \quad \text{for } i \ge 2 . \tag{3}
$$
The two regions beside the middle strand give the same number $\mu_i \gamma + \delta$, since their matrices differ by a factor on the right that fixes the vector $(\mu_i, 1)$. That this number is $x_i$ follows by induction on $i$: with (3) the number for $i + 1$ is computed from those for $i$ and $i - 1$, and the result is the recursion above.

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
- *At the first and at the last crossing* some corners have been collapsed, and their faces are glued further. At the first crossing $\theta(F)$ is $1$ or $b_{\ell_1}^{-1} g_0^{1^*}$, and the points agree because $\sigma_0^L = 0$ and $\sigma_0^R = -1$ are known. At the last crossing we use that $x_{n-1} = 0$ and (1) give $\mu_{n-1} = P(g)$ for both regions beside the middle strand.

The list of face pairings is finite for each kind of crossing, and the computer checks that it is complete. $\square$

**The example.** With $z = \omega - 1 = \omega^2$ we get $g_0^R = \begin{pmatrix} 1 & 1 \\ \omega^2 & \omega \end{pmatrix}$ and $g_1^L = g_0^R (g_0^L)^{-1} = \begin{pmatrix} 2 - \omega & 1 \\ \omega & \omega \end{pmatrix}$. So $P(g_0^R) = -\omega / \omega^2 = \omega^2$ and $P(g_1^L) = -1$. The fixed points are $\mu_1 = \sigma_0^L = 0$, $\mu_2 = \sigma_1^R = -1$ and $\sigma_1^L = (1 - \omega)/\omega = -\omega$.
