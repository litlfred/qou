*Let every region of a diagram have $k$ charges, and every crossing the numbers $n_{ij}$, $1 \le i < j \le k$. At a crossing of sign $+1$ with the regions $b$, $r$, $t$, $l$ the states that come in are $x = l - b$ and $y = b - r$, and those that go out are required to be $x' = t - r$ and $y' = l - t$. For the sign $-1$ the states are counted from the other end, $c \mapsto k + 1 - c$, and the parameter is $p^{-1}$. Let $a_{ij}$, $b_{ij}$ be as in [the theorem on one crossing](#thm:degree-k-crossing-is-a-product-of-passes). They are linear in the charges. The sum of the $k$ states of an arc is fixed by the colour of its strand.*

*A point at $q = 1$ gives units of $R$ in place of the charges, with products in place of sums. Let $\alpha$, $\beta$, $\nu$ be the units for $a_{ij}$, $b_{ij}$, $n_{ij}$ at a pass of a crossing of sign $+1$, and their inverses at a crossing of sign $-1$, where the parameter is $p^{-1}$. Suppose that $1 - \alpha$, $1 - \beta$, $1 - \nu$, $1 - \alpha\nu$ and $1 - \beta\nu$ are units at every pass. Let $m$ be a shift of the charges that keeps the colours: at every region the changes of the $k$ charges add up to $0$. Let it change $a_{ij}$, $b_{ij}$, $n_{ij}$ by the integers $a$, $b$, $n$. Then the equation of the sum in the direction $m$ at $q = 1$ is*
$$
  \prod_{\text{passes}} (1-\alpha)^{a}\,(1-\beta)^{b}\,(1-\nu)^{n} \;=\;
  \prod_{\text{passes}} (1-\alpha\nu)^{a+n}\,(1-\beta\nu)^{b+n}\;\beta^{\,a}\,\alpha^{\,b} ,
$$
*where the product runs over all $k(k-1)/2$ passes of all crossings.*

Each pass enters as a crossing of degree two with four regions of its own, whose values are $1$, $\alpha$, $\beta$ and $\alpha\beta\nu$. So the equations for strands of degree $k$ have the same form as those of a diagram of degree two, and only the lattice of the charges is new. For $k = 2$ there is one pass, and its charges are those of the outgoing arcs. If the colours have the value $1$, there is one free charge for each region, and the equations are [those of the regions](#thm:region-equations-of-a-link-diagram), read after a half turn of each crossing.

**Equations inside a crossing.** The conditions on $x'$ and $y'$ leave $(k-1)(k-2)/2$ of the numbers $n_{ij}$ of a crossing free. Each of them gives a shift that changes no region, and so an equation inside the crossing. For $k = 3$ there is one: one more quantum goes directly from $3$ to $1$, and one less goes by way of $2$. Write $\nu_{ij}$, $\alpha_{ij}$, $\beta_{ij}$ for the units of the pass $(i,j)$, inverted for the sign $-1$ as above. After cancellation the equation is
$$
  (1 - \beta_{23})(1 - \nu_{13})(1 - \alpha_{12}\nu_{12}) \;=\; (1 - \nu_{23})(1 - \nu_{12})\;\nu_{13}\,\beta_{23} .
$$

Over the complex numbers there are also gluing equations for $\mathrm{PGL}(k,\mathbb{C})$ on a triangulated manifold, with several shapes for each tetrahedron \cite{garoufalidis-goerner-zickert2012}. We do not compare the two systems here.
