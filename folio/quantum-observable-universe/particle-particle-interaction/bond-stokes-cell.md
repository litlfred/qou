Let $a$ and $b$ be elements of a :refterm[group]{#group} with $aba = bab$, and put $s = a^2$ and $t = (b\,a^2\,b^{-1})^{-1}$. Consider a grid of square cells in which every horizontal edge carries $s$ and every vertical edge carries $t$.

1. *One cell.* The holonomy $s\,t\,s^{-1}t^{-1}$ round any single cell is the bond $(ab^{-1})^3$.
2. *Many cells.* For all $m, n \ge 0$,

$$
  [s^m, t^n] \;=\; \prod_{j=0}^{n-1}\; \prod_{i=m-1}^{0} g_{ij}\,(ab^{-1})^3\,g_{ij}^{-1}, \qquad g_{ij} = t^{\,j} s^{\,i},
$$

  with the rows $j$ in increasing order from left to right and, within a row, the columns $i$ in decreasing order.

The left side is the holonomy round the boundary of the $m \times n$ grid. The right side is the ordered product of the holonomies of its cells, each carried to the corner.
