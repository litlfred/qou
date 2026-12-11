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

The limit is not zero. A convergent infinite product can tend to $0$ even
when no factor vanishes, so this needs its own argument. Every factor
$(1 - a_k)^{-1}$ is positive, because $1 - a_k \geq 1 - \lvert z\rvert/q > 0$,
so its logarithm $\log(1 + g_k)$ is defined; and since $g_k \to 0$ with
$\sum_k \lvert g_k\rvert < \infty$, the bound
$\lvert \log(1 + g_k)\rvert \leq 2\lvert g_k\rvert$ (valid once
$\lvert g_k\rvert \leq 1/2$) makes $\sum_k \log(1 + g_k)$ converge.
The product is the exponential of that sum,
$\Phi_q(z) = \exp\bigl(\sum_{k\geq 1}\log(1 + g_k)\bigr) > 0$,
so $\Phi_q(z)$ is a positive, hence non-zero, real number. $\square$

*This is the **convergence half** of the brane-tower programme — the
claim of [brane tower in $z$-Habiro](#conj:brane-tower-z-habiro) that
survives the refutation of the level-selection rule $n_\star$. It
establishes that $\Phi_q$ is a genuine analytic object on $\lvert z\rvert
< q$, so the $z$-Habiro Cauchy-limit construction has a well-defined
target.*

**Note (scope).** *Convergence does not bound the per-generator values
$\Phi_q(\lvert\hat V_i\rvert)$ uniformly as $\lvert\hat V_i\rvert \to 1$. At the
physical brane-tower argument $z_i = \lvert\hat V_i^{\mathrm{full}}\rvert
\in [0.85, 1)$ the product is convergent but enormous
($\Phi_q(0.989) \approx 6.7 \times 10^5$), which is why the canonical
mass tower [mass-endomorphism tower](#conj:mass-endomorphism-tower)
evaluates the bounded symmetric form $-\mathrm{Li}_2^q(-\lvert\hat
V_i\rvert)$ rather than $\Phi_q$. The proposition closes the analytic
existence question, not the regularization question.*
