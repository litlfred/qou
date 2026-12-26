Let $q$ be a real number with $q > 0$, write $[n]_q = q^{n-1} + q^{n-3} + \cdots + q^{1-n}$ for the symmetric quantum integer, and put $\delta = [2]_q = q + q^{-1}$.

Take $\mathrm{TL}_6 \subset \mathrm{TL}_9$ in its block form, as real multimatrix algebras. The blocks of $\mathrm{TL}_9$ are labelled by the two-row partitions $\lambda = (9), (8,1), (7,2), (6,3), (5,4)$ of $9$, and those of $\mathrm{TL}_6$ by the two-row partitions $\mu = (6), (5,1), (4,2), (3,3)$ of $6$, of dimensions $n_\mu = 1, 5, 9, 5$. The block $\mu$ occurs $a_{\mu\lambda}$ times in the block $\lambda$, where $a_{\mu\lambda}$ is the number of three-step paths from $\mu$ to $\lambda$ in the two-row Young graph:
$$
  (a_{\mu\lambda}) \;=\;
  \begin{pmatrix}
    1 & 3 & 3 & 1 & 0 \\
    0 & 1 & 3 & 3 & 1 \\
    0 & 0 & 1 & 3 & 3 \\
    0 & 0 & 0 & 1 & 2
  \end{pmatrix}.
$$
Concretely, $\mathrm{TL}_9$ is the algebra of real matrices on the space with basis $(\mu, \lambda, j, x)$, $j$ one of the $a_{\mu\lambda}$ copies and $x$ one of the $n_\mu$ basis vectors of $\mu$, that have no entries between different $\lambda$; $\mathrm{TL}_6$ acts by the same matrix on every copy of each $\mu$. The Jones trace gives a minimal projection of the block $\lambda$ the weight $t_\lambda = [\lambda_1 - \lambda_2 + 1]_q / \delta^9$ and a minimal projection of $\mu$ the weight $s_\mu = [\mu_1 - \mu_2 + 1]_q / \delta^6$; these are the weights stated in the [Jones–Markov trace theorem](#thm:jones-markov-trace). Let $E : \mathrm{TL}_9 \to \mathrm{TL}_6$ be the trace-preserving conditional expectation: on the block $\mu$,
$$
  E(Z)_\mu \;=\; \sum_\lambda \frac{t_\lambda}{s_\mu} \sum_{j=1}^{a_{\mu\lambda}} Z_{(\mu,\lambda,j)} ,
$$
where $Z_{(\mu,\lambda,j)}$ is the $n_\mu \times n_\mu$ diagonal block of $Z$ on the copy $j$ of $\mu$ inside $\lambda$, and $E(Z)$ puts $E(Z)_\mu$ back into every copy of $\mu$. Write $Z \succeq 0$ for a real symmetric matrix with non-negative quadratic form.

Then for every real $\lambda_0$ the following are equivalent:

1. $E(Z) - \lambda_0 Z \succeq 0$ for every $Z \succeq 0$ in $\mathrm{TL}_9$;
2. $\lambda_0 \le \delta^{-6} = q^6/(q^2+1)^6$.

So the Pimsner–Popa inequality $E(Z) \succeq \lambda_0 Z$ holds with $\lambda_0 = \delta^{-6}$, and no larger constant works. The constant is attained at the blocks $(6,3)$ and $(5,4)$; the proof uses $(6,3)$.

The proof is over $\mathbb{R}$. That these block data describe the Temperley–Lieb algebras and the Jones trace \cite{jones1983, goodman-delaharpe-jones1989} is the standard description and is taken as the definition here. In the notation of Pimsner and Popa \cite[Theorem 6.1]{pimsner-popa-1986}, writing $c(M, N)$ for the best constant $\lambda_0$ in $E(Z) \succeq \lambda_0 Z$, the equivalence says $c(\mathrm{TL}_9, \mathrm{TL}_6) = \delta^{-6}$, the value their formula $c(M,N)^{-1} = \max_\lambda \sum_\mu \min(a_{\mu\lambda}, n_\mu)\, s_\mu / t_\lambda$ gives.
