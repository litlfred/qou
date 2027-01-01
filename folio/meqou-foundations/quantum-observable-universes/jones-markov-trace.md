Let $R$ be a commutative ring and let $q \in R$ be a unit such that $[2]_q = q + q^{-1}$ is also a unit. For $k \geq 1$ write $s_k = 1 + q^2 + \cdots + q^{2(k-1)} = q^{k-1}[k]_q$, where $[k]_q = q^{k-1} + q^{k-3} + \cdots + q^{1-k}$. The Iwahori--Hecke algebras $H_n(R, q)$ admit a unique family of $R$-linear functionals $\mathrm{tr}_M$, compatible with $H_n \subset H_{n+1}$, with the following three properties; it is [the ring-level Markov trace](#thm:markov-trace-ring-level):
1. Normalisation: $\mathrm{tr}_M(1) = 1$.
2. Trace property: $\mathrm{tr}_M(ab) = \mathrm{tr}_M(ba)$.
3. Markov property, for $x \in H_n(R, q)$:
$$
  \mathrm{tr}_M(x \sigma_n) = z\,\mathrm{tr}_M(x), \qquad
  z = \frac{q^3}{q^2 + 1} = \frac{q^2}{[2]_q} = \mathrm{tr}_M(\sigma_i)
$$
the Markov-trace loop value.
Under the quadratic relation $\sigma_i^2 = (q - q^{-1})\sigma_i + \mathbf{1}$,
the Temperley–Lieb generator is $e_i := q - \sigma_i$, satisfying
$e_i^2 = [2]_q e_i$ with loop parameter $\delta = [2]_q = q + q^{-1}$.
The value $z = q^3/(q^2+1)$ reproduces the Jones–Temperley–Lieb normalisation
$\mathrm{tr}_M(e_i) = q - z = q/(q^2+1) = 1/[2]_q = 1/\delta$;
this parameter is forced rather than stipulated: see
[Primitive Markov-trace axioms](#rem:markov-axioms-primitive).

**The blocks.** Let $s_2, \dots, s_n$ be units. Then $H_n(R, q)$ is the product over the partitions $\lambda \vdash n$ of the algebras $\mathrm{End}_R(S_\lambda)$, where $S_\lambda$ is free on the standard tableaux of shape $\lambda$. On the block of $\lambda$ the trace $\mathrm{tr}_M$ is $y_\lambda \chi_\lambda$, where $\chi_\lambda$ is the character of $S_\lambda$ and $y_\lambda = s_\lambda(q, q^{-1})/[2]_q^{\,n}$ with $s_\lambda$ the Schur polynomial. Such weights were given by Vaughan F. R. Jones \cite{jones1987}, Hans Wenzl \cite{wenzl1988}, Rosa C. Orellana \cite{orellana1998}, and, for type $B$, Meinolf Geck and Sofia Lambropoulou \cite{geck-lambropoulou-2004}. The weight **vanishes** when $\ell(\lambda) \geq 3$: the fibre $V$ is the two-dimensional fundamental of $\mathrm{SU}_q(2)$ \cite{jimbo1986}, so no partition with three or more rows survives Schur–Weyl. When $\ell(\lambda) \leq 2$ it is $[\lambda_1 - \lambda_2 + 1]_q/[2]_q^{\,n}$. This is a unit, except that for $\lambda = (n)$ it is a unit exactly when $s_{n+1}$ is one. If $s_{n+1}$ is not a zero divisor, the radical of the trace form is the sum of the blocks with three or more rows.

**The Temperley–Lieb quotient.** Let $\mathrm{TL}_n(q)$ be the algebra of Harold Neville Vazeille Temperley and Elliott H. Lieb \cite{temperley-lieb1971} over $R$, with generators $e_i$ and loop parameter $[2]_q$. It is a free $R$-module of rank the Catalan number $C_n$ — $2, 5, 14, 42, 132, 429$ for $n = 2, \ldots, 7$. The map $\sigma_i \mapsto q - e_i$ is a surjection of algebras $H_n(R, q) \to \mathrm{TL}_n(q)$, and its kernel lies in the radical of the trace form. If $s_3, \dots, s_{n+1}$ are not zero divisors of $R$, the kernel is the radical, so $H_n(R, q)/\mathrm{rad} \cong \mathrm{TL}_n(q)$.

**The Jones polynomial.** The Jones polynomial $V_L(t)$ at $t = q^{-2}$, $\sqrt t = -q^{-1}$ exists over $R$ as an invariant of oriented links. If $q - q^{-1}$ is not a zero divisor, its skein relation and its value $1$ on the unknot determine it on closed braids. For a braid $\beta \in B_n$ with exponent sum $w$, the trace computes the Jones polynomial of the closure $\hat\beta$ up to a framing factor and a power of the loop value:
$$
  V_{\hat\beta}(t) = [2]_q^{\,n-1}\, q^{-2w}\, \mathrm{tr}_M(\rho_n(\beta)) .
$$

For $R = \mathbb{C}$ all these conditions hold, for every $n$, when $q$ is not a root of unity.
