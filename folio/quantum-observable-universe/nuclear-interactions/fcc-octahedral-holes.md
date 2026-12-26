*Let $\Lambda = \{x \in \mathbb{Z}^3 : x_1 + x_2 + x_3 \text{ even}\}$, and call two points nearest neighbours if their squared distance is $2$. For a point $c \in \mathbb{Z}^3$ with odd coordinate sum let $O(c) = \{c \pm e_1, c \pm e_2, c \pm e_3\}$.*

*(a) $O(c) \subset \Lambda$. Two different points of $O(c)$ are nearest neighbours, or they are opposite, $c + s$ and $c - s$, and then their squared distance is $4$.*

*(b) Each point of $\Lambda$ has $12$ nearest neighbours and lies in $24$ triangles of nearest neighbours, in $8$ tetrahedra of nearest neighbours and in $6$ of the octahedra $O(c)$. So*
$$
  1 - \frac{12}{2} + \frac{24}{3} - \frac{8}{4} = 1, \qquad 1 - \frac{12}{2} + \frac{24}{3} - \frac{8}{4} - \frac{6}{6} = 0 .
$$

For each site there are $6$ bonds, $8$ triangles, $2$ tetrahedra and $1$ octahedron. The first sum in (b) is the Euler characteristic per site of the complex of all bonds, triangles and tetrahedra, and the second is the same with the octahedra added. The second is $0$, as it must be for cells that fill space. The first is $1$: the binding complex that uses only sets of mutual neighbours has one hole for each site. By (a) the eight faces of $O(c)$ belong to that complex, but $O(c)$ is not a set of mutual neighbours, so nothing fills it. Whether a filled octahedron should contribute to the binding, and with which weight, is not decided here.
