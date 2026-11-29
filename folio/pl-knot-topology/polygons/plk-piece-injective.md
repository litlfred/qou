The :defterm[edge parametrisation]{#edge-parametrisation} of a :refterm[polygon]{#polygon} with vertices $v_0, \dots, v_{N-1}$ is the family of maps
$$
s_i(u) = (1-u)\,v_i + u\,v_{i+1}, \qquad 0 \le i < N,\ u \in [0,1],
$$
so that $s_i$ traces the $i$-th edge. The polygon is :defterm[piece-injective]{#piece-injective} when the half-open pieces are jointly injective: $s_i(u) = s_j(u')$ with $u, u' \in [0, 1)$ forces $i = j$ and $u = u'$.
