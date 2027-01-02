*Let $I(m,e)$ be the [tetrahedron index](#prop:tetrahedron-index-triality), $d(m,e)$ its [lowest degree](#prop:tetrahedron-index-degree), and $T(m,e)$ the [space of states](#def:triangulation-index-states) with charges $(m,e)$.*

*(a) Every state of $T(m,e)$ has degree at least $d(m,e)$, and for every $k$ the Euler characteristic of $T(m,e)$ in degree $k$ is the coefficient of $t^k$ in $I(m,e)$.*

*(b) If condition (F) of the definition holds, then for every $k$ the Euler characteristic of the glued space in degree $k$ is the coefficient of $t^k$ in*
$$
  \sum_{i \in \Lambda} \varepsilon_i\, t^{c_i}\, I(m_1,e_1) \cdots I(m_r,e_r).
$$

*(c) For the figure-eight knot condition (F) holds, and the Euler characteristic of the glued space is*
$$
  \sum_{a,b \in \mathbb{Z}} I(a,b)\,I(b,a) = S^+_{11}(q), \qquad q = t^2 .
$$

The series in (c) has [the coefficient $-8$ at $q$](#prop:figure-eight-index-stokes-entry), so it is not the dimension of a graded space. By (c) it is the Euler characteristic of one: in degree $2$ there are eight
states, and all of them are odd.

**What this does not say.** The states are read off the series that defines the index, so the equality in (a) is expected. What has to be proved is that the spaces are finite in each degree, and that the sums over
the charges may be taken. The space depends on the triangulation and on the choice made for $m > 0$; its Euler characteristic is the index, which is a topological invariant for a suitable class of triangulations \cite{garoufalidis-hodgson-rubinstein-segerman2015}. A space that depends on the knot alone could be the homology of a
differential on these states. No such differential is given here. In particular the space is not claimed to be the space of BPS states of the three-dimensional theory of the knot complement.
