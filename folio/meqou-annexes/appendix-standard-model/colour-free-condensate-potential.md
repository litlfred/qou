[The colour-free projector](#meqou-foundations:prop:split-bundle-block-neutral-projector) can be the value of a field at a local minimum of an $\mathrm{SO}(10)$-invariant potential of degree four. This is a computation in exact integers, not a Lean proof.

Let $\varphi$ be a four-form on $\mathbb{R}^{10}$, with $210$ components, and let $\gamma_1, \ldots, \gamma_{10}$ be the generators of the Clifford algebra, with $\gamma_a^2 = 1$. They act on the sets of strands by adding and removing strands. On the $16$ sets with an odd number of strands put
$$
M = \tfrac14\Bigl(1 - \sum_{a<b<c<d} \varphi_{abcd}\,\gamma_a\gamma_b\gamma_c\gamma_d\Bigr), \qquad
Q_{ab} = \sum_{c,d,e} \varphi_{acde}\,\varphi_{bcde} \ \text{without its trace part},
$$
$$
V(\varphi) = \operatorname{tr}\,(M^2 - M)^2 - \kappa\,\Bigl(|Q|^2 - \tfrac{1152}{5}\,|\varphi|^2\Bigr), \qquad |\varphi|^2 = \sum_{a<b<c<d} \varphi_{abcd}^2, \quad |Q|^2 = \sum_{a,b} Q_{ab}^2 .
$$
For $\varphi_0 = \tfrac12\,\omega \wedge \omega$, with $\omega$ the sum of the area forms of the three colour planes, $M$ is the projector $P$.

- *The first term alone.* It is never negative and vanishes at $\varphi_0$, where $M^2 = M$. But it does not single out $\varphi_0$. Besides the ${{ qou.computations.standard_model.colour-free-condensate.data.dim_orbit }}$ directions of its $\mathrm{SO}(10)$ orbit there are ${{ qou.computations.standard_model.colour-free-condensate.data.flat_directions_beyond_the_orbit_at_kappa_zero }}$ more along which it stays zero to second order.
- *Both terms.* The coefficient $\tfrac{1152}{5}$ makes $\varphi_0$ a critical point for every $\kappa$. For $\kappa > 0$ the second term raises $V$ along all of the extra directions, by the same amount. For $0 < \kappa < \tfrac{5}{2304}$ the second derivative at $\varphi_0$ is positive in every direction that is not along the orbit. So $\varphi_0$ is a strict local minimum up to $\mathrm{SO}(10)$.
- *Bounded below.* This holds for $\kappa < \tfrac{5}{6912}$ and fails for $\kappa > \tfrac{5}{6912}$. The fourth-order part of the first term is at least $\tfrac{1}{16}|\varphi|^4$, and $|Q|^2 \le \tfrac{432}{5}|\varphi|^4$, because the eigenvalues of $\sum_{c,d,e}\varphi_{acde}\varphi_{bcde}$ lie between $0$ and $6|\varphi|^2$ and add up to $24|\varphi|^2$. Both bounds are reached at a single product $e_1 \wedge e_2 \wedge e_3 \wedge e_4$. For $\kappa > \tfrac{5}{6912}$ the potential falls without limit along its multiples.
- *Other potentials.* The direction of $\varphi_0$ does not depend on the exact form of $V$. The four-forms that the left--right group fixes are spanned by $\omega \wedge \omega$ and the volume form of the four isospin directions. The conjugate exchange fixes the first and reverses the second. So every invariant potential is even in the second, and for $0 < \kappa < \tfrac{5}{2304}$ the minimum moves only along the line of $\omega \wedge \omega$ when the potential changes a little.

Whether $\varphi_0$ is the lowest point of $V$ overall, for $\kappa$ below $\tfrac{5}{6912}$, is not shown here. Nor is there a reason yet why nature should have this field.
