Let $R$ be a commutative ring in which $n!$ is invertible, let $V$ be a representation of $S_n$ over $R$, let $\mu$ be a partition of $n$ and $t$ a tableau of shape $\mu$. A *sign vector* of $V$ for the columns of a tableau is a $v$ with $\pi v=\mathrm{sgn}(\pi)v$ for all $\pi$ that preserve each column. Suppose:

1. $V$ has a sign vector $v$ for the columns of $t$, and there is a linear form $l\colon V\to R$ with $l(v)=1$;
2. $V$ has no non-zero sign vector for the columns of any tableau of shape $\nu\ne\mu$ with $\mu\trianglerighteq\nu$;
3. as an $R$-module, $V$ is a quotient of the Specht module $S^\mu$.

Then there is an isomorphism $V\cong S^\mu$ of representations that takes $v$ to the polytabloid $e_t$.

Over a field, (1) says that $V$ has a sign vector $v\ne0$, and (3) says that $V$ has finite dimension at most $\dim S^\mu$.

Some condition on $n!$ is needed. Over every commutative ring $R$ the module $S^{(2,1)}$ is $\{x\in R^3:\sum x_i=0\}$, and its dual is $R^3/R(1,1,1)$. If $6$ is not a zero divisor in $R$, both satisfy (1), (2) and (3) for $\mu=(2,1)$. They are isomorphic exactly when $3$ is invertible in $R$. So they are not isomorphic over $\mathbb{Z}$: modulo $3$ the first contains the invariant vector $(1,1,1)$, and the second has no non-zero invariant vector.
