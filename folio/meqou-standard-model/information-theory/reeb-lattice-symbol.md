*Let $R$ be a commutative ring, $q \in R^\times$ and $P = q + q^{-1} - 2$.*

*(a) $q\,z^2 - 2z + q^{-1} = q^{-1}(qz - 1)^2$ for every $z \in R$, with value $P$ at $z = 1$. Exchanging $q$ and $q^{-1}$ gives $q^{-1}z^2 - 2z + q = q\,(q^{-1}z - 1)^2$.*

*(b) In $R[[X]]$, $(1 - qX)^2\sum_{p\ge0}(p+1)\,q^pX^p = 1$ and $(1-X)(1-qX)\sum_{p\ge0}(1 + q + \cdots + q^p)\,X^p = 1$.*

*(c) Let $[0] = 0$, $[1] = 1$ and $[m+2] = (q+q^{-1})[m+1] - [m]$, and $c_n = 2\sum_{l<n}[2l+1]$. Then $[3] = 3 + P(P+4)$ and $c_2 = 8 + 2P(P+4)$. At $q = 1$, $c_n = 2n^2$.*

The polynomial in (a) is the symbol of a second difference on a lattice whose steps are weighted by $q$. Its double zero sits at $z = q^{-1}$, and its value at $1$ is minus the bulk pressure of [the discrete quantum pressure](#meqou-geometry-and-mass:prop:discrete-quantum-pressure) on the fusion graph of $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$. The first series in (b) is, up to the factor $q$, the inverse of this symbol, that is, the response of the lattice; the second is that of a one-sided version in which shells accumulate. In (c), $c_n$ is a $q$-form of the capacity $2n^2$ of the $n$-th hydrogenic shell.

One can build rules for bond lengths from these pieces, a length being $P$ times a unit times a profile in the shell depth. Such rules are hypotheses. None of them is derived, and nothing in this paper uses them.
