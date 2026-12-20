Let $S$ be an $S$-polynomial for $\mathcal{G}$, say
$S = \lambda\, u \cdot g \cdot v - \lambda'\, u' \cdot g' \cdot v'$ with
$g, g' \in \mathcal{G}$ and $u, u', v, v' \in \mathcal{B}$. Both terms are
multiples of generators, so $S \in I$.

First we say what any run of the [division algorithm](#def:division-algorithm)
on $S$ produces. It ends with $S = r + \tilde{S}$, where
$\tilde{S} = \sum_i \lambda_i u_i \cdot h_i \cdot v_i$ lies in $I$ and $r$ is
the sum of the leading terms moved to the remainder. A leading term
$\LT(f_{i-1})$ is moved to the remainder only when no $\LT(u \cdot g \cdot v)$,
$g \in \mathcal{G}$, divides it. Because $\mathcal{G}$ is
[unital](#def:unital), the leading coefficient of every non-zero
$u \cdot g \cdot v$ is a unit, so a multiple of $\LT(u \cdot g \cdot v)$ equals
$\LT(f_{i-1})$ as soon as the two leading monomials agree. Hence every
monomial occurring in $r$ is a *normal word*: a basis element that is the
leading monomial of no non-zero $u \cdot g \cdot v$ with $g \in \mathcal{G}$.
(Such a decomposition always exists: the algorithm terminates because each step
lowers the leading monomial in a well-ordering.)

Now take any decomposition $S = r + \tilde{S}$ of this kind and suppose
$r \ne 0$. Since $S$ and $\tilde{S}$ lie in $I$, so does $r = S - \tilde{S}$.
As $\mathcal{G}$ is a [Gröbner basis](#def:groebner-basis), $r$ has a
representation $r = \sum_k \lambda_k u_k \cdot g_{\gamma_k} \cdot v_k$ with
$\LM(u_k \cdot g_{\gamma_k} \cdot v_k) \le \LM(r)$ for every non-zero term. The
coefficient of $\LM(r)$ in $r$ is not zero, and only terms whose leading
monomial is $\LM(r)$ can contribute to it, because a term whose leading
monomial lies below $\LM(r)$ has coefficient zero there. So some non-zero
$u_k \cdot g_{\gamma_k} \cdot v_k$ has leading monomial exactly $\LM(r)$. But
$\LM(r)$ is a monomial of $r$, hence a normal word, and a normal word is the
leading monomial of no such product. This contradiction shows $r = 0$.

The argument used only that $S \in I$, so every element of $I$ has zero
remainder in every run of the algorithm; the $S$-polynomials are the case the
statement names.
