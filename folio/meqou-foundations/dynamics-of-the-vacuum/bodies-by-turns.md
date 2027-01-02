Let $\mathbf{C}$ be a braided monoidal category. A :defterm[body]{#body-of-strands} is a list of strands together with a braid that joins them. Write $M$ for the [full turn](#def:braid-depth) of two neighbouring strands, and $M_{12}$, $M_{23}$ for the full turns of the first two and the last two of three strands.

1. Let $X$ and $Y$ be strands and $g$ an integer. The :defterm[body of rung $g$]{#rung-body} on $X$ and $Y$ is $X$ and $Y$ joined by $g$ full turns, $M^g$. For $g < 0$ the turns go the other way, and for $g = 0$ the strands are not joined.
2. Let $Y$ be a strand. The :defterm[body of rung $g$ with an extra strand]{#rung-body-extra-strand} on $Y$ is three copies of $Y$. The first two are joined by $M^g$, and then the third is joined to the second by a single crossing, positive or negative. Its braid is $\sigma_0^{2g}\sigma_1^{\pm 1}$.
3. Let $X$, $Y$ and $Z$ be strands. The :defterm[commutator body]{#commutator-body} on them is $X$, $Y$ and $Z$ joined by
$$
  M_{12}\, M_{23}\, M_{12}^{-1}\, M_{23}^{-1} .
$$

The first and third braids are pure, so they act whatever the strands are. The third has depth at least two. The second is not pure: it exchanges two strands, which is why it needs copies of one strand.
