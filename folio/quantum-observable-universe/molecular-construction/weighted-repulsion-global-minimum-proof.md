The energy depends on the configuration only through the inner products $g_{ij} = \langle p_i, p_j\rangle$, because $|p_i - p_j|^2 = 2 - 2 g_{ij}$ for unit vectors, and as a function of each $g_{ij}$ the term $w_i w_j (2 - 2g_{ij})^{-1/2}$ is convex. So the energy lies above each of its tangent planes. The certificate says that at $p^\circ$ this tangent plane is a multiple of $|\sum_i v_i p_i|^2$, a quantity that vanishes at $p^\circ$ and is never negative. The proof writes the inequality as an exact identity.

**One pair.** For positive numbers $d$ and $e$,

$$
  \frac1d - \frac1e = \frac{(d - e)^2 (d + 2e)}{2 d e^3} - \frac{d^2 - e^2}{2 e^3}.
$$

To check it, put both sides over $2de^3$. The left side becomes $2e^3 - 2de^2$. On the right, $(d-e)^2(d+2e) = d^3 - 3de^2 + 2e^3$, and subtracting $d(d^2 - e^2) = d^3 - de^2$ leaves $2e^3 - 2de^2$. The first term on the right is never negative and vanishes only at $d = e$.

**Summing the pairs.** Take $d = d_{ij}$, $e = e_{ij}$, multiply by $w_i w_j$ and sum over $i < j$. The certificate replaces $w_i w_j / e_{ij}^3$ by $\mu v_i v_j$, so

$$
  E(p) - E(p^\circ) = \sum_{i<j} w_i w_j \frac{(d_{ij} - e_{ij})^2 (d_{ij} + 2e_{ij})}{2 d_{ij} e_{ij}^3} - \frac{\mu}{2} \sum_{i<j} v_i v_j \big(d_{ij}^2 - e_{ij}^2\big).
$$

For unit vectors the diagonal terms $i = j$ vanish, so

$$
  \sum_{i<j} v_i v_j\, d_{ij}^2 = \tfrac12 \sum_{i,j} v_i v_j (2 - 2\langle p_i, p_j\rangle) = \Big(\sum_i v_i\Big)^2 - \Big|\sum_i v_i p_i\Big|^2 .
$$

The same holds for $p^\circ$, where the last term is $0$ because $\sum_i v_i p^\circ_i = 0$. Subtracting, the second sum above is $-|\sum_i v_i p_i|^2$, and this gives the identity of the statement. Both of its terms are nonnegative when $\mu \ge 0$ and the weights are positive, so $E(p) \ge E(p^\circ)$. If $E(p) = E(p^\circ)$, every term vanishes, so $d_{ij} = e_{ij}$ for all pairs. Two configurations with the same pairwise distances differ by an isometry fixing the origin, since the distances fix the inner products.

**Where a certificate comes from.** At a critical point of the energy on the product of spheres, the force on each $p_i$ is normal to the sphere: $\sum_{j \ne i} M_{ij}\, p_j = \lambda_i\, p_i$, with $M_{ij} = \tfrac12 w_i w_j / |p_i - p_j|^3$. Equivalently the symmetric matrix $Z$ with off-diagonal entries $M_{ij}$ and diagonal entries $-\lambda_i$ annihilates the three coordinate vectors $(p_{1,k}, \ldots, p_{N,k})$. When the vectors $p_i$ satisfy exactly one linear relation $\sum_i v_i p_i = 0$, as four vectors spanning space do, or three vectors on a great circle, the kernel of $Z$ has codimension at most one. Then $Z$ is a multiple of $v v^{\mathsf T}$, which is the certificate up to the factor $2$. Its off-diagonal entries are positive, and for $N \ge 3$ this forces the multiple to be positive.

**The four molecules.** For each geometry, the relation $\sum_i v_i p_i = 0$ is read off from the coordinates, and the proportionality $w_i w_j / e_{ij}^3 \propto v_i v_j$ is the equation defining the angle.

- $\mathrm{CH_4}$: equal weights and equal distances, and the four vertices of a regular tetrahedron centred at the origin sum to zero.
- $\mathrm{NH_3}$: the three bonds sum to $3c$ times the axis, so the lone pair has coefficient $-3c$. The bond–bond distance is $\sqrt3 \sin\theta$ and the bond–lone distance is $\sqrt{2 - 2c}$. The proportionality reads $q^2 (\sqrt3\sin\theta)^3 = -3c\,(2 - 2c)^{3/2}$, which squared and divided by $27(1-c)^3$ is the cubic $3q^4(1+c)^3 = 8c^2$ of the bond-angle table, with the sign condition $c < 0$.
- $\mathrm{H_2O}$: the bonds sum to $2\cos a$ times the axis and the lone pairs to $-2\cos b$ times it, so $v = (\cos b, \cos b, \cos a, \cos a)$. The distances are $2\sin a$, $2\sin b$ and $\sqrt{2 + 2\cos a\cos b}$, and the two independent ratios of the proportionality are the two equations $\partial E/\partial a = \partial E/\partial b = 0$ of the table.
- $\mathrm{C_2H_4}$: the two bonds sum to $-2\cos\frac\psi2$ times the double-bond direction. The distances are $2\cos\frac\psi4$ and $2\sin\frac\psi2$, and with $t = \psi/4$ the proportionality reads $4q\sin^3 t = \cos 2t$, the equation of the table.

In each case all $v_i$ are positive at the root that the table selects, so $\mu > 0$, and the first part of the proof applies. $\qquad\blacksquare$
