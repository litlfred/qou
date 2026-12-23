The trivial braid already detects every summand, because $\chi_\lambda(1) = \dim S_\lambda \neq 0$. The proof trades it for a knotted braid. The two powers $\sigma^3$ and $\sigma^5$ are different combinations of $\sigma$ and $1$, so a linear functional that vanishes on both vanishes on $1$ too. Doing this in every generator turns the trivial braid into $\sigma_1^{m_1} \cdots \sigma_{n-1}^{m_{n-1}}$. The Jones polynomial then shows that the closure is knotted.

**The weight is non-zero.** The Markov trace is $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$ with $y_\lambda = s_\lambda(q, q^{-1})/[2]_q^{\,n}$, by [the Jones–Markov theorem](#thm:jones-markov-trace). For two rows $s_\lambda(q, q^{-1}) = [\lambda_1 - \lambda_2 + 1]_q$, which is non-zero because $q$ is not a root of unity. It remains to find $\beta$ with $\chi_\lambda(\rho_n(\beta)) \ne 0$.

**Odd powers are linear in the generator.** Write $a = q - q^{-1}$, so $\sigma^2 = a\sigma + 1$. Multiplying out gives $\sigma^3 = (a^2 + 1)\sigma + a$ and $\sigma^5 = (a^4 + 3a^2 + 1)\sigma + (a^3 + 2a)$. Write these as $\sigma^{m} = A_m\sigma + B_m$. The two forms are independent: $A_3 B_5 - A_5 B_3 = a$, which is non-zero because $q^2 \neq 1$.

**Elimination, one factor at a time.** Let $\psi$ be any linear functional on the Hecke algebra. Suppose $\psi$ vanishes on every word $\sigma_1^{m_1}\cdots\sigma_{n-1}^{m_{n-1}}$ with all $m_i \in \{3, 5\}$. Fix the exponents after the first and call the rest of the word $P$. Then $\psi(\sigma_1^{m} P) = A_m\,\psi(\sigma_1 P) + B_m\,\psi(P)$, and this vanishes for $m = 3$ and for $m = 5$. Eliminating $\psi(\sigma_1 P)$ between the two equations gives $(A_3B_5 - A_5B_3)\,\psi(P) = a\,\psi(P) = 0$. So $\psi(P) = 0$, because $a \neq 0$. This holds for every choice of the remaining exponents, so $\psi$ vanishes on every shorter word of the same kind. Repeating the step $n - 1$ times leaves $\psi(1) = 0$.

**Conclusion.** Take for $\psi$ the character $\chi_\lambda$ on the Hecke algebra. Then $\psi(1) = \dim S_\lambda \ne 0$, so by the contrapositive some choice of exponents gives $\chi_\lambda(\rho_n(\beta)) \ne 0$. Together with $y_\lambda \ne 0$, the component is non-zero.

**The closure has one component.** The components of a closed braid are the cycles of its permutation. Each factor $\sigma_i^{m_i}$ with $m_i$ odd swaps the strands $i$ and $i+1$. So the permutation of $\beta$ is $(1\,2)(2\,3)\cdots(n{-}1\;n)$, an $n$-cycle.

**The closure is not the unknot.** The Jones polynomial of the closure is $V(\hat\beta) = [2]_q^{\,n-1} q^{-2w}\,\mathrm{tr}_M(\beta)$ with $w = m_1 + \cdots + m_{n-1}$, by [the Jones–Markov theorem](#thm:jones-markov-trace), and it is $1$ on the unknot. The last generator occurs only in the last factor $\sigma_{n-1}^{m} = A_m\sigma_{n-1} + B_m$. By the Markov property that factor contributes the number $z A_m + B_m$ to the trace, where $z = q^3/(q^2+1)$. Removing the factors one after another gives

$$
V(\hat\beta) = \prod_{i=1}^{n-1} v_{m_i}, \qquad v_m = [2]_q\, q^{-2m}\,(z A_m + B_m) .
$$

The Jones polynomial may be evaluated at any admissible number, whatever the $q$ of the statement is. At $q = 2$ one has $a = \tfrac32$ and $z = \tfrac85$, so

$$
v_3 = \frac{5}{2}\cdot\frac{1}{64}\cdot\frac{67}{10} = \frac{67}{256}, \qquad
v_5 = \frac{5}{2}\cdot\frac{1}{1024}\cdot\frac{215}{8} = \frac{1075}{16384} .
$$

Both lie strictly between $0$ and $1$. So does their product when $n \geq 2$, and $V(\hat\beta) \neq 1$. $\square$
