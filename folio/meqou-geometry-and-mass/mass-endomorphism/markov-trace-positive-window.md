Let $q > 1$ be a real number and $z$ a real number. Let $H_n$ be the Hecke algebra over $\mathbb{R}$ with $\sigma_i^2 = (q - q^{-1})\,\sigma_i + 1$, and let $\mathrm{tr}_z$ be the [Markov trace](#prop:markov-trace-gram-determinant) with $\mathrm{tr}_z(1) = 1$ and $\mathrm{tr}_z(x\,\sigma_n) = z\,\mathrm{tr}_z(x)$ for $x \in H_n$. Write $\mathrm{tr}_z = \sum_\lambda y_\lambda\,\chi^\lambda$ on $H_n$, a sum over the partitions of $n$. Let $x \mapsto x^*$ be the anti-automorphism that fixes every $\sigma_i$, and $[k]_q = (q^k - q^{-k})/(q - q^{-1})$.

1. *All the weights $y_\lambda$, for all $n$, are positive if and only if*
$$
  0 \le z \le q - q^{-1} .
$$
*This is also the condition for $\mathrm{tr}_z(x\,x^*) > 0$ for all $x \ne 0$ in all $H_n$.*
2. *All the weights are $\ge 0$ if and only if $z$ is in this interval or*
$$
  z = \frac{q^k}{[k]_q} \quad\text{or}\quad z = -\frac{q^{-k}}{[k]_q} \qquad\text{for some } k \ge 1 .
$$
*This is also the condition for $\mathrm{tr}_z(x\,x^*) \ge 0$ for all $x$. In the first case exactly the weights of the partitions with more than $k$ rows are zero, in the second case those of the partitions with more than $k$ columns.*

The values $q^k/[k]_q$ decrease to the end $q - q^{-1}$ of the interval, and the values $-q^{-k}/[k]_q$ increase to the end $0$. So the picture is an interval with one sequence of points on each side.

The theorem is Ocneanu's. A proof is in \cite[Theorem 3.6]{wenzl1988}; see also \cite{jones1987}. Wenzl writes $q$ for $q^2$ and uses the number $\eta = (q^2 - q z)/(1 + q^2)$, the trace of the projection onto the eigenvalue $-q^{-1}$ of $\sigma_i$. The [values where the trace form degenerates](#prop:markov-trace-gram-determinant) are the same two sequences.

*Where the traces of this paper are.* The value $z = q^3/(q^2 + 1)$ is $q^k/[k]_q$ for $k = 2$, and $z = q^5/(q^4 + q^2 + 1)$ is the one for $k = 3$. They belong to strands with two and with three states. Both lie outside the interval, so these traces are non-negative, but some of their weights are zero. Non-negativity alone allows a whole interval and two sequences of values of $z$, so it does not select the number of states.
