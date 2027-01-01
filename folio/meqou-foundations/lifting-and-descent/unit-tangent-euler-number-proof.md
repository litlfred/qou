The two equalities are proved separately, and each is a count over the triangulation.

*The Euler number is $V - E + F$.* This is a discrete Gauss–Bonnet theorem, and once the change of frame is written down it is a short computation. Measure angles in full turns. For a vertex $u$ write $d_u$ for its degree, $\delta_u = \frac{1}{d_u} - \frac{1}{6}$ for its cone defect, and $r_u(v) \in \{0, \dots, d_u - 1\}$ for the position of a neighbour $v$ in the cyclic order of the link of $u$, counted in the positive direction. Flattening the cone of $d_u$ triangles at $u$ gives each corner there the angle $\frac{1}{d_u}$ instead of the flat $\frac{1}{6}$, so in the chart of $u$ the edge to $v$ points in the direction $r_u(v)/d_u$.

Let $u$ and $v$ be adjacent, and let $w$ and $w'$ be the third vertices of the triangles on the left and on the right of the edge from $u$ to $v$. In barycentric coordinates $p$, the change of frame on the overlap of the two open stars is the rotation by
$$
  \tau_{uv}(p) = b_{uv} + (p_w - p_{w'}) \Bigl( \frac{\delta_u}{1 - p_u} + \frac{\delta_v}{1 - p_v} \Bigr),
  \qquad
  b_{uv} = \frac{r_u(v)}{d_u} - \frac{r_v(u)}{d_v} \pm \frac{1}{2},
$$
where the sign of $\frac{1}{2}$ is $+$ when $u$ comes before $v$ in a fixed order of the vertices. The constant $b_{uv}$ compares the direction of the edge in the two charts; seen from its two ends the edge points opposite ways, which accounts for the half turn. The second term spreads the two cone defects across the triangles on either side of the edge. On the overlap both $p_u$ and $p_v$ are positive, so neither denominator vanishes and $\tau_{uv}$ is continuous. Exchanging $u$ and $v$ exchanges $w$ and $w'$ and changes the sign of $b_{uv}$, so $\tau_{vu} = -\tau_{uv}$. Hence $\tau$ is a real lift of $\xi$: the cocycle is $\exp(2\pi i \tau_{uv})$.

Three open stars meet only when their vertices span a face, and then they meet in the open face. Let $A$, $B$, $C$ be the vertices of a face, in the positive order. On the open face $p_A + p_B + p_C = 1$, and every other coordinate vanishes, including those of the third vertices of the three neighbouring triangles. So the Čech coboundary of the lift there is
$$
  \tau_{AB} + \tau_{BC} - \tau_{AC}
  = b_{AB} + b_{BC} - b_{AC}
  + \delta_A \frac{p_B + p_C}{1 - p_A} + \delta_B \frac{p_C + p_A}{1 - p_B} + \delta_C \frac{p_A + p_B}{1 - p_C},
$$
and each fraction is $1$. The coboundary is therefore the constant
$$
  n_f = b_{AB} + b_{BC} - b_{AC} + \delta_A + \delta_B + \delta_C .
$$
It is an integer, because each corner contributes $-\frac{1}{6}$ modulo $\mathbb{Z}$. At $A$, the neighbour $C$ follows $B$ in the link, so $r_A(C) \equiv r_A(B) + 1 \pmod{d_A}$. The terms of $b_{AB}$ and $-b_{AC}$ at $A$ then give $\frac{r_A(B) - r_A(C)}{d_A} \equiv -\frac{1}{d_A}$, and adding $\delta_A$ leaves $-\frac{1}{6}$. The same holds at $B$ and at $C$. The three half turns add up to an odd multiple of $\frac{1}{2}$, so $n_f \equiv -\frac{1}{2} + \frac{1}{2} \equiv 0$.

The first Chern class $c_1(\xi)$ is the class of the integer $2$-cocycle $\tau_{ij} + \tau_{jk} - \tau_{ik}$, which takes the value $n_f$ on the face $f$. The degree $\check{H}^2(|\mathcal{S}|; \mathbb{Z}) \to \mathbb{Z}$ sums the values of a $2$-cocycle on the faces, each in its positive order. It is well defined on classes, since the face sum of a coboundary $\beta_{ij} + \beta_{jk} - \beta_{ik}$ counts every edge twice with opposite signs. It is injective, since a cocycle whose face sum is $0$ is the coboundary of a $1$-cochain built along paths in the dual graph. It is onto, since no four open stars meet, so every $2$-cochain is a cocycle, and one that is $1$ on a single face and $0$ elsewhere has degree $1$. So the Euler number is $\sum_f n_f$.

In this sum the edge terms cancel by the same argument: $b$ is antisymmetric and each edge borders two faces that run along it in opposite directions. A vertex of degree $d$ is a corner of $d$ faces, so its defects add up to $d \left( \frac{1}{d} - \frac{1}{6} \right) = 1 - \frac{d}{6}$. The degrees add up to $3F$, so the total is $V - \frac{3F}{6} = V - \frac{F}{2}$. Each edge has two sides and each face three, so $3F = 2E$, and the total is $V - E + F$.

*$V - E + F$ is the singular Euler characteristic.* The open stars of the vertices cover $|\mathcal{S}|$. For a nonempty set $T$ of vertices, the stars of $T$ meet in a set that is empty unless $T$ lies in a face. When $T$ does lie in a face, the intersection is star-shaped about the barycentre of $T$, hence contractible. So the open stars form a finite good cover. On such a cover the Mayer–Vietoris sequence gives the inclusion–exclusion formula, in which each nonempty intersection contributes $(-1)^{|T|+1}$ times the Euler characteristic of a point. Hence $\chi(|\mathcal{S}|)$ is the alternating count of the nonempty vertex sets that lie in a face. On a triangulated surface these sets are the $V$ vertices, the $E$ edges and the $F$ faces, so the count is $V - E + F$.

For a smooth closed oriented surface with a smooth triangulation, the same identity of the Euler number of the tangent bundle with the Euler characteristic is the surface case of \cite[Cor. 11.12]{milnor-stasheff1974}.
