Let $q$ be a unit of an ordered commutative ring with $q > 0$, for example a positive real number, and let $[n]_q = \sum_{k=0}^{n-1} q^{\,n-1-2k}$ (the sum of Definition \ref{def:q-step} with the index reflected, $i = n-1-k$) be the :refterm[symmetric $q$-integer]{#symmetric-q-integer} of Definition \ref{def:q-step}, for $n \in \mathbb{N}$ (so $[0]_q = 0$). Exponents are integers.

1. $n \le [n]_q$ for every $n \in \mathbb{N}$.
2. If moreover $q \ge 1$, then $[n]_q \le n\, q^{\,n-1}$ for every $n \in \mathbb{N}$.
3. $q^{\,n-1} \le [n]_q$ for every $n \ge 1$.
4. Put $V(n) = \sum_{m=1}^{n} [m]_q^2$. Then $\sum_{m=1}^{n} m^2 \le V(n)$ for every $n \in \mathbb{N}$, and $q^{\,2(n-1)} \le V(n)$ for every $n \ge 1$.

Parts 1 and 2 together give $n \le [n]_q \le n\, q^{\,n-1}$ for $q \ge 1$, so $[n]_q$ equals $n$ up to a factor at most $q^{\,n-1}$; at $q = 1$ both bounds are equalities, so $[n]_1 = n$ by parts 1 and 2. The lower bounds in part 3 and in the second half of part 4 grow exponentially in $n$ when $q > 1$.
