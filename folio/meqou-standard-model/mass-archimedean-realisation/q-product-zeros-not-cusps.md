*Let $(x; q)_n = \prod_{k<n}(1 - xq^k)$ and let $\Phi_n(x; q) = 1/(x; q)_n$ be the [$q$-Pochhammer partial product](#def:q-pochhammer-partial-product).*

1. *Let $q$ be an element of an integral domain $K$ and $n \geq 1$. No condition that does not mention $x$ is equivalent to $(x; q)_n = 0$ for all $x \in K$.*
2. *Let $q$ be real. Every complex zero of $(x; q)_n$ is real.*
3. *Let $q > 1$ and let $x \neq 0$ be real with $xq^k \neq 1$ for all $k$. Then $\Phi_n(x; q) \to 0$ as $n \to \infty$.*

Completeness of a cusp is a condition on the shapes of the ideal tetrahedra, and it does not mention $x$. So by part 1 the equation $(x; q)_n = 0$ does not express it. The shape of a positively oriented ideal tetrahedron has positive imaginary part, so by part 2 no zero $q^{-k}$ is such a shape. The volume of such a tetrahedron is positive, so by part 3 it is not the limit of $\Phi_n(x; q)$ at a fixed $q > 1$. The dilogarithm appears in another limit, where $q \to 1$ while $n$ grows: there [$(1-q)\log\Phi_n$ tends to $\mathrm{Li}_2(x)$](#meqou-geometry-and-mass:thm:q-pochhammer-dilogarithm-limit).
