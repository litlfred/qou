A *graded space with parity* is a free $\mathbb{Z}$-module with a basis, whose elements are called states. Each state has a degree in $\mathbb{Z}$ and a parity, even
or odd. The degrees are bounded below, and each degree holds finitely many states. The *Euler characteristic* in degree $k$ is the number of even states minus the
number of odd states of degree $k$. In a tensor product the degrees and the parities add.

**One tetrahedron.** Let $m, e \in \mathbb{Z}$. If $m \le 0$, the states with charges $(m,e)$ are the triples $(n, \lambda, \mu)$, where

* $n$ is an integer with $n \ge \max(0,-e)$,
* $\lambda$ is a partition into parts of size at most $n$,
* $\mu$ is a partition into parts of size at most $n + e$.

The degree of $(n,\lambda,\mu)$ is $n(n+1) - (2n+e)m + 2|\lambda| + 2|\mu|$, and its parity is the parity of $n$. If $m > 0$, the states with charges $(m,e)$ are

* those with charges $(e,-e-m)$, with the degree raised by $-e$ and the parity changed by $e$, if $e \le 0$,
* those with charges $(-e-m,m)$, with the degree raised by $m$ and the parity changed by $m$, if $e > 0$.

Write $T(m,e)$ for this space.

**Glued tetrahedra.** Let $\Lambda$ be a set. For each $i \in \Lambda$ let there be a shift $c_i \in \mathbb{Z}$, a sign $\varepsilon_i = \pm 1$ and a list of charges
$(m_1,e_1), \dots, (m_r,e_r)$, which depends on $i$. The glued space is
$$
  \bigoplus_{i \in \Lambda} T(m_1,e_1) \otimes \cdots \otimes T(m_r,e_r),
$$
where the summand $i$ has its degree raised by $c_i$, and its parity changed if $\varepsilon_i = -1$. It is defined when the following holds.

*(F) For every $k$ there are only finitely many $i \in \Lambda$ with $c_i + d(m_1,e_1) + \cdots + d(m_r,e_r) \le k$, where $d$ is the [lowest degree](#prop:tetrahedron-index-degree) of the
tetrahedron index.*

For a triangulation by $r$ ideal tetrahedra, $\Lambda$ is the lattice of charges over which the [index](#prop:tetrahedron-index-triality) is summed. For the figure-eight knot with two
tetrahedra, $\Lambda = \mathbb{Z}^2$, the charges for $(a,b)$ are $(a,b)$ and $(b,a)$, and there is no shift and no sign.

**In words.** The triple $(n,\lambda,\mu)$ is a configuration of $n$ fermions and $n+e$ bosons. Dimofte, Gaiotto and Gukov describe the index of a
tetrahedron as a count of such configurations [@dimofte-gaiotto-gukov2013]. The change of charges for $m > 0$ is the threefold symmetry of the index. It is needed for (F).
Without it there are states with charges $(a,0)$, $a > 1$, of degree $n(n+1) - 2na$, which is negative for $0 < n < 2a - 1$. These states cancel in the index, but not in the space.
