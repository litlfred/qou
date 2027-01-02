Let $n \ge 1$, let $0 < \theta < \pi/n$, and put $s = e^{i\theta}$ and $t = s^2$. Write
$$
  [n] = \frac{\sin n\theta}{\sin\theta} .
$$

*Let $L$ be the closure of a braid on $n$ strands, and let $\nabla_L$ be its [Conway polynomial](#prop:positive-braid-genus). Then*
$$
  [n] \cdot \bigl|\nabla_L(s - s^{-1})\bigr| \;\le\; 2^{\,n-1} .
$$

The bound is Theorem 7.4 of \cite{stoimenow2006}, which has the same proof.

*For a knot $K$ with Alexander polynomial $\Delta_K$, normalised by $\Delta_K(1) = 1$ and $\Delta_K(t^{-1}) = \Delta_K(t)$, this is a bound for $|\Delta_K(t)|$. At $\theta = \pi/(n+1)$ the number $[n]$ is $1$, so*
$$
  \bigl|\Delta_K\bigl(e^{2\pi i/(n+1)}\bigr)\bigr| \;\le\; 2^{\,n-1}
$$
*for every knot $K$ that is the closure of a braid on $n$ strands.*

The left side is computed from the knot, and the right side depends only on the number of strands. So if $[n]\,|\Delta_K(t)| > 2^{\,n-1}$ at one point of this arc of the unit circle, the knot needs more than $n$ strands.

*Example.* The figure-eight knot has $\Delta = 3 - t - t^{-1}$, which is $3 - 2\cos(2\pi/5) = 2.38\ldots$ at $t = e^{2\pi i/5}$. The Alexander polynomial of a connected sum is the product. The sum of three figure-eight knots therefore has the value $13.5\ldots > 2^3$, and it is not the closure of a braid on four strands.

*Four strands.* At $n = 4$ and $t = e^{2\pi i/5}$ the bound is $8$. A knot can come near to it. The closure of
$$
  \sigma_3^{-1}\sigma_1^{-1}\sigma_2\,\sigma_1^{-2}\sigma_3^{-1}\sigma_2^{-2}\sigma_3^{2}\,\sigma_2^{-1}\sigma_1^{-2}\sigma_2^{-2}
$$
is a knot, and its value is $\Delta(e^{2\pi i/5}) = 2 + 3\varphi = 6.854\ldots$, where $\varphi = (1 + \sqrt5)/2$.

For $n = 3$ the bound at $t = i$ is $4$. The [special values of closed three-strand braids](#prop:alexander-values-of-closed-three-braids) give the better bound $3$ there.
