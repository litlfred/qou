Each factor is non-zero on the domain: $\lvert q^{-k} z\rvert
< q^{-k} \cdot q = q^{\,1-k} \leq 1$ for $k \geq 1$, so
$1 - q^{-k} z \neq 0$
([quantum dilogarithm](#conj:quantum-dilogarithm)). Writing
$a_k = q^{-k} z$, the geometric series $\sum_{k \geq 1} \lvert a_k\rvert
= \lvert z\rvert \sum_{k\geq 1} q^{-k}$ converges since $q > 1$. On the
domain every denominator obeys the uniform lower bound
$1 - a_k \geq 1 - \lvert z\rvert / q > 0$, so the deviation terms
$g_k = (1 - a_k)^{-1} - 1 = a_k/(1 - a_k)$ satisfy
$\lvert g_k\rvert \leq \lvert a_k\rvert /(1 - \lvert z\rvert/q)$ and are
summable by comparison. Multipliability of $\prod_k (1 + g_k) =
\prod_k (1 - a_k)^{-1}$ then follows from the one-plus-summable
criterion for infinite products.

Convergence alone does not exclude the value $0$: a convergent product
such as $\prod_k \tfrac12$ has value $0$. Here the value is positive,
and the reason is that the product can be written as an exponential.
Each factor is positive: $q^{-k}z \le \lvert z\rvert/q < 1$, so
$1 - a_k > 0$ and $(1 - a_k)^{-1} > 0$. Its logarithm is
$\log (1 - a_k)^{-1} = -\log(1 - a_k)$, and since
$\lvert\log(1 + x)\rvert$ is bounded by a constant multiple of
$\lvert x\rvert$ for small $\lvert x\rvert$, the summability of the
geometric terms $a_k$ gives the convergence of
$\sum_k \log (1 - a_k)^{-1}$. For positive factors with summable
logarithms, the infinite product equals the exponential of that sum,
$\Phi_q(z) = \exp\bigl(\sum_k \log(1 - a_k)^{-1}\bigr)$, and an
exponential is positive. $\square$

*This is the **convergence half** of the brane-tower programme — the
claim of [brane tower in $z$-Habiro](#conj:brane-tower-z-habiro) that
survives the refutation of the level-selection rule $n_\star$. It
establishes that $\Phi_q$ is a genuine analytic object on $\lvert z\rvert
< q$, so the $z$-Habiro Cauchy-limit construction has a well-defined
target.*

The proposition establishes convergence and positivity, not a uniform bound on the values as $\lvert z\rvert \to 1$; that is discussed in [the scope of the convergence result](#rem:quantum-dilog-convergence-scope).
