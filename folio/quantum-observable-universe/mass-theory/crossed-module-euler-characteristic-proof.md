Put $e_k = s_k c_k$. Since $s_k = +1$ when $c_k = i$ and $s_k = -1$ when
$c_k = -j$, the sequence $e_1, \dots, e_6$ is $i, j, i, j, i, j$, and
$s_k s_l\, c_k c_l = e_k e_l$. In the $2 \times 2$ complex representation of
the quaternions, $a + bi + cj + dk$ has trace $2a$, so only the real parts of
the fifteen products $e_k e_l$, $k < l$, contribute.

A product of two equal units is $i^2 = j^2 = -1$, with real part $-1$; a
product of two distinct units is $ij = k$ or $ji = -k$, with real part $0$.
The equal pairs are the $\binom{3}{2} = 3$ pairs among the positions
$\{1,3,5\}$ of $i$ and the $3$ pairs among the positions $\{2,4,6\}$ of $j$.
Hence the real part of $\sum_{k<l} e_k e_l$ is $-6$ and

$$
  \mathrm{tr}\!\bigl(\textstyle\sum_{k < l}
  s_k s_l \, c_k c_l\bigr) = 2 \cdot (-6) = -12.
$$

(The $k$-component is $6 - 3 = 3$: six pairs have $i$ before $j$ and three
have $j$ before $i$; it is traceless and does not contribute.) The arithmetic
$-12 = 2 \cdot (2 - 2\cdot 4)$ is immediate. $\square$
