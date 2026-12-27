The form on each $S^\lambda$ is what makes lower bounds comparable, so the proof starts with its positivity. Parts (a) and (b) then need only the one-row and the one-column block, where the algebra acts by scalars. Part (c) is a computation with one test vector.

**Positivity of the form.** Let $\tau$ be the symmetrising trace of $H_n(q)$, the coefficient of $T_1$. The form $\tau(x^* y)$ is positive definite, since $\tau(x^* x) = \sum_w q^{2\ell(w)} x_w^2$ in the basis $T_w$ with $T_i = q\,g_i$. Let $I$ be the two-sided ideal spanned by the Murphy elements of the partitions larger than $\lambda$, and $x_\lambda$ the generator of $S^\lambda$ modulo $I$. Gram–Schmidt without division gives $d\,x_\lambda = e' + e$ with $d > 0$, $e' \in I$ and $e$ orthogonal to $I$. Take $v \in S^\lambda$, the class of $h\,x_\lambda$. The defining property of the form gives $e^* h^* h\, e \equiv d\,\langle v, v\rangle\, e$ modulo $I$. Both sides are orthogonal to $I$, so they are equal, and applying $\tau$ gives

$$
  \tau\bigl((h e)^* (h e)\bigr) \;=\; d\,\langle v, v\rangle\, \tau(e) .
$$

For $h = 1$ this shows $\tau(e) > 0$. Hence $\langle v, v\rangle \ge 0$, and if it is $0$ then $h e = 0$, so $d\,v = 0$ and $v = 0$.

**(a)** *Trace.* The weight $s_\lambda(q, q^{-1})$ is a Schur function in two variables. It is $0$ when $\lambda$ has three rows or more, and it is the quantum integer $[\lambda_1 - \lambda_2 + 1]_q$ otherwise. Since $[k+2]_q - [k]_q = q^{k+1} + q^{-k-1} > 0$, and $\lambda_1 - \lambda_2$ is largest, with the same parity as $n$, only for $\lambda = (n)$, the maximum is reached there and nowhere else.

*PSD.* If $(a, b)$ is a lower bound of $x$ on a block and $c/d \le a/b$, then $(c, d)$ is one too, because the form is non-negative. So the sets of lower bounds of any two blocks are nested, one inside the other. There are finitely many blocks, so one of these sets is the smallest, and its block is PSD-dominant.

**(b)** On the one-row block every $g_i$ is the scalar $q$, and the weighted crossing $a\,g_i + b\,g_i^{-1}$ is the scalar $a q + b q^{-1} > 0$. So $x$ acts there as some $P > 0$. On the one-column block every $g_i$ is $-q^{-1}$, and the crossing is $-(a q^{-1} + b q) < 0$. The number of crossings is odd, so $x$ acts there as some $N < 0$. The pair $(P, 1)$ is a lower bound on the one-row block. It is not one on the one-column block, since $P\langle v, v\rangle \le N \langle v, v\rangle$ fails for $v \ne 0$. So the one-row block is not PSD-dominant, and by (a) it is the only trace-dominant one. The nuclear braid has $12A - 1$ crossings, an odd number.

**(c)** By (b) the block $(3)$ is excluded, and by (a) some block is PSD-dominant, so it is enough to exclude $(1,1,1)$. Put $Q = q^2$. The braid acts on $(1,1,1)$ as the negative scalar

$$
  N = -c\,Q^3 (Q+1)^2 \ \text{ for the proton,} \qquad N = -c\,Q^4 (Q+1)^2 \ \text{ for the neutron,} \qquad c = \tfrac14 q^{-11} .
$$

It is enough to find $v$ in $S^{(2,1)}$ with $\langle x v, v\rangle < N \langle v, v\rangle$. For then the lower bound $(N, 1)$ of the block $(1,1,1)$ fails on $(2,1)$. With $T_i = q\,g_i$, the module $S^{(2,1)}$ has the basis $z$, $y = T_2 z$, with $T_1 z = Q z$, $T_1 y = -z - y$, $T_2 y = (Q-1) y + Q z$, and the form is $\langle z, z\rangle = 1 + Q$, $\langle z, y\rangle = -1$, $\langle y, y\rangle = 1 + Q^2$. Multiplying out the eleven crossings gives $\langle x v, v\rangle - N \langle v, v\rangle$ as follows.

- Proton, $v = y - z$: $\;c\,Q(Q-1)(Q+1)\,\bigl(Q^9 - Q^8 + 3Q^7 - 5Q^6 - 4Q^5 - 9Q^4 - 8Q^3 - 4Q^2 - Q + 1\bigr)$.
- Proton, $v = y$: $\;-c\,Q\,\bigl(Q^8 + 2Q^6 - 5Q^5 + 2Q^4 - 5Q^3 + 2Q^2 - 2Q + 1\bigr)$.
- Neutron, $v = y - z$: $\;c\,Q(Q-1)(Q+1)^2\,\bigl(Q^8 - Q^6 - 2Q^5 - 4Q^4 - 3Q^3 - Q^2 + 1\bigr)$.
- Neutron, $v = y$: $\;-c\,Q(Q+1)^2\,\bigl(Q^6 - 2Q^5 + 2Q^4 - 3Q^3 + 2Q^2 - 2Q + 1\bigr)$.

For $1 < Q \le \tfrac74$ the vector $y - z$ works: the first and third polynomial are negative there. Written as homogeneous polynomials in $Q - 1 \ge 0$ and $7 - 4Q \ge 0$, whose combination $4(Q-1) + (7 - 4Q) = 3$ is constant, all their coefficients are negative. For $Q \ge \tfrac74$ the vector $y$ works: the second and fourth polynomial have only positive coefficients in powers of $4Q - 7$. $\square$
