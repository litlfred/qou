Let $R$ be a commutative :refterm[ring]{#ring} with an invertible element $q$. The *colourless states* of six strands form the free module of rank $5$ with one basis vector for each planar matching of the six strands,

$$
  (05)(14)(23), \quad (05)(12)(34), \quad (03)(12)(45), \quad (01)(25)(34), \quad (01)(23)(45).
$$

The map $e_i$, for $i = 0, \dots, 4$, puts a cap and a cup on the strands $i$ and $i+1$, and a closed loop counts $q + q^{-1}$. A crossing acts by

$$
  \sigma_i = e_i - q^{-1}, \qquad \sigma_i^{-1} = e_i - q .
$$

The state $\Omega$, in which the strands $0,1,2$ are colourless and the strands $3,4,5$ are colourless, has the coordinates $\bigl( (q+q^{-1})^2 - 1,\; -(q+q^{-1}),\; 1,\; 1,\; -(q+q^{-1}) \bigr)$. The **:defterm[colour reading]{#colour-reading}** of a braid word $w$ between two colourless particles is the first coordinate of $w\,\Omega$, where the last letter of $w$ acts first.

The maps $e_i$ satisfy the Temperley–Lieb relations \cite{temperley-lieb1971,kauffman-lins1994}, so the crossings satisfy the braid relations and $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$. The state $\Omega$ is killed by $e_0, e_1, e_3, e_4$. Every $e_i$ with $i \ne 2$ has first coordinate zero, so the first coordinate is a multiple of the amplitude to find both particles colourless.
