*Let $\Lambda = \{x \in \mathbb{Z}^3 : x_1 + x_2 + x_3 \text{ even}\}$. For $n \ge 1$ let $L_n$ be the set of $x \in \Lambda$ with*
$$
  |2x_1 - 1| + |2x_2 - 1| + |2x_3 - 1| \le 2n + 1 .
$$
*Nearest neighbours are points of $\Lambda$ at squared distance $2$, and a bond of $L_n$ is a pair of nearest neighbours in $L_n$. The tetrahedra of the lattice are the sets of four mutual nearest neighbours, and the octahedra are the sets $\{c \pm e_1, c \pm e_2, c \pm e_3\}$ with $c \in \mathbb{Z}^3$ of odd coordinate sum. For a bond let $t$ and $o$ be the numbers of tetrahedra and of octahedra of the lattice that contain the bond and have all their corners in $L_n$. Then only four values of $(t, o)$ occur, with the following numbers of bonds.*

| $(t, o)$ | number of bonds |
|:--|:--|
| $(1, 0)$ | $6$ |
| $(0, 1)$ | $12(n-1)$ |
| $(1, 1)$ | $12n(n-1)$ |
| $(2, 2)$ | $2(n-1)(2n-3)(n+1)$ |

The tetrahedra are those inscribed in the unit cubes, and the octahedra are the sets $O(c)$ of [the previous proposition](#prop:fcc-octahedral-holes). In the whole lattice each bond lies in two tetrahedra and two octahedra. So the bonds of type $(2,2)$ are the inner ones, and the other three types lie on the surface. For $n \ge 2$ the six bonds of type $(1,0)$ are the six short edges of the convex hull of the layer. For $n = 1$ the layer is one tetrahedron with six bonds.

The set $L_n$ consists of the lattice points at distance at most $n + \tfrac12$ from the centre $(\tfrac12, \tfrac12, \tfrac12)$ of a tetrahedron, where the distance is the sum of the three coordinate distances. It has $\tfrac23n(n+1)(n+2)$ points, that is $4, 16, 40, 80, 140, 224$ for $n = 1, \dots, 6$. These are the numbers at which the layers of [the layer-spacing conjecture](#meqou-empirics:conj:layer-spacing-law) close. The four numbers add up to $2n(2n-1)(n+2)$ bonds, or $3(2n-1)/(n+1)$ bonds for each point, which tends to $6$. If each bond has an energy that depends only on $(t, o)$, the energy of $L_n$ is a polynomial of degree at most three in $n$, and its four coefficients are determined by the four bond energies.
