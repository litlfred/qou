*Let $K^{p,j}$, $d$ and $\partial$ be a [Koszul pair](#def:koszul-pair) over a commutative ring $R$. Put $\langle N \rangle = a^{N-1} + a^{N-2} b + \dots + b^{N-1}$ and $\langle 0 \rangle = 0$. For $N \le n$ let $K_N = \bigoplus_{p + j = N} K^{p,j}$, and let $d$ and $\partial$ be zero where no strand is left to move. Then:*

1. *$d \circ d = 0$ and $\partial \circ \partial = 0$.*
2. *On $K_N$,*
$$
  d\,\partial + \partial\,d = \langle N \rangle, \qquad (d + \partial)^2 = \langle N \rangle .
$$
3. *If $\langle N \rangle$ is a unit of $R$, then the complex of $d$ and the complex of $\partial$ on $K_N$ are both exact, at every place.*
4. *A linear map $g \colon M \to M$ that commutes with every $\beta_i$ acts on each $K^{p,j}$, and it commutes with $d$ and with $\partial$.*
5. *If every $K^{p,j}$ is free of finite rank, then for such a $g$ and $1 \le N \le n$,*
$$
  \langle N \rangle \cdot \sum_{j=0}^{N} (-1)^j\, \operatorname{tr}\bigl(g \mid K^{N-j,\,j}\bigr) = 0 .
$$

Let $D = d + \partial$. It exchanges the spaces with an even and with an odd number of exterior strands, so it is an [odd Dirac operator](#def:odd-dirac-operator), and item 2 says that its two Laplacians are the same number. For a Hecke strand $\langle N \rangle = r^{N-1} [N]_q$. The two maps do not anticommute: the sum $d\partial + \partial d$ is zero only where $\langle N \rangle$ is.

Item 4 applies to every endomorphism of $Y^{\otimes n}$ that is natural for the crossings, for instance to the [time operator](#def:categorical-time) of $n$ strands. In item 5, $g = 1$ gives the relation between the ranks of the symmetric and the exterior powers. If $\Lambda^j Y = 0$ for $j > k$, as for a strand of [degree](#def:strand-degree) $k$, then each of the two complexes has at most $k + 1$ terms.
