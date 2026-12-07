*Let $q > 0$ with $q \ne 1$. The ladder obtained by replacing $n$ with the quantum dimension $[n]_q$ in the Pauli relation, $E_n \propto 1/[n]_q^2$, has*

$$
  \frac{E_2}{E_1} \;=\; \frac{1}{[2]_q^{2}} \;=\; \frac{1}{(q+q^{-1})^{2}} \;\ne\; \frac{1}{4}.
$$

*So it is not the Rydberg ladder $1/n^2$.*

**Proof.** If $(q+q^{-1})^2 = 4$, then clearing denominators gives $(q^2-1)^2 = 0$, so $q^2 = 1$, and $q > 0$ forces $q = 1$. Hence for $q \neq 1$ the ratio $E_2/E_1$ differs from $1/4$. $\square$

This rules out the naive $q$-deformed $\mathrm{SO}(4)$ reading of hydrogen, in which the Casimir of each factor is replaced by its quantum value. Since $[n]_q$ grows like $q^{n}$, that ladder decays geometrically for large $n$, like the transfer-matrix ladder. The square that the Rydberg ladder needs is the integer exponent of [the full twist](#prop:rydberg-content-ladder), which does not deform, and not the quantum dimension, which does.

The same test rules out the ladder of Kibler and Négadi \cite{kibler1991}, $E_j = E_0/(4[j]_q[j+1]_q + 1)$ with $j = (n-1)/2$, which deforms $4C+1$ itself. Write $q = s^2$, so that $[k/2]_q = (s^k - s^{-k})/(s^2 - s^{-2})$. The level is $1$ at $n = 1$, and at $n = 2$ it satisfies
$$
  4[\tfrac12]_q[\tfrac32]_q + 1 - 4 \;=\; \frac{(s^2-1)^4}{(s^4-1)^2},
$$
which vanishes only at $s = 1$. So $E_2/E_1 \ne 1/4$ for every $q \ne 1$ (Lean: `knLevel_two_ne_four`, `kn_ratio_ne_rydberg`).
