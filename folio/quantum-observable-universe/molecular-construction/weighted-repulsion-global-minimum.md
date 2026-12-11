*Let $p_1, \ldots, p_N$ be unit vectors with positive weights $w_i$, and let $E(p) = \sum_{i<j} w_i w_j / |p_i - p_j|$ be their repulsion energy. Suppose a configuration $p^\circ$ admits a* certificate: *a number $\mu \ge 0$ and coefficients $v_1, \ldots, v_N$ with*

$$
  \sum_i v_i\, p^\circ_i = 0, \qquad \frac{w_i w_j}{|p^\circ_i - p^\circ_j|^3} = \mu\, v_i v_j \quad (i \ne j).
$$

*Then for every configuration $p$ of distinct unit vectors, with $d_{ij} = |p_i - p_j|$ and $e_{ij} = |p^\circ_i - p^\circ_j|$,*

$$
  E(p) - E(p^\circ) = \sum_{i<j} w_i w_j\, \frac{(d_{ij} - e_{ij})^2\, (d_{ij} + 2 e_{ij})}{2\, d_{ij}\, e_{ij}^3} \;+\; \frac{\mu}{2} \Big|\sum_i v_i\, p_i\Big|^2 \;\ge\; 0 .
$$

*So $p^\circ$ is a global minimum of $E$, on the sphere of any dimension, and every configuration with the same energy has the same pairwise distances: the minimum is unique up to rotation and reflection.*

*Each of the four symmetric geometries of [the bond-angle table](#rem:domain-weight-vsepr-angles) carries a certificate, with all $v_i > 0$:*

- *$\mathrm{CH_4}$, four domains of weight $q$ at the vertices of a regular tetrahedron: $v = (1, 1, 1, 1)$.*
- *$\mathrm{NH_3}$, the lone pair ($q^3$) on the axis and three bonds ($q$) at polar angle $\theta$ with $c = \cos\theta < 0$: $v = (-3c,\, 1,\, 1,\, 1)$.*
- *$\mathrm{H_2O}$, the bonds ($q$) at half-angle $a$ from the axis and the lone pairs ($q^3$) at half-angle $b$ from the opposite axis: $v = (\cos b, \cos b, \cos a, \cos a)$.*
- *$\mathrm{C_2H_4}$, the double bond ($q^2$) and two bonds ($q$) on a great circle with $\psi = \angle\mathrm{HCH}$: $v = (2\cos\tfrac{\psi}{2},\, 1,\, 1)$.*

*Hence each predicted angle is the angle of the unique global minimum of the weighted repulsion, not only of a symmetric critical point.*
