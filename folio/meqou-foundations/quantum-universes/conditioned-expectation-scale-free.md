Let $R$ be a commutative ring, $A$ an $R$-algebra, $\tau \colon A \to R$ an $R$-linear form, $u \in R$, and $\tau_u = u\,\tau$. For $e, x \in A$, call $w \in R$ an *expectation of $x$ conditioned on $e$* for $\tau$ if
$$
  w\,\tau(e) = \tau(e x),
$$
the division-free form of $w = \tau(ex)/\tau(e)$.

1. If $\tau(e)$ is a unit, there is exactly one such $w$.
2. If $u$ is not a zero divisor, then $w$ is an expectation of $x$ conditioned on $e$ for $\tau_u$ if and only if it is one for $\tau$. This applies to $u = q^m$ for every unit $q \in R$ and every $m \in \mathbb{Z}$.
3. For every $u$, $\tau_u(ex)\,\tau(e) = \tau(ex)\,\tau_u(e)$.
4. If $R$ is an integral domain, $u \ne 1$ and $\tau(ex) \ne 0$, then $\tau_u(ex) \ne \tau(ex)$.
5. If $e^2 = e$ and $u$ is not a zero divisor, then $1$ is an expectation of $e$ conditioned on $e$ for $\tau_u$, and the expectations of every $x$ conditioned on $e$ are the same for $\tau_u$ as for $\tau$.

So rescaling the form, as the [Frobenius form's freedom of scale](#lem:frobenius-form-scale-free) allows (the $s$ there), has two effects. Over an integral domain with $u \ne 1$ it changes every nonzero unnormalised value $\tau(ex)$ (part 4). When $u$ is not a zero divisor it changes no conditioned expectation (part 2), and an idempotent state stays normalised (part 5). A rescaling by a power of a unit, such as a framing factor $q^{\pm 3}$, therefore cancels from every ratio of the form $\tau(ex)/\tau(e)$.
