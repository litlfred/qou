*Let $R$ be a commutative ring and let $r$ run over a finite set of channels, each with an invertible $d_r \in R$ and a weight $w_r \in R$. For a cell decomposition with $V$ vertices, $E$ edges and $F$ faces put*

$$
  Z(V, E, F) = \sum_r d_r^{\,V}\, d_r^{-E}\, d_r^{\,F}\, w_r .
$$

1. *If $V - E + F = 2 - 2g$ with $g \geq 1$, then $Z(V, E, F) = \sum_r d_r^{\,2 - 2g}\,w_r$. In particular the cell structures $(30, 60, 24)$, $(24, 60, 30)$, $(4, 30, 20)$ and $(1, 8, 1)$ of genus $4$ all give $\sum_r d_r^{-6}\,w_r$.*
2. *Let $C_{ijk}$ be invariant under cyclic rotation of its indices and $g_{ab}$ symmetric, and suppose $\sum_{a, a'} C_{ija}\,g_{aa'}\,C_{a'kl} = \sum_{b, b'} C_{jkb}\,g_{bb'}\,C_{ib'l}$ for all $i, j, k, l$. Then gluing two triangles along either diagonal of a quadrilateral gives the same value.*

The right-hand side of item 1 has the form of the partition function of two-dimensional gauge theory on a closed surface of genus $g$ found by Rusakov \cite{rusakov1990}, with $d_r$ the dimension of the representation $r$; it rests on the character expansion of Migdal \cite{migdal1975}. Item 2 is the associativity argument of Fukuma, Hosono and Kawai \cite{fukuma-hosono-kawai1994}. Subdividing a triangle into three adds one vertex, three edges and two faces, so it multiplies the term of $r$ by $d_r^{1 - 3 + 2} = 1$. If $d_r$ is the quantum integer $[n]_q$, its value at $q = 1$ is $n$, the dimension of the $n$-dimensional representation of $\mathrm{SU}(2)$ (`balancedQDim_at_one`).

> **Scope.** This proves the triangulation invariance named in [the lattice gauge remark](#rem:lattice-qcd-from-qou) for one simple model: finitely many channels, each with one weight $w_r$ for the whole surface. It does not treat holonomies around curves, areas carried by single plaquettes, infinitely many representations or four dimensions, so the correspondence described in that remark stays open.
