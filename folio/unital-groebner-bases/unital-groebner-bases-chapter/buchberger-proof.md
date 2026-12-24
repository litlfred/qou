**Gröbner basis implies zero remainder.** Let $S$ be an $S$-polynomial for $\mathcal{G}$, say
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

**Zero remainder implies Gröbner basis.** Now suppose every $S$-polynomial
reduces to zero. For $a$ a monomial (or $a = -\infty$), write $L(a)$ for the
$R$-span of the products $u \cdot g \cdot v$ ($g \in \mathcal{G}$,
$u, v \in \mathcal{B}$) that are zero or have leading monomial at most $a$.
Every element of $I$ lies in some $L(a)$, since it is a finite combination of
such products. A representation as in the
[definition of a Gröbner basis](#def:groebner-basis) is exactly the statement
$h \in L(\LM(h))$. We show, by well-founded induction on $a$, that every
$h \in L(a)$ lies in $L(\LM(h))$.

Always $\LM(h) \le a$: a monomial above $a$ has coefficient zero in every term.
If $\LM(h) = a$ there is nothing to prove. Otherwise $\LM(h) < a$, so $a$ is a
monomial $\alpha$, and we write $h = \sum_x c_x w_x$ with products $w_x$ in
$L(\alpha)$. Let $T$ be the set of $x$ with $w_x \ne 0$ and $\LM(w_x) = \alpha$,
the *top* products. If $T$ is empty, $h$ already lies in a span $L(a')$ with
$a' < \alpha$. Otherwise fix $x_0 \in T$. Its leading coefficient $\mu$ is a
unit because $\mathcal{G}$ is unital. For $x \in T$ put
$\lambda_x = \LC(w_x)\,\mu^{-1}$, so that $\LC(w_x) = \lambda_x \LC(w_{x_0})$
and

$$
S_x := w_x - \lambda_x\, w_{x_0}
$$

is an $S$-polynomial. Its leading terms cancel, so $\LM(S_x) < \alpha$, and by
hypothesis $S_x \in L(\LM(S_x))$. Now

$$
h = \sum_{x \notin T} c_x w_x + \sum_{x \in T} c_x S_x
  + \Big(\sum_{x \in T} c_x \lambda_x\Big) w_{x_0}.
$$

The coefficient of $\alpha$ in $h$ is zero because $\LM(h) < \alpha$. Only the
top products contribute to it, so
$\sum_{x \in T} c_x \LC(w_x) = 0$, and multiplying by $\mu^{-1}$ gives
$\sum_{x \in T} c_x \lambda_x = 0$. The last term vanishes. Every remaining
term lies strictly below $\alpha$, and there are finitely many, so $h$ lies in
some $L(a')$ with $a' < \alpha$. The induction hypothesis at $a'$ gives
$h \in L(\LM(h))$.

This is the descent of the source's argument (kept in
[the remark](#rem:buchberger-converse-source-argument)): a representation whose
top monomial lies above $\LM(h)$ is replaced by one with a lower top monomial,
using the $S$-polynomials of the top products. The well-ordering ends the
descent.
