*Let $R$ be a commutative ring, $q, x \in R$ and $(x; q)_N = \prod_{j=0}^{N-1}(1 - q^jx)$.*

1. *$(1 - q^Nx)\,(x; q)_N = (1 - x)\,(qx; q)_N$ and $(x; q)_{N+1} - (x; q)_N = -q^Nx\,(x; q)_N$.*
2. *$(x; q)_3 = 1 - (1 + q + q^2)x + (q + q^2 + q^3)x^2 - q^3x^3$.*
3. *If $U, V$ are elements of an $R$-algebra with $UV = q\,VU$, then $(U + V)^2 = U^2 + (1 + q)VU + V^2$ and $(1 - U)(1 - V) - (1 - V)(1 - U) = (q - 1)VU$.*

The quantum dilogarithm is built from the infinite product $(x; q)_\infty$. It is characterised by its shift equation and satisfies a pentagon relation for a pair with $UV = q\,VU$ \cite{faddeev_kashaev1994}. Item 1 is the finite form of the shift equation. Item 3 is elementary: it is the first power at which $UV = q\,VU$ enters the $q$-binomial theorem, and the commutator of the first factors $1 - U$ and $1 - V$. It is not a truncation of the pentagon relation, whose coefficients contain powers of $(1 - q)^{-1}$.

For real $q > 1$, $z \neq 0$ and $z < q$, [no truncation of the product $\prod_{j \geq 1}(1 - q^{-j}z)^{-1}$](#meqou-standard-model:prop:dilogarithm-truncation-fails) gives the trace of the full product.
