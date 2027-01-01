> *General Volume 1 foundation:* Habiro's universal cyclotomic expansion, Habiro-ring element $\Phi_K$, and Kashaev agreement at roots of unity are proved in Volume 1 ([Habiro's universal cyclotomic expansion](#meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion)).

Let $K$ be the closure of a braid $\beta$ on $n + 1$ strands, and suppose that $K$ is a knot, that is, the strands of $\beta$ close up to one cycle. Every knot arises in this way. Let $J_N \in \mathbb{Z}[u^{\pm 1}]$ be its coloured Jones polynomial of dimension $N$, with $J_N = 1$ for the unknot, and put $q = u^4$.

1. There are unique $a_0, a_1, a_2, \ldots \in \mathbb{Z}[q^{\pm 1}]$, which do not depend on $N$, such that for all $N \ge 1$
$$
  J_N \;=\; \sum_{i=0}^{N-1} a_i \prod_{j=1}^{i} \bigl(q^{N} + q^{-N} - q^{j} - q^{-j}\bigr) .
$$
In particular $J_N \in \mathbb{Z}[q^{\pm 1}]$.

2. There is an element $\Phi_K$ of the :refterm[Habiro ring]{#meqou-geometry-and-mass:habiro-ring} $\widehat{\mathbb{Z}[q]} = \varprojlim_N \mathbb{Z}[q]/((q;q)_N)$ that contains all values of the $J_N$ at roots of unity: if $r$ is a unit of a commutative ring and $r^{4N} = 1$, then the value of $\Phi_K$ at $q = r^4$ is the value of $J_N$ at $u = r$.

3. Suppose in addition that $N$ is invertible and that $r$ is a root of the cyclotomic polynomial $\Phi_{4N}$. Then this value is Kashaev's invariant of $K$ at $r$: closing all strands of $\beta$ but the first with Kashaev's $R$-matrix of dimension $N$ gives this number times the identity.

Item 1 is the theorem of Habiro \cite{habiro2008} on the cyclotomic expansion. Since $q^N + q^{-N} - q^j - q^{-j} = (q^{(N+j)/2} - q^{-(N+j)/2})(q^{(N-j)/2} - q^{-(N-j)/2})$, the products are those of the expansions of [the twist knots](#meqou-geometry-and-mass:thm:coloured-jones-twist-knots), up to the choice of the variable. Item 2 follows because at $q^N = 1$ the product no longer depends on $N$; it equals $\prod_{j \le i}(2 - q^j - q^{-j})$. No hypothesis is made on the commutative ring, and in item 2 the root of unity $r^4$ need not be primitive.
