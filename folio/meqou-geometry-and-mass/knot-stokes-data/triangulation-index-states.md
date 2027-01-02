A *graded space with parity* is a free $\mathbb{Z}$-module with a chosen basis, whose elements are called states. Each state has a degree in $\mathbb{Z}$ and a parity, even
or odd. The degrees are bounded below, and each degree holds finitely many states. The *Euler characteristic* in degree $k$ is the number of even states minus the
number of odd states of degree $k$. In a tensor product the degrees and the parities add.

**One tetrahedron.** Let $m, e \in \mathbb{Z}$. If $m \le 0$, the states with charges $(m,e)$ are the triples $(n, \lambda, \mu)$, where

* $n$ is an integer with $n \ge \max(0,-e)$,
* $\lambda$ is a partition into parts of size at most $n$,
* $\mu$ is a partition into parts of size at most $n + e$.

The degree of $(n,\lambda,\mu)$ is $n(n+1) - (2n+e)m + 2|\lambda| + 2|\mu|$, and its parity is the parity of $n$. If $m > 0$, the states with charges $(m,e)$ are

* those with charges $(e,-e-m)$, with the degree raised by $-e$ and the parity changed by $e$, if $e \le 0$,
* those with charges $(-e-m,m)$, with the degree raised by $m$ and the parity changed by $m$, if $e > 0$.

Write $T(m,e)$ for the space with these states as its basis.

**Glued tetrahedra.** Let $\Lambda$ be a set. For each $i \in \Lambda$ let there be a shift $c_i \in \mathbb{Z}$, a sign $\varepsilon_i = \pm 1$ and a list of charges
$(m_1,e_1), \dots, (m_r,e_r)$, which depends on $i$. The glued space is
$$
  \bigoplus_{i \in \Lambda} T(m_1,e_1) \otimes \cdots \otimes T(m_r,e_r),
$$
where the summand $i$ has its degree raised by $c_i$, and its parity changed if $\varepsilon_i = -1$. It is defined when the following holds.

*(F) For every $k$ there are only finitely many $i \in \Lambda$ with $c_i + d(m_1,e_1) + \cdots + d(m_r,e_r) \le k$, where $d$ is the [lowest degree](#prop:tetrahedron-index-degree) of the
tetrahedron index.*

The index of a triangulation by $r$ ideal tetrahedra is a sum of this form, over a lattice of internal charges \cite{garoufalidis-hodgson-rubinstein-segerman2015}. In the index at flux $0$ and fugacity $1$ one also sums over the electric charge. For the figure-eight knot with two
tetrahedra this gives $\Lambda = \mathbb{Z}^2$. The charges for $(a,b)$ are $(a,b)$ and $(b,a)$, and there is no shift and no sign.

**In words.** The triple $(n,\lambda,\mu)$ is a configuration of $n$ fermions and $n+e$ bosons. Dimofte, Gaiotto and Gukov describe the index of a
tetrahedron as a signed count of the states of a chiral field [@dimofte-gaiotto-gukov2013]. The change of charges for $m > 0$ is the [threefold symmetry](#prop:tetrahedron-index-triality) of the index. It is needed so that no state lies below $d(m,e)$. Only then does (F) make the glued space finite in each degree.
Without it there are states with charges $(a,0)$, $a > 1$, of degree $n(n+1) - 2na$, which is negative for $0 < n < 2a - 1$. These states cancel in the index, but not in the space.
